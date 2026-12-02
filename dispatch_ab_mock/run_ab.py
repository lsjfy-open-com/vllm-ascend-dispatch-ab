#!/usr/bin/env python3
"""图下发主机侧 A/B 对比测试（NPU 调用全部 mock）。只依赖标准库，不需要 torch / CANN / NPU。

A   = main 原版：vendored 的 vllm-ascend main 源码原样导入 + NPU 调用 mock
B   = 优化版：捕获期计划 + 共享解析 + 受限字段绑定 + 内联更新循环 + 同一套 mock
B+  = 优化版进阶：任务间共享 kwargs、不逐步构造任务对象 + 同一套 mock

每个 decode 步在主机侧测四段：
  build    ③ AscendAttentionMetadataBuilder.build()（每个 KV 缓存组每步一次）+ 按层名字典
  resolve  ④ UpdatableGraph.resolve_tasks()：每层 provider 解析一次 + 每层 bind()
  update   ⑤ UpdatableGraph.update()：每层 begin / 算子 / end / record 四次跨界的 Python 侧
  step     整步：build + synchronize + resolve + replay + update

跨界调用本身不消耗时间，只计数。设备侧单价用 --op-costs / --driver-cost-us 折算，见灵敏度表。

用法：
  python3 run_ab.py                         # 默认矩阵，绑到当前允许的最低编号 CPU
  python3 run_ab.py --cpu 0 --cpu 64        # 依次绑到两个核（只绑核，内存不控）
  python3 run_ab.py --cpu 0 --membind 3     # 核在节点 0、内存绑到节点 3（NUMA 放置方案；每个方案单独起一个进程）
  python3 run_ab.py --quick                # 冒烟
  python3 run_ab.py --acl-backend ../acl/acl_capabilities.json   # 可选：有卡的鲲鹏 920 上，让跨界调用真的发到 ACL 运行时（见 acl/测试方案.md）
  AB_ACL_BACKEND=1 python3 run_ab.py       # 同上，探测文件用默认位置 ../acl/acl_capabilities.json；AB_ACL_BACKEND=<路径> 指定文件
"""
import sys

sys.dont_write_bytecode = True

import argparse
import atexit
import contextlib
import datetime
import gc
import json
import os
import platform
import random
import socket
import statistics
import subprocess
import time
import types
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))

import numa_policy  # noqa: E402

numa_policy.early_bind()  # --membind / AB_MEMBIND：必须先于下面三个模块的导入，字节码才会落在目标节点

import mock_npu  # noqa: E402
import main_src  # noqa: E402
import variant_b  # noqa: E402

VARIANTS = ("A", "B", "B+")
STAGES = ("build", "resolve", "update", "step")
TICKS = 4  # 每个夹具预生成几组不同的步输入，循环使用
ACL_CAPABILITY_FILE = HERE.parent / "acl" / "acl_capabilities.json"  # acl/acl_probe.py 的默认输出位置


# --------------------------------------------------------------------------------------
# 可选的真实 ACL 后端（默认关闭）。见 dispatch_ab_mock/acl_backend.py 与 acl/测试方案.md
# --------------------------------------------------------------------------------------
def make_acl_backend(args, parser):
    """按 --acl-backend / AB_ACL_BACKEND 造后端；没有要求就返回 None（默认的 count-only 路径）。

    必须在 load_api() 之前调用并 attach：被测源码在捕获期就把算子函数对象存进任务里（register_task），
    之后 attach 换掉的是模块属性，任务里已经是原函数了。
    """
    spec = args.acl_backend
    if spec is None:
        env = (os.environ.get("AB_ACL_BACKEND") or "").strip()
        if not env:
            return None
        spec = str(ACL_CAPABILITY_FILE) if env == "1" else env
    import acl_backend  # 只有真的要用时才导入
    try:
        mapping = acl_backend.parse_mapping(args.acl_map)
        backend = acl_backend.create(spec, mapping, args.acl_sync_every, device_id=args.acl_device, fixed_bytes=args.acl_bytes)
    except (acl_backend.AclBackendUnavailable, acl_backend.AclBackendError, ValueError, OSError) as e:
        parser.exit(2, f"ACL 后端不可用，不出报告：{e}\n")
    backend.probe_file = spec
    return backend


def close_acl_backend(backend):
    """进程退出前还原替身、逆序释放 ACL 资源（含 aclFinalize）。每一步单独 try，不掩盖主流程的结果。"""
    try:
        mock_npu.detach()
    except Exception:
        pass
    try:
        backend.close()
    except Exception:
        pass


def mock_label(backend):
    """报告里的 mock= 标注：count-only（默认）/ acl-h2d（真实 ACL）/ acl-fake（只验证注入逻辑）。"""
    if backend is None:
        return {"mode": "count-only", "note": "NPU 调用只计数、不耗时（默认）"}
    d = backend.describe()
    mode = d.pop("mode")
    d["probe_file"] = getattr(backend, "probe_file", None)
    return {"mode": mode, **d}


def render_acl(mock):
    """报告里的 ACL 小节。count-only 时只有一行，说清这份数字不含任何驱动成本。"""
    if mock["mode"] == "count-only":
        return ["- **mock=count-only**：NPU 调用只计数、不耗时，下面的数字不含任何驱动 / 设备成本。"]
    if mock["mode"] == "acl-fake":
        return [f"- **mock=acl-fake**：假后端，跨界调用照常计数并走一遍注入逻辑，但不碰任何驱动（{mock.get('note')}）。",
                "  - 这个模式只用来验证「注入后计数不变、正确性核对照常通过」；数字与 count-only 的差别只是包装函数本身的开销，不能当真机数字。"]
    L = [f"- **mock={mock['mode']}**：跨界调用在计数之外真的发到了 ACL 运行时。"]
    L.append(f"  - 探测文件：`{mock.get('probe_file')}`；库：`{mock.get('library')}`；设备 {mock.get('device_id')}（探测时可见设备数 {mock.get('probe_device_count')}）")
    L.append(f"  - memcpy_kind_layout={mock.get('memcpy_kind_layout')}；锁页缓冲 {mock.get('buffer_bytes', 0) >> 20} MB；每 {mock.get('sync_every')} 次入队做一次保护性同步")
    L.append("  - 映射：" + "，".join(f"{k} → {v}" for k, v in (mock.get("mapping") or {}).items()))
    L.append(f"  - 本次共发：H2D {mock.get('actions', {}).get('h2d', 0)} 次（{mock.get('h2d_bytes', 0) / 1e6:.2f} MB，截断 {mock.get('h2d_clamped', 0)} 次）、record {mock.get('actions', {}).get('record', 0)} 次、"
             f"wait {mock.get('actions', {}).get('wait', 0)} 次；synchronize_stream {mock.get('syncs', 0)} 次（其中保护性 {mock.get('safety_syncs', 0)} 次）")
    prices = mock.get("probe_prices_us") or {}
    if prices:
        L.append("  - 探测得到的单价（µs，中位数）：" + "；".join(f"{k} {v}" for k, v in prices.items()))
    L.append("  - 口径：整步 host = Python 工作量 + 每次跨界调用真实的驱动入口成本（异步 H2D / record / sync）。A 和 B 发出的调用次数相同，所以 B 节省的绝对值应基本不变、占比变小。")
    L.append("  - 仍然没量：torch_npu 内部解析、aclnn 调用、图回放、设备执行时间。灵敏度表的 --driver-cost-us 在这个模式下应保持 0，否则重复计入。")
    return L


# --------------------------------------------------------------------------------------
# 载入 main 源码与变体
# --------------------------------------------------------------------------------------
def load_api(counts):
    mock_npu.install(counts)
    manifest = main_src.load_manifest()
    main_src.verify_sources(manifest)
    ug = main_src.load_updatable_graph()
    api, extra_ctx = main_src.load_attention_defs(ug)
    api.manifest = manifest
    api.UpdatableGraph = ug.UpdatableGraph
    api.GraphUpdateTask = ug.GraphUpdateTask
    api.register_task = ug.register_task
    api.PlannedGraph = variant_b.make_planned_class(ug.UpdatableGraph, variant_b.PlannedGraph)
    api.SharedKwargsGraph = variant_b.make_planned_class(ug.UpdatableGraph, variant_b.SharedKwargsGraph)
    api.FIAParamProviderKeyed = variant_b.make_keyed_provider(api.FIAParamProvider)
    api.PAParamProviderKeyed = variant_b.make_keyed_provider(api.PAParamProvider)
    api.torch = sys.modules["torch"]
    api.torch_npu = sys.modules["torch_npu"]
    api.npu = sys.modules["torch.npu"]
    return api, extra_ctx


def build_registry(api):
    """registry = {算子: 允许每步变化的字段集合}。字段集合直接读自 main 的 ParamProvider.resolve()。"""
    tn = api.torch_npu
    ops = {
        "fia": (tn.npu_fused_infer_attention_score.out, "full_graph_fia", "FIAParamProvider", api.FIAParamProviderKeyed),
        "pa": (tn._npu_paged_attention, "full_graph_pa", "PAParamProvider", api.PAParamProviderKeyed),
    }
    schema = api.__schema__
    dynamic = api.__dynamic__
    for op_name, (_, fn_name, provider_name, _) in ops.items():
        entry = schema[fn_name]
        if entry["provider"] != provider_name:
            raise RuntimeError(f"{fn_name} 的 provider 变成了 {entry['provider']}，需更新夹具")
        if op_name == "fia" and entry["operation"] != "torch_npu.npu_fused_infer_attention_score.out":
            raise RuntimeError(f"full_graph_fia 的算子变成了 {entry['operation']}，需更新 mock")
    registry = {operation: dynamic[provider_name] for operation, _fn, provider_name, _keyed in ops.values()}
    return ops, registry


# --------------------------------------------------------------------------------------
# 夹具：模拟一个 rank 的 FULL 图在 decode 步看到的数据
# --------------------------------------------------------------------------------------
class CommonMeta:
    """common_attn_metadata 的替身，只含 build() 链路会读的字段。"""

    __slots__ = (
        "slot_mapping", "num_reqs", "num_actual_tokens", "query_start_loc_cpu", "block_table_tensor",
        "max_query_len", "num_input_tokens", "is_prefilling", "attn_state", "causal", "query_start_loc",
        "seq_lens", "_seq_lens_cpu", "seq_lens_cpu", "pcp_context",
    )

    def __init__(self, **kw):
        for k, v in kw.items():
            setattr(self, k, v)


def make_builder_class(api):
    class Builder(api.AscendAttentionMetadataBuilder):
        def __init__(self, decode_threshold=1):
            self.kv_cache_spec = api.AttentionSpec()  # 不是 CrossAttentionSpec / EncoderOnly
            self.speculative_config = None
            self.vllm_config = types.SimpleNamespace(model_config=types.SimpleNamespace(runner_type="generate"))
            self.model_config = self.vllm_config.model_config
            self.use_pcp = False
            self.pcp_size = 1
            self.decode_threshold = decode_threshold
            self.attn_mask_builder = api.AttentionMaskBuilder("npu")

    return Builder


def make_common(api, rng, num_reqs, spec, max_reqs, max_blocks):
    """spec=0：单 token decode；spec>0：每个请求 1+spec 个 token，批补齐到图尺寸（模拟 MTP/EAGLE 验证步）。"""
    q = 1 + spec
    seq = [0] * max_reqs
    for i in range(num_reqs):
        seq[i] = rng.randint(1, 8192)
    real_tokens = num_reqs * q
    qsl = [i * q for i in range(max_reqs + 2)]
    if spec:
        padded = max(16, 1 << (real_tokens - 1).bit_length())
        # vLLM 在 query_start_loc 末尾追加一个哑请求，把 token 数补到图尺寸
        qsl = [i * q for i in range(num_reqs + 1)] + [padded] + [padded] * (max_reqs + 1 - num_reqs)
        num_input_tokens = padded
        state = api.AscendAttentionState.SpecDecoding
    else:
        num_input_tokens = real_tokens
        state = api.AscendAttentionState.DecodeOnly
    T = mock_npu.Tensor
    return CommonMeta(
        slot_mapping=T(range(max_reqs * 16)),
        num_reqs=num_reqs,
        num_actual_tokens=real_tokens,
        query_start_loc_cpu=T(qsl),
        block_table_tensor=T(list(range(max_reqs * max_blocks)), (max_reqs, max_blocks), device="npu"),
        max_query_len=q,
        num_input_tokens=num_input_tokens,
        is_prefilling=None,
        attn_state=state,
        causal=True,
        query_start_loc=T(qsl, device="npu"),
        seq_lens=T(seq, device="npu"),
        _seq_lens_cpu=T(seq),
        seq_lens_cpu=None,
        pcp_context=None,
    )


def make_kwargs(op, fields, layer, md):
    """按 main 的 register_task 字段顺序构造捕获期 kwargs。值与真实形状无关，只要求类型一致。"""
    T = mock_npu.Tensor

    def dev(n=1):
        return T([layer] * n, device="npu")

    values = {
        "fia": dict(
            query=dev(64), key=dev(1024), value=dev(1024), atten_mask=md.attn_mask, block_table=md.block_tables,
            input_layout="TND", block_size=128, actual_seq_lengths=md.actual_seq_lengths_q,
            actual_seq_lengths_kv=md.seq_lens_list, num_key_value_heads=8, num_heads=32,
            pre_tokens=2147483647, next_tokens=0, scale=0.125, sparse_mode=3, workspace=dev(1024),
            out=[dev(64), dev(1)],
        ),
        "pa": dict(
            query=dev(64), key_cache=dev(4096), value_cache=dev(4096), num_kv_heads=8, num_heads=32,
            scale_value=0.125, block_table=md.block_tables, context_lens=md.seq_lens, out=dev(64),
            workspace=dev(512),
        ),
    }
    return {k: values[op][k] for k in fields}


def capture_graph(api, ops, registry, variant, op, layer_names, md):
    graph = api.UpdatableGraph() if variant == "A" else (api.PlannedGraph() if variant == "B" else api.SharedKwargsGraph())
    operation, _, _, keyed_provider = ops[op]
    provider_cls = keyed_provider if variant != "A" else {
        "fia": api.FIAParamProvider, "pa": api.PAParamProvider}[op]
    fields = api.__schema__["full_graph_fia" if op == "fia" else "full_graph_pa"]["fields"]
    graph.capture_begin()
    for i, name in enumerate(layer_names):
        kwargs = make_kwargs(op, fields, i, md)
        if op == "fia":
            provider = provider_cls(name, None, False, is_non_pa=False)
        else:
            provider = provider_cls(name)
        api.register_task(operation, kwargs, provider)
    graph.capture_end()
    if variant != "A":
        graph.finalize(registry, api.torch_npu._npu_paged_attention)
    return graph


class Fixture:
    def __init__(self, api, builder_cls, ops, registry, extra_ctx, op, layers, batch, spec, variants, seed):
        self.api = api
        self.op = op
        self.layers = layers
        self.batch = batch
        self.spec = spec
        self.variants = variants
        rng = random.Random(seed)
        max_reqs = max(batch, 64)
        self.builder = builder_cls(decode_threshold=1 + spec)
        self.layer_names = [f"layer.{i}.self_attn.attn" for i in range(layers)]
        self.commons = [make_common(api, rng, batch, spec, max_reqs, 256) for _ in range(TICKS)]
        self.md_dicts = [self.build(i) for i in range(TICKS)]
        self.forward = []
        for md_dict in self.md_dicts:
            ctx = types.SimpleNamespace(attn_metadata=md_dict)
            ctx.is_draft_model = False
            self.forward.append(ctx)
        extra_ctx.is_draft_model = False
        self.stream = api.npu.Stream()
        self.host = api.ACLGraphWrapper()
        self.host.update_stream = self.stream
        self.host.enable_enpu = False
        self.graphs = {v: capture_graph(api, ops, registry, v, op, self.layer_names, self.md_dicts[0][self.layer_names[0]]) for v in variants}
        self.resolved = {v: [self.graphs[v].resolve_tasks(api.ContextSource(self.md_dicts[t])) for t in range(TICKS)]
                        for v in variants}

    def build(self, t):
        cm = self.commons[t]
        md = self.builder.build(common_prefix_len=0, common_attn_metadata=cm)
        return {name: md for name in self.layer_names}

    def step(self, variant, i):
        graph = self.graphs[variant]
        self.forward[i % TICKS].attn_metadata = self.build(i % TICKS)
        self.api.npu.current_stream().synchronize()
        self.host._updatable_graph_replay(self.forward[i % TICKS], graph)


# --------------------------------------------------------------------------------------
# 正确性：A 与 B / B+ 必须向设备发出同样的调用序列
# --------------------------------------------------------------------------------------
def _same_value(a, b):
    if isinstance(a, mock_npu.Tensor) or isinstance(b, mock_npu.Tensor):
        return (isinstance(a, mock_npu.Tensor) and isinstance(b, mock_npu.Tensor)
                and a.shape == b.shape and a.dtype == b.dtype and a.device == b.device)
    if isinstance(a, (list, tuple)) or isinstance(b, (list, tuple)):
        return (isinstance(a, (list, tuple)) and isinstance(b, (list, tuple)) and len(a) == len(b)
                and all(_same_value(x, y) for x, y in zip(a, b)))
    return a == b


def _provider_fields(p):
    fields = getattr(p, "__dataclass_fields__", None)
    if fields is not None:
        return tuple(getattr(p, f) for f in fields)
    return tuple(getattr(p, s) for s in getattr(p, "__slots__", ()))


def assert_same_tasks(reference, other):
    """逐任务比较 A 与 B / B+ 的解析结果。B+ 返回 (op, kwargs, handle, event) 元组，按元素类型自动识别。"""
    assert len(reference) == len(other)
    shared = bool(other) and isinstance(other[0], tuple)
    seen_kwargs = set()
    for i, (o, n) in enumerate(zip(reference, other)):
        if shared:
            op, kwargs, handle, event = n
        else:
            assert type(n) is type(o), (type(n), type(o))
            op, kwargs, handle, event = n.operation, n.kwargs, n.handle, n.event
            assert n.provider_index == o.provider_index
            assert _provider_fields(n.provider) == _provider_fields(o.provider)
        assert op is o.operation
        assert tuple(kwargs) == tuple(o.kwargs), (i, tuple(kwargs), tuple(o.kwargs))
        assert all(_same_value(kwargs[k], o.kwargs[k]) for k in kwargs), i
        seen_kwargs.add(id(kwargs))
    assert len({id(t.kwargs) for t in reference}) == len(reference)
    if shared:
        assert 1 <= len(seen_kwargs) <= len(other)
    else:
        assert len(seen_kwargs) == len(other)


def normalize_trace(trace):
    """把句柄 / 事件 / 图对象的 id 换成首次出现序号，不同变体的图是不同对象。"""
    ordinals = {}
    out = []
    for entry in trace:
        if entry[0] == "pa_ws":
            continue
        row = [entry[0]]
        for part in entry[1:]:
            if isinstance(part, int):
                row.append(ordinals.setdefault(part, len(ordinals)))
            else:
                row.append(part)
        out.append(tuple(row))
    return out


def check_fixture(counts, fx):
    """1) 先对每个变体跑一次 update 并记录跨界轨迹；2) 再比较解析结果。

    PA 任务的 workspace 是在 update() 里按 workspace 键注入的，所以要等 update 跑完再比 kwargs。
    """
    checks = 0
    traces, calls, resolved = {}, {}, {}
    for v in fx.variants:
        counts.reset()
        counts.trace = []
        # 跨界计数覆盖一步的 resolve + update：B+ 把 PA 的 workspace 查询提前到了 resolve
        first = fx.graphs[v].resolve_tasks(fx.api.ContextSource(fx.md_dicts[0]))
        fx.graphs[v].update(fx.stream, first)
        traces[v] = normalize_trace(counts.trace)
        calls[v] = counts.snapshot()
        counts.trace = None
        resolved[v] = [first] + [fx.graphs[v].resolve_tasks(fx.api.ContextSource(fx.md_dicts[t])) for t in range(1, TICKS)]
    for v in fx.variants:
        if v != "A":
            assert traces[v] == traces["A"], f"{v} 的跨界轨迹与 A 不同"
            assert calls[v] == calls["A"], (calls["A"], calls[v])
            checks += 1
    for t in range(TICKS):
        if t != 0 and "pa" == fx.op:
            for v in fx.variants:  # 让其余 tick 的 PA 任务也注入 workspace，再比较
                fx.graphs[v].update(fx.stream, resolved[v][t])
        for v in fx.variants:
            if v == "A":
                continue
            assert_same_tasks(resolved["A"][t], resolved[v][t])
            checks += 1
        # 不同步的输入必须产生不同的参数，否则等价性检查是空转
        def kv(task):
            return (task[1] if isinstance(task, tuple) else task.kwargs)["actual_seq_lengths_kv" if fx.op == "fia" else "context_lens"]
        for v in fx.variants:
            assert (kv(resolved[v][t][0]) == kv(resolved[v][0][0])) == (t == 0)
    # 修改 B 返回的 kwargs 不得污染捕获期字典，也不得影响 A 的结果
    for v in ("B", "B+"):
        if v not in fx.variants:
            continue
        first = resolved[v][1][0]
        kw = first.kwargs if isinstance(first, fx.api.GraphUpdateTask) else first[1]
        kw["probe"] = 1
        assert all("probe" not in task.kwargs for task in fx.graphs[v].tasks)
        assert "probe" not in resolved["A"][1][0].kwargs
    return checks, calls["A"], len(traces["A"])


def check_fallbacks(api, ops, registry, counts):
    """未知算子 / 未登记字段 / SharedSource / 行数不符：必须回退或报错，不能静默出错。"""
    checks = 0
    tn = api.torch_npu
    ContextSource, SharedSource = api.ContextSource, api.SharedSource
    md = fx_md(api)
    md_dict = {name: md for name in ("layer.0.self_attn.attn", "layer.1.self_attn.attn")}

    def mystery(**kwargs):
        counts.hit("op_mystery")

    class SurpriseProvider:
        __slots__ = ("layer_name",)

        def __init__(self, layer_name):
            self.layer_name = layer_name

        def resolve(self, attn_metadata):
            return {"block_table": attn_metadata[self.layer_name].block_tables, "surprise": 1}

        def resolve_key(self, attn_metadata):
            return (id(attn_metadata[self.layer_name]),)

    graphs = {}
    for v in ("A", "B", "B+"):
        g = api.UpdatableGraph() if v == "A" else (api.PlannedGraph() if v == "B" else api.SharedKwargsGraph())
        g.capture_begin()
        api.register_task(mystery, {"a": 1, "block_table": "captured"}, SurpriseProvider("layer.0.self_attn.attn"))
        api.register_task(tn.npu_fused_infer_attention_score.out, make_kwargs("fia", api.__schema__["full_graph_fia"]["fields"], 0, md),
                          (api.FIAParamProviderKeyed if v != "A" else api.FIAParamProvider)("layer.1.self_attn.attn", None, False, is_non_pa=False))
        g.capture_end()
        if v != "A":
            g.finalize(registry, tn._npu_paged_attention)
        graphs[v] = g
    for v in ("B", "B+"):
        ref = graphs["A"].resolve_tasks(ContextSource(md_dict))
        out = graphs[v].resolve_tasks(ContextSource(md_dict))
        assert_same_tasks(ref, out)
        first = out[0][1] if isinstance(out[0], tuple) else out[0].kwargs
        assert first == {"a": 1, "block_table": md.block_tables}  # "surprise" 与 main 一样被丢弃
        checks += 1
    # 同一 provider 两步（SharedSource 路径）：走通用路径，结果与 A 相同
    graphs = {}
    for v in ("A", "B", "B+"):
        g = api.UpdatableGraph() if v == "A" else (api.PlannedGraph() if v == "B" else api.SharedKwargsGraph())
        provider = (api.FIAParamProviderKeyed if v != "A" else api.FIAParamProvider)("layer.0.self_attn.attn", None, False, is_non_pa=False)
        g.capture_begin()
        for _ in range(2):
            api.register_task(tn.npu_fused_infer_attention_score.out, make_kwargs("fia", api.__schema__["full_graph_fia"]["fields"], 0, md), provider)
        g.capture_end()
        if v != "A":
            g.finalize(registry, tn._npu_paged_attention)
        graphs[v] = g
    rows = [{"layer_name": "layer.0.self_attn.attn", "actual_seq_lengths": [1], "actual_seq_lengths_kv": [7], "block_table": "t0"},
            {"layer_name": "layer.0.self_attn.attn", "actual_seq_lengths": [2], "actual_seq_lengths_kv": [8], "block_table": "t1"}]
    for v in ("B", "B+"):
        assert_same_tasks(graphs["A"].resolve_tasks(SharedSource(rows)), graphs[v].resolve_tasks(SharedSource(rows)))
        checks += 1
    bad = SharedSource(rows[:1])
    for v in ("A", "B", "B+"):
        try:
            graphs[v].resolve_tasks(bad)
        except AssertionError:
            checks += 1
        else:
            raise AssertionError(f"{v}: provider 行数不符时必须像 main 一样触发 AssertionError")
    return checks


def fx_md(api):
    builder = make_builder_class(api)()
    cm = make_common(api, random.Random(1), 1, 0, 64, 256)
    return builder.build(common_prefix_len=0, common_attn_metadata=cm)


# --------------------------------------------------------------------------------------
# 计时
# --------------------------------------------------------------------------------------
def timed(fn, loops):
    start = time.perf_counter_ns()
    for i in range(loops):
        fn(i)
    return (time.perf_counter_ns() - start) / loops / 1000.0


def summarize(values):
    s = sorted(values)
    q = statistics.quantiles(s, n=4) if len(s) >= 4 else [s[0], s[0], s[0]]
    return {"median_us": round(statistics.median(s), 3), "min_us": round(s[0], 3),
            "p25_us": round(q[0], 3), "p75_us": round(q[2], 3), "max_us": round(s[-1], 3), "rounds": len(s)}


def measure_fixture(counts, fx, rounds, loops, rng):
    api = fx.api
    blocks = {"build": lambda i: fx.build(i % TICKS)}
    for v in fx.variants:
        g = fx.graphs[v]
        blocks[f"{v}/resolve"] = (lambda i, g=g: g.resolve_tasks(api.ContextSource(fx.md_dicts[i % TICKS])))
        blocks[f"{v}/update"] = (lambda i, g=g, r=fx.resolved[v]: g.update(fx.stream, r[i % TICKS]))
        blocks[f"{v}/step"] = (lambda i, v=v: fx.step(v, i))
    labels = list(blocks)
    raw = {l: [] for l in labels}
    counts.trace = None
    for fn in blocks.values():
        timed(fn, 20)
    for _ in range(rounds):
        order = labels[:]
        rng.shuffle(order)
        for label in order:
            gc.collect()
            raw[label].append(timed(blocks[label], loops))
    # 跨界计数（每个变体一步）
    crossings = {}
    for v in fx.variants:
        counts.reset()
        fx.step(v, 0)
        crossings[v] = counts.snapshot()
    return {l: summarize(raw[l]) for l in labels}, crossings, raw


# --------------------------------------------------------------------------------------
# 环境
# --------------------------------------------------------------------------------------
def _read(path):
    try:
        return Path(path).read_text(encoding="utf-8", errors="replace")
    except OSError:
        return None


def _run(cmd):
    try:
        return subprocess.run(cmd, capture_output=True, text=True, timeout=20).stdout.strip()
    except (OSError, subprocess.TimeoutExpired):
        return None


def collect_env(cpu, numa=None):
    env = {
        "hostname": socket.gethostname(),
        "platform": platform.platform(),
        "machine": platform.machine(),
        "python": sys.version.split()[0],
        "implementation": platform.python_implementation(),
        "in_docker": Path("/.dockerenv").exists(),
        "pinned_cpu": cpu,
        "affinity": sorted(os.sched_getaffinity(0)) if hasattr(os, "sched_getaffinity") else None,
    }
    if numa is not None:
        env["numa"] = numa
    cpuinfo = _read("/proc/cpuinfo")
    if cpuinfo:
        blocks = [b for b in cpuinfo.split("\n\n") if b.strip()]
        keys = ("model name", "Model", "CPU implementer", "CPU architecture", "CPU part", "CPU variant", "CPU revision",
                "cache size", "flags", "Features", "Cpus_allowed_list", "Mems_allowed_list")
        first = {}
        for line in blocks[0].splitlines():
            k, _, v = line.partition(":")
            if k.strip() in keys:
                v = v.strip()
                first[k.strip()] = v if len(v) < 400 else v[:400] + "..."
        env["cpuinfo_first"] = first
        env["logical_cpus"] = cpuinfo.count("processor\t")
        env["cpu_parts"] = sorted({line.split(":")[1].strip() for line in cpuinfo.splitlines() if line.startswith("CPU part")})
    env["lscpu"] = _run(["lscpu"])
    env["lscpu_e"] = _run(["lscpu", "-e=CPU,NODE,SOCKET,CORE,ONLINE"])
    env["numactl_H"] = _run(["numactl", "-H"])
    env["cpuset_effective"] = _read("/sys/fs/cgroup/cpuset.cpus.effective") or _read("/sys/fs/cgroup/cpuset/cpuset.effective_cpus")
    env["mems_effective"] = _read("/sys/fs/cgroup/cpuset.mems.effective") or _read("/sys/fs/cgroup/cpuset/cpuset.mems_effective")
    env["scaling_governor"] = _read(f"/sys/devices/system/cpu/cpu{cpu}/cpufreq/scaling_governor")
    env["scaling_cur_freq"] = _read(f"/sys/devices/system/cpu/cpu{cpu}/cpufreq/scaling_cur_freq")
    env["cpu_max_freq"] = _read(f"/sys/devices/system/cpu/cpu{cpu}/cpufreq/cpuinfo_max_freq")
    return env


@contextlib.contextmanager
def pin(cpu):
    previous = os.sched_getaffinity(0)
    os.sched_setaffinity(0, {cpu})
    try:
        yield
    finally:
        os.sched_getaffinity(0)
        os.sched_setaffinity(0, previous)


# --------------------------------------------------------------------------------------
# 矩阵、灵敏度、报告
# --------------------------------------------------------------------------------------
def placement_label(cpu, membind, kind):
    """报告和配对 CSV 里的段落标签：auto / c0@n0/m3 同路跨节点 / c0@n0/只绑核。"""
    if cpu is None and membind is None:
        return "auto"
    parts = []
    if cpu is not None:
        topo = numa_policy.topology()
        node = topo["cpus"].get(str(cpu), [None])[0] if topo and topo.get("cpus") else None
        parts.append(f"c{cpu}" + (f"@n{node}" if node is not None else ""))
    parts.append(f"m{membind}" if membind is not None else "只绑核" if cpu is not None else "内存默认")
    return "/".join(parts) + (f" {kind}" if kind else "")


def workload_matrix(kind):
    W = types.SimpleNamespace
    if kind == "default":
        return [W(op="fia", layers=36, batch=1, spec=0), W(op="fia", layers=36, batch=8, spec=0),
                W(op="fia", layers=36, batch=16, spec=0), W(op="fia", layers=36, batch=32, spec=0),
                W(op="fia", layers=36, batch=64, spec=0),
                W(op="fia", layers=8, batch=8, spec=0), W(op="fia", layers=64, batch=8, spec=0),
                W(op="pa", layers=36, batch=8, spec=0)]
    out = []
    for layers in (8, 36, 64):
        for batch in (1, 8, 16, 32, 64):
            out.append(W(op="fia", layers=layers, batch=batch, spec=0))
    for batch in (1, 8, 16, 64):
        out.append(W(op="pa", layers=36, batch=batch, spec=0))
    out.append(W(op="fia", layers=36, batch=8, spec=1))
    out.append(W(op="fia", layers=36, batch=8, spec=3))
    return out


def sensitivity(med, crossings, layers, op_costs, driver_cost, op_key):
    rows = []
    for cost in op_costs:
        est = {v: med[f"{v}/step"]["median_us"] + layers * (cost + driver_cost) for v in VARIANTS if f"{v}/step" in med}
        per_layer_calls = crossings["A"].get(op_key, 0)
        assert per_layer_calls == layers, "每层一次算子调用的前提不成立"
        row = {"op_cost_us": cost, "driver_cost_per_layer_us": driver_cost}
        row.update({f"{v}_step_us": round(est[v], 1) for v in est})
        for v in est:
            if v != "A":
                row[f"{v}_save_us"] = round(est["A"] - est[v], 1)
                row[f"{v}_save_pct"] = round(100.0 * (est["A"] - est[v]) / est["A"], 2)
        rows.append(row)
    return rows


def fmt(x):
    return f"{x:.1f}"


def render_numa(info):
    """环境里的 NUMA 小节：拓扑、这个进程的放置、内存绑定的实测验证。"""
    if not info:
        return []
    out = ["", "### NUMA"]
    topo = info.get("topology")
    if not topo:
        out.append("- 读不到 /sys/devices/system/node（非 Linux 或内核无 NUMA 支持）：--cpu / --membind 被忽略。")
        return out
    nodes = topo["nodes"]
    out.append(f"- 节点 {len(nodes)} 个；当前进程允许的内存节点 {topo.get('allowed_mems')}；kernel.numa_balancing = {topo.get('numa_balancing') or '未知'}（只记录，不改）")
    out.append("")
    out.append("| 节点 | CPU | MemTotal MB | MemFree MB | 到各节点距离 |")
    out.append("|---:|---|---:|---:|---|")
    for n, d in sorted(nodes.items(), key=lambda kv: int(kv[0])):
        cpus = d["cpus"]
        rng = f"{cpus[0]}–{cpus[-1]}" if cpus and len(cpus) == cpus[-1] - cpus[0] + 1 else (f"{len(cpus)} 个" if cpus else "无")
        out.append(f"| {n} | {rng} | {d['mem_total_mb']} | {d['mem_free_mb']} | {' '.join(str(x) for x in d['distance'])} |")
    out.append("")
    cpu, mem = info.get("cpu"), info.get("membind")
    where = f"核 {cpu}（节点 {info.get('cpu_node')} / 路 {info.get('cpu_socket')}）" if cpu is not None else "不绑核"
    out.append(f"- 本进程放置：{where}；内存：{'绑到节点 ' + str(mem) if mem is not None else '默认策略（首次访问落在当时运行的核所在节点）'}")
    v = info.get("verified")
    if v:
        if "error" in v:
            out.append(f"- 内存绑定实测验证失败：{v['error']}")
        else:
            pct = lambda d: {k: f"{100 * n / max(1, sum(d.values())):.0f}%" for k, n in sorted(d.items(), key=lambda kv: str(kv[0]))}
            out.append(f"- 内存绑定实测验证（逐页查所在节点）：新分配大块 {pct(v['large_pages'])}，新分配小对象 {pct(v['small_pages'])}；目标节点 {info['early_bind'].get('requested')}")
    return out


def render_markdown(report):
    e = report["env"]
    src = report["source"]
    lines = []
    mode = report["mock"]["mode"]
    title_mode = {"count-only": "", "acl-h2d": "，跨界调用真实发到 ACL 运行时", "acl-fake": "，假 ACL 后端"}.get(mode, f"，mock={mode}")
    lines.append(f"# 图下发主机侧 A/B 对比（NPU 调用 mock{title_mode}）— {report['created']}")
    lines.append("")
    lines.append(f"**结论先行。** 下表是 FIA 36 层 / 8 请求这一个夹具的数字（单位 µs，每轮均值的中位数）：")
    lines.append("")
    lines.append("| 变体 | resolve ④ | update ⑤ Python 侧 | 整步 host | 说明 |")
    lines.append("|---|---:|---:|---:|---|")
    desc = {"A": "main 原版", "B": "优化版（可落地）", "B+": "优化版进阶（需真机验证）"}
    for cpu_sec in report["cpus"]:
        fx = next((f for f in cpu_sec["fixtures"] if f["op"] == "fia" and f["layers"] == 36 and f["batch"] == 8 and f["spec"] == 0), None)
        if fx is None:
            continue
        for v in ("A", "B", "B+"):
            m = fx["median_us"]
            if f"{v}/resolve" not in m:
                continue
            lines.append(f"| {v} | {fmt(m[f'{v}/resolve'])} | {fmt(m[f'{v}/update'])} | {fmt(m[f'{v}/step'])} | {desc[v]}，{cpu_sec['label']} |")
        b_save = fx["median_us"]["A/step"] - fx["median_us"]["B/step"]
        bp_save = fx["median_us"]["A/step"] - fx["median_us"].get("B+/step", fx["median_us"]["A/step"])
        lines.append("")
        m = fx["median_us"]
        lines.append("")
        lines.append(f"- 整步 host 侧节省：B −{b_save:.1f} µs（{100*b_save/m['A/step']:.0f}%），B+ −{bp_save:.1f} µs（{100*bp_save/m['A/step']:.0f}%）。")
        lines.append(f"- 按层折算 resolve ④：A {m['A/resolve']/36:.2f} µs/层 → B {m['B/resolve']/36:.2f} → B+ {m.get('B+/resolve', 0)/36:.2f}；update ⑤ 的 Python 侧：A {m['A/update']/36:.2f} µs/层 → B {m['B/update']/36:.2f} → B+ {m.get('B+/update', 0)/36:.2f}。")
        lines.append(f"- 同一步里 build ③ 占 {m['build']:.1f} µs（A/B 相同）；每层向设备发出 4 次跨界调用（begin / 算子 / end / record），三个变体完全相同。")
    lines.append("")
    lines.append("## 这份结果能量什么、不能量什么")
    lines.append("")
    lines.append("- **量的是**：一个 rank 的 FULL 图在 decode 步里，主机 Python 为图下发做的事：元数据构建、参数解析与绑定、提交循环的 Python 侧。")
    if mode != "count-only":
        lines.append("- **mock 模式**：见下面「ACL 后端」小节；跨界调用不只是计数，还真的发到了 ACL 运行时。")
    lines.append("- **没量的是**：torch_npu 内部（参数类型检查、长度列表转 C++ 数组、aclnn 调用、tiling）、驱动、设备执行、`synchronize()` 的真实等待。这些在 mock 里只计数、不耗时。")
    lines.append("- **折算**：把真机 profiling 得到的每次算子调用 / 驱动调用单价填进 `--op-costs` / `--driver-cost-us`，下面的灵敏度表给出整步占比。")
    lines.append("- **口径**：每个夹具预生成 4 组不同的步输入循环使用；输入生成、捕获、计划构建都不在计时内；GC 开启；每轮随机打乱全部计时块；绑核到表里标注的 CPU；带 `mN` 的放置方案还用 `set_mempolicy(MPOL_BIND)` 把进程内存绑到了节点 N（见下面 NUMA 小节的实测验证）。")
    if report["dev_mode"]:
        lines.append("- ⚠️ **开发模式**：Python < 3.10，dataclass 的 `slots=True` 被替换为 False，数字不能用于汇报，只用于验证脚本。")
    lines.append("")
    lines.append("## 环境")
    lines.append("")
    c = e.get("cpuinfo_first", {})
    lines.append(f"- 主机：{e['hostname']}，{e['platform']}，{e['implementation']} {e['python']}，容器内：{e['in_docker']}")
    if c:
        lines.append(f"- CPU：{c.get('model name') or c.get('Model')}；implementer {c.get('CPU implementer')} / part {c.get('CPU part')}；"
                     f"逻辑核 {e.get('logical_cpus')}；part 列表 {e.get('cpu_parts')}")
    lines.append(f"- 源码：vllm-ascend main `{src['head_commit'][:12]}`（{src['head_commit_date']}），5 个文件 sha256 校验通过")
    lines.append(f"- 参数：rounds={report['params']['rounds']} loops={report['params']['loops']} 变体={','.join(report['params']['variants'])} 矩阵={report['params']['matrix']}")
    lines += render_numa(e.get("numa"))
    if mode != "count-only":
        lines.append("")
        lines.append("## ACL 后端")
        lines.append("")
        lines += render_acl(report["mock"])
    lines.append("")
    lines.append("## 全部夹具")
    lines.append("")
    lines.append("| 放置 | 算子 | 层数 | 请求 | spec | build ③ | A resolve | B resolve | B+ resolve | A update | B update | B+ update | A step | B step | B+ step | B 节省 | B+ 节省 |")
    lines.append("|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|")
    for cpu_sec in report["cpus"]:
        for fx in cpu_sec["fixtures"]:
            m = fx["median_us"]
            g = lambda k: fmt(m[k]) if k in m else "—"
            a = m["A/step"]
            lines.append(f"| {cpu_sec['label']} | {fx['op']} | {fx['layers']} | {fx['batch']} | {fx['spec']} | {g('build')} | {g('A/resolve')} | {g('B/resolve')} | {g('B+/resolve')} | "
                         f"{g('A/update')} | {g('B/update')} | {g('B+/update')} | {g('A/step')} | {g('B/step')} | {g('B+/step')} | "
                         f"{fmt(a - m['B/step'])} ({100*(a-m['B/step'])/a:.0f}%) | {fmt(a - m.get('B+/step', a))} ({100*(a-m.get('B+/step',a))/a:.0f}%) |")
    lines.append("")
    lines.append("## 跨界计数（每个变体一步，三者相同）")
    lines.append("")
    first = report["cpus"][0]["fixtures"][0]
    lines.append("| 调用 | 次数/步 | 含义 |")
    lines.append("|---|---:|---|")
    for k, n in first["crossings"]["A"].items():
        lines.append(f"| `{k}` | {n} | {mock_npu.CROSSING_LABELS.get(k, '')} |")
    lines.append("")
    lines.append("## 灵敏度：算子调用单价 → 整步占比")
    lines.append("")
    lines.append("整步 host 估计 = 实测 Python 侧 + 层数 ×（算子单价 + 驱动单价）。单价来自真机 profiling（如 MS Service Profiler 的 aclnn 调用耗时），不是本测试的测量结果。")
    lines.append("")
    for cpu_sec in report["cpus"]:
        for fx in cpu_sec["fixtures"]:
            if not (fx["layers"] == 36 and fx["batch"] == 8):
                continue
            lines.append(f"**{cpu_sec['label']}，{fx['op']} {fx['layers']} 层 / {fx['batch']} 请求**")
            lines.append("")
            lines.append("| 算子单价 µs | A 整步 | B 整步 | B 节省 | B+ 整步 | B+ 节省 |")
            lines.append("|---:|---:|---:|---:|---:|---:|")
            for r in fx["sensitivity"]:
                lines.append(f"| {r['op_cost_us']} | {r['A_step_us']} | {r.get('B_step_us','—')} | {r.get('B_save_us','—')} µs ({r.get('B_save_pct','—')}%) | "
                             f"{r.get('B+_step_us','—')} | {r.get('B+_save_us','—')} µs ({r.get('B+_save_pct','—')}%) |")
            s8 = fx["s8_model"]
            lines.append("")
            lines.append(f"若每层更新降为 0 次（设备侧长度，S8，模型折算不是实测）：每步去掉 {s8['per_layer_calls']} 次跨界调用（36 层 × 4）按上表单价计，再加 resolve/update 的 Python 侧 {s8['python_us']:.1f} µs；host 侧只剩 build ③ {s8['build_us']:.1f} µs 与一次 replay。")
            lines.append("")
    lines.append("## 正确性核对")
    lines.append("")
    lines.append(f"- 解析结果逐任务等价（类型、算子、字段顺序、字段值、provider 序号）：{report['correctness']['equivalence_checks']} 组通过")
    lines.append(f"- update 跨界轨迹与计数与 A 一致：{report['correctness']['trace_checks']} 组通过，每组 {report['correctness']['trace_len']} 条记录")
    lines.append(f"- 回退路径（未知算子、未登记字段、SharedSource、行数不符报错）：{report['correctness']['fallback_checks']} 组通过")
    lines.append("")
    lines.append("## 局限")
    lines.append("")
    lines.append("1. 算子替身是同签名的 Python 函数，包含 kwargs 按名绑定的成本，不含 torch_npu 内部解析；三个变体共用同一替身，差值可信、绝对值偏低。")
    lines.append("2. Tensor 替身比真实 torch 便宜，build ③ 只反映 Python 骨架成本；A/B 在这一段完全相同，不影响差值。")
    lines.append("3. 单线程、单 rank。NUMA 的影响用 `intranet/run_numa.sh` 的放置方案矩阵直接量（核 × 内存节点），但只覆盖主机 Python 这一段：真机上 H2D 的锁页内存落在哪、NPU 挂在哪个节点，这里没有建模。")
    lines.append("4. 鲲鹏 920 上的最终数字以服务器输出为准；本地 macOS / x86 的输出只用于验证脚本。")
    return "\n".join(lines) + "\n"


# --------------------------------------------------------------------------------------
def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--cpu", type=int, action="append", help="绑定的 CPU 编号，可重复；默认取当前允许集合的最小编号（只绑核）")
    parser.add_argument("--membind", type=int, default=None, help="内存绑到的 NUMA 节点（MPOL_BIND）。在导入被测源码之前生效；每个放置方案单独起一个进程")
    parser.add_argument("--placement-kind", default="", help="放置方案的名字，只用于报告标注：local / same_socket / cross_socket / cpu_only / auto")
    parser.add_argument("--rounds", type=int, default=15)
    parser.add_argument("--loops", type=int, default=200, help="每轮每个计时块的调用次数（步）")
    parser.add_argument("--variants", default="A,B,B+")
    parser.add_argument("--matrix", choices=("default", "full"), default="default")
    parser.add_argument("--op-costs", default="0,2,5,10,20,50,200", help="灵敏度表里每次算子调用的单价（µs），逗号分隔")
    parser.add_argument("--driver-cost-us", type=float, default=0.0, help="每层 begin+end+record 三次驱动调用的合计单价（µs）")
    parser.add_argument("--seed", type=int, default=920)
    parser.add_argument("--quick", action="store_true", help="冒烟：rounds=5 loops=50")
    parser.add_argument("--dev-py39", action="store_true", help="允许在 Python 3.9 上运行（开发模式，结果不可汇报）")
    parser.add_argument("--output", type=Path, default=HERE / "results")
    bench = parser.add_argument_group("bench", "只跑循环、不出报告，给 perf stat 包在外面数硬件计数器用")
    bench.add_argument("--bench", choices=("build", "resolve", "update", "step"), help="要单独跑的阶段")
    bench.add_argument("--variant", default="A", help="bench 模式下的变体（默认 A）")
    bench.add_argument("--op", choices=("fia", "pa"), default="fia", help="bench 模式下的算子")
    bench.add_argument("--layers", type=int, default=36, help="bench 模式下的层数")
    bench.add_argument("--batch", type=int, default=8, help="bench 模式下的请求数")
    bench.add_argument("--spec", type=int, default=0, help="bench 模式下每请求的投机 token 数")
    acl = parser.add_argument_group("acl", "可选的真实 ACL 后端（有卡的鲲鹏 920；默认关闭，NPU 调用只计数）")
    acl.add_argument("--acl-backend", metavar="SPEC", help="'fake'（只验证注入逻辑）或 acl/acl_probe.py 写出的 acl_capabilities.json 路径；"
                    "不传时看环境变量 AB_ACL_BACKEND（=1 用默认位置 acl/acl_capabilities.json，=路径 用该文件）")
    acl.add_argument("--acl-map", default=None, help="跨界计数名 → ACL 动作的映射，如 'op_*=h2d,update_begin=none'；默认见 acl_backend.py")
    acl.add_argument("--acl-sync-every", type=int, default=512, help="每入队多少次调用做一次 synchronize_stream，防止队列无限增长（默认 512）")
    acl.add_argument("--acl-device", type=int, default=None, help="设备号；默认用探测文件里的 device_id")
    acl.add_argument("--acl-bytes", type=int, default=None, help="每次模拟 H2D 的字节数；默认按算子 kwargs 里张量的字节数（约 20 KB）。探测显示单价与大小无关时不必改")
    args = parser.parse_args()

    if main_src.DEV_PY39 and not args.dev_py39:
        parser.error("需要 Python >= 3.10（main 源码用了 dataclass(slots=True)）。只是验证脚本请加 --dev-py39。")
    variants = tuple(v.strip() for v in args.variants.split(",") if v.strip())
    if "A" not in variants or any(v not in VARIANTS for v in variants):
        parser.error("--variants 必须包含 A，且只能用 A,B,B+")
    rounds, loops = (5, 50) if args.quick else (args.rounds, args.loops)
    op_costs = [float(x) for x in args.op_costs.split(",") if x.strip()]
    if hasattr(os, "sched_getaffinity"):
        allowed = sorted(os.sched_getaffinity(0))
        for c in args.cpu or []:
            if c not in allowed:
                parser.error(f"--cpu {c} 不在当前进程允许的 CPU 集合里（容器 cpuset 或 taskset 限制）。允许的是：{allowed}")
    if args.bench and args.variant not in ("A", "B", "B+"):
        parser.error("--variant 只能是 A / B / B+")
    if args.membind is not None and numa_policy.STATE["requested"] != args.membind:
        parser.error(f"--membind {args.membind} 没有生效（当前只支持 Linux；见启动时的报错）")

    counts = mock_npu.Counts()
    backend = make_acl_backend(args, parser)
    if backend is not None:
        mock_npu.install(counts)
        mock_npu.attach(backend)
        atexit.register(close_acl_backend, backend)
    api, extra_ctx = load_api(counts)
    ops, registry = build_registry(api)
    builder_cls = make_builder_class(api)

    if hasattr(os, "sched_getaffinity"):
        cpus = args.cpu or [min(os.sched_getaffinity(0))]
    else:
        cpus = [None]  # 没有 sched_setaffinity 的平台（macOS）无法绑核，忽略 --cpu
    rng = random.Random(args.seed)
    workloads = workload_matrix(args.matrix)

    if args.bench:
        # 只跑 loops 步指定阶段。预热后计时只用于自检（真实计数由外层 perf stat 取），不打任何东西。
        v = args.variant
        fx = Fixture(api, builder_cls, ops, registry, extra_ctx, args.op, args.layers, args.batch, args.spec, ("A", v), args.seed)
        check_fixture(counts, fx)
        counts.trace = None
        ctx = pin(cpus[0]) if cpus[0] is not None else contextlib.nullcontext()
        with ctx:
            if args.bench == "build":
                fn = lambda i: fx.build(i % TICKS)
            elif args.bench == "step":
                fn = lambda i: fx.step(v, i)
            else:
                g = fx.graphs[v]
                if args.bench == "resolve":
                    fn = lambda i: g.resolve_tasks(api.ContextSource(fx.md_dicts[i % TICKS]))
                else:
                    fn = lambda i: g.update(fx.stream, fx.resolved[v][i % TICKS])
            for i in range(200):
                fn(i)
            gc.collect()
            us = timed(fn, args.loops)
        print(f"bench {args.bench} variant={v} {args.op} layers={args.layers} batch={args.batch} spec={args.spec} "
              f"loops={args.loops} cpu={cpus[0]}: {us:.3f} us/step")
        return

    fallback_checks = check_fallbacks(api, ops, registry, counts)
    cpu_sections = []
    for cpu in cpus:
        fixtures = []
        ctx = pin(cpu) if cpu is not None else contextlib.nullcontext()
        with ctx:
            if cpu == cpus[0]:
                numa = numa_policy.describe(cpu, args.membind)
                numa["placement_kind"] = args.placement_kind
                env = collect_env(cpu, numa)
            else:
                env, numa = None, None
            for w in workloads:
                fx = Fixture(api, builder_cls, ops, registry, extra_ctx, w.op, w.layers, w.batch, w.spec, variants, args.seed)
                eq_checks, crossings_a, trace_len = check_fixture(counts, fx)
                med, crossings, raw_us = measure_fixture(counts, fx, rounds, loops, rng)
                op_key = "op_fia" if w.op == "fia" else "op_pa"
                sens = sensitivity(med, crossings, w.layers, op_costs, args.driver_cost_us, op_key)
                s8 = {"per_layer_calls": 4 * w.layers, "python_us": med["A/step"]["median_us"] - med["build"]["median_us"],
                      "build_us": med["build"]["median_us"], "note": "模型折算，不是实测"}
                fixtures.append({"op": w.op, "layers": w.layers, "batch": w.batch, "spec": w.spec,
                                 "tasks": len(fx.graphs["A"].tasks), "captured_fields": len(fx.graphs["A"].tasks[0].kwargs),
                                 "equivalence_checks": eq_checks, "trace_len": trace_len,
                                 "median_us": {k: v["median_us"] for k, v in med.items()},
                                 "stats": med, "raw_us": raw_us, "crossings": crossings, "sensitivity": sens, "s8_model": s8})
        # 标签里只认显式传的 --cpu：没传就是 auto（没绑核），即使内部为了计时默认挑了一个核
        cpu_sections.append({"cpu": cpu, "label": placement_label(cpu if args.cpu else None, args.membind, args.placement_kind),
                             "membind": args.membind, "placement_kind": args.placement_kind, "fixtures": fixtures})
    if env is None:
        env = collect_env(cpus[0], numa_policy.describe(cpus[0], args.membind))

    report = {
        "created": datetime.datetime.now().isoformat(timespec="seconds"),
        "dev_mode": main_src.DEV_PY39,
        "source": {"repo": api.manifest["repo"], "ref": api.manifest["ref"], "head_commit": api.manifest["head_commit"],
                   "head_commit_date": api.manifest["head_commit_date"],
                   "files": {f["local"]: f["sha256"] for f in api.manifest["files"]},
                   "fia_registered_fields": list(api.__schema__["full_graph_fia"]["fields"]),
                   "pa_registered_fields": list(api.__schema__["full_graph_pa"]["fields"]),
                   "dynamic_fields": {k: sorted(v) for k, v in api.__dynamic__.items()}},
        "env": env,
        "params": {"rounds": rounds, "loops": loops, "variants": list(variants), "matrix": args.matrix, "seed": args.seed,
                   "op_costs": op_costs, "driver_cost_us": args.driver_cost_us, "ticks": TICKS},
        "correctness": {"equivalence_checks": sum(f["equivalence_checks"] for s in cpu_sections for f in s["fixtures"]),
                        "trace_checks": sum(len(variants) - 1 for s in cpu_sections for f in s["fixtures"]),
                        "trace_len": cpu_sections[0]["fixtures"][0]["trace_len"], "fallback_checks": fallback_checks},
        "cpus": cpu_sections,
        "mock": mock_label(backend),
        "scope": ("单 rank、FULL 图、decode 步的主机 Python 侧：build/resolve/update。NPU 调用只计数不耗时；torch_npu 内部与设备时间不在测量内。"
                  if backend is None else
                  "单 rank、FULL 图、decode 步的主机侧：build/resolve/update 的 Python 工作量 + 每次跨界调用真实的 ACL 驱动入口成本（异步 H2D / record / sync）。"
                  "torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。"),
    }
    args.output.mkdir(parents=True, exist_ok=True)
    stamp = datetime.datetime.now().strftime("%Y%m%d_%H%M%S")
    base = args.output / f"ab_{socket.gethostname().split('.')[0]}_{stamp}"
    base.with_suffix(".json").write_text(json.dumps(report, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    md = render_markdown(report)
    base.with_suffix(".md").write_text(md, encoding="utf-8")
    # 配对 CSV：交给 .research/kunpeng920_pack/analysis/paired_blocks.py（只认 A / B，所以不含 B+ 和无变体的 build）
    lines = ["workload,metric,unit,block,variant,value"]
    for cpu_sec in cpu_sections:
        cpu_label = cpu_sec["label"].replace(" ", "_").replace("/", "-")
        for fx in cpu_sec["fixtures"]:
            wl = f"{fx['op']}_L{fx['layers']}_B{fx['batch']}_S{fx['spec']}"
            if fx["spec"] == 0:
                wl = f"{fx['op']}_L{fx['layers']}_B{fx['batch']}"
            for metric in ("resolve", "update", "step"):
                if f"B/{metric}" not in fx["raw_us"]:
                    continue
                for r, _ in enumerate(fx["raw_us"][f"A/{metric}"]):
                    for v in ("A", "B"):
                        lines.append(f"{wl}_{cpu_label},{metric},us,{r},{v},{fx['raw_us'][f'{v}/{metric}'][r]:.4f}")
    base.with_suffix(".paired.csv").write_text("\n".join(lines) + "\n", encoding="utf-8")
    print(md)
    print(f"已写出：{base}.json\n已写出：{base}.md")


if __name__ == "__main__":
    main()
