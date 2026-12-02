#!/usr/bin/env python3
"""E2E-H 可行性探测：在"有 NPU 卡、装好 vllm-ascend、但不允许跑模型"的鲲鹏 920 容器里，一次性把
"主机侧全流程（E2E-H）"依赖的几个技术前提试出来。**只读**：不改容器里任何安装文件、不跑模型前向。

它要回答的五个问题（结果文件里每个一个键，verdict 取 true / false / unknown）：
  1. env         环境：torch / torch_npu / vllm / vllm_ascend 版本；torch_npu 是否依赖 libascendcl.so；
                 容器里能否 aclInit → aclrtGetDeviceCount → aclFinalize（只这三个调用）。
  2. stub_strategy  替身策略哪一种可行（核心）。三种策略各在一个子进程里试（带超时）：
                 S1 整体替换 torch_npu，用 torch.utils.rename_privateuse1_backend("npu") 让真 torch 认识 "npu" 设备名；
                 S2 真 torch_npu 导入、不替换，改用 vLLM 的 platform 抽象 / --device cpu 让模型代码跑在 CPU 张量上；
                 S3 真 torch 的 CPU 张量 + torch_npu 整体替换为"未知算子兜底"替身。
                 每种都报告：import vllm_ascend → 建 4 元素张量 → 加法 → 一次 torch.npu.graph_task_update_begin 替身调用。
  3. ops_scan    静态扫描 vllm/model_executor/models/qwen3.py、vllm/model_executor/layers/、vllm_ascend/ 里对
                 torch_npu.* / torch.npu.* 的调用点，给出算子名字清单（决定替身要做多大）。
  4. model       --model 给了路径时读 config.json（层数 / 头数 / hidden size）；--load-weights 时用 safetensors 把权重
                 加载到 CPU 内存，报告耗时和 RSS 增量。不跑前向。
  5. acl         复用 acl/acl_probe.py --no-timing（子进程），记录 ok 与否。

用法（容器里、仓库根目录）：
    python3 acl/e2e_probe.py                                   # 全部探测，写 acl/e2e_probe.json
    python3 acl/e2e_probe.py --model /models/Qwen3-4B          # 顺带读 config
    python3 acl/e2e_probe.py --model /models/Qwen3-4B --load-weights   # 权重加载到 CPU（约 8 GB 内存，默认不做）
    python3 acl/e2e_probe.py --strategies S1,S3 --timeout 240  # 只试部分策略 / 改子进程超时（秒）
    python3 acl/e2e_probe.py --selftest                        # 本机 / CI：假模块验证探测流程、json schema、退出码 2、超时

退出码：0 = 全部前提都探测完（某项"不可行"是结论，不是故障）；2 = 环境不具备（没有 torch 或没有 vllm_ascend）；1 = 脚本自身异常。
脚本要能在 Python 3.9 上 import 和自检；没有 torch / vllm_ascend 的机器上以 2 优雅退出。

------------------------------------------------------------------------------------------
写代码前查证过的事实（2026-12-02，来源见 acl/E2E主机侧全流程方案.md 第 5 节）：
  - torch.utils.rename_privateuse1_backend("npu")（torch/utils/backend_registration.py）只做改名，让 "npu" 成为合法设备名；
    真正的分配需要 PrivateUse1 这个 dispatch key 上有 aten::empty 的 kernel 和一个 allocator。
    allocator 只能在 C++ 里用 c10::SetAllocator 注册（c10/core/Allocator.cpp）；torch._C 的 .pyi 里和 privateuse1 有关的
    只有 _rename_privateuse1_backend / _get_privateuse1_backend_name 两个函数。所以 S1 的分配这一步预期失败，
    这里用 Python 侧 torch.library.impl 给 PrivateUse1 注册一个"返回 CPU 张量"的 aten::empty.memory_format kernel 作为最后一试。
  - vLLM v0.23.0 的 DeviceConfig：--device 已标记废弃，device_type 缺省取 current_platform.device_type；
    vllm.platforms 的 current_platform 由插件是否激活决定，vllm_ascend 的插件 register() 无条件返回 NPUPlatform。
  - import torch 在 torch >= 2.5 会按 entry point 自动 import torch_npu；S1 / S3 要先设 TORCH_DEVICE_BACKEND_AUTOLOAD=0。
"""
import argparse
import datetime
import importlib
import importlib.util
import json
import os
import platform
import re
import socket
import subprocess
import sys
import time
import traceback
from pathlib import Path

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
MOCK_DIR = ROOT / "dispatch_ab_mock"
SCHEMA = "acl_e2e_probe/1"
EXIT_OK, EXIT_SELF_ERROR, EXIT_NOT_CAPABLE = 0, 1, 2
STRATEGIES = ("S1", "S2", "S3")
STRATEGY_NAMES = {
    "S1": "整体替换 torch_npu + rename_privateuse1_backend(\"npu\")",
    "S2": "真 torch_npu 导入 + vLLM platform / --device cpu 重定向到 CPU",
    "S3": "真 torch CPU 张量 + torch_npu 未知算子兜底替身",
}
VERDICT_CN = {True: "可行", False: "不可行", None: "需要进一步验证"}
RE_TORCH_NPU = re.compile(r"\btorch_npu\.([A-Za-z_]\w*)")
RE_TORCH_NPU_C = re.compile(r"\btorch_npu\._C\.([A-Za-z_]\w*)")
RE_TORCH_NPU_FROM = re.compile(r"^\s*from\s+torch_npu\s+import\s+(.+)$", re.M)
RE_TORCH_DOT_NPU = re.compile(r"\btorch\.npu\.([A-Za-z_]\w*)")
RE_TORCH_DOT_NPU_FROM = re.compile(r"^\s*from\s+torch\.npu\s+import\s+(.+)$", re.M)
# 会被 --device cpu / CPU platform 绕不开的硬编码设备名（S2 的可行性代理指标）
RE_DEVICE_LITERAL = re.compile(r"""["']npu(:\d+)?["']""")
IMPORT_CHAIN = ("vllm_ascend", "vllm_ascend.attention.attention_v1", "vllm_ascend.compilation.acl_graph",
                "vllm_ascend.worker.model_runner")


def verdict(ok, reason, **extra):
    """ok：True / False / None（None = 需要进一步验证）。"""
    out = {"verdict": {True: "true", False: "false", None: "unknown"}[ok], "verdict_cn": VERDICT_CN[ok], "reason": reason}
    out.update(extra)
    return out


def _exc(e, n=600):
    return f"{type(e).__name__}: {e}"[:n]


def _hidden(name):
    """自检用：E2E_HIDE_MODULES 里列的模块当作不存在（模拟"没有 torch"的机器）。"""
    return name in [x.strip() for x in os.environ.get("E2E_HIDE_MODULES", "").split(",") if x.strip()]


def _import(name):
    """import 一个模块并返回 (模块, 错误)。找不到 / 导入失败都不抛。"""
    if _hidden(name):
        return None, f"ImportError: {name}（自检：按 E2E_HIDE_MODULES 当作不存在）"
    try:
        return importlib.import_module(name), None
    except BaseException as e:  # noqa: BLE001  导入期可能有 SystemExit
        return None, _exc(e)


def _spec_path(name):
    try:
        spec = importlib.util.find_spec(name)
    except Exception as e:  # noqa: BLE001
        return None, _exc(e)
    return (spec.origin if spec is not None else None), None


def _version(mod, dist=None):
    v = getattr(mod, "__version__", None)
    if v:
        return v
    try:
        import importlib.metadata as md
        return md.version(dist)
    except Exception:  # noqa: BLE001
        return None


def _tail(text, n=1500):
    return (text or "")[-n:]


# --------------------------------------------------------------------------------------
# 1. 环境
# --------------------------------------------------------------------------------------
def acl_device_count(lib_path=None):
    """只做 aclInit → aclrtGetDeviceCount → aclFinalize。复用 dispatch_ab_mock/acl_backend.py 的 ctypes 封装。"""
    if str(MOCK_DIR) not in sys.path:
        sys.path.insert(0, str(MOCK_DIR))
    try:
        import acl_backend
        cdll, path, tried = acl_backend.load_library(lib_path)
        lib = acl_backend.AclLib(cdll, path)
        for sym in ("aclInit", "aclFinalize", "aclrtGetDeviceCount"):
            if sym not in lib.fn:
                return {"ok": False, "device_count": None, "reason": f"{path} 缺符号 {sym}", "library": str(path)}
        rc = lib.init()
        if rc != acl_backend.ACL_SUCCESS:
            return {"ok": False, "device_count": None, "reason": f"aclInit {acl_backend.error_text(rc)} {lib.recent_err_msg() or ''}".strip(),
                    "library": str(path)}
        try:
            rc, count = lib.get_device_count()
            if rc != acl_backend.ACL_SUCCESS:
                return {"ok": False, "device_count": None, "reason": f"aclrtGetDeviceCount {acl_backend.error_text(rc)}", "library": str(path)}
            return {"ok": int(count) > 0, "device_count": int(count), "library": str(path), "tried": len(tried),
                    "reason": None if int(count) > 0 else "设备数 0：容器里没挂 /dev/davinci*，或驱动没起来"}
        finally:
            lib.finalize()
    except (OSError, RuntimeError) as e:
        return {"ok": False, "device_count": None, "reason": _exc(e, 800), "library": lib_path}


def torch_npu_acl_dependency(torch_npu_dir):
    """torch_npu 是否依赖 libascendcl.so：看进程已加载的共享库（/proc/self/maps）和包里的 .so 文件名。没有 /proc（macOS）时只看文件。"""
    out = {"loaded": [], "package_so": [], "depends_on_libascendcl": None, "method": []}
    try:
        maps = Path("/proc/self/maps").read_text(encoding="utf-8", errors="replace").splitlines()
    except OSError:
        maps = []
    if maps:
        out["method"].append("/proc/self/maps")
        seen = set()
        for line in maps:
            parts = line.split(None, 5)
            if len(parts) < 6:
                continue
            p = parts[5]
            base = os.path.basename(p)
            if ("/torch_npu/" in p or base.startswith("libtorch_npu") or base in ("libascendcl.so", "libacl_rt.so")) and p not in seen:
                seen.add(p)
                out["loaded"].append(p)
    d = Path(torch_npu_dir) if torch_npu_dir else None
    if d is not None and d.is_dir():
        out["method"].append("包内 .so 文件名")
        out["package_so"] = sorted(str(p.relative_to(d)) for p in d.rglob("*.so*"))
    names = [os.path.basename(x) for x in out["loaded"]] + out["package_so"]
    has_rt = any(("libascendcl" in n or "libacl_rt" in n) for n in names)
    out["depends_on_libascendcl"] = True if has_rt else (None if not out["method"] else False)
    return out


def probe_env(acl_lib=None, do_acl=True):
    """第 1 项：环境。每一步单独 try/except，返回 verdict(...)。"""
    info = {"python": sys.version.split()[0], "platform": platform.platform(), "machine": platform.machine()}
    torch, err = _import("torch")
    info["torch"] = {"ok": torch is not None, "version": _version(torch, "torch") if torch else None, "error": err}
    if torch is not None:
        info["torch"]["has_torch_npu_attr_after_import"] = hasattr(torch, "npu")
        info["torch"]["TORCH_DEVICE_BACKEND_AUTOLOAD"] = os.environ.get("TORCH_DEVICE_BACKEND_AUTOLOAD", "（未设置）")
    tpu, err = _import("torch_npu")
    info["torch_npu"] = {"ok": tpu is not None, "version": _version(tpu, "torch-npu") if tpu else None,
                         "file": getattr(tpu, "__file__", None), "error": err}
    if tpu is not None and info["torch_npu"]["file"]:
        try:
            info["torch_npu"]["acl_dependency"] = torch_npu_acl_dependency(Path(info["torch_npu"]["file"]).parent)
        except Exception as e:  # noqa: BLE001
            info["torch_npu"]["acl_dependency"] = {"error": _exc(e)}
    vllm, err = _import("vllm")
    info["vllm"] = {"ok": vllm is not None, "version": _version(vllm, "vllm") if vllm else None,
                    "file": getattr(vllm, "__file__", None), "error": err}
    va, err = _import("vllm_ascend")
    info["vllm_ascend"] = {"ok": va is not None, "version": _version(va, "vllm-ascend") if va else None,
                           "file": getattr(va, "__file__", None), "error": err}
    if va is None:
        info["vllm_ascend"]["spec_path"], _ = _spec_path("vllm_ascend")
    if vllm is None:
        info["vllm"]["spec_path"], _ = _spec_path("vllm")
    sp, _ = _spec_path("safetensors")
    info["safetensors"] = {"found": sp is not None, "path": sp}
    # 老路径 ⑤ 的符号在不在这（只查文件文本，不 import 子模块）
    if va is not None and info["vllm_ascend"]["file"]:
        pkg = Path(info["vllm_ascend"]["file"]).parent
        paths = {"attention_v1.py": pkg / "attention" / "attention_v1.py", "acl_graph.py": pkg / "compilation" / "acl_graph.py",
                 "updatable_graph.py": pkg / "compilation" / "updatable_graph.py"}
        mark = {}
        for k, p in paths.items():
            mark[k] = p.is_file()
        try:
            a1 = paths["attention_v1.py"].read_text(encoding="utf-8", errors="replace") if mark["attention_v1.py"] else ""
            ag = paths["acl_graph.py"].read_text(encoding="utf-8", errors="replace") if mark["acl_graph.py"] else ""
            mark["update_graph_params_in_attention_v1"] = "def update_graph_params" in a1
            mark["update_full_graph_params_in_acl_graph"] = "def update_full_graph_params" in ag
        except OSError as e:
            mark["error"] = _exc(e)
        info["vllm_ascend"]["old_path_symbols"] = mark
    if do_acl:
        info["acl_device_count"] = acl_device_count(acl_lib)
    missing = [n for n in ("torch", "vllm_ascend") if not info[n]["ok"]]
    if missing:
        return verdict(False, "环境不具备：无法 import " + "、".join(missing) + "（" + "; ".join(f"{n}: {info[n]['error']}" for n in missing) + "）", **info)
    weak = [n for n in ("torch_npu", "vllm") if not info[n]["ok"]]
    return verdict(True if not weak else None,
                   "torch / vllm_ascend 可导入" + ("" if not weak else f"；但 {'、'.join(weak)} 导入失败，多数策略会不可行"), **info)


# --------------------------------------------------------------------------------------
# 2. 替身策略
# --------------------------------------------------------------------------------------
def make_npu_stub():
    """torch.npu 替身模块：stream / event / graph / graph_task_* / synchronize，做法同 dispatch_ab_mock/mock_npu.py。
    返回 (模块, counts)。"""
    import types
    if str(MOCK_DIR) not in sys.path:
        sys.path.insert(0, str(MOCK_DIR))
    import mock_npu
    counts = mock_npu.Counts()
    mock_npu._C = counts
    npu = types.ModuleType("torch.npu")
    npu.NPUGraph = mock_npu.NPUGraph
    npu.Stream = mock_npu.Stream
    npu.Event = mock_npu.Event
    npu.ExternalEvent = mock_npu.ExternalEvent
    current = mock_npu.Stream()
    npu.current_stream = lambda *a, **k: current
    npu.stream = mock_npu._StreamScope
    npu.graph = mock_npu._GraphScope
    npu.graph_task_group_begin = mock_npu.graph_task_group_begin
    npu.graph_task_group_end = mock_npu.graph_task_group_end
    npu.graph_task_update_begin = mock_npu.graph_task_update_begin
    npu.graph_task_update_end = mock_npu.graph_task_update_end
    npu.synchronize = lambda *a, **k: counts.hit("device_sync")
    npu.is_available = lambda: True
    npu._mock_counts = counts
    return npu, counts


def attach_npu_stub(npu):
    """把 torch.npu 指到替身：sys.modules["torch.npu"] 和 torch.npu 属性都换。"""
    sys.modules["torch.npu"] = npu
    try:
        import torch
        torch.npu = npu
    except ImportError:
        pass


class _StubOp:
    """S3 的未知算子兜底：调用只计数；有 out= 就原样返回 out，否则按第一个张量参数建一个同形状 / dtype 的 CPU 张量。"""
    seen = {}

    def __init__(self, name):
        self._name = name
        self.out = self

    def __getattr__(self, key):
        raise AttributeError(f"torch_npu 替身算子 {self._name} 没有属性 {key!r}")

    def __call__(self, *args, **kwargs):
        import torch
        _StubOp.seen[self._name] = _StubOp.seen.get(self._name, 0) + 1
        out = kwargs.get("out")
        if out is not None:
            if isinstance(out, (list, tuple)):
                return [x if isinstance(x, torch.Tensor) else torch.empty(4) for x in out]
            return out
        first = next((a for a in args if isinstance(a, torch.Tensor)), None)
        return torch.empty_like(first) if first is not None else torch.empty(4)


class _StubSubmoduleFinder:
    """S3：import torch_npu.<任何子模块> 时现造一个带 __getattr__ 兜底的空模块。"""

    def find_spec(self, fullname, path=None, target=None):
        if not fullname.startswith("torch_npu.") or fullname in sys.modules:
            return None
        import importlib.machinery
        import types

        def create(module):
            module.__path__ = []

            def fallback(name, _fullname=fullname):
                if name.startswith("__"):
                    raise AttributeError(name)
                return _StubOp(f"{_fullname}.{name}")
            module.__getattr__ = fallback

        loader = importlib.machinery.Loader()
        loader.create_module = lambda spec: types.ModuleType(spec.name)
        loader.exec_module = create
        return importlib.machinery.ModuleSpec(fullname, loader, is_package=True)


def make_torch_npu_stub(permissive=False):
    """torch_npu 整体替身，返回 (模块, torch.npu 替身)。
    permissive=False（S1 / S2）：只提供 mock_npu 里已有的 attention 算子，其他属性报 AttributeError（看 vllm_ascend 缺哪些）。
    permissive=True（S3）：任何 torch_npu.<name> 都是 _StubOp；*_get_workspace / *_get_max_workspace 返回 CPU int64 张量；
    torch_npu._C.<X> 返回同名空类（dataclass 注解要用）；任意子模块由 _StubSubmoduleFinder 现造。
    """
    import types
    npu, counts = make_npu_stub()
    stub = types.ModuleType("torch_npu")
    stub.__version__ = "0.0-stub"
    stub.__path__ = []
    stub._mock_counts = counts
    stub.npu = npu
    _C = types.ModuleType("torch_npu._C")
    _C.__path__ = []
    stub._C = _C
    sys.modules["torch_npu._C"] = _C
    _classes = {}

    def c_fallback(name):
        if not permissive or name.startswith("__"):
            raise AttributeError(f"module 'torch_npu._C' (替身) has no attribute {name!r}")
        if name not in _classes:
            _classes[name] = type(name, (), {"__repr__": lambda self, n=name: f"<torch_npu._C.{n} 替身类>"})
        return _classes[name]

    _C.__getattr__ = c_fallback

    def fallback(name):
        if name.startswith("__"):
            raise AttributeError(name)
        if permissive:
            if name.endswith("_get_workspace") or name.endswith("_get_max_workspace"):
                def ws(*a, **k):
                    import torch
                    return torch.zeros(1, dtype=torch.int64)
                return ws
            return _StubOp(name)
        raise AttributeError(f"module 'torch_npu' (替身) has no attribute {name!r}")

    stub.__getattr__ = fallback
    import mock_npu
    if not permissive:  # 严格模式只提供 mock_npu 里已有的 attention 算子；宽松模式全部走 __getattr__ 兜底
        for attr, src in (("_npu_fused_infer_attention_score_get_max_workspace", "_fia_get_max_workspace"),
                          ("_npu_fused_infer_attention_score_v2_get_max_workspace", "_fiav2_get_max_workspace"),
                          ("_npu_paged_attention_get_workspace", "_pa_get_workspace"), ("_npu_paged_attention", "_pa")):
            setattr(stub, attr, getattr(mock_npu, src))
        stub.npu_fused_infer_attention_score = mock_npu._Op(mock_npu._fia_out)
        stub.npu_fused_infer_attention_score_v2 = mock_npu._Op(mock_npu._fiav2_out)
    if permissive:
        sys.meta_path.insert(0, _StubSubmoduleFinder())
    return stub, npu


def install_stubs(permissive=False, before_torch=False):
    """把 torch_npu / torch.npu 换成替身。before_torch=True 时在 import torch 之前调用，并设 TORCH_DEVICE_BACKEND_AUTOLOAD=0，
    阻止 torch 自己把真 torch_npu 导进来。"""
    stub, npu = make_torch_npu_stub(permissive)
    sys.modules["torch_npu"] = stub
    if before_torch:
        os.environ["TORCH_DEVICE_BACKEND_AUTOLOAD"] = "0"
    attach_npu_stub(npu)
    return stub, npu


class Steps:
    """一个策略里的每一步：name / ok / required / error / detail / 耗时。required 的步骤失败 = 策略不可行。"""

    def __init__(self):
        self.items = []

    def run(self, name, fn, required=True):
        t0 = time.perf_counter()
        item = {"name": name, "ok": None, "required": required, "error": None, "detail": None}
        try:
            out = fn()
            item["ok"] = True
            item["detail"] = out
        except BaseException as e:  # noqa: BLE001
            item["ok"] = False
            item["error"] = _exc(e)
        item["ms"] = round((time.perf_counter() - t0) * 1e3, 1)
        self.items.append(item)
        return item

    def add(self, name, ok, error=None, detail=None, required=True):
        self.items.append({"name": name, "ok": ok, "required": required, "error": error, "detail": detail, "ms": 0})
        return self.items[-1]

    def failed(self):
        return [x for x in self.items if x["required"] and x["ok"] is not True]

    def reason(self):
        return "; ".join(f"{x['name']} → {x['error']}" for x in self.failed())


def _tensor_steps(st, torch, npu, device=None):
    """三种策略共用的最小流程：建 4 元素张量 → 加法 → graph_task_update_begin / end 替身调用。"""
    def create():
        t = torch.zeros(4, device=device) if device else torch.zeros(4)
        return {"device": str(t.device), "device_type": t.device.type, "shape": list(t.shape), "dtype": str(t.dtype)}
    m = st.run("tensor_create", create)
    if m["ok"]:
        st.run("tensor_add", lambda: {"sum": float((torch.zeros(4, device=device) + 1).sum()) if device else float((torch.zeros(4) + 1).sum())})
    else:
        st.add("tensor_add", False, "跳过：张量没建出来")

    def update():
        npu.graph_task_update_begin(npu.current_stream(), object())
        npu.graph_task_update_end(npu.current_stream())
        return {"counts": dict(npu._mock_counts.calls)}
    st.run("graph_task_update_begin_stub", update)


def _import_chain(st, names=IMPORT_CHAIN):
    out = {}
    for n in names:
        _, err = _import(n)
        out[n] = "ok" if err is None else err
        if err is not None and n == "vllm_ascend":
            break
    st.add("import_vllm_ascend", out.get("vllm_ascend") == "ok", out.get("vllm_ascend") if out.get("vllm_ascend") != "ok" else None, out)
    return out


def strategy_s1():
    st = Steps()
    stub, npu = install_stubs(permissive=False, before_torch=True)
    torch, err = _import("torch")
    if torch is None:
        st.add("import_torch", False, err)
        return st, False, "没有 torch"
    st.add("import_torch", True, None, {"version": getattr(torch, "__version__", None)})
    before = st.run("torch.device('npu')（改名前）", lambda: {"type": torch.device("npu").type}, required=False)
    renamed = st.run("rename_privateuse1_backend('npu')", lambda: torch.utils.rename_privateuse1_backend("npu"))
    if renamed["ok"]:
        st.run("torch.device('npu')（改名后）", lambda: {"type": torch.device("npu").type})
        raw = st.run("torch.zeros(4, device='npu')（原样）", lambda: {"device": str(torch.zeros(4, device="npu").device)})
        if not raw["ok"]:
            # 最后一试：给 PrivateUse1 这个 dispatch key 注册一个"返回 CPU 张量"的 aten::empty kernel，看 torch 允不允许
            def register_cpu_empty():
                def empty_memory_format(size, *, dtype=None, layout=None, device=None, pin_memory=None, memory_format=None):
                    return torch.empty(tuple(size), dtype=dtype, device="cpu")
                try:
                    torch.library.impl("aten::empty.memory_format", "PrivateUse1", empty_memory_format)
                    return "torch.library.impl(..., 'PrivateUse1', ...)"
                except Exception as e:  # noqa: BLE001
                    lib = torch.library.Library("aten", "IMPL", dispatch_key="PrivateUse1")
                    lib.impl("empty.memory_format", empty_memory_format)
                    return f"torch.library.Library(dispatch_key='PrivateUse1')（impl 形式失败：{_exc(e, 200)}）"
            reg = st.run("注册 aten::empty.memory_format@PrivateUse1（返回 CPU 张量）", register_cpu_empty, required=False)
            if reg["ok"]:
                via = st.run("torch.zeros(4, device='npu')（经 CPU kernel）",
                             lambda: {"device": str(torch.zeros(4, device="npu").device), "device_type": torch.zeros(4, device="npu").device.type},
                             required=False)
                if via["ok"]:
                    st.add("结论：建出来的张量 device.type", None, f"device.type={via['detail'].get('device_type')}：不是真的 npu 张量，"
                           "vLLM / vllm-ascend 里 .device.type == 'npu' / is_npu 的判断全部失效", required=False)
    if st.failed():
        _tensor_steps(st, torch, npu)  # 仍把替身调用试一遍（与设备无关），但结论是不可行
        _import_chain(st)
        return st, False, "在 npu 设备上建不出张量：" + st.reason()
    _tensor_steps(st, torch, npu, device="npu")
    _import_chain(st)
    if st.failed():
        return st, False, st.reason()
    return st, True, "真 torch 认识 'npu' 设备名并能建 npu 张量（预想不到；请人工核对 device.type 确实是 npu）"


def _platform_info():
    vp, err = _import("vllm.platforms")
    if vp is None:
        raise RuntimeError(err)
    cp = vp.current_platform
    try:
        worker = cp.get_worker_cls()
    except Exception as e:  # noqa: BLE001
        worker = _exc(e, 200)
    return {"class": f"{type(cp).__module__}.{type(cp).__name__}", "device_type": getattr(cp, "device_type", None), "worker_cls": worker}


def _device_config_cpu():
    cfg, err = _import("vllm.config")
    if cfg is None:
        raise RuntimeError(err)
    dc = cfg.DeviceConfig(device="cpu")
    return {"device_type": dc.device_type, "device": str(dc.device)}


def _platform_swap():
    """把 vllm.platforms.current_platform 换成 CpuPlatform 再还原：看这个入口能不能从外部改。"""
    vp, err = _import("vllm.platforms")
    if vp is None:
        raise RuntimeError(err)
    orig = vp.current_platform
    try:
        vp.current_platform = vp.CpuPlatform()
        got = type(vp.current_platform).__name__
        info = type(vp.current_platform).device_type
    finally:
        vp.current_platform = orig
    return {"after_assign": got, "device_type": info, "restored": type(vp.current_platform).__name__ == type(orig).__name__}


def scan_device_literals():
    """硬编码 "npu" 设备名的文件数 / 行数：--device cpu 或换 platform 都绕不开这些地方。"""
    out = {}
    for name in ("vllm_ascend", "vllm"):
        _, err = _import(name)
        if err is not None:
            out[name] = {"error": err}
            continue
        mod = sys.modules[name]
        root = Path(mod.__file__).parent
        files = 0
        lines = 0
        samples = []
        for p in sorted(root.rglob("*.py")):
            try:
                text = p.read_text(encoding="utf-8", errors="replace")
            except OSError:
                continue
            hits = [i + 1 for i, l in enumerate(text.splitlines()) if RE_DEVICE_LITERAL.search(l)]
            if hits:
                files += 1
                lines += len(hits)
                if len(samples) < 12:
                    samples.append(f"{p.relative_to(root)}:{hits[0]}")
        out[name] = {"files": files, "lines": lines, "samples": samples}
    return out


def strategy_s2():
    st = Steps()
    torch, err = _import("torch")  # 不设 TORCH_DEVICE_BACKEND_AUTOLOAD：保持默认，让 torch 自己决定要不要导入 torch_npu
    if torch is None:
        st.add("import_torch", False, err)
        return st, False, "没有 torch"
    st.add("import_torch", True, None, {"version": getattr(torch, "__version__", None), "has_torch_npu_attr": hasattr(torch, "npu"),
                                        "autoload_env": os.environ.get("TORCH_DEVICE_BACKEND_AUTOLOAD", "（未设置）")})
    tpu, err = _import("torch_npu")
    if tpu is None:
        st.add("import_torch_npu", False, err)
        return st, False, "真 torch_npu 导入失败（没有卡 / 没装 CANN 时就是这样）：" + (err or "")
    st.add("import_torch_npu", True, None, {"version": getattr(tpu, "__version__", None),
                                           "note": "导入成功；真 torch_npu 的设备初始化（_npu_init）是惰性的，导入本身不碰卡"})
    st.run("vllm.platforms.current_platform", _platform_info)
    st.run("DeviceConfig(device='cpu')", _device_config_cpu, required=False)
    st.run("vllm.platforms.current_platform = CpuPlatform()", _platform_swap, required=False)
    st.run("硬编码 npu 设备名统计", scan_device_literals, required=False)
    # 接下来 torch.npu / torch_npu 都换成替身（真 torch_npu 已经导入过，但不再让它发任何设备调用）
    stub, npu = make_torch_npu_stub(permissive=False)
    sys.modules["torch_npu"] = stub
    attach_npu_stub(npu)
    _tensor_steps(st, torch, npu)
    _import_chain(st)
    if st.failed():
        return st, False, st.reason()
    # 张量和 import 都能走通，但"让 vllm-ascend 的模型代码在 CPU 张量上跑"只有起了模型才知道；这里只能给代理指标
    return st, None, ("真 torch_npu 可导入、CPU 张量 + 替身算子可用；但 current_platform 仍是 NPUPlatform，vllm_ascend 里硬编码 "
                      "\"npu\" 的地方要逐个看（见 steps 里的统计），能否整体跑在 CPU 上需要进一步验证")


def strategy_s3():
    st = Steps()
    stub, npu = install_stubs(permissive=True, before_torch=True)
    torch, err = _import("torch")
    if torch is None:
        st.add("import_torch", False, err)
        return st, False, "没有 torch"
    st.add("import_torch", True, None, {"version": getattr(torch, "__version__", None), "real_torch_npu_imported": "torch_npu" in sys.modules
                                        and sys.modules["torch_npu"] is stub})
    _tensor_steps(st, torch, npu)

    def ops():
        x, w = torch.zeros(4), torch.zeros(4)
        out = torch.zeros(4)
        res = {}
        for name, call in (
            ("npu_rms_norm", lambda: stub.npu_rms_norm(x, w, epsilon=1e-6)),
            ("npu_rotary_mul", lambda: stub.npu_rotary_mul(x, w)),
            ("npu_matmul", lambda: stub.npu_matmul(x, w)),
            ("npu_swiglu", lambda: stub.npu_swiglu(x)),
            ("npu_linear", lambda: stub.npu_linear(x, w)),
            ("npu_fused_infer_attention_score.out", lambda: stub.npu_fused_infer_attention_score.out(query=x, key=x, value=x, atten_mask=None,
                                                                                                block_table=None, out=out)),
        ):
            r = call()
            res[name] = {"shape": list(r.shape), "device": str(r.device), "is_out": r is out}
        res["workspace"] = {"shape": list(stub._npu_paged_attention_get_workspace(query=x).shape)}
        res["_C._NPUTaskGroupHandle"] = str(stub._C._NPUTaskGroupHandle)
        res["seen"] = dict(_StubOp.seen)
        return res
    st.run("stub_ops", ops)
    chain = _import_chain(st)
    st.add("stub_calls", True, None, {"torch.npu": dict(npu._mock_counts.calls), "torch_npu": dict(_StubOp.seen)}, required=False)
    if st.failed():
        return st, False, st.reason()
    deep = [n for n in IMPORT_CHAIN[1:] if chain.get(n) != "ok"]
    if deep:
        return st, None, f"CPU 张量 + 替身算子可用，vllm_ascend 可导入；但这些子模块导入失败：{deep}（看 import_vllm_ascend 的 detail）"
    return st, True, "CPU 张量 + 兜底替身可用，vllm_ascend 的 attention_v1 / acl_graph / model_runner 都能导入"


def strategy_main(name):
    """策略子进程入口：跑一个策略，把结果写到 E2E_STRATEGY_JSON。返回 0（可行）/ 3（不可行或需验证）。"""
    out = os.environ.get("E2E_STRATEGY_JSON")
    t0 = time.perf_counter()
    runner = {"S1": strategy_s1, "S2": strategy_s2, "S3": strategy_s3}[name]
    try:
        st, ok, reason = runner()
    except BaseException as e:  # noqa: BLE001
        st, ok, reason = Steps(), False, f"策略脚本自身异常：{_exc(e)}"
        st.add("runner", False, traceback.format_exc()[-1500:], required=False)
    res = {"name": name, "title": STRATEGY_NAMES[name], "verdict": {True: "true", False: "false", None: "unknown"}[ok], "verdict_cn": VERDICT_CN[ok],
           "reason": reason, "steps": st.items, "elapsed_s": round(time.perf_counter() - t0, 2)}
    if out:
        Path(out).write_text(json.dumps(res, ensure_ascii=False, indent=2, default=str), encoding="utf-8")
    print(f"[{name}] {VERDICT_CN[ok]}：{reason}")
    for it in st.items:
        flag = {True: "✓", False: "✗", None: "?"}[it["ok"]]
        print(f"  {flag} {it['name']}" + (f"  ({it['error'][:300]})" if it["error"] else ""))
    return 0 if ok is True else 3


def run_strategy(name, timeout):
    """起子进程跑一个策略，带超时。返回结果字典（超时 / 起不来都记成不可行）。"""
    import tempfile
    with tempfile.TemporaryDirectory() as d:
        jf = Path(d) / "r.json"
        env = dict(os.environ, E2E_STRATEGY_JSON=str(jf), PYTHONDONTWRITEBYTECODE="1")  # PYTHONPATH 原样继承
        code = "import sys; sys.path.insert(0, %r); import e2e_probe; sys.exit(e2e_probe.strategy_main(%r))" % (str(HERE), name)
        t0 = time.perf_counter()
        try:
            p = subprocess.run([sys.executable, "-c", code], stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True, timeout=timeout, env=env)
            rc, out = p.returncode, (p.stdout or "") + (p.stderr or "")
        except subprocess.TimeoutExpired as e:
            def _s(x):
                return x.decode("utf-8", "replace") if isinstance(x, bytes) else (x or "")
            rc, out = "timeout", _s(e.stdout) + _s(e.stderr)
        res = {"name": name, "title": STRATEGY_NAMES[name], "timeout_s": timeout, "rc": rc, "output_tail": _tail(out, 2500)}
        if jf.exists():
            try:
                res.update(json.loads(jf.read_text(encoding="utf-8")))
            except Exception as e:  # noqa: BLE001
                res.update(verdict="false", verdict_cn="不可行", reason=f"子进程结果文件解析失败：{_exc(e)}")
        res.setdefault("elapsed_s", round(time.perf_counter() - t0, 1))
        if rc == "timeout":
            res.update(verdict="false", verdict_cn="不可行", reason=f"子进程超过 {timeout} 秒未结束（import vllm 很慢时可加 --timeout 重跑；重复超时即视为不可行）")
        elif rc not in (0, 3):
            res.update(verdict="false", verdict_cn="不可行", reason=f"子进程异常退出 rc={rc}：" + (res.get("reason") or _tail(out, 300)))
        res.setdefault("steps", [])
        return res


def probe_strategies(names, timeout):
    results = {n: run_strategy(n, timeout) for n in names}
    best = next((n for n in ("S3", "S1", "S2") if n in results and results[n]["verdict"] == "true"), None)
    unknown = [n for n in names if results[n]["verdict"] == "unknown"]
    if best:
        ok, reason = True, f"{best}（{STRATEGY_NAMES[best]}）可行"
    elif unknown:
        ok, reason = None, "没有策略直接可行；需要进一步验证：" + "、".join(f"{n}（{results[n]['reason']}）" for n in unknown)
    else:
        ok, reason = False, "三种策略都不可行：" + "；".join(f"{n}：{results[n]['reason'][:200]}" for n in names)
    return verdict(ok, reason, best=best, results=results)


# --------------------------------------------------------------------------------------
# 3. 静态扫描
# --------------------------------------------------------------------------------------
def _scan_text(text):
    names = {"torch_npu": {}, "torch_npu._C": {}, "torch.npu": {}, "from_import": []}
    for m in RE_TORCH_NPU.finditer(text):
        n = m.group(1)
        names["torch_npu"][n] = names["torch_npu"].get(n, 0) + 1
    for m in RE_TORCH_NPU_C.finditer(text):
        n = "_C." + m.group(1)
        names["torch_npu._C"][n] = names["torch_npu._C"].get(n, 0) + 1
    for m in RE_TORCH_DOT_NPU.finditer(text):
        n = m.group(1)
        names["torch.npu"][n] = names["torch.npu"].get(n, 0) + 1
    for rx in (RE_TORCH_NPU_FROM, RE_TORCH_DOT_NPU_FROM):
        for m in rx.finditer(text):
            for part in m.group(1).split("#")[0].split(","):
                part = part.strip().strip("()").split(" as ")[0].strip()
                if part:
                    names["from_import"].append(("torch_npu." if rx is RE_TORCH_NPU_FROM else "torch.npu.") + part)
    return names


def _merge(dst, src):
    for k in ("torch_npu", "torch_npu._C", "torch.npu"):
        for n, c in src[k].items():
            dst[k][n] = dst[k].get(n, 0) + c
    dst["from_import"].extend(src["from_import"])


def scan_ops():
    """静态扫描 torch_npu.* / torch.npu.* 的调用点。找不到 vllm / vllm_ascend 时返回 verdict(False)。"""
    out = {"roots": {}}
    found = False
    groups = {}
    specs = [("vllm_ascend", None, None), ("vllm", "model_executor/models/qwen3.py", "qwen3.py"),
             ("vllm", "model_executor/models/qwen2.py", "qwen2.py"), ("vllm", "model_executor/layers", "vllm/model_executor/layers/")]
    for pkg, sub, label in specs:
        _, err = _import(pkg)
        if err is not None:
            out["roots"][label or pkg] = {"error": err}
            continue
        base = Path(sys.modules[pkg].__file__).parent
        if sub is None:
            files = sorted(p for p in base.rglob("*.py"))
        else:
            target = base / sub
            files = [target] if target.is_file() else (sorted(target.rglob("*.py")) if target.is_dir() else [])
        if not files:
            out["roots"][label or pkg] = {"error": f"找不到 {target}"}
            continue
        found = True
        agg = {"torch_npu": {}, "torch_npu._C": {}, "torch.npu": {}, "from_import": []}
        nfiles = 0
        per_file = {}
        for p in files:
            try:
                text = p.read_text(encoding="utf-8", errors="replace")
            except OSError:
                continue
            s = _scan_text(text)
            if any(s[k] for k in ("torch_npu", "torch_npu._C", "torch.npu", "from_import")):
                nfiles += 1
                _merge(agg, s)
                per_file[str(p.relative_to(base))] = sorted(set(s["torch_npu"]) | set(s["torch.npu"]) | set(s["torch_npu._C"]))
        groups[label or pkg] = agg
        out["roots"][label or pkg] = {"files_scanned": len(files), "files_with_calls": nfiles, "calls": agg, "files": per_file}
    if not found:
        return verdict(False, "找不到 vllm / vllm_ascend 的源码目录，无法扫描", **out)
    # Qwen3 的层数是否由 config 决定（只看文本）
    q = out["roots"].get("qwen3.py", {})
    q2 = out["roots"].get("qwen2.py", {})
    try:
        _, err = _import("vllm")
        base = Path(sys.modules["vllm"].__file__).parent / "model_executor" / "models"
        t = (base / "qwen3.py").read_text(encoding="utf-8", errors="replace")
        t2 = (base / "qwen2.py").read_text(encoding="utf-8", errors="replace") if (base / "qwen2.py").is_file() else ""
        out["qwen3_layers_from_config"] = {
            "qwen3.py:Qwen3Model inherits Qwen2Model": "class Qwen3Model(Qwen2Model)" in t,
            "range(config.num_hidden_layers) in qwen2.py": "range(config.num_hidden_layers)" in t2,
            "range(config.num_hidden_layers) in qwen3.py": "range(config.num_hidden_layers)" in t,
        }
    except Exception as e:  # noqa: BLE001
        out["qwen3_layers_from_config"] = {"error": _exc(e)}
    all_ops = {}
    for g in groups.values():
        for k in ("torch_npu", "torch.npu"):
            for n in g[k]:
                all_ops.setdefault(k, {}).setdefault(n, 0)
                all_ops[k][n] += g[k][n]
    out["ops"] = {k: sorted(v) for k, v in all_ops.items()}
    out["ops_count"] = {k: len(v) for k, v in out["ops"].items()}
    out["from_import"] = sorted({x for g in groups.values() for x in g["from_import"]})
    out["torch_npu._C"] = sorted({n for g in groups.values() for n in g["torch_npu._C"]})
    return verdict(True, f"torch_npu 顶层算子 {out['ops_count'].get('torch_npu', 0)} 个、torch.npu 接口 {out['ops_count'].get('torch.npu', 0)} 个、"
                       f"torch_npu._C 符号 {len(out['torch_npu._C'])} 个（去重；明细见 ops）", **out)


# --------------------------------------------------------------------------------------
# 4. 权重与配置
# --------------------------------------------------------------------------------------
def _rss_bytes():
    try:
        import resource
        n = resource.getrusage(resource.RUSAGE_SELF).ru_maxrss
        return int(n) * (1 if sys.platform == "darwin" else 1024)  # Linux 是 KB，macOS 是字节
    except Exception:  # noqa: BLE001
        return None


def probe_model(model_dir, load_weights=False):
    if not model_dir:
        return verdict(None, "未给 --model：跳过（配置和权重都没有探测）", skipped=True)
    d = Path(model_dir)
    if not d.is_dir():
        return verdict(False, f"--model {d} 不是目录")
    out = {"model_dir": str(d)}
    try:
        cfg = json.loads((d / "config.json").read_text(encoding="utf-8"))
        out["config"] = {k: cfg.get(k) for k in ("architectures", "model_type", "num_hidden_layers", "num_attention_heads", "num_key_value_heads",
                                                 "hidden_size", "intermediate_size", "head_dim", "torch_dtype", "vocab_size", "tie_word_embeddings")}
        out["config"]["param_bytes_by_dtype"] = None
    except Exception as e:  # noqa: BLE001
        return verdict(False, f"读 config.json 失败：{_exc(e)}", **out)
    st_files = sorted(p.name for p in d.glob("*.safetensors"))
    out["safetensors_files"] = st_files
    ok, reason = True, f"config：{out['config']['num_hidden_layers']} 层，{out['config']['num_attention_heads']} 头，hidden {out['config']['hidden_size']}"
    if load_weights:
        try:
            from safetensors.torch import load_file
        except Exception as e:  # noqa: BLE001
            out["weights"] = {"ok": False, "error": _exc(e)}
            return verdict(None, reason + "；权重没有加载（safetensors 不可用）", **out)
        if not st_files:
            out["weights"] = {"ok": False, "error": "目录里没有 *.safetensors"}
            return verdict(None, reason + "；目录里没有 safetensors 权重", **out)
        try:
            rss0, t0 = _rss_bytes(), time.perf_counter()
            tensors = {}
            for f in st_files:
                tensors.update(load_file(str(d / f), device="cpu"))
            dt, rss1 = time.perf_counter() - t0, _rss_bytes()
            n = sum(int(t.numel()) for t in tensors.values())
            out["weights"] = {"ok": True, "tensors": len(tensors), "params": n, "load_s": round(dt, 2),
                              "rss_delta_mb": round((rss1 - rss0) / 2**20, 1) if rss0 is not None and rss1 is not None else None,
                              "rss_peak_mb": round(rss1 / 2**20, 1) if rss1 is not None else None,
                              "devices": sorted({str(t.device) for t in tensors.values()}), "first_keys": sorted(tensors)[:8]}
            reason += f"；权重 {len(tensors)} 个张量 / {n / 1e9:.2f} B 参数加载到 CPU 用时 {dt:.1f} s"
            del tensors
        except Exception as e:  # noqa: BLE001
            out["weights"] = {"ok": False, "error": _exc(e)}
            ok = None
            reason += f"；权重加载失败：{_exc(e, 200)}"
    return verdict(ok, reason, **out)


# --------------------------------------------------------------------------------------
# 5. ACL 后端
# --------------------------------------------------------------------------------------
def probe_acl(no_timing=True, acl_lib=None):
    script = HERE / "acl_probe.py"
    if not script.is_file():
        return verdict(False, f"找不到 {script}")
    args = [sys.executable, str(script), "--no-timing"]  # 不加 --touch-device：卡可能被别人的服务占用，默认只做到读设备数
    if acl_lib:
        args += ["--lib", acl_lib]
    import tempfile
    with tempfile.TemporaryDirectory() as d:
        out_json = Path(d) / "cap.json"
        args += ["--output", str(out_json)]
        try:
            p = subprocess.run(args, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True, timeout=600)
            rc, out = p.returncode, (p.stdout or "") + (p.stderr or "")
        except subprocess.TimeoutExpired:
            return verdict(False, "acl_probe.py --no-timing 超过 600 秒未结束", ok=False)
        cap = None
        if out_json.exists():
            try:
                cap = json.loads(out_json.read_text(encoding="utf-8"))
            except Exception:  # noqa: BLE001
                cap = None
    ok = rc == 0 and cap is not None and cap.get("ok") is True
    return verdict(True if ok else False, "acl_probe.py --no-timing 通过" if ok else f"acl_probe.py 退出码 {rc}，failed_at={cap and cap.get('failed_at')}："
                   f"{(cap or {}).get('reason') or _tail(out, 300)}", probe_ok=ok, exit_code=rc, failed_at=(cap or {}).get("failed_at"),
                   capabilities=(cap or {}).get("capabilities"), device_count=(cap or {}).get("device_count"),
                   library=(cap or {}).get("library", {}).get("path") if cap else None, output_tail=_tail(out, 1200))


# --------------------------------------------------------------------------------------
# 汇总
# --------------------------------------------------------------------------------------
def _kv(d, *keys):
    cur = d
    for k in keys:
        if not isinstance(cur, dict):
            return "NA"
        cur = cur.get(k)
    return "NA" if cur is None else cur


def render_report(res):
    """人能直接抄走的文字汇报：一行一项，值里不要有换行。"""
    e, s, o, m, a = (res["prerequisites"].get(k) or verdict(None, "未探测（环境不具备，提前结束）", results={}, ops={}, ops_count={}, torch_npu_C=[], roots={})
                      for k in ("env", "stub_strategy", "ops_scan", "model", "acl"))
    s.setdefault("results", {})
    o.setdefault("ops", {})
    o.setdefault("torch_npu._C", [])
    L = [f"=== E2E-H 可行性探测 文字汇报 v1 ===",
         f"e2e|host|{res['hostname']}|{res['machine']}|py={res['python']}|{res['created']}",
         f"e2e|env|verdict={e['verdict']}|torch={_kv(e, 'torch', 'version')}|torch_npu={_kv(e, 'torch_npu', 'version')}|vllm={_kv(e, 'vllm', 'version')}"
         f"|vllm_ascend={_kv(e, 'vllm_ascend', 'version')}|libascendcl={_kv(e, 'torch_npu', 'acl_dependency', 'depends_on_libascendcl')}"
         f"|acl_devcount={_kv(e, 'acl_device_count', 'device_count')}|safetensors={_kv(e, 'safetensors', 'found')}",
         f"e2e|oldpath|updatable_graph={_kv(e, 'vllm_ascend', 'old_path_symbols', 'updatable_graph.py')}"
         f"|update_graph_params={_kv(e, 'vllm_ascend', 'old_path_symbols', 'update_graph_params_in_attention_v1')}"
         f"|update_full_graph_params={_kv(e, 'vllm_ascend', 'old_path_symbols', 'update_full_graph_params_in_acl_graph')}"]
    for n in STRATEGIES:
        r = s["results"].get(n)
        if not r:
            L.append(f"e2e|{n}|verdict=NA|reason=未探测")
            continue
        fails = [x for x in r.get("steps", []) if x.get("required") and x.get("ok") is not True]
        step = fails[0]["name"] if fails else "NA"
        err = (fails[0].get("error") or "NA") if fails else "NA"
        L.append(f"e2e|{n}|{r['title']}|verdict={r['verdict']}({r['verdict_cn']})|failed_step={step}|err={str(err).replace(chr(10), ' ')[:300]}|"
                 f"elapsed={r.get('elapsed_s')}s|reason={str(r['reason']).replace(chr(10), ' ')[:300]}")
    L.append(f"e2e|stub_best|best={s.get('best') or 'NA'}|verdict={s['verdict']}")
    L.append(f"e2e|ops|torch_npu_ops={_kv(o, 'ops_count', 'torch_npu')}|torch_npu_C={len(o.get('torch_npu._C') or [])}|torch_npu_apis={_kv(o, 'ops_count', 'torch.npu')}"
             f"|qwen3.py_files_with_calls={_kv(o, 'roots', 'qwen3.py', 'files_with_calls')}|layers_files_with_calls={_kv(o, 'roots', 'vllm/model_executor/layers/', 'files_with_calls')}"
             f"|vllm_ascend_files_with_calls={_kv(o, 'roots', 'vllm_ascend', 'files_with_calls')}|layers_from_config={_kv(o, 'qwen3_layers_from_config', 'range(config.num_hidden_layers) in qwen2.py')}")
    L.append("e2e|ops_names|torch_npu=" + ",".join((o.get("ops") or {}).get("torch_npu", [])[:60]))
    L.append("e2e|ops_names|torch.npu=" + ",".join((o.get("ops") or {}).get("torch.npu", [])[:60]))
    w = m.get("weights") or {}
    L.append(f"e2e|model|verdict={m['verdict']}|layers={_kv(m, 'config', 'num_hidden_layers')}|heads={_kv(m, 'config', 'num_attention_heads')}"
             f"|kv_heads={_kv(m, 'config', 'num_key_value_heads')}|hidden={_kv(m, 'config', 'hidden_size')}|weights_loaded={_kv(w, 'ok')}"
             f"|load_s={_kv(w, 'load_s')}|rss_delta_mb={_kv(w, 'rss_delta_mb')}|params={_kv(w, 'params')}")
    L.append(f"e2e|acl|verdict={a['verdict']}|probe_ok={_kv(a, 'probe_ok')}|failed_at={_kv(a, 'failed_at')}|device_count={_kv(a, 'device_count')}|lib={_kv(a, 'library')}")
    L.append(f"e2e|exit|code={res['exit_code']}")
    L += ["", "结论（自动生成，供参考）：", f"- 环境：{e['reason']}", f"- 替身策略：{s['reason']}"]
    for n in STRATEGIES:
        r = s["results"].get(n)
        if not r:
            continue
        fails = [x for x in r.get("steps", []) if x.get("required") and x.get("ok") is not True]
        if fails:
            L.append(f"  {n} {r['title']} → {r['verdict_cn']}；卡在：" + "；".join(f"{x['name']}（{str(x.get('error'))[:160]}）" for x in fails))
        else:
            L.append(f"  {n} {r['title']} → {r['verdict_cn']}；{r['reason'][:200]}")
    L += [f"- 算子扫描：{o['reason']}", f"- 模型：{m['reason']}", f"- ACL：{a['reason']}", "=== 结束 ==="]
    return "\n".join(L)


def main(argv=None):
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--model", help="模型目录（含 config.json）")
    ap.add_argument("--load-weights", action="store_true", help="用 safetensors 把权重加载到 CPU 内存（默认不做；不跑前向）")
    ap.add_argument("--strategies", default=",".join(STRATEGIES), help="要试的策略，逗号分隔（默认 S1,S2,S3）")
    ap.add_argument("--timeout", type=float, default=240, help="每个策略子进程的超时秒数（import vllm 首次可能很慢）")
    ap.add_argument("--no-acl", action="store_true", help="跳过两项 ACL 探测（不做 aclInit，不跑 acl_probe.py）")
    ap.add_argument("--acl-lib", default=None, help="ACL 运行时库路径（可选）")
    ap.add_argument("--output", type=Path, default=HERE / "e2e_probe.json")
    ap.add_argument("--strategy", choices=STRATEGIES, help=argparse.SUPPRESS)  # 内部：子进程入口
    ap.add_argument("--selftest", action="store_true")
    a = ap.parse_args(argv)
    if a.selftest:
        return selftest()
    if a.strategy:
        return strategy_main(a.strategy)
    names = tuple(x.strip() for x in a.strategies.split(",") if x.strip()) or STRATEGIES
    bad = [n for n in names if n not in STRATEGIES]
    if bad:
        ap.error(f"--strategies 只能是 {STRATEGIES}，收到 {bad}")
    res = {"schema": SCHEMA, "created": datetime.datetime.now().isoformat(timespec="seconds"), "hostname": socket.gethostname().split(".")[0],
           "machine": platform.machine(), "platform": platform.platform(), "python": sys.version.split()[0], "prerequisites": {}}
    P = res["prerequisites"]
    P["env"] = probe_env(a.acl_lib, do_acl=not a.no_acl)
    print(f"[1/5] 环境：{P['env']['verdict_cn']} — {P['env']['reason']}")
    code = EXIT_OK
    if P["env"]["verdict"] == "false":
        code = EXIT_NOT_CAPABLE  # 没有 torch / vllm_ascend：后面的都做不了，直接结束
    else:
        try:
            print("[2/5] 替身策略（每个一个子进程，超时 %g s）" % a.timeout)
            P["stub_strategy"] = probe_strategies(names, a.timeout)
            for n in names:
                r = P["stub_strategy"]["results"][n]
                print(f"  {n} → {r['verdict_cn']}：{r['reason'][:300]}")
        except Exception as e:  # noqa: BLE001
            P["stub_strategy"] = verdict(None, f"策略探测自身异常：{_exc(e)}", traceback=traceback.format_exc()[-1500:])
            print("  策略探测自身异常：" + _exc(e))
        for key, fn, label in (("ops_scan", scan_ops, "算子静态扫描"),):
            try:
                P[key] = fn()
            except Exception as e:  # noqa: BLE001
                P[key] = verdict(None, f"{label}自身异常：{_exc(e)}", traceback=traceback.format_exc()[-1500:])
            print(f"[3/5] {label}：{P[key]['verdict_cn']} — {P[key]['reason'][:300]}")
        try:
            P["model"] = probe_model(a.model, a.load_weights)
        except Exception as e:  # noqa: BLE001
            P["model"] = verdict(None, f"模型探测自身异常：{_exc(e)}", traceback=traceback.format_exc()[-1500:])
        print(f"[4/5] 模型：{P['model']['verdict_cn']} — {P['model']['reason']}")
        if not a.no_acl:
            try:
                P["acl"] = probe_acl(acl_lib=a.acl_lib)
            except Exception as e:  # noqa: BLE001
                P["acl"] = verdict(None, f"ACL 探测自身异常：{_exc(e)}", traceback=traceback.format_exc()[-1500:])
        else:
            P["acl"] = verdict(None, "--no-acl：跳过", skipped=True)
        print(f"[5/5] ACL 后端：{P['acl']['verdict_cn']} — {P['acl']['reason'][:300]}")
    res["exit_code"] = code
    res["report_text"] = render_report(res)
    a.output.parent.mkdir(parents=True, exist_ok=True)
    a.output.write_text(json.dumps(res, ensure_ascii=False, indent=2, default=str) + "\n", encoding="utf-8")
    print()
    print(res["report_text"])
    print(f"\n已写出：{a.output}")
    return code


# --------------------------------------------------------------------------------------
# 自检：临时目录里放假 torch / torch_npu / vllm / vllm_ascend / safetensors
# --------------------------------------------------------------------------------------
FAKE_TORCH = r'''
import os, time
__version__ = "0.0-fake"
if os.environ.get("FAKE_TORCH_SLEEP"):
    time.sleep(float(os.environ["FAKE_TORCH_SLEEP"]))
_rename = {"name": "privateuseone"}

class _Dtype:
    def __init__(self, n): self.name = n
    def __str__(self): return "torch." + self.name

float32 = _Dtype("float32")
int64 = _Dtype("int64")

class _Device:
    def __init__(self, name):
        if isinstance(name, _Device):
            name = name.type
        self.type = str(name).split(":")[0]
        self.index = int(str(name).split(":")[1]) if ":" in str(name) else None
    def __str__(self): return self.type + ("" if self.index is None else ":" + str(self.index))

device = _Device

class Tensor:
    def __init__(self, n, dtype="float32", dev=None):
        self._n, self.dtype, self.device = n, _Dtype(dtype), _Device(dev or "cpu")
        self.shape = (n,)
    def numel(self): return self._n
    def __add__(self, other): return Tensor(self._n, self.dtype.name, str(self.device))
    def sum(self): return self
    def __float__(self): return float(self._n)
    def empty_like(self): return Tensor(self._n, self.dtype.name, str(self.device))
    def item(self): return 0

def zeros(*shape, dtype=None, device=None):
    name = device.type if isinstance(device, _Device) else str(device or "cpu").split(":")[0]
    if name not in ("cpu", "privateuseone", _rename["name"]):
        raise RuntimeError("Device '" + name + "' not found.")
    if name != "cpu" and not _empty_kernel.get("reg"):
        raise RuntimeError("Could not run 'aten::empty.memory_format' with arguments from the 'PrivateUse1' backend.")
    return Tensor(int(shape[0]), (dtype or _Dtype("float32")).name if dtype else "float32", "cpu")

def empty(*shape, dtype=None, device=None, **kw): return zeros(*shape, dtype=dtype, device=device)
def empty_like(t): return t.empty_like()
_empty_kernel = {"reg": False}

class _Lib:
    def impl(self, name, key, fn):
        if key != "PrivateUse1": raise ValueError(key)
        _empty_kernel["reg"] = True

library = _Lib()

class _Utils:
    @staticmethod
    def rename_privateuse1_backend(name):
        if _rename["name"] != "privateuseone": raise RuntimeError("already renamed")
        _rename["name"] = name

utils = _Utils()
'''


def _write_fake_packages(d, sleep=False):
    """在 d 下造假包：torch / torch_npu / vllm / vllm_ascend / safetensors。返回 d。"""
    d = Path(d)
    (d / "torch").mkdir(parents=True)
    (d / "torch" / "__init__.py").write_text(FAKE_TORCH, encoding="utf-8")
    (d / "torch_npu.py").write_text("__version__ = '0.0-fake'\n", encoding="utf-8")
    (d / "vllm" / "platforms").mkdir(parents=True)
    (d / "vllm" / "__init__.py").write_text("__version__ = '0.0-fake'\n", encoding="utf-8")
    (d / "vllm" / "config.py").write_text(
        "class DeviceConfig:\n"
        "    def __init__(self, device='auto'):\n"
        "        self.device_type = device\n"
        "        self.device = device\n", encoding="utf-8")
    (d / "vllm" / "platforms" / "__init__.py").write_text(
        "class NPUPlatform:\n    device_type = 'npu'\n    def get_worker_cls(self): return 'fake.worker.NPUModelRunner'\n"
        "class CpuPlatform:\n    device_type = 'cpu'\n    def get_worker_cls(self): return 'cpu'\n"
        "current_platform = NPUPlatform()\n", encoding="utf-8")
    (d / "vllm" / "model_executor" / "models").mkdir(parents=True)
    (d / "vllm" / "model_executor" / "models" / "qwen3.py").write_text(
        "class Qwen3Model(Qwen2Model):\n    pass\n", encoding="utf-8")
    (d / "vllm" / "model_executor" / "models" / "qwen2.py").write_text(
        "from torch_npu import npu_rms_norm\nrange(config.num_hidden_layers)\n", encoding="utf-8")
    (d / "vllm" / "model_executor" / "layers").mkdir(parents=True)
    (d / "vllm" / "model_executor" / "layers" / "layernorm.py").write_text(
        "x = torch_npu.npu_rms_norm(x, w)\ny = torch.npu.current_stream()\n", encoding="utf-8")
    (d / "vllm_ascend").mkdir()
    (d / "vllm_ascend" / "__init__.py").write_text("__version__ = '0.0-fake'\n", encoding="utf-8")
    for sub in ("attention", "compilation", "worker"):
        (d / "vllm_ascend" / sub).mkdir()
        (d / "vllm_ascend" / sub / "__init__.py").write_text("", encoding="utf-8")
    (d / "vllm_ascend" / "attention" / "attention_v1.py").write_text(
        "class AscendAttentionBackendImpl:\n    @staticmethod\n    def update_graph_params(*a, **k):\n        torch_npu._npu_paged_attention(query=None)\n", encoding="utf-8")
    (d / "vllm_ascend" / "compilation" / "acl_graph.py").write_text("def update_full_graph_params(*a, **k):\n    return None\n", encoding="utf-8")
    (d / "vllm_ascend" / "worker" / "model_runner.py").write_text("class NPUModelRunner:\n    def execute_model(self, s):\n        return 'ran'\n", encoding="utf-8")
    (d / "safetensors").mkdir()
    (d / "safetensors" / "__init__.py").write_text("", encoding="utf-8")
    (d / "safetensors" / "torch.py").write_text(
        "class T:\n    def __init__(self): self.numel = lambda: 1000\n    device = 'cpu'\n"
        "def load_file(path, device='cpu'):\n    return {'a': T(), 'b': T()}\n", encoding="utf-8")
    return d


FAKE_MODEL_CONFIG = {"architectures": ["Qwen3ForCausalLM"], "model_type": "qwen3", "num_hidden_layers": 36, "num_attention_heads": 32,
                     "num_key_value_heads": 8, "hidden_size": 2560, "intermediate_size": 9728, "torch_dtype": "bfloat16"}


def _run_probe(args, env_extra=None, path_prepend=None):
    env = dict(os.environ, PYTHONDONTWRITEBYTECODE="1")
    for k in ("E2E_HIDE_MODULES", "FAKE_TORCH_SLEEP", "E2E_STRATEGY_JSON"):
        env.pop(k, None)
    env.update(env_extra or {})
    if path_prepend is None:
        env.pop("PYTHONPATH", None)
    else:
        env["PYTHONPATH"] = str(path_prepend)
    p = subprocess.run([sys.executable, str(Path(__file__).resolve()), *args], stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True, env=env)
    return p.returncode, (p.stdout or "") + (p.stderr or "")


def selftest():
    import tempfile
    ok = True

    def check(name, cond, detail=""):
        nonlocal ok
        print(f"{'通过' if cond else '不通过'}  {name}" + (f"  ← {str(detail)[:300]}" if not cond and detail else ""))
        ok = ok and bool(cond)

    with tempfile.TemporaryDirectory() as d:
        fake = _write_fake_packages(Path(d) / "fakes")
        model = Path(d) / "model"
        model.mkdir()
        (model / "config.json").write_text(json.dumps(FAKE_MODEL_CONFIG), encoding="utf-8")
        (model / "model.safetensors").write_bytes(b"fake")
        # 1. 全流程能跑完、json schema 正确
        out = Path(d) / "probe.json"
        rc, text = _run_probe(["--model", str(model), "--load-weights", "--output", str(out), "--timeout", "60"], path_prepend=fake)
        res = json.loads(out.read_text(encoding="utf-8")) if out.exists() else {}
        check("有假 torch / vllm_ascend 时：退出码 0", rc == 0, f"rc={rc}\n{text[-1200:]}")
        check("json schema = acl_e2e_probe/1，五个前提各一个键", res.get("schema") == SCHEMA and set(res.get("prerequisites", {})) == {"env", "stub_strategy", "ops_scan", "model", "acl"})
        P = res.get("prerequisites", {})
        vs = {k: P.get(k, {}).get("verdict") for k in P}
        check("每个前提的 verdict 都是 true/false/unknown 且带 reason", all(v in ("true", "false", "unknown") for v in vs.values()) and all(P[k].get("reason") for k in P))
        check("env：torch / torch_npu / vllm / vllm_ascend 版本都读到了", P["env"]["torch"]["version"] == "0.0-fake" and P["env"]["torch_npu"]["ok"] and P["env"]["vllm_ascend"]["ok"])
        check("没有 ACL 库的机器：acl_device_count 优雅记为不可行、不崩溃", P["env"].get("acl_device_count", {}).get("ok") is False and "reason" in P["env"]["acl_device_count"])
        S = P["stub_strategy"]["results"]
        check("三个策略都在子进程里跑完，各有 verdict / steps / reason", set(S) == {"S1", "S2", "S3"} and all(S[n].get("steps") is not None and S[n].get("reason") for n in S))
        check("S1：改名后原样建 npu 张量失败被记下，再试 CPU kernel，最终结论为不可行（张量 device 是 cpu）",
              S["S1"]["verdict"] == "false" and any(x["name"].endswith("（原样）") and x["ok"] is False for x in S["S1"]["steps"]) and any("PrivateUse1" in x["name"] and x["ok"] for x in S["S1"]["steps"]))
        check("S2：真 torch_npu 导入、platform 信息、DeviceConfig(device='cpu') 都有记录", S["S2"]["verdict"] in ("true", "unknown") and
              any(x["name"] == "DeviceConfig(device='cpu')" and x["ok"] for x in S["S2"]["steps"]) and any(x["name"] == "vllm.platforms.current_platform" and x["ok"] for x in S["S2"]["steps"]))
        s3_steps = {x["name"]: x for x in S["S3"]["steps"]}
        check("S3：兜底算子按 out= / 形状返回 CPU 张量，三个子模块都导入", S["S3"]["verdict"] == "true" and s3_steps["stub_calls"]["detail"]["torch_npu"].get("npu_rms_norm") == 1
              and all(v == "ok" for k, v in s3_steps["import_vllm_ascend"]["detail"].items()))
        check("ops_scan：去重后的名字清单里有无 rms_norm、current_stream、_npu_paged_attention", {"npu_rms_norm", "current_stream", "_npu_paged_attention"} <= set(P["ops_scan"]["ops"]["torch_npu"] + P["ops_scan"]["ops"]["torch.npu"]))
        check("ops_scan：确认层数来自 config（qwen2.py 里有 range(config.num_hidden_layers)）", P["ops_scan"]["qwen3_layers_from_config"]["range(config.num_hidden_layers) in qwen2.py"] is True)
        check("model：层数 / 头数 / hidden 读到，--load-weights 记录了耗时和张量数", P["model"]["config"]["num_hidden_layers"] == 36 and P["model"]["weights"]["tensors"] == 2 and "load_s" in P["model"]["weights"])
        check("acl：acl_probe.py 在无卡机器上退出码 2，被记为不可行", P["acl"]["verdict"] == "false" and P["acl"]["exit_code"] == 2)
        check("report_text 是一段带 e2e| 行的文字", res.get("report_text", "").count("\ne2e|") >= 8)
        # 2. 没有 torch：退出码 2
        rc, text = _run_probe(["--output", str(Path(d) / "p2.json"), "--no-acl"], env_extra={"E2E_HIDE_MODULES": "torch,vllm_ascend"})
        res2 = json.loads((Path(d) / "p2.json").read_text(encoding="utf-8"))
        check("没有 torch / vllm_ascend 时：退出码 2，json 仍写出，env.verdict=false", rc == 2 and res2["prerequisites"]["env"]["verdict"] == "false" and "torch" in res2["prerequisites"]["env"]["reason"])
        rc, text = _run_probe(["--output", str(Path(d) / "p3.json"), "--no-acl"], env_extra={"E2E_HIDE_MODULES": "torch"})
        check("没有 torch（但 vllm_ascend 在）时：退出码 2", rc == 2)
        # 3. 策略子进程超时被正确记为不可行
        rc, text = _run_probe(["--output", str(Path(d) / "p4.json"), "--no-acl", "--strategies", "S1", "--timeout", "3"], path_prepend=fake, env_extra={"FAKE_TORCH_SLEEP": "60"})
        res3 = json.loads((Path(d) / "p4.json").read_text(encoding="utf-8"))
        S1 = res3["prerequisites"]["stub_strategy"]["results"]["S1"]
        check("策略子进程超时：该策略记为不可行、reason 含'超时'，探测本身仍以退出码 0 结束", rc == 0 and S1["verdict"] == "false" and "超时" in S1["reason"] and S1["rc"] == "timeout", f"rc={rc} S1={S1.get('reason')}")
        # 4. 参数校验
        rc, text = _run_probe(["--strategies", "S9", "--no-acl"], path_prepend=fake)
        check("--strategies 给了不存在的策略：argparse 报错退出", rc == 2 and "S9" in text)
    print("e2e_probe.py 自检：" + ("通过" if ok else "不通过"))
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
