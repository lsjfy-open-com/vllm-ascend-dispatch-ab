#!/usr/bin/env python3
"""载入 vllm-ascend **v0.23.0** 的 ⑤ 图参数更新老路径源码，供 acl/run_023_ab.py 做 A/B。

0.23 没有 compilation/updatable_graph.py。⑤ 走的是 attention/attention_v1.py 的
AscendAttentionBackendImpl.update_graph_params，由 NPUModelRunner._update_full_graph_params_if_needed →
compilation/acl_graph.py 的 update_full_graph_params 调用（按"捕获到的算子个数"逐层循环，不是按 num_tokens）。

被测源码原样 import，不改一个字节：
  - --source vendored   从 source_v0.23.0/ 加载（SOURCES.json 逐文件 sha256 校验；等同 A，CI 和本机都能跑）
  - --source-dir DIR    从任意一份 vllm_ascend 目录树加载（DIR/vllm_ascend/attention/attention_v1.py 必须存在）。
                        不做 sha256 校验，只记录每个文件的 sha256 —— 用来加载打过补丁的 B
  - --source installed  不 vendored：取当前 sys.path 上第一份 vllm_ascend（容器里用；PYTHONPATH 指向 B 的覆盖层时命中的就是 B）。
                        本机没有安装时明确报"需要容器"

只替换 torch / torch_npu / vllm.* / vllm_ascend 的辅助模块这一层（按 v0.23.0 的 import 写最小 stub），
设备调用走 dispatch_ab_mock/mock_npu.py 的替身：只计数、不碰卡。

Python 3.9（开发模式，结果不可汇报）：0.23 的源文件没有 `from __future__ import annotations`，类体里的
`torch.Tensor | None` 在 3.10+ 才能求值。开发模式下只在编译时于文件最前面加这一行，源文件本身不动；
输出里会带 dev_mode 标记。

用法：
    python3 dispatch_ab_mock/src_v023.py --verify          # 只校验 source_v0.23.0/ 的 sha256（逐字节；含 platform.py 和 vllm/config/vllm.py）
    python3 dispatch_ab_mock/src_v023.py --selftest        # 本机：vendored 加载 + 关键符号 + 结构断言
"""
import argparse
import ast
import dataclasses
import enum
import hashlib
import importlib
import importlib.abc
import importlib.machinery
import importlib.util
import json
import sys
import types
import typing
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
if str(HERE) in sys.path[1:]:
    sys.path.remove(str(HERE))

SOURCE = HERE / "source_v0.23.0"
VERSION = "0.23.0"
PKG = "vllm_ascend"
V1_MODULE = "vllm_ascend.attention.attention_v1"
GRAPH_MODULE = "vllm_ascend.compilation.acl_graph"
DEV_PY39 = sys.version_info < (3, 10)

# load() 返回的命名空间里必须有的符号（run_023_ab.py 依赖）
REQUIRED = (
    "AscendAttentionBackend", "AscendAttentionBackendImpl", "AscendAttentionMetadataBuilder",
    "AscendMetadata", "AscendAttentionState", "AscendCommonAttentionMetadata",
    "ACLGraphWrapper", "ACLGraphEntry", "update_full_graph_params", "get_graph_params", "set_graph_params",
    "GraphParams",
)
# --source installed / --source-dir 时记录 sha256 的文件：⑤ 路径的 4 个 + platform.py（捕获规格；acl/check_capture_ladder.py 的依据，
# 容器里记下它的 sha256 就能看出镜像里的 platform.py 是不是 tag v0.23.0 的原文）
VENDORED = ("vllm_ascend/attention/attention_v1.py", "vllm_ascend/attention/utils.py",
            "vllm_ascend/attention/attention_mask.py", "vllm_ascend/compilation/acl_graph.py", "vllm_ascend/platform.py")


# --------------------------------------------------------------------------------------
# 源码校验
# --------------------------------------------------------------------------------------
def sha256_file(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def load_manifest(source=SOURCE):
    return json.loads((Path(source) / "SOURCES.json").read_text(encoding="utf-8"))


def verify_sources(manifest=None, source=SOURCE):
    """逐字节核对 source/ 下的文件和 SOURCES.json；返回不一致的文件列表（空 = 通过）。"""
    manifest = manifest or load_manifest(source)
    base = Path(source)
    bad = []
    for e in manifest["files"]:
        p = base / e["local"]
        if not p.is_file() or sha256_file(p) != e["sha256"]:
            bad.append(e["local"])
    return bad


def tree_digest(root):
    """{相对路径: sha256}：一份 vllm_ascend 目录树下全部 .py（记录 B 实际加载了什么）。"""
    root = Path(root)
    out = {}
    for p in sorted(root.rglob("*.py")):
        if "__pycache__" in p.parts:
            continue
        out[p.relative_to(root).as_posix()] = sha256_file(p)
    return out


def source_dir_digest(source_dir):
    """--source-dir / --source installed 时只记录 ⑤ 路径相关文件的 sha256。"""
    pkg = Path(source_dir) / PKG
    out = {}
    for rel in VENDORED + ("vllm_ascend/worker/model_runner_v1.py",):
        p = pkg / rel
        if p.is_file():
            out[rel] = sha256_file(p)
    return out


# --------------------------------------------------------------------------------------
# vllm.* 的最小 stub（按 v0.23.0 的 import）
# --------------------------------------------------------------------------------------
class AttentionType(str, enum.Enum):
    DECODER = "decoder"
    ENCODER = "encoder"
    ENCODER_DECODER = "encoder-decoder"
    MAMBA = "mamba"


class AttentionCGSupport(enum.Enum):
    ALWAYS = 3
    UNIFORM_BATCH = 2
    UNIFORM_SINGLE_TOKEN_DECODE = 1
    NEVER = 0


class AttentionBackendEnum(enum.Enum):
    FLASH_ATTN = "FLASH_ATTN"
    CUSTOM = "CUSTOM"


class CUDAGraphMode(enum.Enum):
    NONE = 0
    PIECEWISE = 1
    FULL = 2
    FULL_DECODE_ONLY = (FULL, NONE)
    FULL_AND_PIECEWISE = (FULL, PIECEWISE)

    def decode_mode(self):
        return CUDAGraphMode(self.value[0]) if self.separate_routine() else self

    def separate_routine(self):
        return isinstance(self.value, tuple)

    def has_full_cudagraphs(self):
        return self in (CUDAGraphMode.FULL, CUDAGraphMode.FULL_DECODE_ONLY, CUDAGraphMode.FULL_AND_PIECEWISE)


class AscendDeviceType(enum.Enum):
    A2 = 0
    A3 = 1
    _310P = 2
    A5 = 3


@dataclasses.dataclass
class CommonAttentionMetadata:
    """vllm.v1.attention.backend.CommonAttentionMetadata（v0.23.0）的字段，原样顺序。"""

    query_start_loc: object = None
    query_start_loc_cpu: object = None
    seq_lens: object = None
    num_reqs: int = 0
    num_actual_tokens: int = 0
    max_query_len: int = 0
    max_seq_len: int = 0
    block_table_tensor: object = None
    slot_mapping: object = None
    causal: bool = True
    logits_indices_padded: object = None
    num_logits_indices: int = None
    encoder_seq_lens: object = None
    encoder_seq_lens_cpu: object = None
    dcp_local_seq_lens: object = None
    dcp_local_seq_lens_cpu: object = None
    positions: object = None
    is_prefilling: object = None
    seq_lens_cpu_upper_bound: object = None
    _seq_lens_cpu: object = None
    _num_computed_tokens_cpu: object = None


@dataclasses.dataclass
class CachedRequestData:
    """vllm.v1.core.sched.output.CachedRequestData（v0.23.0）：decode 步里已在跑的请求。"""

    req_ids: list = None
    resumed_req_ids: set = None
    new_token_ids: list = None
    all_token_ids: dict = None
    new_block_ids: list = None
    num_computed_tokens: list = None
    num_output_tokens: list = None


@dataclasses.dataclass
class SchedulerOutput:
    """vllm.v1.core.sched.output.SchedulerOutput（v0.23.0）的字段。③ build 的输入由它 + 输入批的块表折算而来。"""

    scheduled_new_reqs: list = dataclasses.field(default_factory=list)
    scheduled_cached_reqs: CachedRequestData = None
    num_scheduled_tokens: dict = dataclasses.field(default_factory=dict)
    total_num_scheduled_tokens: int = 0
    scheduled_spec_decode_tokens: dict = dataclasses.field(default_factory=dict)
    scheduled_encoder_inputs: dict = dataclasses.field(default_factory=dict)
    num_common_prefix_blocks: list = dataclasses.field(default_factory=list)
    finished_req_ids: set = dataclasses.field(default_factory=set)
    free_encoder_mm_hashes: list = dataclasses.field(default_factory=list)
    preempted_req_ids: set = None
    has_structured_output_requests: bool = False
    pending_structured_output_tokens: bool = False
    num_invalid_spec_tokens: dict = None
    kv_connector_metadata: object = None
    ec_connector_metadata: object = None
    new_block_ids_to_zero: list = None


@dataclasses.dataclass(frozen=True)
class BatchDescriptor:
    """vllm.forward_context.BatchDescriptor：ACLGraphWrapper 用它当字典键，所以要可哈希。"""

    num_tokens: int
    num_reqs: int = None
    uniform: bool = False
    has_lora: bool = False
    num_active_loras: int = 0


class _GraphOptions:
    """vllm.compilation.cuda_graph.CUDAGraphOptions 的替身：ACLGraphWrapper.__init__ / __call__ 读到的字段。"""

    def __init__(self):
        self.debug_log_enable = False
        self.gc_disable = True
        self.weak_ref_output = True


class _Counter:
    num_cudagraph_captured = 0


_T = typing.TypeVar("_T")


class AttentionMetadataBuilder(typing.Generic[_T]):
    """vllm.v1.attention.backend.AttentionMetadataBuilder 的替身：可下标（AttentionMetadataBuilder[AscendMetadata]）、可继承。"""

    def __init__(self, kv_cache_spec, layer_names, vllm_config, device):
        self.kv_cache_spec = kv_cache_spec
        self.layer_names = layer_names
        self.vllm_config = vllm_config
        self.device = device


class AttentionImpl:
    """vllm.v1.attention.backend.AttentionImpl 的替身。"""

    def __init__(self, num_heads=None, head_size=None, scale=None, num_kv_heads=None, alibi_slopes=None,
                 sliding_window=None, kv_cache_dtype=None, logits_soft_cap=None, attn_type=None, **kwargs):
        pass

    def process_weights_after_loading(self, act_dtype):
        pass


class _Platform:
    device_type = "npu"

    @staticmethod
    def get_global_graph_pool():
        return None


class _ExtraCtx:
    """vllm_ascend.ascend_forward_context._EXTRA_CTX 的替身：⑤ 分支选择只看这几个字段。"""

    def __init__(self):
        self.is_draft_model = False
        self.is_draft_model_prefill = False
        self.sinks = None
        self.capturing = False


class _AscendConfig:
    """vllm_ascend.ascend_config.VllmAscendConfig 的替身：⑤ 只读 pa_shape_list（上游默认 []，PA 靠 additional_config 开）。"""

    def __init__(self):
        self.pa_shape_list = []


_CURRENT_VLLM_CONFIG = None       # get_current_vllm_config() 的返回值（make_vllm_config 造）
_EXTRA_CTX = _ExtraCtx()
_ASCEND_CONFIG = _AscendConfig()
_DEVICE_TYPE = AscendDeviceType.A3


def get_current_vllm_config():
    if _CURRENT_VLLM_CONFIG is None:
        raise RuntimeError("还没有 vllm_config：先 src_v023.make_vllm_config(...) 再 set_current_vllm_config(...)")
    return _CURRENT_VLLM_CONFIG


def set_current_vllm_config(cfg):
    global _CURRENT_VLLM_CONFIG
    _CURRENT_VLLM_CONFIG = cfg


def set_ascend_device_type(dt):
    global _DEVICE_TYPE
    _DEVICE_TYPE = dt


def singleton(cls):
    """vllm_ascend.utils.singleton：每个类一个实例（AttentionMaskBuilder 用）。"""
    instances = {}

    def get_instance(*args, **kwargs):
        if cls not in instances:
            instances[cls] = cls(*args, **kwargs)
        return instances[cls]

    return get_instance


def weak_ref_tensors(obj):
    """vllm_ascend.utils.weak_ref_tensors：替身里张量本来就是轻量对象，原样返回。"""
    if isinstance(obj, dict):
        return {k: weak_ref_tensors(v) for k, v in obj.items()}
    if isinstance(obj, list):
        return [weak_ref_tensors(v) for v in obj]
    if isinstance(obj, tuple):
        return tuple(weak_ref_tensors(v) for v in obj)
    return obj


def _mod(name, package=False, **attrs):
    # torch.* 的替身用 mock_npu._TorchStub：0.23 源码类体 / 签名里的标注（如 layer: torch.nn.Module）在 Python 3.10+ 导入时就要求值，
    # 没有实现的属性返回占位对象（被调用才报错）。vllm.* 的替身保持严格：缺属性立刻 AttributeError。
    import mock_npu
    m = mock_npu._TorchStub(name) if name.split(".")[0] in ("torch", "torch_npu") else types.ModuleType(name)
    m.__dict__.update(attrs)
    if package:
        m.__path__ = []
    sys.modules[name] = m
    return m


def install_stubs(counts):
    """安装 torch / torch_npu 替身和 vllm.* / vllm_ascend 辅助模块的 stub。返回命名空间。不注册 vllm_ascend 包本身。"""
    import mock_npu

    mods = mock_npu.install(counts)
    if "regex" not in sys.modules:  # attention_v1 的非 layer-aware FIA 分支首次会 import regex；本机用标准库 re 顶替
        sys.modules["regex"] = __import__("re")
    vllm = sys.modules["vllm"]
    vllm.__path__ = []
    torch = sys.modules["torch"]
    torch.__path__ = []  # utils.py 有 `import torch.nn.functional as F`：包替身要能解析子模块
    _mod("torch.nn", package=True)
    _mod("torch.nn.functional", pad=None)
    envs = _mod("vllm.envs", VLLM_USE_V2_MODEL_RUNNER=False, VLLM_LOGGING_LEVEL="INFO")
    _mod("vllm.config", package=True, VllmConfig=object, get_current_vllm_config=get_current_vllm_config, CUDAGraphMode=CUDAGraphMode)
    _mod("vllm.config.compilation", CUDAGraphMode=CUDAGraphMode)
    _mod("vllm.distributed", package=True, get_tensor_model_parallel_rank=lambda: 0, get_tensor_model_parallel_world_size=lambda: 1,
         get_pcp_group=lambda: types.SimpleNamespace(world_size=1))
    _mod("vllm.distributed.kv_transfer", get_kv_transfer_group=lambda: None, has_kv_transfer_group=lambda: False, is_v1_kv_transfer_group=lambda: False)
    _mod("vllm.utils", package=True)
    _mod("vllm.utils.math_utils", cdiv=lambda a, b: -(-a // b))
    _mod("vllm.utils.torch_utils", get_dtype_size=lambda dtype: {"float32": 4, "bfloat16": 2}.get(getattr(dtype, "name", str(dtype)), 2))
    for name in ("vllm.v1", "vllm.v1.attention", "vllm.v1.attention.backends", "vllm.v1.core", "vllm.v1.core.sched"):
        _mod(name, package=True)

    def register_backend(backend_type, backend_name):
        def deco(cls):
            return cls
        return deco

    _mod("vllm.v1.attention.backend", AttentionBackend=type("AttentionBackend", (), {}),
         AttentionCGSupport=AttentionCGSupport, AttentionImpl=AttentionImpl, AttentionLayer=type("AttentionLayer", (), {}),
         AttentionMetadataBuilder=AttentionMetadataBuilder, AttentionType=AttentionType, CommonAttentionMetadata=CommonAttentionMetadata)
    _mod("vllm.v1.attention.backends.registry", AttentionBackendEnum=AttentionBackendEnum, register_backend=register_backend)
    _mod("vllm.v1.attention.backends.utils", CommonAttentionMetadata=CommonAttentionMetadata)
    _mod("vllm.v1.core.sched.output", SchedulerOutput=SchedulerOutput, CachedRequestData=CachedRequestData)
    _mod("vllm.v1.kv_cache_interface", AttentionSpec=type("AttentionSpec", (), {}), CrossAttentionSpec=type("CrossAttentionSpec", (), {}))
    comp = _mod("vllm.compilation", package=True)
    comp.counter = _mod("vllm.compilation.counter", compilation_counter=_Counter())
    comp.monitor = _mod("vllm.compilation.monitor", validate_cudagraph_capturing_enabled=lambda: None)
    _mod("vllm.compilation.cuda_graph", CUDAGraphOptions=_GraphOptions)
    _fwd = {"_ctx": None}

    def set_forward_context(attn_metadata, vllm_config, cudagraph_runtime_mode=None, batch_descriptor=None):
        """vllm.forward_context.set_forward_context 的替身：ACLGraphWrapper.__call__ 通过 get_forward_context() 取这两个字段。"""
        _fwd["_ctx"] = types.SimpleNamespace(attn_metadata=attn_metadata, capturing=False, cudagraph_runtime_mode=cudagraph_runtime_mode,
                                             batch_descriptor=batch_descriptor)

    def get_forward_context():
        if _fwd["_ctx"] is None:
            raise RuntimeError("还没有 forward_context：先 set_forward_context(...)")
        return _fwd["_ctx"]

    _mod("vllm.forward_context", BatchDescriptor=BatchDescriptor, ForwardContext=object, set_forward_context=set_forward_context,
         get_forward_context=get_forward_context)
    _mod("vllm.platforms", current_platform=_Platform())

    # ---- vllm_ascend 的辅助模块（被 attention_v1 / utils / attention_mask / acl_graph import，但不在 ⑤ 路径上）----
    va = sys.modules["vllm_ascend"]
    va.__path__ = []  # 由 register_package() 指向真正的目录
    va.__version__ = VERSION
    va_utils = sys.modules["vllm_ascend.utils"]
    va_utils.__dict__.update(singleton=singleton, weak_ref_tensors=weak_ref_tensors, AscendDeviceType=AscendDeviceType,
                             get_ascend_config=lambda: _ASCEND_CONFIG, get_ascend_device_type=lambda: _DEVICE_TYPE,
                             is_pd_decode_recompute_scheduler_enabled=lambda vllm_config=None: False)
    _mod("vllm_ascend.device", package=True)
    _mod("vllm_ascend.device.utils", FIA_TND_LARGE_HEAD_FALLBACK_HEAD_SIZE=512)
    _mod("vllm_ascend.device.device_op", DeviceOperator=types.SimpleNamespace())
    _mod("vllm_ascend.ops", package=True)
    _mod("vllm_ascend.ops.flashcomm2_oshard_manager",
         flashcomm2_oshard_manager=types.SimpleNamespace(flashcomm2_oshard_enable=lambda: False, post_process_after_loading=lambda: None))
    _mod("vllm_ascend.memcache_comm_fence", record_attention_compute_start=lambda *a, **k: None)
    _mod("vllm_ascend.worker", package=True)
    _mod("vllm_ascend.worker.kvcomp_utils", KVCompMetaData=type("KVCompMetaData", (), {}))
    _mod("vllm_ascend.platform", ModelConfig=type("ModelConfig", (), {}))
    _mod("vllm_ascend.ascend_forward_context", _EXTRA_CTX=_EXTRA_CTX)
    if "vllm_ascend.attention.context_parallel" not in sys.modules:
        _mod("vllm_ascend.attention.context_parallel", package=True)
    sys.modules["vllm_ascend.attention.context_parallel"].__dict__.setdefault(
        "common_cp", _mod("vllm_ascend.attention.context_parallel.common_cp",
                          AscendMetadataForDecode=type("AscendMetadataForDecode", (), {}), AscendMetadataForPrefill=type("AscendMetadataForPrefill", (), {})))
    if "vllm_ascend.attention.kvcomp_attn" not in sys.modules:
        _mod("vllm_ascend.attention.kvcomp_attn", package=True)
    sys.modules["vllm_ascend.attention.kvcomp_attn"].__dict__.setdefault(
        "attention_utils", _mod("vllm_ascend.attention.kvcomp_attn.attention_utils",
                                get_kvcomp_decode_params=lambda *a, **k: (_ for _ in ()).throw(AssertionError("kvcomp 路径不在夹具内")),
                                is_enable_hamming_sparse=lambda: False, reshape_and_cache_kvcomp=lambda *a, **k: None))
    mods.__dict__.update(vllm=vllm, envs=envs, CUDAGraphMode=CUDAGraphMode, BatchDescriptor=BatchDescriptor, SchedulerOutput=SchedulerOutput,
                CachedRequestData=CachedRequestData, AscendDeviceType=AscendDeviceType, extra_ctx=_EXTRA_CTX, ascend_config=_ASCEND_CONFIG,
                set_forward_context=set_forward_context)
    return mods


# --------------------------------------------------------------------------------------
# 3.9 开发模式：编译时在文件最前面补 `from __future__ import annotations`
# --------------------------------------------------------------------------------------
class _DevLoader(importlib.machinery.SourceFileLoader):
    def source_to_code(self, data, path):
        if DEV_PY39 and not data.startswith(b"from __future__ import annotations"):
            data = b"from __future__ import annotations\n" + data
        return super().source_to_code(data, path)


class _DevFinder(importlib.abc.MetaPathFinder):
    """只接管 vllm_ascend.attention.* / vllm_ascend.compilation.* 两个子树。"""

    def find_spec(self, fullname, path=None, target=None):
        if not (fullname.startswith("vllm_ascend.attention") or fullname.startswith("vllm_ascend.compilation")):
            return None
        spec = importlib.machinery.PathFinder.find_spec(fullname, path)
        if spec is not None and isinstance(spec.loader, importlib.machinery.SourceFileLoader):
            spec.loader = _DevLoader(fullname, spec.origin)
        return spec


def register_package(source, source_dir=None):
    """把 sys.modules["vllm_ascend"] 指到一份目录树：vendored / --source-dir / installed（sys.path 上第一份）。"""
    if source == "installed":
        for entry in sys.path:
            cand = Path(entry) / PKG / "__init__.py" if entry else Path.cwd() / PKG / "__init__.py"
            if cand.is_file():
                pkg_dir = cand.parent
                break
        else:
            raise SystemExit("--source installed 需要 sys.path 上有 vllm_ascend：本机没有安装，请在装了 vllm-ascend 0.23 的容器里跑")
    else:
        pkg_dir = Path(source_dir) / PKG if source == "dir" else Path(source_dir or SOURCE) / PKG
    if not (pkg_dir / "attention" / "attention_v1.py").is_file():
        raise SystemExit(f"{pkg_dir} 下没有 attention/attention_v1.py：--source-dir 要指向含 vllm_ascend/ 的那一层目录")
    # 只清掉"按源码文件加载"的模块（换源时重新 import）；没有 __file__ 的辅助 stub（utils / device / worker / context_parallel …）保留
    for name, mod in list(sys.modules.items()):
        if name.startswith(PKG + ".") and (getattr(mod, "__file__", None) or name in (PKG + ".attention", PKG + ".compilation")):
            del sys.modules[name]
    va = sys.modules[PKG]  # install_stubs() 里由 mock_npu.install 注册的包替身
    va.__version__ = VERSION
    va.__path__ = [str(pkg_dir)]
    comp = _mod(PKG + ".compilation")  # 上游 compilation/__init__.py 是空文件，这里不执行它
    comp.__path__ = [str(pkg_dir / "compilation")]
    if DEV_PY39 and not any(isinstance(f, _DevFinder) for f in sys.meta_path):
        sys.meta_path.insert(0, _DevFinder())
    return pkg_dir


# --------------------------------------------------------------------------------------
# 加载
# --------------------------------------------------------------------------------------
def load(source="vendored", source_dir=None, counts=None):
    """安装替身 + stub，原样 import 0.23 的两个模块，返回命名空间（含 REQUIRED 里的符号和夹具用的辅助对象）。"""
    sys.dont_write_bytecode = True
    if source not in ("vendored", "installed", "dir"):
        raise ValueError(f"source 只能是 vendored / installed / dir：{source!r}")
    if counts is None:
        import mock_npu
        counts = mock_npu.Counts()
    manifest = None
    if source == "vendored":
        manifest = load_manifest()
        bad = verify_sources(manifest)
        if bad:
            raise SystemExit("源码摘要不符，拒绝运行: " + ", ".join(bad))
    stubs = install_stubs(counts)
    pkg_dir = register_package(source, source_dir if source != "vendored" else None)
    v1 = importlib.import_module(V1_MODULE)
    graph = importlib.import_module(GRAPH_MODULE)
    for name in ("vllm_ascend.attention.utils", "vllm_ascend.attention.attention_mask"):
        importlib.import_module(name)
    ns = types.SimpleNamespace()
    ns.__dict__.update({k: getattr(v1, k) for k in REQUIRED if hasattr(v1, k)})
    ns.__dict__.update({k: getattr(graph, k) for k in REQUIRED if hasattr(graph, k)})
    missing = [k for k in REQUIRED if not hasattr(ns, k)]
    if missing:
        raise SystemExit(f"被测源码里缺少 {missing}：0.23 的结构可能和预期不同，需要更新夹具")
    ns.__dict__.update(
        torch=sys.modules["torch"], torch_npu=sys.modules["torch_npu"], npu=sys.modules["torch.npu"],
        v1=v1, graph=graph, manifest=manifest, source=source, pkg_dir=pkg_dir,
        CUDAGraphMode=stubs.CUDAGraphMode, BatchDescriptor=stubs.BatchDescriptor, SchedulerOutput=stubs.SchedulerOutput,
        CachedRequestData=stubs.CachedRequestData, AscendDeviceType=stubs.AscendDeviceType, extra_ctx=stubs.extra_ctx,
        ascend_config=stubs.ascend_config, set_forward_context=stubs.set_forward_context,
        get_forward_context=sys.modules["vllm.forward_context"].get_forward_context, set_current_vllm_config=set_current_vllm_config,
        AttentionSpec=sys.modules["vllm.v1.kv_cache_interface"].AttentionSpec, SWA_INT_MAX=v1.SWA_INT_MAX,
    )
    ns.v1_path = Path(v1.__file__)
    ns.graph_path = Path(graph.__file__)
    ns.update_graph_params_arity = unpack_arities(ns.v1_path)
    return ns


def unpack_arities(v1_path):
    """从 update_graph_params 源码读三个分支里 param 元组的解包长度（AST，不执行）。夹具据此构造捕获期 attn_params。"""
    tree = ast.parse(Path(v1_path).read_bytes())
    out = {}
    for node in ast.walk(tree):
        if isinstance(node, ast.FunctionDef) and node.name == "update_graph_params":
            for sub in ast.walk(node):
                if isinstance(sub, ast.Assign) and isinstance(sub.value, ast.Name) and sub.value.id == "param" \
                        and isinstance(sub.targets[0], ast.Tuple):
                    names = [e.id for e in sub.targets[0].elts if isinstance(e, ast.Name)]
                    out[len(names)] = names
    return out


# --------------------------------------------------------------------------------------
# 夹具配置：一个 layers 层模型、batch 个请求的 decode 步
# --------------------------------------------------------------------------------------
def make_vllm_config(op, batch, layers=36, max_model_len=40960, num_kv_heads=8, num_heads=32, head_size=128):
    """vllm_config 的替身（字段按 0.23 的 attention_v1 / utils / acl_graph 读到的）。op=pa 时模拟 FULL_DECODE_ONLY + pa_shape_list。"""
    mode = CUDAGraphMode.FULL_DECODE_ONLY if op == "pa" else CUDAGraphMode.FULL
    cfg = types.SimpleNamespace(
        model_config=types.SimpleNamespace(max_model_len=max_model_len, runner_type="generate", dtype="bfloat16", hf_config=None,
                                           hf_text_config=None),
        compilation_config=types.SimpleNamespace(cudagraph_mode=mode, cudagraph_capture_sizes=[batch]),
        scheduler_config=types.SimpleNamespace(enable_chunked_prefill=True, max_num_seqs=max(batch, 64)),
        speculative_config=None,
        parallel_config=types.SimpleNamespace(prefill_context_parallel_size=1, decode_context_parallel_size=1),
        kv_transfer_config=None, quant_config=None, cache_config=types.SimpleNamespace(block_size=128),
    )
    _ASCEND_CONFIG.pa_shape_list = [batch] if op == "pa" else []
    set_current_vllm_config(cfg)
    return cfg


def decode_step(api, rng, batch, num_blocks=256, max_blocks=64, block_size=128):
    """一个 decode 步的输入：SchedulerOutput 风格 + 输入批的块表 + 设备 / CPU 两侧的 seq_lens、query_start_loc。

    对应 0.23 的 NPUModelRunner._prepare_inputs：每个请求 1 个 token，seq_lens = 已算 token 数 + 1，
    query_start_loc = [0, 1, 2, …, batch]，块表每行 max_blocks 个块号。
    """
    T = api.torch.Tensor
    seq = [rng.randint(1, min(8192, max_model_len(api))) for _ in range(batch)]
    sched = api.SchedulerOutput(
        scheduled_cached_reqs=api.CachedRequestData(req_ids=[f"req-{i}" for i in range(batch)], resumed_req_ids=set(),
                                                    new_token_ids=[[1]] * batch, all_token_ids={},
                                                    new_block_ids=[None] * batch, num_computed_tokens=[s - 1 for s in seq],
                                                    num_output_tokens=[1] * batch),
        num_scheduled_tokens={f"req-{i}": 1 for i in range(batch)}, total_num_scheduled_tokens=batch)
    qsl = list(range(batch + 1))
    blocks = [[(i * 137 + j * 7 + rng.randint(0, 3)) % num_blocks for j in range(max_blocks)] for i in range(batch)]
    flat = [b for row in blocks for b in row]
    return types.SimpleNamespace(
        sched=sched, seq_lens_list=seq, qsl_cpu=qsl, blocks=blocks,
        query_start_loc_cpu=T(qsl), query_start_loc=T(qsl, device="npu"),
        seq_lens=T(seq, device="npu"), seq_lens_cpu=T(seq),
        block_table=T(flat, (batch, max_blocks), device="npu"), slot_mapping=T(range(batch), device="npu"),
    )


def max_model_len(api=None):
    return get_current_vllm_config().model_config.max_model_len


def make_common(api, step):
    """把一个 decode 步的输入折算成 AscendCommonAttentionMetadata（0.23 model_runner_v1.py _build_attention_metadata 的字段）。"""
    n = len(step.seq_lens_list)
    return api.AscendCommonAttentionMetadata(
        query_start_loc=step.query_start_loc, query_start_loc_cpu=step.query_start_loc_cpu,
        seq_lens=step.seq_lens, _seq_lens_cpu=step.seq_lens_cpu, seq_lens_cpu_upper_bound=step.seq_lens_cpu,
        seq_lens_cpu=step.seq_lens_cpu, num_computed_tokens_cpu=None,
        num_reqs=n, num_actual_tokens=n, max_query_len=1, max_seq_len=max(step.seq_lens_list),
        block_table_tensor=step.block_table, slot_mapping=step.slot_mapping, causal=True, is_prefilling=None,
        num_input_tokens=n, actual_seq_lengths_q=[1] * n, attn_state=api.AscendAttentionState.DecodeOnly,
    )


def make_builder(api, op, batch, layers=36):
    """0.23 AscendAttentionMetadataBuilder 的真实构造（走原 __init__），kv_cache_spec 用 AttentionSpec 替身。"""
    cfg = get_current_vllm_config()
    cfg.model_config.runner_type = "generate"
    names = [f"model.layers.{i}.self_attn.attn" for i in range(layers)]
    return api.AscendAttentionMetadataBuilder(api.AttentionSpec(), names, cfg, "npu")


# --------------------------------------------------------------------------------------
# 自检
# --------------------------------------------------------------------------------------
def selftest():
    ok = True

    def check(name, cond, detail=""):
        nonlocal ok
        print(f"{'通过' if cond else '不通过'}  {name}" + (f"  ← {str(detail)[:300]}" if not cond and detail else ""))
        ok = ok and bool(cond)

    manifest = load_manifest()
    bad = verify_sources(manifest)
    check(f"源码校验：source_v0.23.0/ 的 {len(manifest['files'])} 个文件 sha256 逐字节一致（tag {manifest['ref']}）", not bad, bad)
    api = load("vendored")
    check("vendored 路径能在本机加载 attention_v1.py 和 acl_graph.py", api.v1_path.is_file() and api.graph_path.is_file())
    check("AscendAttentionBackendImpl.update_graph_params 可调用", callable(api.AscendAttentionBackendImpl.update_graph_params))
    check("ACLGraphWrapper / update_full_graph_params 存在", hasattr(api, "ACLGraphWrapper") and callable(api.update_full_graph_params))
    check("AscendAttentionMetadataBuilder.build / AscendMetadata / AscendAttentionState 存在",
          callable(api.AscendAttentionMetadataBuilder.build) and dataclasses.is_dataclass(api.AscendMetadata) and api.AscendAttentionState.DecodeOnly)
    ar = api.update_graph_params_arity
    check(f"update_graph_params 三个分支的 param 解包长度 = {sorted(ar)}（PA 9 / FIA-v2 15 / FIA 22）", sorted(ar) == [9, 15, 22], ar)
    # 真跑一步：FIA，36 层，8 请求
    import random
    import mock_npu
    counts = mock_npu.Counts()
    api = load("vendored", counts=counts)
    make_vllm_config("fia", 8)
    builder = make_builder(api, "fia", 8)
    step = decode_step(api, random.Random(1), 8)
    md = builder.build(common_prefix_len=0, common_attn_metadata=make_common(api, step))
    check("③ build 产出 AscendMetadata：seq_lens_list 长度 8、query_start_loc 在设备上", len(md.seq_lens_list) == 8 and md.query_start_loc.device == "npu")
    counts.reset()
    run_update(api, "fia", 8, md)
    c = counts.snapshot()
    check(f"⑤ FIA 一步：update_begin/end 各 36、op_fia 36（实际 {c.get('update_begin')}/{c.get('update_end')}/{c.get('op_fia')}）",
          c.get("update_begin") == 36 and c.get("update_end") == 36 and c.get("op_fia") == 36, c)
    print("src_v023.py 自检：" + ("通过" if ok else "不通过") + ("（开发模式：Python 3.9，数字不可汇报）" if DEV_PY39 else ""))
    return 0 if ok else 1


def run_update(api, op, batch, md):
    """按 0.23 model_runner_v1.py 的调用方式跑一遍 ⑤（夹具细节在 run_023_ab.py，这里只做自检的最小路径）。

    捕获期参数元组的顺序同 full_graph_fia（22 项）/ full_graph_pa（9 项）的 attn_params.append(...)。
    """
    names = [f"model.layers.{i}.self_attn.attn" for i in range(36)]
    vllm_config = get_current_vllm_config()
    api.graph.set_graph_params([batch])
    gp = api.graph.get_graph_params()
    gp.workspaces[batch] = api.torch.Tensor([0], device="npu")
    T = api.torch.Tensor
    stream = api.npu.Stream()
    for i in range(36):
        t = T([i], device="npu")  # 占位张量：⑤ 只把它原样传给算子，不读内容
        if op == "fia":
            gp.attn_params[batch].append((t, t, t, md.block_tables, md.attn_mask, 128, md.seq_lens_list, md.actual_seq_lengths_q, 8, 32, 0.125,
                                          t, t, 3, api.SWA_INT_MAX, 0, None, None, None, None, None, None))
        else:
            gp.attn_params[batch].append((t, t, t, 8, 32, 0.125, md.block_tables, md.seq_lens, t))
        gp.handles[batch].append(api.npu.graph_task_group_end(stream))
        gp.events[batch].append(api.npu.ExternalEvent())
    fc = types.SimpleNamespace(attn_metadata={n: md for n in names}, capturing=False)
    api.set_forward_context(fc.attn_metadata, vllm_config)
    api.update_full_graph_params(api.AscendAttentionBackend, stream, fc, batch, vllm_config, None, batch)
    return gp


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--verify", action="store_true", help="只做源码校验")
    ap.add_argument("--selftest", action="store_true")
    ap.add_argument("--source", choices=("vendored", "installed"), default="vendored")
    ap.add_argument("--source-dir", help="从指定目录加载（含 vllm_ascend/ 的那一层）")
    a = ap.parse_args()
    if a.selftest:
        return selftest()
    if a.verify:
        m = load_manifest()
        bad = verify_sources(m)
        for e in m["files"]:
            print(f"{'一致' if e['local'] not in bad else '不同'}  {e['upstream']}")
        print(f"结论：{'%d 个文件逐字节一致' % len(m['files']) if not bad else '不一致 ' + str(bad)}（tag {m['ref']}）")
        return 1 if bad else 0
    api = load(a.source, a.source_dir)
    print(json.dumps({"source": api.source, "pkg_dir": str(api.pkg_dir), "dev_py39": DEV_PY39}, ensure_ascii=False))


if __name__ == "__main__":
    sys.exit(main())
