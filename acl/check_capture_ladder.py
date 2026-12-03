#!/usr/bin/env python3
''''exec python3 "$0" "$@" # '''   # 内网增量说明里写的是 bash acl/check_capture_ladder.py …：这一行让 bash 转交给 python3；对 Python 它只是一个字符串
"""掉图自检：给出现场的启动参数，算出 vllm-ascend **v0.23.0** 会为哪些批大小捕获计算图，哪些实际批大小会掉出计算图。

纯标准库、不碰卡、不 import torch / vllm / vllm_ascend。

    python3 acl/check_capture_ladder.py --max-num-seqs 32                       # 现场启动命令里有 --max-num-batched-tokens / --cudagraph-mode 也一并给出
    python3 acl/check_capture_ladder.py --max-num-seqs 32 --max-num-batched-tokens 8192 --cudagraph-mode FULL_DECODE_ONLY
    python3 acl/check_capture_ladder.py --selftest

依据（tag v0.23.0 的源码，原样执行，不靠记忆里的公式）：
  1. vllm-ascend  vllm_ascend/platform.py   NPUPlatform._get_default_max_cudagraph_capture_size
     Ascend 把默认的捕获上限定为  min(max_num_seqs × decode_query_len, 512) —— 和 vLLM 默认值相比去掉了末尾的 × 2。
  2. vLLM v0.23.0  vllm/config/vllm.py        VllmConfig._set_cudagraph_sizes
     阶梯在这里生成：[1, 2, 4]（≤ 上限）+ 8 的倍数（< 256）+ 16 的倍数（≥ 256）；max_num_batched_tokens 不超过上限时补进列表。
  两份源码按字节放在 dispatch_ab_mock/source_v0.23.0/（SOURCES.json 登记 sha256），本脚本用 AST 取出这两个函数、在假的配置对象上执行。
  找不到那两份源码时（比如本脚本被单独拷走）退回内置的同一条公式，并在输出里注明。

运行时规则（vLLM 的 _set_cudagraph_sizes 注释原文）：批大小 ≤ 某个捕获大小时补齐到最近的那个图重放；批大小 > 最大的捕获大小时不用计算图。
"批大小"按 token 数算；decode 步每个请求 decode_query_len 个 token（1 + 投机解码的 num_speculative_tokens）。

和 issue #16049 的关系：issue 描述的现象（max_num_seqs 不是 1 / 2 / 4、也不是 8 的倍数时，最大的那几个批次没有图）与源码一致；
本脚本以源码为准，selftest 里对 issue 表格的每一行都核对了一遍。

退出码：0 全部批大小都有图；1 有批大小会掉出计算图（结果照常打印）；2 用法错误。
"""
import argparse
import ast
import enum
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
SOURCE = ROOT / "dispatch_ab_mock" / "source_v0.23.0"
PLATFORM_PY = SOURCE / "vllm_ascend" / "platform.py"
VLLM_CONFIG_PY = SOURCE / "vllm" / "config" / "vllm.py"
sys.path.insert(0, str(ROOT / "tools"))  # 仓库版本号（VERSION）

MODES = ("NONE", "PIECEWISE", "FULL", "FULL_DECODE_ONLY", "FULL_AND_PIECEWISE")
DEFAULT_MAX_NUM_BATCHED_TOKENS = 2048  # vLLM v0.23.0 SchedulerConfig.DEFAULT_MAX_NUM_BATCHED_TOKENS（现场没给时按它算；vLLM 自己还可能按场景调大，见文末说明）


class CUDAGraphMode(enum.Enum):
    """vllm.config.CUDAGraphMode 的替身：_set_cudagraph_sizes 只用到 NONE 和它自身的取值。"""

    NONE = 0
    PIECEWISE = 1
    FULL = 2
    FULL_DECODE_ONLY = 3
    FULL_AND_PIECEWISE = 4


class _Logger:
    def warning(self, *a, **k):
        pass

    info = debug = warning_once = info_once = warning


class _NS:
    """假的 vllm_config：只带 _set_cudagraph_sizes / _get_default_max_cudagraph_capture_size 会读到的字段。"""

    def __init__(self, max_num_seqs, max_num_batched_tokens, mode, max_capture=None, capture_sizes=None, spec_tokens=0,
                 enforce_eager=False, tp=1, enable_sp=False, performance_mode="balanced"):
        self.model_config = _NS2(enforce_eager=enforce_eager)
        self.compilation_config = _NS2(cudagraph_mode=mode, max_cudagraph_capture_size=max_capture, cudagraph_capture_sizes=capture_sizes,
                                      pass_config=_NS2(enable_sp=enable_sp))
        self.scheduler_config = _NS2(max_num_seqs=max_num_seqs, max_num_batched_tokens=max_num_batched_tokens)
        self.speculative_config = _NS2(num_speculative_tokens=spec_tokens) if spec_tokens else None
        self.parallel_config = _NS2(tensor_parallel_size=tp)
        self.performance_mode = performance_mode

    def update_sizes_for_sequence_parallelism(self, possible_sizes):
        # vLLM v0.23.0 VllmConfig.update_sizes_for_sequence_parallelism：去掉不是 tp_size 倍数的那些
        return [s for s in possible_sizes if s % self.parallel_config.tensor_parallel_size == 0]


class _NS2:
    def __init__(self, **kw):
        self.__dict__.update(kw)

    def post_init_cudagraph_sizes(self):
        # vLLM v0.23.0 CompilationConfig.post_init_cudagraph_sizes：只整理 compile_sizes 并排序，不再过滤捕获大小
        self.cudagraph_capture_sizes.sort()
        assert not self.cudagraph_capture_sizes or self.cudagraph_capture_sizes[-1] == self.max_cudagraph_capture_size


# --------------------------------------------------------------------------------------
# 从 vendored 的上游源码里取出函数（AST），原样执行
# --------------------------------------------------------------------------------------
def _extract(path, class_name, func_name):
    """返回 (函数源码文本, 去掉装饰器的 FunctionDef)。找不到时返回 (None, None)。"""
    try:
        tree = ast.parse(Path(path).read_bytes())
    except (OSError, SyntaxError):
        return None, None
    for node in ast.walk(tree):
        if isinstance(node, ast.ClassDef) and node.name == class_name:
            for sub in node.body:
                if isinstance(sub, ast.FunctionDef) and sub.name == func_name:
                    return ast.get_source_segment(Path(path).read_text(encoding="utf-8"), sub), sub
    return None, None


def load_upstream():
    """取出两个上游函数，编译成可直接调用的普通函数（第一个参数是 cls / self）。返回 (平台默认上限函数, 阶梯函数, 来源说明)。"""
    src_a, fn_a = _extract(PLATFORM_PY, "NPUPlatform", "_get_default_max_cudagraph_capture_size")
    src_b, fn_b = _extract(VLLM_CONFIG_PY, "VllmConfig", "_set_cudagraph_sizes")
    if fn_a is None or fn_b is None:
        return None, None, None
    ns = {"CUDAGraphMode": CUDAGraphMode, "logger": _Logger()}
    out = []
    for fn in (fn_a, fn_b):
        fn.decorator_list = []
        # 去掉签名上的类型标注（`vllm_config: VllmConfig`、`-> int | None`）：它们在 def 时求值，需要 VllmConfig 和 Python 3.10+；函数体不依赖它们
        fn.returns = None
        for a in list(fn.args.args) + list(fn.args.kwonlyargs):
            a.annotation = None
        mod = ast.Module(body=[fn], type_ignores=[])
        ast.fix_missing_locations(mod)
        exec(compile(mod, "<vendored v0.23.0>", "exec"), ns)
        out.append(ns[fn.name])
    return out[0], out[1], (f"{PLATFORM_PY.relative_to(ROOT)}::NPUPlatform._get_default_max_cudagraph_capture_size（{len(src_a.splitlines())} 行）、"
                            f"{VLLM_CONFIG_PY.relative_to(ROOT)}::VllmConfig._set_cudagraph_sizes（{len(src_b.splitlines())} 行）")


# --------------------------------------------------------------------------------------
# 内置的同一条公式：源码不在时兜底；源码在时用它交叉核对
# --------------------------------------------------------------------------------------
def builtin_default_max(cfg):
    """vllm-ascend v0.23.0 platform.py：min(max_num_seqs × decode_query_len, 512)；用户给了上限或捕获大小时不注入（None）。"""
    cc = cfg.compilation_config
    if cc.max_cudagraph_capture_size is not None or cc.cudagraph_capture_sizes is not None:
        return None
    dql = 1 + (cfg.speculative_config.num_speculative_tokens if cfg.speculative_config else 0)
    return min(cfg.scheduler_config.max_num_seqs * dql, 512)


def builtin_sizes(cfg):
    """vLLM v0.23.0 VllmConfig._set_cudagraph_sizes 的默认分支（不含 performance_mode=interactivity 和 SP 过滤）。返回 (捕获大小列表, 最终上限)。"""
    cc = cfg.compilation_config
    if cfg.model_config.enforce_eager or cc.cudagraph_mode == CUDAGraphMode.NONE:
        return [], 0
    mx = cc.max_cudagraph_capture_size
    if mx is None:
        dql = 1 + (cfg.speculative_config.num_speculative_tokens if cfg.speculative_config else 0)
        mx = min(cfg.scheduler_config.max_num_seqs * dql * 2, 512)
    mnt = cfg.scheduler_config.max_num_batched_tokens
    mx = min(mnt, mx)
    if cc.cudagraph_capture_sizes is not None:
        sizes = sorted(set(s for s in cc.cudagraph_capture_sizes if s <= mnt))
    elif cfg.performance_mode == "interactivity":
        sizes = list(range(1, min(mx, 32) + 1))
        if mx > 32:
            sizes += list(range(40, mx + 1, 8)) + list(range(256, mx + 1, 16))
    else:
        sizes = [i for i in (1, 2, 4) if i <= mx]
        if mx >= 8:
            sizes += list(range(8, min(mx + 1, 256), 8))
        if mx >= 256:
            sizes += list(range(256, mx + 1, 16))
    if mnt <= mx and mnt not in sizes:
        sizes.append(mnt)
    return sorted(set(sizes)), (sorted(set(sizes))[-1] if sizes else 0)


# --------------------------------------------------------------------------------------
# 计算
# --------------------------------------------------------------------------------------
def compute(max_num_seqs, max_num_batched_tokens=DEFAULT_MAX_NUM_BATCHED_TOKENS, cudagraph_mode="FULL_DECODE_ONLY", max_capture=None,
            capture_sizes=None, spec_tokens=0, enforce_eager=False, tp=1, enable_sp=False, performance_mode="balanced"):
    """按 0.23.0 的真实顺序：VllmConfig.__post_init__ 里先 apply_config_platform_defaults（Ascend 注入上限）再 _set_cudagraph_sizes；
    之后 vllm-ascend 的 check_and_update_config 再调一次 _set_cudagraph_sizes（结果相同）。返回 dict。"""
    mode = CUDAGraphMode[cudagraph_mode]
    cfg = _NS(max_num_seqs, max_num_batched_tokens, mode, max_capture, list(capture_sizes) if capture_sizes else None, spec_tokens, enforce_eager,
              tp, enable_sp, performance_mode)
    fn_default, fn_sizes, source = load_upstream()
    if fn_sizes is None:
        source = "内置公式（没有找到 dispatch_ab_mock/source_v0.23.0/ 的上游源码）"
        injected = builtin_default_max(cfg)
        if injected is not None:
            cfg.compilation_config.max_cudagraph_capture_size = injected
        sizes, final_max = builtin_sizes(cfg)
        cc = cfg.compilation_config
        if enable_sp and tp > 1 and sizes:
            # SP 过滤只在 tp > 1 且 enable_sp 时发生；vllm-ascend 事后把上限改成过滤后的最大值
            sp = cfg.update_sizes_for_sequence_parallelism(sizes)
            if len(sp) != len(sizes):
                final_max = sp[-1] if sp else 0
            sizes = sp
        cc.cudagraph_capture_sizes, cc.max_cudagraph_capture_size = sizes, final_max
        default_max = injected
    else:
        default_max = fn_default(NPUPlatformStub, cfg)
        if default_max is not None:
            cfg.compilation_config.max_cudagraph_capture_size = default_max
        fn_sizes(cfg)   # VllmConfig.__post_init__ 里的那一次（SP 过滤、上限截断都在这个函数里）
        fn_sizes(cfg)   # vllm-ascend check_and_update_config 里的那一次（幂等；这里验的就是它不改结果）
        cc = cfg.compilation_config
        sizes, final_max = list(cc.cudagraph_capture_sizes), cc.max_cudagraph_capture_size
        # 交叉核对：内置公式和上游函数必须给出同一个列表（不含 SP / interactivity 这两个内置公式也照搬了的分支）
        b_sizes, b_max = builtin_sizes(_NS(max_num_seqs, max_num_batched_tokens, mode, default_max if default_max is not None else max_capture,
                                           list(capture_sizes) if capture_sizes else None, spec_tokens, enforce_eager, 1, False, performance_mode))
        if enable_sp and tp > 1 and b_sizes:
            sp = [s for s in b_sizes if s % tp == 0]
            b_sizes, b_max = sp, (sp[-1] if sp else 0)
        if (b_sizes, b_max) != (list(sizes or []), final_max):
            raise AssertionError(f"内置公式和上游源码的结果不同：内置 {b_sizes} / {b_max}，上游 {sizes} / {final_max}")
    dql = 1 + spec_tokens
    return {"max_num_seqs": max_num_seqs, "max_num_batched_tokens": max_num_batched_tokens, "cudagraph_mode": cudagraph_mode,
            "decode_query_len": dql, "default_max": default_max, "max_cudagraph_capture_size": final_max, "capture_sizes": list(sizes or []),
            "enforce_eager": enforce_eager, "tensor_parallel_size": tp, "enable_sp": enable_sp, "performance_mode": performance_mode,
            "user_sizes": bool(capture_sizes), "source": source}


class NPUPlatformStub:
    """取出的类方法以 cls 为第一个参数，给它一个占位。"""

    @staticmethod
    def get_compile_backend():
        return ""


def ladder_for(sizes, num_reqs, dql):
    """每个实际请求数对应的 (token 数, 补齐到的捕获大小 or None)。"""
    out = {}
    for r in range(1, num_reqs + 1):
        t = r * dql
        out[r] = (t, next((s for s in sizes if s >= t), None))
    return out


def ranges(ns):
    """把递增整数列表压成 'a–b' 段。"""
    out, i = [], 0
    ns = sorted(ns)
    while i < len(ns):
        j = i
        while j + 1 < len(ns) and ns[j + 1] == ns[j] + 1:
            j += 1
        out.append(f"{ns[i]}–{ns[j]}" if j > i else str(ns[i]))
        i = j + 1
    return "、".join(out) or "无"


def describe(res):
    dql = res["decode_query_len"]
    sizes = res["capture_sizes"]
    L = []
    if res["enforce_eager"] or res["cudagraph_mode"] == "NONE":
        L.append(f"  结论：enforce_eager={res['enforce_eager']}、cudagraph_mode={res['cudagraph_mode']} → 不捕获任何计算图，每一步都不用图")
        return L, 0, res["max_num_seqs"]
    if not sizes:
        L.append("  结论：捕获列表为空 → 没有任何批大小能用图")
        return L, 0, res["max_num_seqs"]
    lad = ladder_for(sizes, res["max_num_seqs"], dql)
    hit = [r for r, (t, s) in lad.items() if s is not None]
    drop = [r for r, (t, s) in lad.items() if s is None]
    L.append(f"  捕获的批大小（token 数）：{', '.join(str(s) for s in sizes)}　共 {len(sizes)} 个，最大 {max(sizes)}")
    if res["user_sizes"]:
        rule = "用户指定的 cudagraph_capture_sizes（按 max_num_batched_tokens 过滤、去重排序）"
    elif res["performance_mode"] == "interactivity":
        rule = "performance_mode=interactivity：1 到 32 每个大小都捕获，之后 8 的倍数（到 256 之前）+ 16 的倍数（256 起）"
    else:
        rule = "1, 2, 4 + 8 的倍数（到 256 之前）+ 16 的倍数（256 起）"
    L.append(f"  规则：{rule}，都不超过上限 {res['max_cudagraph_capture_size']}" + (f"；max_num_batched_tokens={res['max_num_batched_tokens']} 不超过上限，已补进列表" if res["max_num_batched_tokens"] in sizes and res["max_num_batched_tokens"] not in sizes[:-1] else ""))
    L.append(f"  命中的批大小（请求数）：{ranges(hit)}" + (f"（补齐到最近的捕获大小，每个请求 {dql} 个 token）" if dql > 1 else "（补齐到最近的捕获大小）"))
    if drop:
        L.append(f"  结论：实际批大小 {ranges(drop)}（{len(drop)} 个）会掉出计算图：这些 decode 步找不到可重放的图，走不用图的那条路（eager）。")
        L.append(f"         最大的捕获大小 {max(sizes)} < max_num_seqs × {dql} = {res['max_num_seqs'] * dql}。"
                 + ("max_num_seqs 不是 1 / 2 / 4、也不是 8 的倍数：阶梯到不了它，见 vllm-ascend issue #16049。" if sizes[-1] < res["max_num_seqs"] * dql and res["max_num_seqs"] * dql <= 512 and res["max_num_batched_tokens"] >= res["max_num_seqs"] * dql else ""))
    else:
        L.append(f"  结论：批大小 1–{res['max_num_seqs']} 全部命中，没有掉图的批次。")
    return L, len(drop), len(drop) + len(hit)


def run(args):
    mnbt = args.max_num_batched_tokens_given or DEFAULT_MAX_NUM_BATCHED_TOKENS
    res = compute(args.max_num_seqs, mnbt, args.cudagraph_mode, args.max_cudagraph_capture_size, args.cudagraph_capture_sizes,
                  args.num_speculative_tokens, args.enforce_eager, args.tensor_parallel_size, args.enable_sp, args.performance_mode)
    body, drop_n, total = describe(res)
    L = []
    try:
        import repo_version
        L.append(repo_version.line())
    except Exception:  # noqa: BLE001
        L.append("仓库版本：未知")
    L.append("== 掉图自检：vllm-ascend 0.23.0 的计算图捕获规格（只按源码算配置，不碰卡）")
    L.append("依据：" + res["source"])
    mnbt_note = "（vLLM v0.23.0 的默认值，启动命令没给）" if args.max_num_batched_tokens_given is None else ""
    L.append(f"输入：max_num_seqs={args.max_num_seqs}  max_num_batched_tokens={mnbt}{mnbt_note}  cudagraph_mode={args.cudagraph_mode}"
             + (f"  num_speculative_tokens={args.num_speculative_tokens}" if args.num_speculative_tokens else "")
             + (f"  enforce_eager={args.enforce_eager}" if args.enforce_eager else "")
             + (f"  tensor_parallel_size={args.tensor_parallel_size} enable_sp={args.enable_sp}" if args.tensor_parallel_size > 1 or args.enable_sp else "")
             + (f"  performance_mode={args.performance_mode}" if args.performance_mode != "balanced" else "")
             + (f"  cudagraph_capture_sizes={args.cudagraph_capture_sizes}" if args.cudagraph_capture_sizes else "")
             + (f"  max_cudagraph_capture_size={args.max_cudagraph_capture_size}" if args.max_cudagraph_capture_size is not None else ""))
    if res["default_max"] is not None:
        L.append(f"  Ascend 默认上限 max_cudagraph_capture_size = min(max_num_seqs × decode_query_len, 512) = {res['default_max']}"
                 f"，再和 max_num_batched_tokens 取小 = {min(res['default_max'], mnbt)}")
    L += body
    if res["cudagraph_mode"] not in ("NONE",) and not args.enforce_eager:
        L.append(f"cap|sizes={','.join(str(s) for s in res['capture_sizes'])}|max={max(res['capture_sizes']) if res['capture_sizes'] else 0}"
                 f"|drop={ranges([r for r, (t, s) in ladder_for(res['capture_sizes'], args.max_num_seqs, res['decode_query_len']).items() if s is None])}"
                 f"|drop_n={drop_n}|reqs={args.max_num_seqs}|mode={args.cudagraph_mode}|mnbt={mnbt}")
    L += notes(res)
    print("\n".join(L))
    if args.json:
        Path(args.json).write_text(json.dumps({**res, "drop_n": drop_n}, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    return 1 if drop_n else 0


def notes(res):
    """几条读数注意，放在输出末尾。"""
    return [
        "说明：",
        "  - 这里的\"批大小\"是 token 数。decode 步每个请求 1 个 token（投机解码时 1 + num_speculative_tokens 个），所以请求数 = token 数 ÷ decode_query_len。",
        "  - FULL_DECODE_ONLY / FULL_AND_PIECEWISE 下，只有整步都是 decode 的批次才会用整图；混有 prefill 的那一步本来就不走整图，不在\"掉图\"之列。",
        "  - 启动命令显式给了 --compilation-config '{\"cudagraph_capture_sizes\": [...]}' 或 max_cudagraph_capture_size 时，以给出的为准（本脚本 --cudagraph-capture-sizes / --max-cudagraph-capture-size）。",
        "  - max_num_batched_tokens 没给时按 2048 算；vLLM 会按场景把它调大（它只在小于 max_num_seqs × decode_query_len 时才有影响）。",
        "  - 没有建模的两处（都只在特定硬件 / 模式下发生）：鲲鹏 950（A5）上 PIECEWISE 模式把捕获大小裁到 4 个；tensor_parallel_size > 1 且 enable_sp 时只保留 tp_size 的倍数（给了 --tensor-parallel-size --enable-sp 会算）。",
        "  - 以上是按 tag v0.23.0 的源码算的。镜像若是 tag 之后的提交（例如 0.23.0-16），以容器里实际为准：python3 -c \"import vllm; ...\" 读 vllm_config.compilation_config.cudagraph_capture_sizes。",
    ]


# --------------------------------------------------------------------------------------
# 自检
# --------------------------------------------------------------------------------------
def _selftest():
    ok = True

    def check(name, cond, detail=""):
        nonlocal ok
        print(f"{'通过' if cond else '不通过'}  {name}" + (f"  ← {str(detail)[:400]}" if not cond and detail else ""))
        ok = ok and bool(cond)

    fn_default, fn_sizes, source = load_upstream()
    check("从 source_v0.23.0/ 取出上游函数：NPUPlatform._get_default_max_cudagraph_capture_size、VllmConfig._set_cudagraph_sizes", fn_sizes is not None, source)
    # 任务书要求的三个：16、8 应全部命中；一个不在捕获列表上的值要指出掉图的批大小
    r = compute(16)
    check("max_num_seqs=16：捕获 1, 2, 4, 8, 16，批大小 1–16 全部命中", r["capture_sizes"] == [1, 2, 4, 8, 16] and describe(r)[1] == 0, r)
    r = compute(8)
    check("max_num_seqs=8：捕获 1, 2, 4, 8，批大小 1–8 全部命中", r["capture_sizes"] == [1, 2, 4, 8] and describe(r)[1] == 0, r)
    r = compute(12)
    _, drop_n, _ = describe(r)
    check("max_num_seqs=12：捕获 1, 2, 4, 8；批大小 9–12 掉图（4 个）", r["capture_sizes"] == [1, 2, 4, 8] and drop_n == 4 and "9–12" in "\n".join(describe(r)[0]), r)
    # issue #16049 表格逐行核对：8 / 12 / 16 / 20 / 24 / 32
    table = {8: ([1, 2, 4, 8], None), 12: ([1, 2, 4, 8], "9–12"), 16: ([1, 2, 4, 8, 16], None), 20: ([1, 2, 4, 8, 16], "17–20"),
             24: ([1, 2, 4, 8, 16, 24], None), 32: ([1, 2, 4, 8, 16, 24, 32], None)}
    good = True
    for n, (sizes, drop) in table.items():
        r = compute(n)
        text = "\n".join(describe(r)[0])
        good = good and r["capture_sizes"] == sizes and ((f"{drop}（" in text) if drop else ("全部命中" in text))
    check("issue #16049 的表格：8 / 12 / 16 / 20 / 24 / 32 六行的捕获列表和掉图范围都和源码算出的一致", good)
    # 其余分支
    r = compute(16, max_num_batched_tokens=12)
    check("max_num_seqs=16、max_num_batched_tokens=12：上限被压到 12 并补进列表 → 1, 2, 4, 8, 12；13–16 掉图", r["capture_sizes"] == [1, 2, 4, 8, 12] and describe(r)[1] == 4, r)
    r = compute(16, enforce_eager=True)
    check("enforce_eager：不捕获任何图，说明里写明每一步都不用图；这是用户自己的选择，不算掉图（退出码 0）",
          r["capture_sizes"] == [] and "不捕获任何计算图" in "\n".join(describe(r)[0]) and describe(r)[1] == 0, r)
    r = compute(16, cudagraph_mode="NONE")
    check("cudagraph_mode=NONE：不捕获任何图（同上，不算掉图）", r["capture_sizes"] == [] and describe(r)[1] == 0, r)
    r = compute(16, capture_sizes=[1, 3, 7, 3, 40])
    check("显式 cudagraph_capture_sizes=[1, 3, 7, 3, 40]（有重复）：去重排序 → 1, 3, 7, 40（只按 max_num_batched_tokens 过滤，不按上限）；上限改为 40",
          r["capture_sizes"] == [1, 3, 7, 40] and r["max_cudagraph_capture_size"] == 40, r)
    r = compute(16, capture_sizes=[1, 3, 3000])
    check("显式 cudagraph_capture_sizes 里有超过 max_num_batched_tokens=2048 的 3000：被去掉 → 1, 3", r["capture_sizes"] == [1, 3], r)
    r = compute(8, spec_tokens=1)
    check("投机解码 num_speculative_tokens=1、max_num_seqs=8：decode_query_len=2，上限 16 → 1, 2, 4, 8, 16；8 个请求 = 16 token 仍命中", r["capture_sizes"] == [1, 2, 4, 8, 16] and describe(r)[1] == 0, r)
    r = compute(300)
    check("max_num_seqs=300：阶梯 1, 2, 4, 8…248, 256, 272, 288；批大小 289–300 掉图", r["capture_sizes"][-3:] == [256, 272, 288] and describe(r)[1] == 12, r["capture_sizes"][-3:])
    r = compute(1000, max_num_batched_tokens=8192)
    check("max_num_seqs=1000：上限被 512 封顶 → 最大捕获 512；513–1000 掉图", r["capture_sizes"][-1] == 512 and describe(r)[1] == 488, r["capture_sizes"][-1:])
    r = compute(20, tp=2, enable_sp=True)
    check("tensor_parallel_size=2 + enable_sp、max_num_seqs=20：只保留 2 的倍数 → 2, 4, 8, 16；上限改为 16", r["capture_sizes"] == [2, 4, 8, 16] and r["max_cudagraph_capture_size"] == 16, r)
    r = compute(16, performance_mode="interactivity")
    check("performance_mode=interactivity、max_num_seqs=16：1–16 每个大小都捕获", r["capture_sizes"] == list(range(1, 17)), r["capture_sizes"])
    # 内置公式 vs 上游函数：compute() 内部已经逐个断言两者相同；这里再对一大段 max_num_seqs 连续核对一遍
    bad = []
    for n in list(range(1, 600)) + [1024, 2048]:
        try:
            compute(n, max_num_batched_tokens=8192)
        except AssertionError as e:
            bad.append((n, str(e)))
    check(f"内置公式和上游源码在 max_num_seqs=1..599、1024、2048 上结果一致（不一致 {len(bad)} 个）", not bad, bad[:3])
    # 兜底：源码不在时用内置公式，结果相同
    global PLATFORM_PY, VLLM_CONFIG_PY  # noqa: PLW0603  自检里临时指向不存在的路径，试完恢复
    saved = (PLATFORM_PY, VLLM_CONFIG_PY)
    PLATFORM_PY = VLLM_CONFIG_PY = Path("/nonexistent/upstream.py")
    try:
        r2 = compute(12)
    finally:
        PLATFORM_PY, VLLM_CONFIG_PY = saved
    check("找不到上游源码时退回内置公式：max_num_seqs=12 同样得到 1, 2, 4, 8、9–12 掉图，并注明来源", r2["capture_sizes"] == [1, 2, 4, 8] and describe(r2)[1] == 4 and "内置公式" in r2["source"], r2)
    print("check_capture_ladder.py 自检：" + ("通过" if ok else "不通过"))
    return 0 if ok else 1


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--max-num-seqs", type=int, required=False, help="启动命令里的 --max-num-seqs")
    ap.add_argument("--max-num-batched-tokens", type=int, default=None, help="启动命令里的 --max-num-batched-tokens（没给按 2048）")
    ap.add_argument("--cudagraph-mode", choices=MODES, default="FULL_DECODE_ONLY", help="启动命令里的 --cudagraph-mode（没给时 Ascend 上默认 FULL_DECODE_ONLY）")
    ap.add_argument("--max-cudagraph-capture-size", type=int, help="显式给的 max_cudagraph_capture_size")
    ap.add_argument("--cudagraph-capture-sizes", help="显式给的 cudagraph_capture_sizes，逗号分隔，例如 1,2,4,8,12")
    ap.add_argument("--num-speculative-tokens", type=int, default=0, help="投机解码的 num_speculative_tokens（没有就不管）")
    ap.add_argument("--enforce-eager", action="store_true", help="启动命令里有 --enforce-eager")
    ap.add_argument("--tensor-parallel-size", type=int, default=1)
    ap.add_argument("--enable-sp", action="store_true", help="启用了 sequence parallelism")
    ap.add_argument("--performance-mode", choices=("balanced", "interactivity"), default="balanced")
    ap.add_argument("--json", help="结果另存为 json")
    ap.add_argument("--selftest", action="store_true")
    args = ap.parse_args()
    if args.selftest:
        return _selftest()
    if not args.max_num_seqs or args.max_num_seqs < 1:
        ap.error("要给 --max-num-seqs（现场启动命令里的值）；只验证脚本请用 --selftest")
    args.max_num_batched_tokens_given = args.max_num_batched_tokens
    if args.max_num_batched_tokens is not None and args.max_num_batched_tokens < 1:
        ap.error("--max-num-batched-tokens 要 ≥ 1")
    if args.cudagraph_capture_sizes:
        try:
            args.cudagraph_capture_sizes = [int(x) for x in args.cudagraph_capture_sizes.split(",") if x.strip()]
            assert args.cudagraph_capture_sizes and all(s >= 1 for s in args.cudagraph_capture_sizes)
        except (ValueError, AssertionError):
            ap.error("--cudagraph-capture-sizes 要写成逗号分隔的正整数，例如 1,2,4,8,12")
    return run(args)


if __name__ == "__main__":
    sys.exit(main())
