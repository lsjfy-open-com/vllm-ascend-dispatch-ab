#!/usr/bin/env python3
"""torch / torch_npu / vllm.logger 的最小替身。只依赖标准库。

设计原则（写进结果里，避免误读）：
1. 凡是跨进 torch_npu / CANN / 驱动的调用，一律只记一次"跨界计数"后立即返回，不做任何设备工作，
   也不消耗任何仿真时间。设备侧耗时不在本测试的测量范围内，折算见 run_ab.py 的灵敏度表。
2. 算子替身与真实算子同名、同关键字参数。这样 Python 侧"打包 kwargs → 按名绑定到形参"的成本照常发生；
   torch_npu 内部的类型检查、长度列表转 C++ 数组、aclnn 调用都不发生。
3. Tensor 替身只支持图下发路径用到的操作：切片、tolist、shape、data_ptr、cat、new_ones/new_zeros。
   它比真实 torch 的同类操作便宜，所以 ③ 元数据构建这一段只反映 Python 骨架成本。
4. 可选的真实 ACL 后端（文件末尾的 attach / detach，实现在 acl_backend.py）：在有卡的鲲鹏 920 上，让这些替身在计数之外
   真的向设备发一次轻量调用。默认不 attach，上面三条原则不变。
"""
import array
import math
import sys
import types

# 当前计数器。install() 会替换它。
_C = None


class Counts:
    """跨界计数。trace 不为 None 时，把每次跨界调用的参数记进 trace，用于 A/B 等价性核对。"""

    __slots__ = ("calls", "trace")

    def __init__(self, trace=False):
        self.calls = {}
        self.trace = [] if trace else None

    def hit(self, name):
        calls = self.calls
        calls[name] = calls.get(name, 0) + 1

    def reset(self):
        self.calls = {}
        if self.trace is not None:
            self.trace.clear()

    def snapshot(self):
        return dict(sorted(self.calls.items()))


def _token(value):
    """把参数值压成可比较的记号。"""
    if isinstance(value, Tensor):
        return ("tensor", value.shape, value.dtype, value.device)
    if isinstance(value, list):
        return tuple(_token(v) for v in value)
    if isinstance(value, tuple):
        return tuple(_token(v) for v in value)
    return value


class Tensor:
    """主机侧 int64 张量替身。数据放在 array('q')，tolist 的语义与 torch 一致。"""

    __slots__ = ("_data", "_shape", "dtype", "device", "_ptr")
    _next_ptr = 0x7F0000000000

    def __init__(self, data, shape=None, dtype="int64", device="cpu"):
        if isinstance(data, array.array):
            self._data = data if data.typecode == "q" else array.array("q", data)
        else:
            self._data = array.array("q", data)
        if shape is None:
            shape = (len(self._data),)
        self._shape = tuple(shape)
        self.dtype = dtype
        self.device = device
        Tensor._next_ptr += 0x1000
        self._ptr = Tensor._next_ptr

    # ---- 形状与标识 ----
    @property
    def shape(self):
        return self._shape

    def numel(self):
        return len(self._data)

    def element_size(self):
        return 8

    def dim(self):
        return len(self._shape)

    def data_ptr(self):
        return self._ptr

    def __len__(self):
        return self._shape[0]

    # ---- 取值 ----
    def __getitem__(self, idx):
        if isinstance(idx, int):
            return self._data[idx]
        if isinstance(idx, slice):
            a, b, _ = idx.indices(self._shape[0])
            return Tensor(self._data[a:b], dtype=self.dtype, device=self.device)
        if isinstance(idx, tuple) and len(idx) == 2 and self.dim() == 2:
            rows, cols = idx
            assert isinstance(rows, slice) and isinstance(cols, slice) and cols == slice(None)
            a, b, _ = rows.indices(self._shape[0])
            c = self._shape[1]
            return Tensor(self._data[a * c : b * c], (b - a, c), self.dtype, self.device)
        raise TypeError(f"Tensor mock does not support index {idx!r}")

    def tolist(self):
        return self._data.tolist()

    def item(self):
        assert len(self._data) == 1
        return self._data[0]

    def any(self):
        return any(self._data)

    # ---- 拷贝与设备迁移 ----
    def to(self, target=None, non_blocking=False):
        if isinstance(target, _Dtype):
            if target.name == self.dtype:
                return self
            return Tensor(self._data, self._shape, target.name, self.device)
        if isinstance(target, str) and target != self.device:
            if _C is not None:
                _C.hit("h2d_copy")
            return Tensor(self._data, self._shape, self.dtype, target)
        if target is None:
            return self
        raise TypeError(f"Tensor mock 不支持 .to({target!r})")

    def cpu(self):
        return self.to("cpu")

    def pin_memory(self):
        if _C is not None:
            _C.hit("pin_memory")
        return self

    def clone(self):
        return Tensor(self._data, self._shape, self.dtype, self.device)

    def contiguous(self):
        return self

    def new_ones(self, n):
        return Tensor([1] * n, dtype=self.dtype, device=self.device)

    def new_zeros(self, shape):
        if isinstance(shape, int):
            shape = (shape,)
        return Tensor([0] * math.prod(shape), shape, self.dtype, self.device)

    def __repr__(self):
        return f"Tensor(shape={self._shape}, dtype={self.dtype}, device={self.device})"


class Stream:
    __slots__ = ("sid",)

    def __init__(self):
        self.sid = id(self)

    def synchronize(self):
        _C.hit("stream_sync")


class Event:
    __slots__ = ("eid",)

    def __init__(self):
        self.eid = id(self)

    def wait(self, stream):
        _C.hit("event_wait")

    def reset(self, stream):
        _C.hit("event_reset")

    def record(self, stream):
        _C.hit("event_record")
        if _C.trace is not None:
            _C.trace.append(("record", self.eid))

    def synchronize(self):
        _C.hit("event_sync")


class ExternalEvent(Event):
    __slots__ = ()


class NPUGraph:
    def __init__(self):
        self.gid = id(self)

    def capture_begin(self, pool=None, capture_error_mode="global"):
        _C.hit("capture_begin")

    def capture_end(self):
        _C.hit("capture_end")

    def replay(self):
        _C.hit("replay")
        if _C.trace is not None:
            _C.trace.append(("replay", self.gid))


class _StreamScope:
    __slots__ = ("stream",)

    def __init__(self, stream):
        self.stream = stream

    def __enter__(self):
        _C.hit("stream_scope_enter")
        return self.stream

    def __exit__(self, *exc):
        _C.hit("stream_scope_exit")
        return False


class _GraphScope:
    __slots__ = ("graph",)

    def __init__(self, graph):
        self.graph = graph

    def __enter__(self):
        return self.graph

    def __exit__(self, *exc):
        return False


# ---- torch_npu 跨界函数：签名与真实接口一致 ----
def graph_task_group_begin(stream):
    _C.hit("task_group_begin")
    if _C.trace is not None:
        _C.trace.append(("group_begin",))


def graph_task_group_end(stream):
    _C.hit("task_group_end")
    handle = object()
    if _C.trace is not None:
        _C.trace.append(("group_end", id(handle)))
    return handle


def graph_task_update_begin(stream, handle):
    _C.hit("update_begin")
    if _C.trace is not None:
        _C.trace.append(("begin", id(handle)))


def graph_task_update_end(stream):
    _C.hit("update_end")
    if _C.trace is not None:
        _C.trace.append(("end",))


def _fia_out(
    *,
    query,
    key,
    value,
    atten_mask,
    block_table,
    input_layout,
    block_size,
    actual_seq_lengths,
    actual_seq_lengths_kv,
    num_key_value_heads,
    num_heads,
    pre_tokens,
    next_tokens,
    scale,
    sparse_mode,
    workspace,
    out,
    **extra,
):
    """torch_npu.npu_fused_infer_attention_score.out 的替身：17 个显式参数 + 扩展参数。"""
    _C.hit("op_fia")
    if _C.trace is not None:
        _C.trace.append(("op", "fia", _trace_frame(locals())))
    return out


def _fiav2_out(
    *,
    query,
    key,
    value,
    atten_mask,
    block_table,
    input_layout,
    block_size,
    actual_seq_qlen,
    actual_seq_kvlen,
    num_key_value_heads,
    num_query_heads,
    sparse_mode,
    pre_tokens,
    next_tokens,
    softmax_scale,
    learnable_sink,
    workspace,
    out,
    **extra,
):
    _C.hit("op_fia_v2")
    return out


def _pa(
    *,
    query,
    key_cache,
    value_cache,
    num_kv_heads,
    num_heads,
    scale_value,
    block_table,
    context_lens,
    out,
    workspace,
    **extra,
):
    """torch_npu._npu_paged_attention 的替身：10 个显式参数。"""
    _C.hit("op_pa")
    if _C.trace is not None:
        _C.trace.append(("op", "pa", _trace_frame(locals())))
    return out


def _trace_frame(frame):
    """按实参顺序记录一次算子调用的全部关键字：显式形参在前，扩展参数在后。"""
    extra = frame.get("extra", {})
    items = [(k, _token(v)) for k, v in frame.items() if k != "extra"]
    items.extend((k, _token(v)) for k, v in extra.items())
    return tuple(items)


def _fia_get_max_workspace(**kwargs):
    _C.hit("ws_query_fia")
    return Tensor([0], device="npu")


def _fiav2_get_max_workspace(**kwargs):
    _C.hit("ws_query_fia_v2")
    return Tensor([0], device="npu")


def _pa_get_workspace(**kwargs):
    _C.hit("pa_get_workspace")
    ws = Tensor([0], device="npu")
    if _C.trace is not None:
        _C.trace.append(("pa_ws", _token(ws)))
    return ws


class _Op:
    """带 .out 变体的算子命名空间，对应 torch_npu.npu_fused_infer_attention_score 这种对象。"""

    __slots__ = ("out",)

    def __init__(self, out_fn):
        self.out = out_fn

    def __call__(self, *args, **kwargs):
        raise AssertionError("图下发路径只应通过 .out 变体调用算子")


def cat(tensors, dim=0):
    assert dim == 0
    data = array.array("q")
    for t in tensors:
        data.extend(t._data)
    shape = (len(data),) if tensors[0].dim() == 1 else (sum(t.shape[0] for t in tensors), tensors[0].shape[1])
    return Tensor(data, shape, tensors[0].dtype, tensors[0].device)


def _dtype(name):
    return _Dtype(name)


class _Dtype:
    __slots__ = ("name",)

    def __init__(self, name):
        self.name = name

    def __repr__(self):
        return f"torch.{self.name}"


class _Missing:
    """替身 torch 没有实现的属性（例如 torch.dtype、torch.arange）的占位对象。

    被测源码在类体和函数签名里写 `dtype: torch.dtype` 这类标注；Python 3.10+ 不加 `from __future__ import annotations` 时，
    标注在 import 那一刻就要求值，所以 `torch.dtype` 必须取得到。占位对象只能被"取到、存起来"：
    一旦被调用或再取属性（也就是真的想在运行中使用它），立刻报错，不会悄悄混进 ⑤ 路径的调用里。"""

    __slots__ = ("_name",)

    def __init__(self, name):
        self._name = name

    def __repr__(self):
        return f"<替身 torch 没有实现 {self._name}>"

    def __call__(self, *args, **kwargs):
        raise AttributeError(f"替身 torch 没有实现 {self._name}（只能出现在 import 时求值的标注里）")

    def __getattr__(self, item):
        return _Missing(f"{self._name}.{item}")   # 标注里会连着取：torch_npu._C._NPUTaskGroupHandle；真正调用时才报错


class _TorchStub(types.ModuleType):
    """torch / torch_npu / torch.npu 的替身模块：install() 里显式设置过的属性照常；没有设置的返回 _Missing 占位（见 _Missing 的说明）。"""

    def __getattr__(self, name):
        if name.startswith("__"):
            raise AttributeError(name)
        sub = sys.modules.get(self.__name__ + "." + name)
        if sub is not None:
            return sub   # 已注册的子模块（torch.nn 等）：import 机制和源码里的标注（如 layer: torch.nn.Module）都从这里取
        return _Missing(f"{self.__name__}.{name}")


def install(counts):
    """把替身模块注册进 sys.modules，让 vendored 的 main 源码可以原样 import。"""
    global _C
    _C = counts
    torch = _TorchStub("torch")
    torch.Tensor = Tensor
    for name in ("int8", "int16", "int32", "int64", "float16", "bfloat16", "float32", "bool"):
        setattr(torch, name, _dtype(name))
    torch.cat = cat
    torch.triu = lambda t, diagonal=0: t
    torch.device = lambda name: str(name)
    torch.ones = lambda *shape: Tensor([1] * math.prod(shape), shape, dtype="float32")
    torch.zeros = lambda *shape: Tensor([0] * math.prod(shape), shape, dtype="float32")
    torch.get_default_device = lambda: "npu"

    npu = _TorchStub("torch.npu")
    npu.NPUGraph = NPUGraph
    npu.Stream = Stream
    npu.Event = Event
    npu.ExternalEvent = ExternalEvent
    _current = Stream()
    npu.current_stream = lambda: _current
    npu.stream = _StreamScope
    npu.graph = _GraphScope
    npu.graph_task_group_begin = graph_task_group_begin
    npu.graph_task_group_end = graph_task_group_end
    npu.graph_task_update_begin = graph_task_update_begin
    npu.graph_task_update_end = graph_task_update_end
    npu.synchronize = lambda: _C.hit("device_sync")
    torch.npu = npu

    torch_npu = _TorchStub("torch_npu")
    torch_npu._npu_fused_infer_attention_score_get_max_workspace = _fia_get_max_workspace
    torch_npu._npu_fused_infer_attention_score_v2_get_max_workspace = _fiav2_get_max_workspace
    torch_npu._npu_paged_attention_get_workspace = _pa_get_workspace
    torch_npu._npu_paged_attention = _pa
    torch_npu.npu_fused_infer_attention_score = _Op(_fia_out)
    torch_npu.npu_fused_infer_attention_score_v2 = _Op(_fiav2_out)

    # vllm.logger：debug_once 是带去重集合的包装，这里保留同样的调用形状。
    class _Logger:
        __slots__ = ("_seen",)

        def __init__(self):
            self._seen = set()

        def debug_once(self, msg, *args):
            if msg in self._seen:
                return
            self._seen.add(msg)

        info_once = debug_once
        warning_once = debug_once
        debug = staticmethod(lambda *a, **k: None)
        info = debug
        warning = debug

    vllm = types.ModuleType("vllm")
    vllm_logger = types.ModuleType("vllm.logger")
    vllm_logger.logger = _Logger()
    vllm.logger = vllm_logger

    def weak_ref_tensors(obj):
        if isinstance(obj, dict):
            return {k: weak_ref_tensors(v) for k, v in obj.items()}
        if isinstance(obj, list):
            return [weak_ref_tensors(v) for v in obj]
        if isinstance(obj, tuple):
            return tuple(weak_ref_tensors(v) for v in obj)
        return obj

    va = types.ModuleType("vllm_ascend")
    va.__path__ = []
    va_utils = types.ModuleType("vllm_ascend.utils")
    va_utils.weak_ref_tensors = weak_ref_tensors
    va_comp = types.ModuleType("vllm_ascend.compilation")
    va_comp.__path__ = []
    va.utils = va_utils
    va.compilation = va_comp

    for name, mod in (
        ("torch", torch),
        ("torch.npu", npu),
        ("torch_npu", torch_npu),
        ("vllm", vllm),
        ("vllm.logger", vllm_logger),
        ("vllm_ascend", va),
        ("vllm_ascend.utils", va_utils),
        ("vllm_ascend.compilation", va_comp),
    ):
        sys.modules[name] = mod
    if _BACKEND is not None:  # 装了真实 ACL 后端时，新模块对象要重新包一层（见文件末尾的 attach）
        attach(_BACKEND)
    return types.SimpleNamespace(torch=torch, torch_npu=torch_npu, npu=npu)


CROSSING_LABELS = {
    "op_fia": "npu_fused_infer_attention_score.out（每层 1 次）",
    "op_fia_v2": "npu_fused_infer_attention_score_v2.out（每层 1 次）",
    "op_pa": "_npu_paged_attention（每层 1 次）",
    "update_begin": "graph_task_update_begin（每层 1 次）",
    "update_end": "graph_task_update_end（每层 1 次）",
    "event_record": "event.record（每层 1 次）",
    "replay": "graph.replay（每步 1 次）",
    "stream_sync": "current_stream().synchronize（每步 1 次）",
    "pa_get_workspace": "_npu_paged_attention_get_workspace（每个 workspace 键 1 次）",
    "h2d_copy": ".to(device)（主机到设备拷贝）",
    "pin_memory": "pin_memory()",
    "stream_scope_enter": "with torch.npu.stream(update_stream) 进入（每步 1 次）",
    "stream_scope_exit": "with torch.npu.stream(update_stream) 退出（每步 1 次）",
}


# --------------------------------------------------------------------------------------
# 可选：真实 ACL 后端（dispatch_ab_mock/acl_backend.py）。默认 _BACKEND 为 None，上面的替身一个都不换，
# 热路径上也没有任何额外判断。只有在鲲鹏 920 + HDK + CANN + 有卡的机器上，用 run_ab.py --acl-backend 才会 attach。
# --------------------------------------------------------------------------------------
_BACKEND = None
_ATTACHED = []  # ((持有者, 属性名, 原值), ...)，detach 时原样换回


def _wrapped(name, fn, handler, count_check=False, nbytes_from_self=False):
    """包装一个替身：先原样调用替身（计数、轨迹、返回值都不变），再让后端按映射发一次真实调用。

    handler 是后端 handler(name) 在 attach 时绑好的闭包（内部已含计数与动作），热路径上不再查映射。
    count_check=True 时只在替身确实记了一次名为 name 的跨界计数后才发（Tensor.to 只在设备迁移时计数，改 dtype 不算）。
    后端出错就让异常往上抛，不静默吞掉。
    """
    if count_check:
        def wrapper(*args, **kwargs):
            calls = _C.calls if _C is not None else {}
            before = calls.get(name, 0)
            ret = fn(*args, **kwargs)
            if calls.get(name, 0) != before:
                handler(kwargs, args[0].numel() * args[0].element_size() if args else None)
            return ret
    elif nbytes_from_self:
        def wrapper(*args, **kwargs):
            ret = fn(*args, **kwargs)
            handler(kwargs, args[0].numel() * args[0].element_size() if args else None)
            return ret
    else:
        def wrapper(*args, **kwargs):
            ret = fn(*args, **kwargs)
            handler(kwargs, None)
            return ret
    return wrapper


def attach(backend):
    """把"向设备发调用"的替身换成包装（见 _wrapped），并把 backend 记为当前后端。

    只替换 sys.modules 里 torch.npu / torch_npu 的模块属性和几个类方法；被测源码是运行时按属性取函数的，
    所以之后才 import 的源码也会走包装。必须在 install() 之后调用；install() 再次执行时会自动重新包装。
    重复 attach 会先还原再重新包装，不会套两层。返回 backend。
    """
    global _BACKEND
    detach()
    npu, torch_npu = sys.modules.get("torch.npu"), sys.modules.get("torch_npu")
    if npu is None or torch_npu is None:
        raise RuntimeError("mock_npu.attach() 之前要先 mock_npu.install(counts)")
    _BACKEND = backend
    # 计数名, 持有者, 属性名, 方式：""=替身一定计数，直接发；"count"=只在替身计数时发；"self"=字节数取 self
    targets = [
        ("update_begin", npu, "graph_task_update_begin", ""),
        ("update_end", npu, "graph_task_update_end", ""),
        ("task_group_begin", npu, "graph_task_group_begin", ""),
        ("task_group_end", npu, "graph_task_group_end", ""),
        ("device_sync", npu, "synchronize", ""),
        ("op_pa", torch_npu, "_npu_paged_attention", ""),
        ("pa_get_workspace", torch_npu, "_npu_paged_attention_get_workspace", ""),
        ("ws_query_fia", torch_npu, "_npu_fused_infer_attention_score_get_max_workspace", ""),
        ("ws_query_fia_v2", torch_npu, "_npu_fused_infer_attention_score_v2_get_max_workspace", ""),
        ("op_fia", torch_npu.npu_fused_infer_attention_score, "out", ""),
        ("op_fia_v2", torch_npu.npu_fused_infer_attention_score_v2, "out", ""),
        ("event_record", Event, "record", ""),
        ("event_wait", Event, "wait", ""),
        ("event_reset", Event, "reset", ""),
        ("event_sync", Event, "synchronize", ""),
        ("stream_sync", Stream, "synchronize", ""),
        ("replay", NPUGraph, "replay", ""),
        ("h2d_copy", Tensor, "to", "count"),
        ("pin_memory", Tensor, "pin_memory", ""),
    ]
    for name, owner, attr, how in targets:
        handler = backend.handler(name)  # 没有映射的计数名返回 None：不包装，和原来一样
        if handler is None:
            continue
        original = getattr(owner, attr)
        _ATTACHED.append((owner, attr, original))
        setattr(owner, attr, _wrapped(name, original, handler, how == "count", how == "self"))
    return backend


def detach():
    """还原 attach 换掉的全部函数 / 方法，并清掉当前后端。没 attach 过时什么都不做。"""
    global _BACKEND
    for owner, attr, original in reversed(_ATTACHED):
        setattr(owner, attr, original)
    _ATTACHED.clear()
    _BACKEND = None
