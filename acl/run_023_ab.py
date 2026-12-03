#!/usr/bin/env python3
"""vllm-ascend **v0.23.0** 的 ⑤ 图参数更新老路径 A/B 对比（NPU 调用全部 mock）。只依赖标准库。

0.23 没有 compilation/updatable_graph.py。每个 decode 步在主机侧走的是：
  ③ build    AscendAttentionMetadataBuilder.build()：构造 AscendMetadata（含 pin_memory + H2D 的 query_start_loc）
  ⑤ update   AscendAttentionBackendImpl.update_graph_params()：对每个捕获到的图任务做
             begin → 算子 .out → end → event.record（FIA / PA 都是每层 4 次跨界调用，36 层 = 144 次）
  step       整步：③ build → ACLGraphWrapper.__call__ 重放段（current_stream().synchronize + graph.replay）→ ⑤ update
             （顺序同 0.23 NPUModelRunner._model_forward 的非 ENPU 分支：先 run_model 再 update）

A   = 原样（--source vendored：仓库里按字节落盘的 v0.23.0 源码；--source installed：容器里 sys.path 上的第一份 vllm_ascend）
B   = 把 patches/v0.23.0/*.patch 打到 A 的临时副本上（有 patch 命令就 patch -p1，没有就用 patch_overlay.py 的内置应用器；AB_PATCH_TOOL 可强制），其余完全一样；
       --patch-set <集合名> 时只打 patches/v0.23.0/sets.txt 里该集合列出的补丁（base / 210 / 211 / blank），结果文件名带 _set<集合名>
blank= 对照组：B 的流程，但补丁目录为空（--patches-dir 指向空目录，--label blank），用来证明"拷贝 + 打补丁 + 加载"本身不改变数字

被测源码一个字节不改、原样 import；torch / torch_npu / vllm.* 用替身与 stub（dispatch_ab_mock/src_v023.py），设备调用只计数。

用法：
  python3 acl/run_023_ab.py --variant A --source vendored --op fia --batch 8          # 本机 / CI：A
  python3 acl/run_023_ab.py --variant B --source vendored --op pa  --batch 16         # 本机 / CI：B（临时副本打补丁）
  python3 acl/run_023_ab.py --variant B --source vendored --op fia --patch-set 211     # 只打集合 211（base + 210 + 211）
  python3 acl/run_023_ab.py --variant B --source vendored --patches-dir /tmp/empty --label blank   # 空白对照
  python3 acl/run_023_ab.py --variant A --source installed --op fia --batch 8          # 容器：原装的 vllm_ascend
  bash acl/patch_b.sh run v0.23.0 python3 acl/run_023_ab.py --variant B --source installed ...   # 容器：B 覆盖层
  python3 acl/run_023_ab.py --compare A.json B.json                                  # 两份结果：等价核对 + 时间对比
  python3 acl/run_023_ab.py --selftest [--dev-py39]
"""
import sys

sys.dont_write_bytecode = True

import argparse
import atexit
import contextlib
import datetime
import gc
import hashlib
import importlib.util
import json
import os
import random
import re
import shutil
import socket
import statistics
import subprocess
import tempfile
import types
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
sys.path.insert(0, str(ROOT / "dispatch_ab_mock"))
sys.path.insert(0, str(ROOT / "tools"))  # 仓库版本号（VERSION）；tools/ 不在 sys.path 上时从这里找

import mock_npu  # noqa: E402
import patch_overlay  # noqa: E402  补丁集合（patches/<版本>/sets.txt）的读取，和覆盖层用同一份
import run_ab  # noqa: E402  复用计时 / 环境 / 绑核 / ACL 后端的同一套实现
import src_v023  # noqa: E402
try:
    import repo_version  # noqa: E402
    REPO_RELEASE = repo_version.get()
except Exception:  # noqa: BLE001  没有 VERSION 文件 / tools 目录时结果照常写出，只是不带 repo_release
    REPO_RELEASE = {}

VARIANTS = ("A", "B")
TICKS = 4  # 每个夹具预生成几组不同的步输入，循环使用
DEFAULT_PATCHES = ROOT / "patches" / "v0.23.0"
DEFAULT_OUTPUT = ROOT / "dispatch_ab_mock" / "results"
# 夹具的模型形状（36 层 / 32 头 / 8 KV 头 / head 128 / 块 128，只是给捕获期参数一个合理的形状，不影响计数）
NUM_HEADS, NUM_KV_HEADS, HEAD, BLOCK_SIZE, NUM_BLOCKS = 32, 8, 128, 128, 1024
# 这些跨界计数是补丁要改变的对象（120 让 pa_get_workspace 按键复用：36 → 1；110 让 FIA 的 build 不再 pin_memory / H2D），
# 等价核对只要求算子 / begin / end / record 的轨迹相同，不比这几个计数
PATCH_SENSITIVE = ("pa_get_workspace", "pin_memory", "h2d_copy", "task_group_end")


# --------------------------------------------------------------------------------------
# 取 B：拷贝 A 的目录树 → 打补丁 → 校验
# --------------------------------------------------------------------------------------
def _ignore(_, names):
    return [n for n in names if n == "__pycache__" or n.endswith((".pyc", ".pyo"))]


def prepare_source(variant, source, source_dir, patches_dir, patch_set=None):
    """返回 (加载方式, 目录, overlay 记录)。A 直接加载原目录；B 把原目录拷到临时目录打补丁后再加载。
    patch_set：None = 补丁目录下全部补丁；给了集合名 = 只打 sets.txt 里该集合列出的补丁（按集合里的顺序）。"""
    if source == "vendored":
        origin = src_v023.SOURCE
        manifest = src_v023.load_manifest()
        bad = src_v023.verify_sources(manifest)
        if bad:
            raise SystemExit("source_v0.23.0/ 摘要不符，拒绝运行: " + ", ".join(bad) + "（此目录等同 A，不可手改）")
        manifest["files"] = {f["local"]: f["sha256"] for f in manifest["files"]}  # SOURCES.json 的列表 → {路径: sha256}
    elif source == "installed":
        origin = None
        try:   # editable 安装（pip install -e）时包不在 sys.path 的任何目录下，由 .pth 装的查找器定位；find_spec 只定位、不 import
            spec = importlib.util.find_spec(src_v023.PKG)
            origin = Path(spec.origin).parent.parent if spec and spec.origin else None
        except (ImportError, AttributeError, ValueError):
            origin = None
        if origin is None:
            for entry in sys.path:
                cand = (Path(entry) if entry else Path.cwd()) / src_v023.PKG / "__init__.py"
                if cand.is_file():
                    origin = cand.parent.parent
                    break
        if origin is None:
            raise SystemExit("--source installed 需要 sys.path 上有 vllm_ascend：本机没有安装，这一项只能在装了 vllm-ascend 0.23 的容器里跑")
        manifest = {"repo": "installed", "ref": f"installed:{origin}", "files": src_v023.source_dir_digest(origin)}
    else:
        origin = Path(source_dir)
        manifest = {"repo": source_dir, "ref": f"dir:{source_dir}", "files": src_v023.source_dir_digest(origin)}
    overlay = {"variant": variant, "patches_dir": str(patches_dir), "patch_set": patch_set or "all", "patches": []}
    if variant == "A":
        return source, origin, manifest, overlay
    tmp = Path(tempfile.mkdtemp(prefix="ab023_"))
    atexit.register(shutil.rmtree, tmp, True)
    shutil.copytree(origin / src_v023.PKG, tmp / src_v023.PKG, ignore=_ignore)
    overlay["dir"] = str(tmp)
    overlay["patches"] = apply_patches(tmp, patches_dir, patch_overlay.patches_of_set(patches_dir, patch_set) if patch_set else None)
    overlay["files"] = src_v023.source_dir_digest(tmp)
    return "dir", tmp, manifest, overlay


def apply_patches(tree, patches_dir, files=None):
    """按文件名排序依次 `patch -p1`（files 给定时按 files 的顺序，例如某个补丁集合）。每个补丁记录 applied / already_applied / failed；任一 failed 即退出。"""
    patches_dir = Path(patches_dir)
    out = []
    if not patches_dir.is_dir():
        raise SystemExit(f"补丁目录不存在：{patches_dir}")
    for p in (sorted(patches_dir.glob("*.patch")) if files is None else files):
        rec = {"name": p.name, "sha256": hashlib.sha256(p.read_bytes()).hexdigest(), "status": None}
        raw = p.read_bytes()
        rec["tool"] = patch_overlay.resolve_patch_tool()   # external = patch 命令；python = 内置应用器（容器里没有 patch 命令时，例如 CI 的 openEuler 镜像）
        if rec["tool"] == "python":
            # 内置应用器不做 dry-run、不认识"已经打过"：先直接打；打不上且补丁里每一行新增内容都已在目标文件里，才算已经打过（容器里 patch_b.sh 建好的覆盖层）
            rc, notes = patch_overlay.apply_patch_bytes(raw, tree, p.name)
            if rc == 0:
                rec["status"] = "applied"
            elif _applied_stamp(p, tree):
                rec["status"] = "already_applied"
            else:
                rec["status"] = "failed"
                sys.stderr.write(f"补丁 {p.name} 打不上（内置应用器）：\n{notes}")
        elif _patch(tree, raw, extra=("--dry-run",)) == 0:
            rc = _patch(tree, raw, extra=("--forward", "-N"))
            rec["status"] = "applied" if rc == 0 else "failed"
        elif _patch(tree, raw, extra=("-R", "--dry-run")) == 0:
            rec["status"] = "already_applied"  # 容器里 patch_b.sh 已经打过的覆盖层
        else:
            rec["status"] = "failed"
        out.append(rec)
        print(f"  补丁 {p.name}: {rec['status']}")
        if rec["status"] == "failed":
            raise SystemExit(f"补丁 {p.name} 打不上：源码可能不是 v0.23.0 原文，或与前面的补丁冲突")
    return out


def _applied_stamp(p, tree):
    """内置应用器的"已经打过"判断：容器里 patch_b.sh 建好的覆盖层，其输出目录里有一份 patch_applied.json，列着成功打上的补丁（名字 + sha256）。
    这份补丁的 sha256 在其中，并且 tree 就在那个覆盖层目录下，才算已经打过；其余情况一律 False。"""
    try:
        import os
        out = Path(os.environ.get("AB_PATCH_OUT") or (patch_overlay.HERE / "overlay_out"))
        stamp = json.loads((out / "patch_applied.json").read_text(encoding="utf-8"))
        return (stamp.get("schema") == "acl_patch_applied/1"
                and Path(stamp.get("dir", "")).resolve() == Path(tree).resolve().parent
                and any(x.get("sha256") == hashlib.sha256(Path(p).read_bytes()).hexdigest() for x in stamp.get("patches", [])))
    except (OSError, ValueError, AttributeError, KeyError):
        return False


def _patch(tree, raw, extra=()):
    cmd = ["patch", "-p1", "-s", *extra, "-r", "-"]
    try:
        r = subprocess.run(cmd, cwd=str(tree), input=raw, capture_output=True, timeout=60)
    except (OSError, subprocess.TimeoutExpired) as e:
        raise SystemExit(f"运行 {cmd[0]} 失败：{e}")
    if r.returncode != 0 and "--dry-run" in extra:
        sys.stderr.write(r.stdout.decode(errors="replace") + r.stderr.decode(errors="replace"))
    return r.returncode


def load_variant(variant, source, source_dir, patches_dir, counts, patch_set=None):
    how, tree, manifest, overlay = prepare_source(variant, source, source_dir, patches_dir, patch_set)
    api = src_v023.load(how, tree, counts)
    return api, manifest, overlay


# --------------------------------------------------------------------------------------
# 夹具：layers 层模型、batch 个请求的 decode 步
# --------------------------------------------------------------------------------------
class Fixture:
    def __init__(self, api, op, batch, layers, seed, odd_layer=None, c8=False, layer_name=None):
        """odd_layer=(层号, num_heads)：让某一层的头数和其他层不同（默认 None = 各层相同）。

        用来验证补丁 120（回移 main #15579）的键判断：每层算一组键，键相同的层复用 workspace，键变了的层重新查询。
        其他层仍是 NUM_HEADS（32）头。
        c8=True：FIA 夹具的捕获参数里带上 c8 量化的 antiquant 参数（⑤ 走 input_layout=BNSD + 5 个额外关键字的分支）。
        layer_name：FIA 夹具的捕获参数里带上层名（⑤ 用它查 attn_metadata；查不到就用通用的 key）。默认 None = 不带。"""
        self.api, self.op, self.batch, self.layers = api, op, batch, layers
        self.odd_layer = odd_layer
        self.c8 = c8
        self.layer_name = layer_name
        rng = random.Random(seed)
        self.cfg = src_v023.make_vllm_config(op, batch, layers)
        self.builder = src_v023.make_builder(api, op, batch, layers)
        self.layer_names = list(self.builder.layer_names)
        self.steps = [src_v023.decode_step(api, rng, batch) for _ in range(TICKS)]
        self.commons = [src_v023.make_common(api, s) for s in self.steps]
        self.mds = [self.build(i) for i in range(TICKS)]
        self.stream = api.npu.Stream()
        self.mode = self.cfg.compilation_config.cudagraph_mode
        self.bd = api.BatchDescriptor(num_tokens=batch, num_reqs=batch, uniform=True)
        self._capture(self.mds[0])
        # 0.23 的 ACLGraphWrapper：真实对象，但图条目预置好，让 __call__ 直接走重放段
        self.wrapper = api.ACLGraphWrapper(lambda *a, **k: None, self.cfg, self.mode)
        self.wrapper.concrete_aclgraph_entries[self.bd] = api.ACLGraphEntry(batch_descriptor=self.bd, aclgraph=api.npu.NPUGraph(), output=None)

    def _tensor(self, shape, dtype="bfloat16"):
        return self.api.torch.Tensor([0], shape, dtype=dtype, device="npu")

    def _capture(self, md):
        """模拟捕获期（full_graph_fia / full_graph_pa）往 GraphParams 里存的东西：每层一个参数元组、一个句柄、一个事件。"""
        self.api.graph.set_graph_params([self.batch])
        self._fill(self.api.graph.get_graph_params(), md)

    def _fill(self, gp, md, heads=None):
        """往一个 GraphParams 对象里填捕获期参数（heads = 本轮每层的头数）。recapture() 用它在同一个对象上换一套新的参数元组。"""
        api, T = self.api, self.api.torch.Tensor
        heads = heads or NUM_HEADS
        gp.workspaces[self.batch] = T([0], device="npu")
        k = self._tensor((NUM_BLOCKS, BLOCK_SIZE, NUM_KV_HEADS, HEAD))
        c8 = (self._tensor((NUM_KV_HEADS, HEAD), "float32"), self._tensor((NUM_KV_HEADS, HEAD), "float32"),
              self._tensor((NUM_KV_HEADS, HEAD), "float32"), self._tensor((NUM_KV_HEADS, HEAD), "float32")) if self.c8 else (None,) * 4
        for i in range(self.layers):
            # odd_layer 指定的那一层头数不同：query / output 的形状随之不同（其余层都是 heads 头）
            nh = self.odd_layer[1] if self.odd_layer and i == self.odd_layer[0] else heads
            q = self._tensor((self.batch, nh * HEAD))
            o = self._tensor((self.batch, nh * HEAD))
            if self.op == "fia":  # 顺序同 full_graph_fia 的 attn_params 元组（22 项）
                gp.attn_params[self.batch].append((q, k, k, md.block_tables, md.attn_mask, BLOCK_SIZE, md.seq_lens_list, md.actual_seq_lengths_q,
                                                   NUM_KV_HEADS, nh, 0.125, o, self._tensor((self.batch, nh), "float32"),
                                                   3, api.SWA_INT_MAX, 0, None, *c8, self.layer_name))
            else:  # 顺序同 full_graph_pa 的 attn_params 元组（9 项）
                gp.attn_params[self.batch].append((q, k, k, NUM_KV_HEADS, nh, 0.125, md.block_tables, md.seq_lens, o))
            gp.handles[self.batch].append(api.npu.graph_task_group_end(self.stream))
            gp.events[self.batch].append(api.npu.ExternalEvent())

    def recapture(self, md, heads=16, same_object=True, keep_workspace=False):
        """模拟"重新捕获图"：换掉全部捕获参数元组（新张量，query / output 的头数变成 heads，形状随之不同）。
        same_object=True 时在同一个 GraphParams 对象上换（模板缓存只能靠 param 元组或 workspace 的身份发现）；False 时换成一个新的 GraphParams 对象。
        keep_workspace=True 时沿用旧的 workspace 张量：这样只能靠 param 元组的身份发现"重新捕获了"。"""
        if not same_object:
            self.api.graph._graph_params = None
            self.api.graph.set_graph_params([self.batch])
            self._fill(self.api.graph.get_graph_params(), md, heads)
            return
        gp = self.api.graph.get_graph_params()
        old_ws = gp.workspaces[self.batch]
        gp.attn_params[self.batch], gp.handles[self.batch], gp.events[self.batch] = [], [], []
        self._fill(gp, md, heads)
        if keep_workspace:
            gp.workspaces[self.batch] = old_ws

    def build(self, i):
        return self.builder.build(common_prefix_len=0, common_attn_metadata=self.commons[i % TICKS])

    def context(self, md, named_md=None):
        """named_md：这一步的 attn_metadata 里多一个 self.layer_name 键、指向另一份元数据（keyvary_check 用：模拟"上一步没有、这一步有"）。"""
        named = {self.layer_name: named_md} if self.layer_name is not None and named_md is not None else {}
        fc = types.SimpleNamespace(attn_metadata={**{n: md for n in self.layer_names}, **named}, capturing=False,
                                   cudagraph_runtime_mode=self.mode, batch_descriptor=self.bd)
        self.api.set_forward_context(fc.attn_metadata, self.cfg, self.mode, self.bd)
        return fc

    def update(self, md, named_md=None):
        """⑤ 按 0.23 model_runner_v1._update_full_graph_params_if_needed 的调用方式：位置参数，num_dcp_pcp_tokens=positions.shape[0]。"""
        fc = self.context(md, named_md)
        self.api.update_full_graph_params(self.api.AscendAttentionBackend, self.stream, fc, self.batch, self.cfg, None, self.batch, None)

    def step(self, i):
        md = self.build(i)
        fc = self.context(md)  # noqa: F841  同一步的 forward_context，重放段与 update 共用
        self.wrapper()  # 重放段：synchronize + replay（非 ENPU 分支先 run_model）
        self.update(md)
        return md


def build_digest(md):
    """③ 的产物里 ⑤ 和算子会用到的字段：列表逐值比，张量比形状 + 取值。"""
    def t(x):
        return None if x is None else ("tensor", tuple(x.shape), x.dtype, x.device, tuple(x.tolist()) if x.numel() <= 64 else None)
    d = {"seq_lens_list": list(md.seq_lens_list or []), "actual_seq_lengths_q": list(md.actual_seq_lengths_q or []),
         "query_start_loc": t(md.query_start_loc), "block_tables": t(md.block_tables), "seq_lens": t(md.seq_lens),
         "attn_mask": None if md.attn_mask is None else ("tensor", tuple(md.attn_mask.shape), md.attn_mask.dtype, md.attn_mask.device),
         "slot_mapping": t(md.slot_mapping), "attn_state": str(md.attn_state), "num_decode_tokens": md.num_decode_tokens,
         "num_prefills": md.num_prefills, "causal": md.causal}
    return hashlib.sha256(json.dumps(d, sort_keys=True, default=str).encode()).hexdigest()[:16]


def normalize_trace(trace):
    """句柄 / 事件 / 图对象的 id 换成首次出现序号；pa_ws 只是 workspace 查询的返回值占位，不进算子轨迹
    （补丁 120 让查询次数 36 → 1，但每次 _npu_paged_attention 收到的 workspace 形状 / 类型 / 设备相同，所以只比算子轨迹）。"""
    ordinals, out = {}, []
    for entry in trace:
        if entry[0] == "pa_ws":
            continue
        row = [entry[0]]
        for part in entry[1:]:
            row.append(ordinals.setdefault(part, len(ordinals)) if isinstance(part, int) else part)
        out.append(tuple(row))
    return out


def trace_digest(trace):
    return hashlib.sha256(repr(normalize_trace(trace)).encode()).hexdigest()[:16]


def run_traced(counts, fn):
    counts.reset()
    counts.trace = []
    fn()
    trace, calls = list(counts.trace), counts.snapshot()
    counts.trace = None
    return trace, calls


def check_equivalence(counts, fx_a, fx_b, op):
    """逐个步输入：③ 的产物摘要 + ⑤ 的跨界轨迹摘要 + 算子计数，A 与 B 必须一致。返回 (通过数, 总数, 记录, 差异说明)。"""
    rows, passed, diffs = [], 0, []
    op_key = "op_fia" if op == "fia" else "op_pa"
    for i in range(TICKS):
        md_a, md_b = fx_a.build(i), fx_b.build(i)
        tr_a, c_a = run_traced(counts, lambda: fx_a.update(md_a))
        tr_b, c_b = run_traced(counts, lambda: fx_b.update(md_b))
        row = {"step": i, "build_a": build_digest(md_a), "build_b": build_digest(md_b),
               "update_a": trace_digest(tr_a), "update_b": trace_digest(tr_b), "trace_len": len(normalize_trace(tr_a)),
               "counts_a": c_a, "counts_b": c_b}
        # 轨迹摘要只含 begin / 算子 / end / record / replay；pa_get_workspace、pin_memory、h2d_copy 这几个计数允许随补丁变化
        other = lambda c: {k: v for k, v in c.items() if k not in PATCH_SENSITIVE and k != op_key}
        ok = row["build_a"] == row["build_b"] and row["update_a"] == row["update_b"] and len(normalize_trace(tr_b)) == row["trace_len"] \
            and c_a.get(op_key) == c_b.get(op_key) == fx_a.layers and other(c_a) == other(c_b)
        if ok:
            passed += 1
        else:
            diffs.append({k: row[k] for k in ("step", "build_a", "build_b", "update_a", "update_b")})
        rows.append(row)
    return passed, len(rows), rows, diffs


# --------------------------------------------------------------------------------------
# 计时
# --------------------------------------------------------------------------------------
def measure(counts, fx, variant, rounds, loops, rng):
    labels = ["build", f"{variant}/update", f"{variant}/step"]
    blocks = {"build": lambda i: fx.build(i % TICKS), f"{variant}/update": lambda i: fx.update(fx.mds[i % TICKS]),
              f"{variant}/step": lambda i: fx.step(i % TICKS)}
    counts.trace = None
    raw = {l: [] for l in labels}
    for fn in blocks.values():
        run_ab.timed(fn, 20)
    for _ in range(rounds):
        order = labels[:]
        rng.shuffle(order)  # 每轮内各块顺序随机
        for label in order:
            gc.collect()
            raw[label].append(run_ab.timed(blocks[label], loops))
    _, calls = run_traced(counts, lambda: fx.step(0))
    return {l: run_ab.summarize(raw[l]) for l in labels}, calls, raw, alloc_per_step(fx, max(loops, 20))


def alloc_per_step(fx, loops):
    """每步的对象分配，两个口径，都只报告、不下结论（给"缓存小、少分配对象的路径更友好"这个论点做旁证）：

    step  = sys.getallocatedblocks() 在一步前后的差值（净增量，步 = ③ build + 重放段 + ⑤ update）。测量期间关掉 gc，免得循环中间的一次回收把差值冲成负数。
           注意这是"净"增量：一步里建了又释放的对象不计；字典 / 列表 / 帧走空闲链表复用时也不计，所以各变体都会接近 0。
    tmp   = 调用算子的那一刻，⑤ 这段代码（attention_v1.py）仍然持有的、由它分配的内存字节数（tracemalloc 快照，每次调用取一次，
           再对一步里的各次调用取中位数）。原版在这一刻还挂着现构造的参数字典和 out 列表，210 / 211 少一些。
    """
    gc.collect()
    enabled = gc.isenabled()
    gc.disable()
    vals = [0] * loops
    try:
        for i in range(min(loops, 8)):  # 先热几步：B 的模板在这一步里建好，之后才是稳态
            fx.step(i % TICKS)
        for i in range(loops):
            b0 = sys.getallocatedblocks()
            fx.step(i % TICKS)
            vals[i] = sys.getallocatedblocks() - b0
    finally:
        if enabled:
            gc.enable()
    q = run_ab.summarize(vals)
    return {"step_median": q["median_us"], "step_min": q["min_us"], "step_max": q["max_us"], "step_loops": loops,
            "tmp_bytes": live_bytes_at_op(fx), "tmp_calls": fx.layers}


def live_bytes_at_op(fx, steps=3):
    """tracemalloc 快照：每次算子调用时，attention_v1.py 里仍活着的分配（字节）。返回一步里各次调用的中位数（再对各步取中位数）；tracemalloc 不可用时 None。"""
    try:
        import tracemalloc
    except ImportError:  # pragma: no cover
        return None
    api = fx.api
    if fx.op == "fia":
        owner, attr = api.torch_npu.npu_fused_infer_attention_score, "out"
    else:
        owner, attr = api.torch_npu, "_npu_paged_attention"
    original = getattr(owner, attr)
    v1 = str(api.v1_path)
    per_call = []

    def probe(*a, **k):
        stat = tracemalloc.take_snapshot().statistics("lineno")
        per_call.append(sum(x.size for x in stat if x.traceback[0].filename == v1))
        return original(*a, **k)

    tracemalloc.start(1)
    try:
        setattr(owner, attr, probe)
        medians = []
        for i in range(steps):
            per_call.clear()
            fx.update(fx.mds[i % TICKS])
            medians.append(statistics.median(per_call) if per_call else 0)
    finally:
        setattr(owner, attr, original)
        tracemalloc.stop()
    return {"median": statistics.median(medians), "min": min(medians), "max": max(medians), "steps": steps}


def fmt_alloc(a):
    """堆块数是整数：恰好是整数就写整数，否则保留一位小数；没有这项（旧 json）写 NA。"""
    if not a or a.get("step_median") is None:
        return "NA"
    m = a["step_median"]
    return str(int(m)) if float(m).is_integer() else f"{m:.1f}"


def fmt_tmp(a):
    return "NA" if not a or not a.get("tmp_bytes") else str(int(a["tmp_bytes"]["median"]))


def check_step(counts, fx):
    """一步的跨界计数：36 次 begin / end / 算子 / record（补丁 120 下 PA 的 workspace 查询按键复用，各层键相同时降为 1 次）。"""
    _, calls = run_traced(counts, lambda: fx.step(0))
    op_key = "op_fia" if fx.op == "fia" else "op_pa"
    # 重放段只在 runtime_mode == FULL 时 synchronize（0.23 ACLGraphWrapper.__call__）；PA 夹具是 FULL_DECODE_ONLY，不同步
    sync = 1 if fx.mode == fx.api.CUDAGraphMode.FULL else 0
    expect = {"update_begin": fx.layers, "update_end": fx.layers, op_key: fx.layers, "event_record": fx.layers, "replay": 1, "stream_sync": sync}
    bad = {k: (calls.get(k, 0), v) for k, v in expect.items() if calls.get(k, 0) != v}
    return calls, bad


def workspace_check(counts, api_a, api_b, odd_layer=None, layers=36):
    """补丁 120（回移 main #15579）的专项核对：A（原样）与 B（打过 120）各跑同一步 ⑤ PA 分支，返回
    (A 的 workspace 查询次数, B 的 workspace 查询次数, 36 次 _npu_paged_attention 的 kwargs 是否逐项相同, 首个不同的层号)。

    odd_layer=(层号, num_heads)：某一层头数不同。#15579 的做法是"每层算一组键，和上一次的键相同就复用，变了才重新查"，
    它只记住上一次的键：特殊层是最后一层时查询 2 次（第 0 层 + 特殊层）；特殊层在中间时查询 3 次（特殊层之后的那层还要再查回来）。
    """
    saved = (api_a.graph._graph_params, api_b.graph._graph_params)
    for api in (api_a, api_b):  # 同一份已加载的源码只能 set_graph_params 一次：临时换上一套新的捕获期参数，核对完换回
        api.graph._graph_params = None
    try:
        fx_a = Fixture(api_a, "pa", 8, layers, 920, odd_layer)
        fx_b = Fixture(api_b, "pa", 8, layers, 920, odd_layer)
        tr_a, c_a = run_traced(counts, lambda: fx_a.update(fx_a.mds[0]))
        tr_b, c_b = run_traced(counts, lambda: fx_b.update(fx_b.mds[0]))
    finally:
        api_a.graph._graph_params, api_b.graph._graph_params = saved

    def op_kwargs(trace):
        return [entry[2] for entry in trace if entry[0] == "op" and entry[1] == "pa"]

    ka, kb = op_kwargs(tr_a), op_kwargs(tr_b)
    first_diff = next((i for i, (x, y) in enumerate(zip(ka, kb)) if x != y), None) if len(ka) == len(kb) else 0
    return c_a.get("pa_get_workspace", 0), c_b.get("pa_get_workspace", 0), first_diff is None and len(ka) == len(kb) == layers, first_diff


# --------------------------------------------------------------------------------------
# 报告
# --------------------------------------------------------------------------------------
def op_kwargs(trace, op="fia"):
    """轨迹里每次算子调用收到的关键字（已压成可比较的记号：张量 = 形状 + dtype + 设备，列表 = 内容，标量原样）。"""
    return [entry[2] for entry in trace if entry[0] == "op" and entry[1] == op]


def plan_check(counts, api_a, api_b, c8=False, layers=36):
    """补丁 210 / 211（⑤ FIA v1 分支的模板缓存）的专项核对：A（原样）与 B（打过 210，或 210 + 211）各跑两步 ⑤ FIA 分支。
    B 的第一步走原路径并记下模板，第二步走快路径。返回 dict：
    op_calls_a / op_calls_b = 两次更新里算子调用数的列表；kwargs_same = 每一步、每次调用的全部关键字与 A 逐项相同；
    lists_follow_step = B 收到的 actual_seq_lengths / actual_seq_lengths_kv / block_table 随步输入变化（没有停在模板里的旧值）；
    crossings36 = 两次更新里 begin / end / record 是否都是 layers 次。
    c8=True：捕获参数带 c8 量化的 antiquant 参数（⑤ 走 input_layout=BNSD + 5 个额外关键字的分支）。"""
    saved = (api_a.graph._graph_params, api_b.graph._graph_params)
    for api in (api_a, api_b):  # 同一份已加载的源码只能 set_graph_params 一次：临时换上一套新的捕获期参数，核对完换回
        api.graph._graph_params = None
    try:
        fx_a, fx_b = Fixture(api_a, "fia", 8, layers, 920, c8=c8), Fixture(api_b, "fia", 8, layers, 920, c8=c8)
        tr_a = [run_traced(counts, lambda fx=fx_a, i=i: fx.update(fx.mds[i])) for i in (0, 1)]
        tr_b = [run_traced(counts, lambda fx=fx_b, i=i: fx.update(fx.mds[i])) for i in (0, 1)]
    finally:
        api_a.graph._graph_params, api_b.graph._graph_params = saved
    ka, kb = ([op_kwargs(t) for t, _ in tr_a], [op_kwargs(t) for t, _ in tr_b])
    ca, cb = ([c for _, c in tr_a], [c for _, c in tr_b])
    varying = ("actual_seq_lengths", "actual_seq_lengths_kv", "block_table")
    def varying_of(kws):
        return [tuple(dict(kw)[k] for k in varying) for kw in kws]
    first_diff = next((i for i, (x, y) in enumerate(zip(ka[1], kb[1])) if x != y), None)
    return {
        "op_calls_a": [len(k) for k in ka], "op_calls_b": [len(k) for k in kb],
        "kwargs_same": ka == kb and all(len(k) == layers for k in ka + kb), "first_diff_layer": first_diff,
        "lists_follow_step": varying_of(kb[1]) != varying_of(kb[0]) and varying_of(kb[1]) == varying_of(ka[1]),
        "crossings36": all(c.get(k) == layers for c in ca + cb for k in ("update_begin", "update_end", "op_fia", "event_record")),
    }


def recapture_check(counts, api_b, same_object=True, keep_workspace=False, layers=36):
    """模拟"重新捕获图"：B 先跑一步（模板已建好），然后把捕获参数换成一套新的（每层 query / output 从 32 头变成 16 头，形状不同），
    再跑一步。返回 (36 次调用的 query 形状都是新的 16 头, 两次的 kwargs 确实不同 = 没有停在旧模板里, 算子调用数)。
    same_object / keep_workspace 见 Fixture.recapture()：三种情形 —— 同一个 GraphParams 对象 + 新 workspace、同一个对象 + 沿用旧 workspace
    （只能靠 param 元组的身份发现）、换成新的 GraphParams 对象。"""
    saved = api_b.graph._graph_params
    api_b.graph._graph_params = None
    try:
        fx_b = Fixture(api_b, "fia", 8, layers, 920)
        tr0, _ = run_traced(counts, lambda: fx_b.update(fx_b.mds[0]))
        fx_b.recapture(fx_b.mds[1], heads=16, same_object=same_object, keep_workspace=keep_workspace)
        tr1, c1 = run_traced(counts, lambda: fx_b.update(fx_b.mds[1]))
    finally:
        api_b.graph._graph_params = saved
    k0, k1 = op_kwargs(tr0), op_kwargs(tr1)
    want = ("tensor", (8, 16 * HEAD), "bfloat16", "npu")
    shapes_new = all(dict(kw)["query"] == want and dict(kw)["out"][1][1] == (8, 16) for kw in k1)
    return shapes_new and len(k1) == layers, k1 != k0, [len(k0), len(k1)]


def keyvary_check(counts, api_a, api_b, layers=36):
    """元数据键每步重新判断的核对：捕获参数带一个层名，第一步的 attn_metadata 里没有这个键（⑤ 退回通用的 key），
    第二步里有了、指向另一份元数据（⑤ 应改用它）。返回 (B 第二步的 36 次调用与 A 逐项相同, B 第二步确实改用了那个键下的元数据, 算子调用数)。
    模板里如果记下第一步的键，第二步就会读错元数据 —— 这一项就是防这个的。"""
    saved = (api_a.graph._graph_params, api_b.graph._graph_params)
    for api in (api_a, api_b):
        api.graph._graph_params = None
    try:
        fx_a = Fixture(api_a, "fia", 8, layers, 920, layer_name="layers.99.self_attn.attn")
        fx_b = Fixture(api_b, "fia", 8, layers, 920, layer_name="layers.99.self_attn.attn")
        tr_b0, _ = run_traced(counts, lambda: fx_b.update(fx_b.mds[0]))
        tr_a, _ = run_traced(counts, lambda: fx_a.update(fx_a.mds[0], fx_a.mds[1]))
        tr_b, _ = run_traced(counts, lambda: fx_b.update(fx_b.mds[0], fx_b.mds[1]))
    finally:
        api_a.graph._graph_params, api_b.graph._graph_params = saved
    ka, kb0, kb = op_kwargs(tr_a), op_kwargs(tr_b0), op_kwargs(tr_b)
    kv = lambda kws: [dict(kw)["actual_seq_lengths_kv"] for kw in kws]  # noqa: E731
    same, calls = ka == kb and len(ka) == len(kb) == layers, [len(ka), len(kb)]
    return same, kv(kb) != kv(kb0) and len(set(map(str, kv(kb)))) == 1, calls


def pct(a, b):
    return round(100.0 * (a - b) / a, 2) if a and b else None


def fixture_section(cpu, placement, op, layers, batch, med, calls, raw, variant, alloc=None):
    """一个夹具的结果段：median_us = {段: 中位数}，stats = {段: summarize()}（同 run_ab.py 的格式）。
    段名带变体标签（A/update），cpus[].label 是放置标签（auto / c0@n0/只绑核），fixtures[].variant 是 A / B / blank。
    alloc_per_step：整步分配的 Python 堆块数（alloc_per_step() 的中位数等），旧 json 没有这一项。"""
    return {"cpu": cpu, "label": placement, "fixtures": [{"op": op, "layers": layers, "batch": batch, "variant": variant,
                                                      "median_us": {k: v["median_us"] for k, v in med.items()}, "stats": med,
                                                      "raw_us": raw, "crossings": calls, "alloc_per_step": alloc}]}


def render_markdown(rep):
    p, fx = rep["params"], rep["cpus"][0]["fixtures"][0]
    v = p["label"]
    m = fx["stats"]
    L = [f"# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— {rep['created']}",
         "",
         f"**变体 {v}**：{p['op'].upper()} / {p['layers']} 层 / {p['batch']} 请求；源码 `{p['source']}`；补丁集合 `{p.get('patch_set') or 'all'}`；rounds={p['rounds']} loops={p['loops']}。"
         + ("（开发模式：Python 3.9，数字不可汇报，只看趋势）" if rep["dev_mode"] else "") + ("（mock=acl-h2d：跨界调用真实发到 ACL 运行时）" if rep["mock"]["mode"] == "acl-h2d" else ""),
         "",
         "| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |", "|---|---:|---:|---:|---:|---|",
         f"| ③ build | {m['build']['median_us']:.1f} | {m['build']['p25_us']:.1f} | {m['build']['p75_us']:.1f} | {m['build']['min_us']:.1f} | AscendAttentionMetadataBuilder.build，每组每步一次 |",
         f"| ⑤ update | {m[f'{v}/update']['median_us']:.1f} | {m[f'{v}/update']['p25_us']:.1f} | {m[f'{v}/update']['p75_us']:.1f} | {m[f'{v}/update']['min_us']:.1f} | update_graph_params：{fx['crossings'].get('update_begin', 0)} 次 begin / end / 算子 / record |",
         f"| 整步 | {m[f'{v}/step']['median_us']:.1f} | {m[f'{v}/step']['p25_us']:.1f} | {m[f'{v}/step']['p75_us']:.1f} | {m[f'{v}/step']['min_us']:.1f} | build + synchronize + replay + update |",
         "",
         f"- 一步的跨界计数：" + "，".join(f"{k} {n}" for k, n in fx["crossings"].items()),
         f"- 仓库版本：{rep.get('repo_release') or '未知'}" + (f"（{rep['repo_version_date']}）" if rep.get("repo_version_date") else "") + "；这份结果由该版的脚本写出",
         f"- 补丁集合 set={rep['vllm_ascend']['overlay'].get('patch_set') or 'all'}：" + ("，".join(f"{x['name']}（{x['status']}）" for x in rep["vllm_ascend"]["overlay"]["patches"]) or "无（原样 / 空集合）"),
         "- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）："
         + (f"{fmt_alloc(fx['alloc_per_step'])}（最小 {fmt_alloc({'step_median': fx['alloc_per_step']['step_min']})}，最大 {fmt_alloc({'step_median': fx['alloc_per_step']['step_max']})}）"
            if fx.get("alloc_per_step") else "NA"),
         "- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）："
         + (f"{fmt_tmp(fx['alloc_per_step'])}" if fx.get("alloc_per_step") else "NA"),
         f"- 等价核对（本进程内 {v} 与自身的 {TICKS} 个步输入）：{rep['correctness']['self_checks']}/{rep['correctness']['self_checks']} 组通过；"
         f"跨变体的核对用 `--compare <A.json> <B.json>`。",
         "- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。",
         "- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。"]
    return "\n".join(L) + "\n"


def write_report(args, api, manifest, overlay, env, fx_sec, checks, backend):
    rep = {
        "schema": "ab023/1",
        "created": datetime.datetime.now().isoformat(timespec="seconds"),
        "dev_mode": src_v023.DEV_PY39,
        # 仓库版本（根目录 VERSION）：这份结果来自哪一版脚本 + 补丁。旧 json 没有这个字段，读它的脚本按"未知"处理
        "repo_release": REPO_RELEASE.get("release"),
        "repo_version_date": REPO_RELEASE.get("date"),
        "repo_version_note": REPO_RELEASE.get("note"),
        "vllm_ascend": {"version": src_v023.VERSION, "source": args.source, "overlay": overlay},
        "source": {"repo": manifest.get("repo"), "ref": manifest.get("ref"), "head_commit": manifest.get("head_commit"),
                   "files": {k: v for k, v in (manifest.get("files") or {}).items() if isinstance(v, str)},
                   "loaded": {"attention_v1": api.v1_path.name and hashlib.sha256(api.v1_path.read_bytes()).hexdigest(),
                              "acl_graph": hashlib.sha256(api.graph_path.read_bytes()).hexdigest()}},
        "env": env,
        "params": {"variant": args.variant, "label": args.label, "source": args.source, "op": args.op, "batch": args.batch, "layers": args.layers,
                                       "rounds": args.rounds, "loops": args.loops, "seed": args.seed, "ticks": TICKS, "patch_set": getattr(args, "patch_set", None) or "all"},
        "correctness": checks,
        "cpus": fx_sec,
        "mock": run_ab.mock_label(backend),
        "scope": ("vllm-ascend 0.23.0、单 rank、FULL 图、decode 步的主机 Python 侧：③ build 与 ⑤ update_graph_params。NPU 调用只计数不耗时；"
                  "torch_npu 内部与设备时间不在测量内。"),
    }
    out = Path(args.output)
    out.mkdir(parents=True, exist_ok=True)
    pset = getattr(args, "patch_set", None) or None
    base = out / (f"ab023_{socket.gethostname().split('.')[0]}_{datetime.datetime.now().strftime('%Y%m%d_%H%M%S')}_{args.label}_{args.op}_b{args.batch}"
                  + (f"_set{pset}" if pset else ""))
    base.with_suffix(".json").write_text(json.dumps(rep, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    md = render_markdown(rep)
    base.with_suffix(".md").write_text(md, encoding="utf-8")
    return base, md


# --------------------------------------------------------------------------------------
# 两份结果对比
# --------------------------------------------------------------------------------------
def _fx_of(rep, op, batch):
    for sec in rep.get("cpus", []):
        f = next((f for f in sec.get("fixtures", []) if f["op"] == op and f["batch"] == batch), None)
        if f:
            return sec, f
    return None, None


def compare(path_a, path_b):
    ra, rb = (json.loads(Path(p).read_text(encoding="utf-8")) for p in (path_a, path_b))
    pa, pb = ra["params"], rb["params"]
    la, lb = pa["label"], pb["label"]
    print(f"A = {path_a}（{la}，{pa['source']}，set={pa.get('patch_set') or 'all'}）\nB = {path_b}（{lb}，{pb['source']}，set={pb.get('patch_set') or 'all'}）")
    ra_rel, rb_rel = ra.get("repo_release"), rb.get("repo_release")
    if ra_rel or rb_rel:  # 旧 json 没有 repo_release：不比
        print(f"仓库版本：A {ra_rel or '未知'}，B {rb_rel or '未知'}" + ("" if ra_rel == rb_rel else "  ← 两份结果不是同一版脚本写出的"))
    eq_checks, total, ok = 0, 0, True
    for op in ("fia", "pa"):
        for batch in (8, 16):
            fa, fb = ra["correctness"]["digests"], rb["correctness"]["digests"]
            da = {d["step"]: d for d in fa if d["op"] == op and d["batch"] == batch}
            db = {d["step"]: d for d in fb if d["op"] == op and d["batch"] == batch}
            for step in sorted(set(da) & set(db)):
                total += 1
                same = da[step]["build"] == db[step]["build"] and da[step]["update"] == db[step]["update"] and da[step]["op_calls"] == db[step]["op_calls"]
                eq_checks += same
                if not same:
                    ok = False
                    print(f"  不一致：{op} b{batch} 步 {step}：build {da[step]['build']}/{db[step]['build']} update {da[step]['update']}/{db[step]['update']}")
    _, fx_a = _fx_of(ra, pa["op"], pa["batch"])
    _, fx_b = _fx_of(rb, pb["op"], pb["batch"])
    same_fx = fx_a and fx_b and pa["op"] == pb["op"] and pa["batch"] == pb["batch"] and pa["layers"] == pb["layers"]
    print(f"等价核对 {eq_checks}/{total} 组通过" + ("" if eq_checks == total and total else "  ← 不通过"))
    if same_fx:
        ma, mb = fx_a["median_us"], fx_b["median_us"]  # {段: 中位数}
        ua, ub = ma[f"{la}/update"], mb[f"{lb}/update"]
        sa, sb = ma[f"{la}/step"], mb[f"{lb}/step"]
        def word(a, b):
            d = pct(a, b)
            return f"{lb} 省 {d:.1f}%" if d is not None and d >= 0 else f"{lb} 多 {-d:.1f}%"
        print(f"{pa['op'].upper()} / {pa['layers']} 层 / {pa['batch']} 请求：⑤ update {la} {ua:.1f} µs → {lb} {ub:.1f} µs（{word(ua, ub)}）；"
              f"整步 {la} {sa:.1f} µs → {lb} {sb:.1f} µs（{word(sa, sb)}）")
        print(f"  一步跨界计数：{la} " + " ".join(f"{k}={v}" for k, v in fx_a["crossings"].items()) + f"；{lb} " + " ".join(f"{k}={v}" for k, v in fx_b["crossings"].items()))
        if fx_a.get("alloc_per_step") and fx_b.get("alloc_per_step"):
            print(f"  每步堆块净增量（中位数；只报告）：{la} {fmt_alloc(fx_a['alloc_per_step'])} → {lb} {fmt_alloc(fx_b['alloc_per_step'])}；"
                  f"调用算子时 ⑤ 持有的字节数：{la} {fmt_tmp(fx_a['alloc_per_step'])} → {lb} {fmt_tmp(fx_b['alloc_per_step'])}")
    else:
        print("两份结果的夹具不同（算子 / 批大小 / 层数），只做等价核对，不比时间。")
        ok = False
    print("对比结论：" + ("通过" if ok else "不通过"))
    return 0 if ok and total else 1


# --------------------------------------------------------------------------------------
# 自检
# --------------------------------------------------------------------------------------
def selftest(args):
    ok = True

    def check(name, cond, detail=""):
        nonlocal ok
        print(f"{'通过' if cond else '不通过'}  {name}" + (f"  ← {str(detail)[:400]}" if not cond and detail else ""))
        ok = ok and bool(cond)

    counts = mock_npu.Counts()
    empty = Path(tempfile.mkdtemp(prefix="ab023_empty_"))
    results = []
    sets = patch_overlay.read_patch_sets(DEFAULT_PATCHES / "sets.txt")
    for op in ("fia", "pa"):
        apis = {}
        for v in ("A", "B", "blank"):
            how, tree, _, overlay = prepare_source(v, "vendored", None, empty if v == "blank" else DEFAULT_PATCHES)
            api = src_v023.load(how, tree, counts)
            apis[v] = (api, overlay)
            fx = Fixture(api, op, 8, 36, 920)
            calls, bad = check_step(counts, fx)
            check(f"[{v}/{op}] 一步：36 × begin / end / 算子 / record，replay 1、synchronize {fx.mode == fx.api.CUDAGraphMode.FULL and 1 or 0}", not bad, bad or calls)
            if v == "B" and op == "pa":
                check("[B/pa] 补丁 120（回移 #15579）：36 层键相同 → workspace 查询 36 → 1", calls.get("pa_get_workspace") == 1, calls)
                # 键判断：某一层 num_heads 与其他层不同时，那一层必须重新查询（不能复用大小不对的 workspace）
                n_a, n_b, same, d = workspace_check(counts, apis["A"][0], api, (35, 16))
                check("[B/pa] 补丁 120 键判断：第 35 层 num_heads=16（其余 32）→ B 查询 2 次（第 0、35 层），A 36 次；36 次算子 kwargs 逐项相同",
                      n_a == 36 and n_b == 2 and same, {"A": n_a, "B": n_b, "kwargs_same": same, "first_diff_layer": d})
                n_a, n_b, same, d = workspace_check(counts, apis["A"][0], api, (5, 16))
                check("[B/pa] 补丁 120 键判断：特殊层在中间（第 5 层）→ B 查询 3 次（第 0、5、6 层：#15579 只记住上一次的键），A 36 次；kwargs 逐项相同",
                      n_a == 36 and n_b == 3 and same, {"A": n_a, "B": n_b, "kwargs_same": same, "first_diff_layer": d})
            if v == "B" and op == "fia":
                check("[B/fia] 补丁 110：③ build 不再 pin_memory / H2D（一步 0 次）", calls.get("pin_memory", 0) == 0 and calls.get("h2d_copy", 0) == 0, calls)
            if v == "A" and op == "fia":
                check("[A/fia] 原版 ③ build 每步 pin_memory 1 次 + H2D 1 次", calls.get("pin_memory") == 1 and calls.get("h2d_copy") == 1, calls)
            apis[v] = (api, fx, overlay)
        for v in ("B", "blank"):
            passed, total, _, diffs = check_equivalence(counts, apis["A"][1], apis[v][1], op)
            check(f"[{v}/{op}] 与 A 等价：③ 产物摘要 + ⑤ 轨迹摘要 + 算子计数，{passed}/{total} 组通过", passed == total, diffs)
        # 计时：2 轮 × 5 步，每个变体 update 时间 > 0
        fx_sec = []
        for v in ("A", "B", "blank"):
            fx = apis[v][1]
            med, calls, raw, alloc = measure(counts, fx, v, 2, 5, random.Random(1))
            check(f"[{v}/{op}] 计时 2 轮 × 5 步：⑤ update > 0（{med[f'{v}/update']['median_us']:.1f} µs）；每步堆块净增量 ≥ 0（中位数 {fmt_alloc(alloc)}），调用算子时 ⑤ 持有的字节数 {fmt_tmp(alloc)}",
                  med[f"{v}/update"]["median_us"] > 0 and alloc["step_median"] >= 0 and alloc["tmp_bytes"]["median"] > 0, alloc)
            fx_sec.append(fixture_section(None, "selftest", op, 36, 8, med, calls, raw, variant=v, alloc=alloc))
        results.append((op, fx_sec, apis))

    # 补丁集合（sets.txt）：每个集合只打自己的补丁；打出来的 B 都要与 A 等价（210 / 211 只改 FIA 分支，PA 只核 base）
    set_apis = {}
    for name in sets:
        ops = ("fia", "pa") if name == "blank" or "210" not in sets[name] and "211" not in sets[name] else ("fia",)
        how, tree, _, overlay = prepare_source("B", "vendored", None, DEFAULT_PATCHES, name)
        api = src_v023.load(how, tree, counts)
        text = api.v1_path.read_text(encoding="utf-8")
        marks = {p.split("-")[0] for p in sets[name]}  # 补丁 110 / 120 / 210 / 211 在源码里各留一个 [AB-xxx] 标记
        check(f"[set {name}] 只打了集合里的补丁：{', '.join(sets[name]) or '（空集合）'}；源码里的标记 {' / '.join(sorted(m for m in marks if 'AB-' + m in text)) or '无'}",
              all(("AB-" + m) in text for m in marks) and ("AB-210" in text) == ("210" in marks) and ("AB-211" in text) == ("211" in marks)
              and [x["name"] for x in overlay["patches"]] == sets[name] and overlay["patch_set"] == name,
              {"marks": marks, "applied": [x["name"] for x in overlay["patches"]]})
        set_apis[name] = api
        for op in ops:
            api.graph._graph_params = None  # 同一份已加载的源码只能 set_graph_params 一次：每个夹具用一套新的捕获期参数
            fx = Fixture(api, op, 8, 36, 920)
            passed, total, _, diffs = check_equivalence(counts, next(f[2]["A"][1] for f in results if f[0] == op), fx, op)
            check(f"[set {name}/{op}] 与 A 等价：③ 产物摘要 + ⑤ 轨迹摘要 + 算子计数，{passed}/{total} 组通过", passed == total, diffs)

    # 补丁 210 / 211 专项：36 次调用、每次调用的 kwargs 逐项与 A 相同、begin / end / record 各 36；c8 分支；重新捕获图后模板重建
    api_a = results[0][2]["A"][0]
    for name in ("210", "211"):
        if name not in set_apis:
            continue
        api_b = set_apis[name]
        r = plan_check(counts, api_a, api_b)
        check(f"[set {name}] 两步 ⑤ FIA：每步 36 次算子调用（B {r['op_calls_b']}），36 × begin / end / record，每次调用的 kwargs（张量形状 / dtype、标量、两个列表的内容）逐项与 A 相同",
              r["kwargs_same"] and r["op_calls_a"] == r["op_calls_b"] == [36, 36] and r["crossings36"], r)
        check(f"[set {name}] 快路径取的是本步的列表和 block_table（第二步的值随步输入变化，且与 A 相同）", r["lists_follow_step"], r)
        r = plan_check(counts, api_a, api_b, c8=True)
        check(f"[set {name}] c8 量化分支（input_layout=BNSD + 5 个 antiquant 关键字）：36 次调用的 kwargs 逐项与 A 相同", r["kwargs_same"] and r["crossings36"], r)
        same, switched, n = keyvary_check(counts, api_a, api_b)
        check(f"[set {name}] 元数据键每步重新判断：层名第一步不在 attn_metadata 里、第二步在 → B 第二步改用那个键下的元数据，36 次调用的 kwargs 与 A 相同（调用数 {n}）",
              same and switched and n == [36, 36], {"kwargs_same": same, "switched": switched, "calls": n})
        for label, kw in (("同一个 GraphParams 对象 + 新 workspace", {}), ("同一个对象 + 沿用旧 workspace（只能靠 param 元组的身份发现）", {"keep_workspace": True}),
                         ("换成新的 GraphParams 对象", {"same_object": False})):
            fresh, changed, n = recapture_check(counts, api_b, **kw)
            check(f"[set {name}] 重新捕获图（{label}）：模板重建，36 次调用用的都是新的 16 头张量，不再是用旧模板", fresh and changed and n == [36, 36], {"fresh": fresh, "changed": changed, "calls": n})

    # A 和 B 各写一份 json，--compare 要能读；report_text.py 要能解析出 r023| 行
    out = Path(tempfile.mkdtemp(prefix="ab023_out_"))
    env = {"hostname": "selftest", "python": sys.version.split()[0]}
    for op, fx_sec, apis in results:
        for sec in fx_sec:
            v = sec["fixtures"][0]["variant"]
            dig = [{"op": op, "batch": 8, "step": i, "build": "x", "update": "y", "op_calls": 36} for i in range(TICKS)]
            base, _ = write_report(types.SimpleNamespace(variant=v, label=v, source="vendored", op=op, batch=8, layers=36, rounds=2, loops=5, seed=920, output=str(out), patch_set=None),
                                   apis[v][0], {"repo": "selftest"}, apis[v][2], env, [sec],
                                   {"digests": dig, "self_checks": TICKS, "self_total": TICKS}, None)
            check(f"[{v}/{op}] 写出 {base.name}.json / .md", base.with_suffix(".json").is_file() and base.with_suffix(".md").is_file())
    js = sorted(out.glob("ab023_*.json"))
    a, b = [next(p for p in js if f"_{v}_{op}_" in p.name) for v, op in (("A", "fia"), ("B", "fia"))]
    r = subprocess.run([sys.executable, __file__, "--compare", str(a), str(b)], capture_output=True, text=True)
    check("--compare A.json B.json：等价核对 4/4 组通过，退出码 0，带「堆块净增量」一行", r.returncode == 0 and "等价核对 4/4 组通过" in r.stdout and "堆块净增量" in r.stdout, r.stdout + r.stderr)
    md = b.with_suffix(".md").read_text(encoding="utf-8")
    check("Markdown 里有补丁集合 set=all 和每步的堆块净增量、调用时持有的字节数几行", "补丁集合 set=all" in md and "堆块净增量" in md and "仍持有的内存字节数" in md, md)
    # 带集合名的结果：文件名带 _set210，json / Markdown 记 set=210
    sec = results[0][1][1]
    base, _ = write_report(types.SimpleNamespace(variant="B", label="B", source="vendored", op="fia", batch=8, layers=36, rounds=2, loops=5, seed=920, output=str(out), patch_set="210"),
                           set_apis.get("210") or results[0][2]["B"][0], {"repo": "selftest"},
                           {"patches": [], "patch_set": "210"}, env, [sec], {"digests": [], "self_checks": 0, "self_total": 0}, None)
    check("带 --patch-set 的结果：文件名以 _B_fia_b8_set210.json 结尾，json params.patch_set=210，Markdown 写 set=210",
          base.name.endswith("_B_fia_b8_set210") and json.loads(base.with_suffix(".json").read_text(encoding="utf-8"))["params"]["patch_set"] == "210"
          and "补丁集合 set=210" in base.with_suffix(".md").read_text(encoding="utf-8"), base.name)
    sys.path.insert(0, str(ROOT / "intranet"))
    import report_text  # noqa: E402
    saved = report_text.RESULTS
    report_text.RESULTS = out
    try:
        lines = report_text.ab023_lines()
    finally:
        report_text.RESULTS = saved
    r023 = [l for l in lines if l.startswith("r023|")]
    def r023_ok(l, pset, alloc):
        """alloc = (allocA, allocB, tmpA, tmpB) 各自应为数字还是 NA（这份 json 里有没有这个变体的结果）。"""
        m = re.search(r"\|layers=36\|set=([^|]+)\|A_update=", l)
        return bool(m and m.group(1) == pset and "|A_update=" in l and "|B_update=" in l
                    and re.search(r"\|allocA=%s\|allocB=%s\|tmpA=%s\|tmpB=%s$" % tuple(r"[\d.]+" if x else "NA" for x in alloc), l))
    by_set = {re.search(r"\|set=([^|]+)\|", l).group(1): l for l in r023}
    check(f"report_text.py 能读 ab023_*.json 并输出 r023| 行（{len(r023)} 行；set= 字段在 layers= 之后，行尾 allocA= / allocB= / tmpA= / tmpB=）",
          len(r023) == 3 and sorted(by_set) == ["210", "all"] and r023_ok(by_set["all"], "all", (True, True, True, True)) and r023_ok(by_set["210"], "210", (False, True, False, True)), "\n".join(r023))
    print("run_023_ab.py 自检：" + ("通过" if ok else "不通过") + ("（开发模式：Python 3.9，数字不可汇报）" if src_v023.DEV_PY39 else ""))
    return 0 if ok else 1


# --------------------------------------------------------------------------------------
def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--variant", choices=VARIANTS, default="A")
    ap.add_argument("--label", default=None, help="结果里的变体标签（默认同 --variant；空白对照用 blank）")
    ap.add_argument("--source", choices=("vendored", "installed", "dir"), default="vendored")
    ap.add_argument("--source-dir", help="--source dir：含 vllm_ascend/ 的那一层目录（测试打过补丁的 B 或覆盖层）")
    ap.add_argument("--op", choices=("fia", "pa"), default="fia")
    ap.add_argument("--batch", type=int, choices=(8, 16), default=8)
    ap.add_argument("--layers", type=int, default=36)
    ap.add_argument("--odd-layer-heads", metavar="层号:头数", default=None,
                    help="让某一层的 num_heads 与其他层不同（例如 35:16），用来验证补丁 120 的键判断；默认各层相同")
    ap.add_argument("--rounds", type=int, default=15)
    ap.add_argument("--loops", type=int, default=200)
    ap.add_argument("--seed", type=int, default=920)
    ap.add_argument("--cpu", type=int, action="append", help="绑定的 CPU 编号，可重复；默认取当前允许集合的最小编号（只绑核）")
    ap.add_argument("--patches-dir", default=str(DEFAULT_PATCHES), help=f"B 用的补丁目录（默认 patches/v0.23.0；空白对照指向空目录）")
    ap.add_argument("--patch-set", default=None, metavar="集合名",
                    help=f"只打 patches/v0.23.0/sets.txt 里这个集合列出的补丁（{' / '.join(patch_overlay.read_patch_sets(DEFAULT_PATCHES / 'sets.txt'))}）；不传 = 目录下全部补丁")
    ap.add_argument("--output", default=str(DEFAULT_OUTPUT))
    ap.add_argument("--dev-py39", action="store_true", help="允许在 Python 3.9 上运行（开发模式，结果不可汇报）")
    ap.add_argument("--selftest", action="store_true")
    ap.add_argument("--compare", nargs=2, metavar=("A.json", "B.json"), help="比较两份结果：等价核对 + 时间对比")
    acl = ap.add_argument_group("acl", "可选的真实 ACL 后端（有卡的鲲鹏 920；默认关闭，NPU 调用只计数）")
    acl.add_argument("--acl-backend", metavar="SPEC", help="'fake'（只验证注入逻辑）或 acl/acl_probe.py 写出的 acl_capabilities.json 路径；不传时看环境变量 AB_ACL_BACKEND")
    acl.add_argument("--acl-map", default=None)
    acl.add_argument("--acl-sync-every", type=int, default=512)
    acl.add_argument("--acl-device", type=int, default=None)
    acl.add_argument("--acl-bytes", type=int, default=None)
    args = ap.parse_args()

    if args.compare:
        return compare(*args.compare)
    if args.selftest:
        return selftest(args)
    if src_v023.DEV_PY39 and not args.dev_py39:
        ap.error("需要 Python >= 3.10（0.23 源码的类体注解在 3.10+ 才能求值）。只是验证脚本请加 --dev-py39。")
    args.label = args.label or args.variant
    if args.source == "dir" and not args.source_dir:
        ap.error("--source dir 需要同时给 --source-dir")
    if hasattr(os, "sched_getaffinity"):
        for c in args.cpu or []:
            if c not in os.sched_getaffinity(0):
                ap.error(f"--cpu {c} 不在当前进程允许的 CPU 集合里。允许的是：{sorted(os.sched_getaffinity(0))}")

    counts = mock_npu.Counts()
    backend = run_ab.make_acl_backend(args, ap)
    if backend is not None:
        mock_npu.install(counts)
        mock_npu.attach(backend)
        atexit.register(run_ab.close_acl_backend, backend)
    print(f"== 载入 {args.variant}（source={args.source}{', dir=' + args.source_dir if args.source_dir else ''}）")
    if args.patch_set and not (Path(args.patches_dir) / "sets.txt").is_file():
        ap.error(f"--patch-set 需要 {args.patches_dir}/sets.txt")
    api, manifest, overlay = load_variant(args.variant, args.source, args.source_dir, Path(args.patches_dir), counts, args.patch_set)
    cpu = min(os.sched_getaffinity(0)) if hasattr(os, "sched_getaffinity") else None
    if args.cpu:
        cpu = args.cpu[0]
    ctx = run_ab.pin(cpu) if cpu is not None else contextlib.nullcontext()
    with ctx:
        odd = None
        if args.odd_layer_heads:
            try:
                i, h = (int(x) for x in args.odd_layer_heads.split(":"))
                odd = (i, h)
                assert 0 <= i < args.layers and h > 0
            except (ValueError, AssertionError):
                ap.error(f"--odd-layer-heads 要写成 层号:头数，层号在 0..{args.layers - 1} 之间（当前 {args.odd_layer_heads!r}）")
        fx = Fixture(api, args.op, args.batch, args.layers, args.seed, odd)
        calls, bad = check_step(counts, fx)
        if bad:
            sys.exit(f"一步的跨界计数和预期不符：{bad}（实际 {calls}）")
        # 本进程内的自核对：同一变体两次跑同一步，轨迹必须相同
        digests, self_ok = [], 0
        for i in range(TICKS):
            md = fx.mds[i]
            t1, c1 = run_traced(counts, lambda: fx.update(md))
            t2, c2 = run_traced(counts, lambda: fx.update(md))
            same = trace_digest(t1) == trace_digest(t2) and c1 == c2
            self_ok += same
            digests.append({"op": args.op, "batch": args.batch, "step": i, "build": build_digest(md), "update": trace_digest(t1),
                            "trace_len": len(normalize_trace(t1)), "op_calls": c1.get("op_fia" if args.op == "fia" else "op_pa", 0),
                            "counts": c1})
        print(f"== 一步：begin/end/算子/record 各 {args.layers} 次；自核对 {self_ok}/{TICKS}")
        med, calls, raw, alloc = measure(counts, fx, args.label, args.rounds, args.loops, random.Random(args.seed))
    env = run_ab.collect_env(cpu)
    placement = run_ab.placement_label(cpu if args.cpu else None, None, "")
    fx_sec = [fixture_section(cpu, placement, args.op, args.layers, args.batch, med, calls, raw, args.label, alloc)]
    base, md = write_report(args, api, manifest, overlay, env, fx_sec, {"digests": digests, "self_checks": self_ok, "self_total": TICKS}, backend)
    print(md)
    print(f"已写出：{base}.json\n已写出：{base}.md")
    return 0 if self_ok == TICKS else 1


if __name__ == "__main__":
    sys.exit(main())
