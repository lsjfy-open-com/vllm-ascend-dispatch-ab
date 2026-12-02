#!/usr/bin/env python3
"""mock_npu.py 的可选真实 ACL 后端（纯 ctypes，只依赖标准库）。默认不启用。

为什么要有它：mock_npu.py 把 torch / torch_npu / 驱动这一层换成"只计数、不耗时"的函数，所以一步的
时间只含主机 Python。在"鲲鹏 920 + HDK + CANN + 有卡但不能跑模型"的机器上，ACL 运行时本身可以调用：
让 mock 里对应"向设备发调用"的函数在计数之外真的向设备发一次轻量调用（异步 H2D memcpy、record event、
synchronize stream），整步时间就变成"Python 工作量 + 真实驱动入口成本"。A 和 B 发出的调用次数完全相同，
所以 B 省掉的绝对值应当基本不变、相对占比变小——这个"真实占比"才是优化在真机主机侧的预期收益上限。

怎么接到 mock 上（不改 mock 的默认行为）：
  - mock_npu.py 里原来的替身函数一个字节都不动。attach(backend) 把 sys.modules 里 torch.npu / torch_npu
    的对应属性和 Event.record / Stream.synchronize 等方法换成"先调原替身（计数 + 轨迹），再让后端发调用"的包装；
    detach() 原样换回。没有 attach 时，默认路径一行额外代码都不执行。
  - 后端只实现一个很小的接口：load / emit(name, ...) / handler(name) / sync / close / describe，内部把"跨界计数名"映射到
    ACL 动作（h2d / record / wait / sync / none），映射可以用 --acl-map 改。

本文件里的几种对象：
  FakeBackend       接口的假实现：只计数，不碰 ctypes。给 --selftest 和 CI 验证"注入逻辑、计数不变、开关默认关闭"。
  CtypesAclBackend  真实实现：用 AclLib（ctypes 封装）调 ACL。给有卡的 920 机器。
  AclLib            ctypes 封装：每个函数显式声明 argtypes / restype，返回 ACL 错误码（不抛异常）。
  FakeAclLib        与 AclLib 同名同方法的假库，用于在没有 ACL 的机器上自检 CtypesAclBackend 和 acl_probe.py 的控制流。

------------------------------------------------------------------------------------------
API 签名与常量的出处（2026-12-02 核对；**都未经真机验证，由 acl/acl_probe.py 在机器上探测确认**）：
  - CANN runtime 开源镜像 https://github.com/hicann/runtime 的 include/external/acl/acl_rt.h、acl_base_rt.h、
    error_codes/rt_error_codes.h（头文件注释 "Current version is 1.17.0"，对应 CANN 9.x）。
  - https://github.com/Ascend/pytorch 的 third_party/acl/libs/acl.cpp（torch_npu 编译用的桩，签名一致）。
  - CANN 8.5 文档：libascendcl.so 自 8.5.0 起标记废弃，推荐 libacl_rt.so；aclrtMemcpyAsync 对锁页内存是异步的，
    对非锁页内存会阻塞到拷贝完成。所以探测脚本对两种内存都量。

关键常量：
  ACL_SUCCESS = 0                              acl_base_rt.h: static const int ACL_SUCCESS = 0;
  ACL_ERROR_INVALID_PARAM = 100000             acl_base_rt.h
  ACL_ERROR_UNINITIALIZE = 100001              acl_base_rt.h
  ACL_ERROR_REPEAT_INITIALIZE = 100002         acl_base_rt.h
  ACL_ERROR_RT_PARAM_INVALID = 107000          rt_error_codes.h
  ACL_ERROR_RT_NO_DEVICE = 207004              rt_error_codes.h
  ACL_ERROR_RT_NO_PERMISSION = 207006          rt_error_codes.h
  ACL_MEM_MALLOC_HUGE_FIRST = 0                acl_rt.h 的 aclrtMemMallocPolicy 第一项（枚举无显式赋值）
  aclrtMemcpyKind                              acl_rt.h 里顺序为 HOST_TO_HOST, HOST_TO_DEVICE, DEVICE_TO_HOST, DEVICE_TO_DEVICE，
                                               即 0 / 1 / 2 / 3；**早期 CANN（5.x–7.x 的 acl_base.h）顺序是 DEVICE_TO_DEVICE 在前**，
                                               HOST_TO_DEVICE = 2。枚举没有显式赋值，不同版本数值可能不同。本模块不写死：
                                               acl_probe.py 用"写过去、读回来、比对"确认本机是哪一套，结果写进 acl_capabilities.json
                                               的 memcpy_kind_layout 字段，CtypesAclBackend 只认这个字段。

各函数签名（均为 extern "C"，返回 aclError = int）：
  aclError aclInit(const char *configPath);
  aclError aclFinalize();
  aclError aclrtGetDeviceCount(uint32_t *count);
  aclError aclrtSetDevice(int32_t deviceId);
  aclError aclrtGetDevice(int32_t *deviceId);
  aclError aclrtResetDevice(int32_t deviceId);
  aclError aclrtGetRunMode(aclrtRunMode *runMode);
  aclError aclrtGetVersion(int32_t *majorVersion, int32_t *minorVersion, int32_t *patchVersion);   // 9.2.0 起标记废弃，仍可能存在
  aclError aclrtGetMemInfo(aclrtMemAttr attr, size_t *free, size_t *total);
  aclError aclrtMalloc(void **devPtr, size_t size, aclrtMemMallocPolicy policy);
  aclError aclrtFree(void *devPtr);
  aclError aclrtMallocHost(void **hostPtr, size_t size);
  aclError aclrtFreeHost(void *hostPtr);
  aclError aclrtCreateStream(aclrtStream *stream);
  aclError aclrtDestroyStream(aclrtStream stream);
  aclError aclrtSynchronizeStream(aclrtStream stream);
  aclError aclrtCreateEvent(aclrtEvent *event);
  aclError aclrtDestroyEvent(aclrtEvent event);
  aclError aclrtRecordEvent(aclrtEvent event, aclrtStream stream);
  aclError aclrtStreamWaitEvent(aclrtStream stream, aclrtEvent event);
  aclError aclrtSynchronizeEvent(aclrtEvent event);
  aclError aclrtMemcpy(void *dst, size_t destMax, const void *src, size_t count, aclrtMemcpyKind kind);
  aclError aclrtMemcpyAsync(void *dst, size_t destMax, const void *src, size_t count, aclrtMemcpyKind kind, aclrtStream stream);
  const char *aclGetRecentErrMsg(void);
  句柄类型（acl_base_rt.h）：typedef void* aclrtStream; typedef void* aclrtEvent; typedef void* aclrtContext;

    python3 acl_backend.py --selftest       # CI / 本机：映射、字节数、注入与还原、真实实现类对假库的控制流
"""
import argparse
import collections
import ctypes
import fnmatch
import json
import os
import sys
from pathlib import Path

ACL_SUCCESS = 0
ACL_ERROR_INVALID_PARAM = 100000
ACL_ERROR_UNINITIALIZE = 100001
ACL_ERROR_REPEAT_INITIALIZE = 100002
ACL_ERROR_RT_PARAM_INVALID = 107000
ACL_ERROR_RT_NO_DEVICE = 207004
ACL_ERROR_RT_NO_PERMISSION = 207006
ERROR_HINTS = {
    ACL_ERROR_INVALID_PARAM: "参数非法",
    ACL_ERROR_UNINITIALIZE: "ACL 未初始化（aclInit 没有成功）",
    ACL_ERROR_REPEAT_INITIALIZE: "aclInit 重复调用",
    ACL_ERROR_RT_PARAM_INVALID: "运行时参数非法",
    ACL_ERROR_RT_NO_DEVICE: "没有可用设备：没有卡、驱动没起来，或容器里没挂 /dev/davinci*",
    ACL_ERROR_RT_NO_PERMISSION: "没有设备权限：用户不在驱动用户组（常见 HwHiAiUser），或容器没有 --device",
}


def error_text(rc):
    name = ERROR_HINTS.get(rc)
    return f"错误码 {rc}" + (f"（{name}）" if name else "")


# 两套已知的 aclrtMemcpyKind 排列。键名写进 acl_capabilities.json。
MEMCPY_KIND_LAYOUTS = {
    "h2d=1,d2h=2": {"H2D": 1, "D2H": 2},  # CANN 9.x 头文件（hicann/runtime 镜像 acl_rt.h）
    "h2d=2,d2h=1": {"H2D": 2, "D2H": 1},  # 早期 CANN 5.x–7.x 头文件（acl_base.h）
}

# 默认映射：跨界计数名 → ACL 动作。可用 --acl-map 覆盖，例如 "op_*=h2d,update_begin=none"。
#   h2d     一次异步 H2D memcpy（锁页 → 预分配设备内存，字节数取自调用参数）
#   record  aclrtRecordEvent（驱动入口，不带数据）
#   wait    aclrtStreamWaitEvent
#   sync    aclrtSynchronizeStream
#   none    不发调用（只计数）
# 故意不映射的：replay（真图回放没有图无法复现；它是设备侧的大头，不在本后端建模内）、
#   stream_scope_enter/exit（设当前流，线程内状态，不是驱动调用）、pa_get_workspace / ws_query_*（aclnn 的主机 tiling）。
DEFAULT_MAPPING = {
    "op_*": "h2d",
    "update_begin": "record",
    "update_end": "record",
    "event_record": "record",
    "event_wait": "wait",
    "stream_sync": "sync",
    "h2d_copy": "h2d",
}
ACTIONS = ("h2d", "record", "wait", "sync", "none")


class AclBackendError(RuntimeError):
    """后端自身或 ACL 调用出错。"""


class AclBackendUnavailable(RuntimeError):
    """环境里没有可用的 ACL（没有库、没有卡、探测没通过、探测文件不合格）。run_ab.py 据此以退出码 2 结束。"""


# --------------------------------------------------------------------------------------
# 映射：跨界计数名 → ACL 动作
# --------------------------------------------------------------------------------------
def parse_mapping(text):
    """'op_*=h2d,update_begin=none' → {"op_*": "h2d", "update_begin": "none"}。空串 / None → 默认。"""
    if not text:
        return dict(DEFAULT_MAPPING)
    out = {}
    for part in text.split(","):
        part = part.strip()
        if not part:
            continue
        if "=" not in part:
            raise ValueError(f"--acl-map 的每一项都要写成 计数名=动作，收到 {part!r}")
        name, act = (x.strip() for x in part.split("=", 1))
        if act not in ACTIONS:
            raise ValueError(f"--acl-map 的动作只能是 {ACTIONS}，收到 {act!r}")
        out[name] = act
    return out


def resolve_mapping(mapping):
    """返回 {计数名: 动作}，通配符已展开。没有命中的计数名不在字典里（emit 直接返回）。"""
    return {k: v for k, v in (mapping or DEFAULT_MAPPING).items() if v != "none"}


def action_for(resolved, name, cache=None):
    """按'先精确、后通配'找计数名对应的动作；没有就 None。emit 在热路径上用它；传 cache（dict）时结果缓存在里面。"""
    if cache is not None:
        hit = cache.get(name, False)
        if hit is not False:
            return hit
    act = resolved.get(name)
    if act is None:
        for pattern, a in resolved.items():
            if ("*" in pattern or "?" in pattern) and fnmatch.fnmatchcase(name, pattern):
                act = a
                break
    if cache is not None:
        cache[name] = act
    return act


# --------------------------------------------------------------------------------------
# 字节数
# --------------------------------------------------------------------------------------
def nbytes_of(obj, _depth=0):
    """一次算子调用的参数总字节数：张量按 元素数 × element_size()，列表 / 元组 / 字典递归，标量按 8 字节。

    真实的算子调用并不把张量数据 H2D（张量本来就在设备上），这里的字节数只决定"模拟那一次驱动入口"要带多少数据。
    探测结果会说明主机侧入口延迟对 4 B / 64 B / 1 KB / 64 KB 是否敏感；不敏感时这个数取多少都不影响结论。
    """
    if _depth > 6:
        return 0
    n = 0
    if hasattr(obj, "numel") and callable(obj.numel):
        try:
            n += int(obj.numel()) * int(obj.element_size())
        except Exception:
            n += 8
    elif isinstance(obj, dict):
        for v in obj.values():
            n += nbytes_of(v, _depth + 1)
    elif isinstance(obj, (list, tuple)):
        for v in obj:
            n += nbytes_of(v, _depth + 1)
    elif obj is not None:
        n += 8
    return n


# --------------------------------------------------------------------------------------
# ctypes 封装
# --------------------------------------------------------------------------------------
# 名字 → (argtypes, 头文件里的签名)。所有函数 restype 都是 c_int（aclError），aclGetRecentErrMsg 例外。
_SIGNATURES = {
    "aclInit": ([ctypes.c_char_p], "aclError aclInit(const char *configPath);"),
    "aclFinalize": ([], "aclError aclFinalize();"),
    "aclrtGetDeviceCount": ([ctypes.POINTER(ctypes.c_uint32)], "aclError aclrtGetDeviceCount(uint32_t *count);"),
    "aclrtSetDevice": ([ctypes.c_int32], "aclError aclrtSetDevice(int32_t deviceId);"),
    "aclrtGetDevice": ([ctypes.POINTER(ctypes.c_int32)], "aclError aclrtGetDevice(int32_t *deviceId);"),
    "aclrtResetDevice": ([ctypes.c_int32], "aclError aclrtResetDevice(int32_t deviceId);"),
    "aclrtGetRunMode": ([ctypes.POINTER(ctypes.c_int32)], "aclError aclrtGetRunMode(aclrtRunMode *runMode);"),
    "aclrtGetVersion": ([ctypes.POINTER(ctypes.c_int32)] * 3, "aclError aclrtGetVersion(int32_t *majorVersion, int32_t *minorVersion, int32_t *patchVersion);"),
    "aclrtGetMemInfo": ([ctypes.c_int, ctypes.POINTER(ctypes.c_size_t), ctypes.POINTER(ctypes.c_size_t)],
                       "aclError aclrtGetMemInfo(aclrtMemAttr attr, size_t *free, size_t *total);"),
    "aclrtMalloc": ([ctypes.POINTER(ctypes.c_void_p), ctypes.c_size_t, ctypes.c_int],
                    "aclError aclrtMalloc(void **devPtr, size_t size, aclrtMemMallocPolicy policy);"),
    "aclrtFree": ([ctypes.c_void_p], "aclError aclrtFree(void *devPtr);"),
    "aclrtMallocHost": ([ctypes.POINTER(ctypes.c_void_p), ctypes.c_size_t], "aclError aclrtMallocHost(void **hostPtr, size_t size);"),
    "aclrtFreeHost": ([ctypes.c_void_p], "aclError aclrtFreeHost(void *hostPtr);"),
    "aclrtCreateStream": ([ctypes.POINTER(ctypes.c_void_p)], "aclError aclrtCreateStream(aclrtStream *stream);"),
    "aclrtDestroyStream": ([ctypes.c_void_p], "aclError aclrtDestroyStream(aclrtStream stream);"),
    "aclrtSynchronizeStream": ([ctypes.c_void_p], "aclError aclrtSynchronizeStream(aclrtStream stream);"),
    "aclrtCreateEvent": ([ctypes.POINTER(ctypes.c_void_p)], "aclError aclrtCreateEvent(aclrtEvent *event);"),
    "aclrtDestroyEvent": ([ctypes.c_void_p], "aclError aclrtDestroyEvent(aclrtEvent event);"),
    "aclrtRecordEvent": ([ctypes.c_void_p, ctypes.c_void_p], "aclError aclrtRecordEvent(aclrtEvent event, aclrtStream stream);"),
    "aclrtStreamWaitEvent": ([ctypes.c_void_p, ctypes.c_void_p], "aclError aclrtStreamWaitEvent(aclrtStream stream, aclrtEvent event);"),
    "aclrtSynchronizeEvent": ([ctypes.c_void_p], "aclError aclrtSynchronizeEvent(aclrtEvent event);"),
    "aclrtMemcpy": ([ctypes.c_void_p, ctypes.c_size_t, ctypes.c_void_p, ctypes.c_size_t, ctypes.c_int],
                    "aclError aclrtMemcpy(void *dst, size_t destMax, const void *src, size_t count, aclrtMemcpyKind kind);"),
    "aclrtMemcpyAsync": ([ctypes.c_void_p, ctypes.c_size_t, ctypes.c_void_p, ctypes.c_size_t, ctypes.c_int, ctypes.c_void_p],
                         "aclError aclrtMemcpyAsync(void *dst, size_t destMax, const void *src, size_t count, aclrtMemcpyKind kind, aclrtStream stream);"),
    "aclGetRecentErrMsg": ([], "const char *aclGetRecentErrMsg(void);"),
}


class AclLib:
    """libacl_rt.so / libascendcl.so 的 ctypes 封装。方法名与 FakeAclLib 一致，返回 ACL 错误码，不抛异常
    （库里缺符号时抛 RuntimeError，由调用方按步骤 try/except）。"""

    def __init__(self, cdll, path):
        self.cdll, self.path = cdll, str(path)
        self.fn, self.missing = {}, []
        for name, (argtypes, _sig) in _SIGNATURES.items():
            try:
                f = getattr(cdll, name)
            except AttributeError:
                self.missing.append(name)
                continue
            f.argtypes = argtypes
            f.restype = ctypes.c_char_p if name == "aclGetRecentErrMsg" else ctypes.c_int
            self.fn[name] = f
        self.log = []  # FakeAclLib 也用同名列表记录调用顺序，便于自检清理顺序

    # ---- 工具 ----
    def _call(self, name, *args):
        f = self.fn.get(name)
        if f is None:
            raise RuntimeError(f"{self.path} 里没有符号 {name}")
        return int(f(*args))

    def has_symbol(self, name):
        return name in self.fn or hasattr(self.cdll, name)

    # ---- 初始化 ----
    def init(self):
        return self._call("aclInit", None)

    def finalize(self):
        return self._call("aclFinalize")

    def recent_err_msg(self):
        f = self.fn.get("aclGetRecentErrMsg")
        if f is None:
            return None
        p = f()
        return p.decode("utf-8", "replace") if p else None

    # ---- 设备 ----
    def get_device_count(self):
        c = ctypes.c_uint32(0)
        rc = self._call("aclrtGetDeviceCount", ctypes.byref(c))
        return rc, c.value

    def set_device(self, device_id):
        return self._call("aclrtSetDevice", int(device_id))

    def get_device(self):
        d = ctypes.c_int32(-1)
        rc = self._call("aclrtGetDevice", ctypes.byref(d))
        return rc, d.value

    def reset_device(self, device_id):
        return self._call("aclrtResetDevice", int(device_id))

    def get_run_mode(self):
        m = ctypes.c_int32(-1)
        rc = self._call("aclrtGetRunMode", ctypes.byref(m))
        return rc, m.value

    def get_version(self):
        a, b, c = (ctypes.c_int32(-1) for _ in range(3))
        rc = self._call("aclrtGetVersion", ctypes.byref(a), ctypes.byref(b), ctypes.byref(c))
        return rc, (a.value, b.value, c.value)

    def get_mem_info(self, attr=0):
        free, total = ctypes.c_size_t(0), ctypes.c_size_t(0)
        rc = self._call("aclrtGetMemInfo", int(attr), ctypes.byref(free), ctypes.byref(total))
        return rc, free.value, total.value

    # ---- 内存 ----
    def malloc(self, size):
        p = ctypes.c_void_p()
        rc = self._call("aclrtMalloc", ctypes.byref(p), ctypes.c_size_t(size), 0)  # 0 = ACL_MEM_MALLOC_HUGE_FIRST
        return rc, p.value

    def malloc_host(self, size):
        p = ctypes.c_void_p()
        rc = self._call("aclrtMallocHost", ctypes.byref(p), ctypes.c_size_t(size))
        return rc, p.value

    def free(self, ptr):
        return self._call("aclrtFree", ctypes.c_void_p(ptr))

    def free_host(self, ptr):
        return self._call("aclrtFreeHost", ctypes.c_void_p(ptr))

    # ---- 流与事件 ----
    def create_stream(self):
        s = ctypes.c_void_p()
        rc = self._call("aclrtCreateStream", ctypes.byref(s))
        return rc, s.value

    def destroy_stream(self, stream):
        return self._call("aclrtDestroyStream", ctypes.c_void_p(stream))

    def synchronize_stream(self, stream):
        return self._call("aclrtSynchronizeStream", ctypes.c_void_p(stream))

    def create_event(self):
        e = ctypes.c_void_p()
        rc = self._call("aclrtCreateEvent", ctypes.byref(e))
        return rc, e.value

    def destroy_event(self, event):
        return self._call("aclrtDestroyEvent", ctypes.c_void_p(event))

    def record_event(self, event, stream):
        return self._call("aclrtRecordEvent", ctypes.c_void_p(event), ctypes.c_void_p(stream))

    def stream_wait_event(self, stream, event):
        return self._call("aclrtStreamWaitEvent", ctypes.c_void_p(stream), ctypes.c_void_p(event))

    def synchronize_event(self, event):
        return self._call("aclrtSynchronizeEvent", ctypes.c_void_p(event))

    # ---- 拷贝 ----
    def memcpy(self, dst, dest_max, src, count, kind):
        return self._call("aclrtMemcpy", ctypes.c_void_p(dst), ctypes.c_size_t(dest_max), ctypes.c_void_p(src),
                          ctypes.c_size_t(count), int(kind))

    def memcpy_async(self, dst, dest_max, src, count, kind, stream):
        return self._call("aclrtMemcpyAsync", ctypes.c_void_p(dst), ctypes.c_size_t(dest_max), ctypes.c_void_p(src),
                          ctypes.c_size_t(count), int(kind), ctypes.c_void_p(stream))


def library_candidates(env=None):
    """按顺序给出要尝试的库路径。环境变量优先，然后是常见安装路径、$LD_LIBRARY_PATH，最后交给动态加载器按名字找。

    每项 (路径, 说明)。CANN ≥ 8.5 推荐 libacl_rt.so；libascendcl.so 在旧版本里是唯一选择，新版里仍在但已废弃。两种都试。
    """
    env = os.environ if env is None else env
    names = ("libacl_rt.so", "libascendcl.so")
    dirs = []

    def add(d, why):
        if d and d not in [x[0] for x in dirs]:
            dirs.append((d, why))

    for var in ("ACL_LIB_PATH", "ASCEND_TOOLKIT_HOME", "ASCEND_HOME_PATH", "ASCEND_OPP_PATH"):
        v = env.get(var)
        if not v:
            continue
        if var == "ACL_LIB_PATH" and v.endswith(".so"):
            yield v, f"${var}"
            continue
        add(v, f"${var}")
        add(os.path.join(v, "lib64"), f"${var}/lib64")
        add(os.path.join(v, "ascend-toolkit", "latest", "lib64"), f"${var}/ascend-toolkit/latest/lib64")
    for d in (env.get("LD_LIBRARY_PATH") or "").split(":"):
        add(d, "$LD_LIBRARY_PATH")
    for d, why in (("/usr/local/Ascend/ascend-toolkit/latest/lib64", "CANN 默认安装路径"),
                   ("/usr/local/Ascend/cann/latest/lib64", "CANN 8.5+ 默认安装路径"),
                   ("/usr/local/Ascend/driver/lib64", "HDK 驱动 lib64"),
                   ("/usr/local/Ascend/driver/lib64/common", "HDK 驱动 lib64/common"),
                   ("/usr/local/Ascend/driver/lib64/driver", "HDK 驱动 lib64/driver"),
                   ("/usr/local/Ascend/acllib/lib64", "旧版 acllib")):
        add(d, why)
    for d, why in dirs:
        for n in names:
            yield os.path.join(d, n), why
    for n in names:
        yield n, "交给动态加载器按名字搜索"


def load_library(preferred=None, env=None, loader=None):
    """找到并加载 ACL 运行时库。返回 (cdll, 实际路径, 尝试记录)。找不到抛 OSError，消息里列出全部尝试过的路径。

    preferred：直接指定的 .so 路径或名字（--acl-lib）。loader：可替换的加载函数，自检用。
    """
    loader = loader or ctypes.CDLL
    tried = []
    cands = [(preferred, "--acl-lib / 显式路径")] if preferred else library_candidates(env)
    for path, why in cands:
        try:
            cdll = loader(path)
            return cdll, path, tried
        except OSError as e:
            tried.append({"path": path, "why": why, "error": str(e).strip()})
    raise OSError("找不到可加载的 ACL 运行时库（libacl_rt.so / libascendcl.so）。尝试过：\n  " +
                  "\n  ".join(f"{t['path']}  [{t['why']}]  {t['error']}" for t in tried))


class FakeAclLib:
    """AclLib 的假库：方法同名、返回同样的 (rc, ...) 形状。设备内存用一段假的地址空间（>= 2**48）模拟，
    主机地址是真实的 ctypes 缓冲区，所以 memcpy 真的会搬字节，acl_probe.py 的"方向枚举探测"在假库上也能走通。

    fail_at：让某一步失败的自检开关（"set_device" / "create_stream" / "record_event" / ...），返回 ACL_ERROR_RT_NO_DEVICE。
    device_count：假设备数（0 用来模拟"没有卡"）。kind_layout：假库遵守哪套 aclrtMemcpyKind 排列。
    """

    FAKE_DEV_BASE = 1 << 48

    def __init__(self, fail_at=None, device_count=1, kind_layout="h2d=1,d2h=2"):
        self.path, self.fail_at, self.kind_layout = "<fake libascendcl.so>", fail_at, MEMCPY_KIND_LAYOUTS[kind_layout]
        self.log, self.missing = [], []
        self._host = {}  # 地址 → 缓冲区对象（保活，见 malloc_host）
        self._next = self.FAKE_DEV_BASE
        self._dev = {}
        self._device_count = device_count
        self._init_count = 0

    def _ok(self, step):
        self.log.append(step)
        return ACL_ERROR_RT_NO_DEVICE if self.fail_at == step else ACL_SUCCESS

    @staticmethod
    def _out(ptr, value):
        ctypes.cast(ptr, ctypes.POINTER(ctypes.c_void_p)).contents.value = value

    def has_symbol(self, name):
        return True

    def init(self):
        rc = self._ok("aclInit")
        self._init_count += 1
        return rc

    def finalize(self):
        self._init_count -= 1
        return self._ok("aclFinalize")

    def recent_err_msg(self):
        return None

    def get_device_count(self):
        return self._ok("aclrtGetDeviceCount"), self._device_count

    def set_device(self, device_id):
        return self._ok("aclrtSetDevice")

    def get_device(self):
        return self._ok("aclrtGetDevice"), 0

    def reset_device(self, device_id):
        return self._ok("aclrtResetDevice")

    def get_run_mode(self):
        return self._ok("aclrtGetRunMode"), 1  # ACL_HOST

    def get_version(self):
        return self._ok("aclrtGetVersion"), (1, 17, 0)

    def get_mem_info(self, attr=0):
        return self._ok("aclrtGetMemInfo"), 32 << 30, 64 << 30

    def malloc(self, size):
        if self.fail_at == "aclrtMalloc":
            return self._ok("aclrtMalloc"), None
        self._ok("aclrtMalloc")
        self._next += (size + 0xFFF) & ~0xFFF
        self._dev[self._next] = bytearray(size)
        return ACL_SUCCESS, self._next

    def malloc_host(self, size):
        if self.fail_at == "aclrtMallocHost":
            return self._ok("aclrtMallocHost"), None
        self._ok("aclrtMallocHost")
        # 真实的 ctypes 内存。必须把缓冲区对象留在 self._host 里保活：只存地址的话，缓冲区一被回收，
        # glibc 会把大块内存 munmap 掉，后面按地址读就是段错误（macOS 的分配器不立刻归还，所以本机发现不了）。
        buf = ctypes.create_string_buffer(size)
        self._host[ctypes.addressof(buf)] = buf
        return ACL_SUCCESS, ctypes.addressof(buf)

    def free(self, ptr):
        self._dev.pop(ptr, None)
        return self._ok("aclrtFree")

    def free_host(self, ptr):
        self._host.pop(ptr, None)
        return self._ok("aclrtFreeHost")

    def create_stream(self):
        self._ok("aclrtCreateStream")
        return (ACL_ERROR_RT_NO_DEVICE if self.fail_at == "aclrtCreateStream" else ACL_SUCCESS), 0x7000

    def destroy_stream(self, stream):
        return self._ok("aclrtDestroyStream")

    def synchronize_stream(self, stream):
        return self._ok("aclrtSynchronizeStream")

    def create_event(self):
        self._ok("aclrtCreateEvent")
        return (ACL_ERROR_RT_NO_DEVICE if self.fail_at == "aclrtCreateEvent" else ACL_SUCCESS), 0x7100

    def destroy_event(self, event):
        return self._ok("aclrtDestroyEvent")

    def record_event(self, event, stream):
        return self._ok("aclrtRecordEvent")

    def stream_wait_event(self, stream, event):
        return self._ok("aclrtStreamWaitEvent")

    def synchronize_event(self, event):
        return self._ok("aclrtSynchronizeEvent")

    def _is_dev(self, p):
        return p is not None and p >= self.FAKE_DEV_BASE

    def _read(self, p, n):
        return bytes(self._dev[p][:n]) if self._is_dev(p) else ctypes.string_at(p, n)

    def _write(self, p, data):
        if self._is_dev(p):
            self._dev[p][: len(data)] = data
        else:
            ctypes.memmove(p, data, len(data))

    def memcpy(self, dst, dest_max, src, count, kind, stream=None):
        name = "aclrtMemcpyAsync" if stream is not None else "aclrtMemcpy"
        self.log.append(name)
        if self.fail_at == name:  # fail_at 可分别指定同步 / 异步拷贝失败
            return ACL_ERROR_RT_NO_DEVICE
        h2d, d2h = self.kind_layout["H2D"], self.kind_layout["D2H"]
        if kind == h2d and self._is_dev(dst) and not self._is_dev(src):
            self._write(dst, self._read(src, count))
        elif kind == d2h and self._is_dev(src) and not self._is_dev(dst):
            self._write(dst, self._read(src, count))
        elif kind == h2d or kind == d2h:
            return ACL_ERROR_RT_PARAM_INVALID  # 方向与地址类型不符：真实运行时也会报参数错误
        else:
            return ACL_ERROR_RT_PARAM_INVALID
        return ACL_SUCCESS

    def memcpy_async(self, dst, dest_max, src, count, kind, stream):
        return self.memcpy(dst, dest_max, src, count, kind, stream)


class _Sizer:
    """决定一次模拟 H2D 的字节数。

    nbytes_of 要逐个张量调 numel() / element_size()，一次约 8 µs，而且每次算子调用收到的 kwargs 都是 **task.kwargs
    解包出来的新字典，不能按对象缓存。所以按"算子名"记一次：mock 里每个夹具各层的张量形状相同（make_kwargs 按层只改值
    不改形状），一步之间动态字段（block_table / seq_lens）的形状也不变，同名算子的字节数就是同一个数。
    显式传入的 nbytes（Tensor.to 的自身大小）优先；--acl-bytes 的 fixed_bytes 最优先，什么都不算。
    """
    __slots__ = ("by_op", "fixed")

    def __init__(self, fixed_bytes=None):
        self.by_op = {}
        self.fixed = None if fixed_bytes in (None, 0) else int(fixed_bytes)

    def __call__(self, name, kwargs, nbytes=None):
        if self.fixed:
            return self.fixed
        if nbytes:
            return int(nbytes)
        n = self.by_op.get(name)
        if n is None:
            n = self.by_op[name] = nbytes_of(kwargs)
        return n


# --------------------------------------------------------------------------------------
# 后端接口
# --------------------------------------------------------------------------------------
def _build_handler(backend, name):
    """给 attach() 用的热路径：把"计数名 → 动作 → 计数 + 发调用"在 attach 时一次算清，返回一个只收 (kwargs, nbytes) 的闭包。
    没有映射的计数名返回 None（attach 就不包装它，和原来一样不计）。emit() 仍然保留给自检和动态场景。
    热路径上只做三件事：counts[name] += 1、发调用、保护性同步计数；按动作的汇总（actions）在 describe() 里从 counts 推出来，
    H2D 的字节数按算子名只算一次（_Sizer）。"""
    act = action_for(backend.resolved, name)
    if act is None:
        return None
    backend._cache[name] = act
    counts = backend.counts

    def h(kwargs=None, nbytes=None):
        counts[name] += 1
        backend.emit_action(act, name, kwargs, nbytes)

    backend._handlers[name] = h
    return h


class FakeBackend:
    """接口的假实现：只记计数，不碰 ctypes。run_ab.py --acl-backend fake 用它验证注入逻辑（报告标 mock=acl-fake）。"""

    kind = "acl-fake"

    def __init__(self, mapping=None, sync_every=512, fixed_bytes=None):
        self.resolved = resolve_mapping(mapping)
        self.sync_every = max(1, int(sync_every))
        self.sizer = _Sizer(fixed_bytes)
        self._cache, self._handlers = {}, {}
        self.event_of, self.event_rec = {}, None  # 真实实现里 begin / end / rec 各用一个事件；假实现不区分
        self.counts = collections.Counter()
        self.syncs, self.safety_syncs, self.enqueued, self.loaded = 0, 0, 0, False
        self.clamped, self.bytes_h2d = 0, 0

    def load(self):
        self.loaded = True

    def handler(self, name):
        return self._handlers.get(name) or _build_handler(self, name)

    def emit_action(self, act, name, kwargs, nbytes):
        """热路径的第二段：按动作发调用（假实现只记数）并做保护性同步计数。计数 counts[name] 已由 handler 加过。"""
        if act == "h2d":
            self.h2d_async(self.sizer(name, kwargs, nbytes))
        elif act == "record":
            self.record_event(self.event_of.get(name, self.event_rec))
        elif act == "wait":
            self.stream_wait_event()
        else:
            self.sync()
            return
        self.enqueued += 1
        if self.enqueued >= self.sync_every:
            self.sync()
            self.safety_syncs += 1

    def action_counts(self):
        """按动作汇总的次数：从 counts 和映射推出，热路径上不用再维护一个计数器。"""
        out = collections.Counter()
        for name, n in self.counts.items():
            out[self._cache.get(name) or action_for(self.resolved, name) or "none"] += n
        return dict(sorted(out.items()))

    # 三个"发调用"方法：假实现只记数。名字与 CtypesAclBackend 一致，_build_handler 对两者通用
    def h2d_async(self, nbytes):
        self.bytes_h2d += int(nbytes)

    def record_event(self, event=None):
        pass

    def stream_wait_event(self):
        pass

    def emit(self, name, kwargs=None, nbytes=None):
        h = self.handler(name)
        if h is not None:
            h(kwargs, nbytes)

    def sync(self):
        self.syncs += 1
        self.enqueued = 0

    def close(self):
        self.loaded = False

    def describe(self):
        return {"mode": "acl-fake", "mapping": dict(self.resolved), "sync_every": self.sync_every, "counts": dict(sorted(self.counts.items())),
                "actions": self.action_counts(), "syncs": self.syncs, "safety_syncs": self.safety_syncs, "h2d_bytes": self.bytes_h2d,
                "note": "假后端：只验证注入逻辑与计数，不含任何驱动成本"}


class CtypesAclBackend:
    """真实实现：load() 时 aclInit → set_device → 建流、建事件、分配锁页主机缓冲与设备缓冲；
    emit() 按映射发调用；每 sync_every 次入队做一次 synchronize_stream 防止队列无限增长；close() 逆序释放。"""

    kind = "acl-h2d"

    def __init__(self, lib, kind_layout, mapping=None, sync_every=512, buffer_bytes=4 << 20, device_id=0, probe=None, fixed_bytes=None):
        if kind_layout not in MEMCPY_KIND_LAYOUTS:
            raise AclBackendUnavailable(f"memcpy_kind_layout {kind_layout!r} 不在已知排列 {sorted(MEMCPY_KIND_LAYOUTS)} 里")
        self.lib = lib
        self.kinds = MEMCPY_KIND_LAYOUTS[kind_layout]
        self.kind_layout = kind_layout
        self.resolved = resolve_mapping(mapping)
        self.sync_every = max(1, int(sync_every))
        self.buffer_bytes = int(buffer_bytes)
        self.sizer = _Sizer(fixed_bytes)
        self._cache, self._handlers = {}, {}
        self.device_id = int(device_id)
        self.probe = probe or {}
        self.counts = collections.Counter()
        self.syncs, self.safety_syncs, self.enqueued, self.loaded = 0, 0, 0, False
        self.clamped, self.bytes_h2d = 0, 0
        self.res = {}  # 已申请到的资源，close() 按逆序释放
        self.stream = self.event_begin = self.event_end = self.event_rec = None
        self._closed = False

    # ---- 生命周期 ----
    def _fail(self, step, rc):
        raise AclBackendError(f"{step} 失败：{error_text(rc)} {self.lib.recent_err_msg() or ''}".strip())

    def load(self):
        lib = self.lib
        rc = lib.init()
        if rc != ACL_SUCCESS:
            raise AclBackendError(f"aclInit 失败：{error_text(rc)} {lib.recent_err_msg() or ''}".strip())
        self.res["init"] = True
        try:
            rc = lib.set_device(self.device_id)
            if rc != ACL_SUCCESS:
                self._fail("aclrtSetDevice", rc)
            self.res["device"] = self.device_id
            rc, s = lib.create_stream()
            if rc != ACL_SUCCESS or not s:
                self._fail("aclrtCreateStream", rc)
            self.stream, self.res["stream"] = s, s
            events = {}
            for key in ("begin", "end", "rec"):
                rc, e = lib.create_event()
                if rc != ACL_SUCCESS or not e:
                    self._fail("aclrtCreateEvent", rc)
                events[key] = e
                self.res[f"event_{key}"] = e
            self.event_begin, self.event_end, self.event_rec = events["begin"], events["end"], events["rec"]
            self.event_of = {"update_begin": self.event_begin, "update_end": self.event_end}  # 热路径上不临时建字典
            rc, host = lib.malloc_host(self.buffer_bytes)
            if rc != ACL_SUCCESS or not host:
                self._fail("aclrtMallocHost", rc)
            self.res["host"] = host
            rc, dev = lib.malloc(self.buffer_bytes)
            if rc != ACL_SUCCESS or not dev:
                self._fail("aclrtMalloc", rc)
            self.res["dev"] = dev
            self.host, self.dev = host, dev
            # 锁页缓冲填一个固定图案；之后只读不改，异步拷贝期间不会有主机侧改写它的竞态
            ctypes.memset(host, 0x5A, self.buffer_bytes)
            self.h2d_async(min(64, self.buffer_bytes))
            self.sync()
        except Exception:
            self.close()
            raise
        self.loaded = True
        return self

    def close(self):
        """逆序释放：流 → 事件 → 设备内存 → 锁页内存 → reset_device → finalize。每步单独 try，已经释放的不会重复释放。"""
        if self._closed:
            return
        self._closed = True
        lib = self.lib
        order = [("stream", "destroy_stream"), ("event_begin", "destroy_event"), ("event_end", "destroy_event"),
                 ("event_rec", "destroy_event"), ("dev", "free"), ("host", "free_host"), ("device", "reset_device"), ("init", "finalize")]
        for key, op in order:
            if key not in self.res:
                continue
            h = self.res.pop(key)
            try:
                if op == "destroy_stream":
                    lib.synchronize_stream(h)
                    lib.destroy_stream(h)
                elif op == "destroy_event":
                    lib.destroy_event(h)
                elif op == "free":
                    lib.free(h)
                elif op == "free_host":
                    lib.free_host(h)
                elif op == "reset_device":
                    lib.reset_device(h)
                else:
                    lib.finalize()
            except Exception:
                pass
        self.loaded = False

    # ---- 接口 ----
    def h2d_async(self, nbytes):
        n = int(nbytes)
        if n <= 0:
            n = 4  # 真实驱动未必接受 0 字节拷贝；最小按探测里的最小档位 4 B 发
        if n > self.buffer_bytes:
            n, self.clamped = self.buffer_bytes, self.clamped + 1
        rc = self.lib.memcpy_async(self.dev, self.buffer_bytes, self.host, n, self.kinds["H2D"], self.stream)
        if rc != ACL_SUCCESS:
            raise AclBackendError(f"aclrtMemcpyAsync(H2D {n} B) 失败：{error_text(rc)} {self.lib.recent_err_msg() or ''}".strip())
        self.bytes_h2d += n

    def record_event(self, event=None):
        rc = self.lib.record_event(event or self.event_rec, self.stream)
        if rc != ACL_SUCCESS:
            raise AclBackendError(f"aclrtRecordEvent 失败：{error_text(rc)}")

    def stream_wait_event(self):
        rc = self.lib.stream_wait_event(self.stream, self.event_rec)
        if rc != ACL_SUCCESS:
            raise AclBackendError(f"aclrtStreamWaitEvent 失败：{error_text(rc)}")

    def sync(self):
        rc = self.lib.synchronize_stream(self.stream)
        if rc != ACL_SUCCESS:
            raise AclBackendError(f"aclrtSynchronizeStream 失败：{error_text(rc)}")
        self.syncs += 1
        self.enqueued = 0

    def emit_action(self, act, name, kwargs, nbytes):
        """热路径的第二段：按动作真的发一次驱动调用，再做保护性同步计数。调用失败抛 AclBackendError，不吞。"""
        if act == "h2d":
            self.h2d_async(self.sizer(name, kwargs, nbytes))
        elif act == "record":
            self.record_event(self.event_of.get(name, self.event_rec))
        elif act == "wait":
            self.stream_wait_event()
        else:
            self.sync()
            return
        self.enqueued += 1
        if self.enqueued >= self.sync_every:
            self.sync()
            self.safety_syncs += 1

    action_counts, emit = FakeBackend.action_counts, FakeBackend.emit

    def handler(self, name):
        return self._handlers.get(name) or _build_handler(self, name)

    def describe(self):
        return {"mode": "acl-h2d", "library": getattr(self.lib, "path", None), "device_id": self.device_id,
                "memcpy_kind_layout": self.kind_layout, "mapping": dict(self.resolved), "sync_every": self.sync_every,
                "buffer_bytes": self.buffer_bytes, "fixed_h2d_bytes": self.sizer.fixed, "counts": dict(sorted(self.counts.items())),
                "actions": self.action_counts(), "syncs": self.syncs, "safety_syncs": self.safety_syncs,
                "h2d_bytes": self.bytes_h2d, "h2d_clamped": self.clamped,
                "probe_device_count": self.probe.get("device_count"), "probe_prices_us": self.probe.get("prices_us")}


# 后端需要哪些探测结果。缺任何一项都拒绝启用（宁可不出数字，也不要出一份"以为发了调用其实没发"的数字）。
REQUIRED_CAPABILITIES = ("load_library", "init", "set_device", "create_stream", "create_event", "malloc_host", "malloc_device",
                         "memcpy_async_pinned", "record_event", "synchronize_stream")


def load_capabilities(path):
    """读 acl_probe.py 写的 acl_capabilities.json 并核对必需项。不合格抛 AclBackendUnavailable。"""
    try:
        cap = json.loads(Path(path).read_text(encoding="utf-8"))
    except (OSError, ValueError) as e:
        raise AclBackendUnavailable(f"读不了探测文件 {path}：{e}")
    if cap.get("schema") != "acl_capabilities/1":
        raise AclBackendUnavailable(f"{path} 不是 acl_capabilities/1 格式（schema={cap.get('schema')!r}）")
    if not cap.get("ok"):
        raise AclBackendUnavailable(f"探测没有通过（failed_at={cap.get('failed_at')}，原因：{cap.get('reason')}）。这份文件不能启用 ACL 后端")
    caps = cap.get("capabilities") or {}
    missing = [k for k in REQUIRED_CAPABILITIES if not caps.get(k)]
    if missing:
        raise AclBackendUnavailable(f"探测文件里这些调用不可用，后端无法工作：{missing}")
    layout = cap.get("memcpy_kind_layout")
    if layout not in MEMCPY_KIND_LAYOUTS:
        raise AclBackendUnavailable(f"探测文件没有给出可识别的 memcpy_kind_layout（{layout!r}）")
    lib = (cap.get("library") or {}).get("path")
    if not lib:
        raise AclBackendUnavailable("探测文件没有记录库路径（library.path）")
    return cap


def create(spec, mapping=None, sync_every=512, device_id=None, env=None, fixed_bytes=None):
    """按 run_ab.py 的 --acl-backend 参数造一个后端。

    spec = "fake"  → FakeBackend（只验证注入逻辑，报告标 acl-fake）
    spec = 路径     → 读探测文件 → 加载同一个库 → CtypesAclBackend.load()
    """
    env = os.environ if env is None else env
    if spec == "fake":
        return FakeBackend(mapping, sync_every, fixed_bytes)
    cap = load_capabilities(spec)
    cdll, path, _tried = load_library(cap["library"]["path"], env=env)
    dev = device_id if device_id is not None else cap.get("device_id", 0)
    backend = CtypesAclBackend(AclLib(cdll, path), cap["memcpy_kind_layout"], mapping, sync_every, device_id=dev, probe=cap, fixed_bytes=fixed_bytes)
    backend.load()
    return backend


# --------------------------------------------------------------------------------------
# 自检
# --------------------------------------------------------------------------------------
def _selftest():
    import mock_npu  # 同目录

    ok = True

    def check(name, cond):
        nonlocal ok
        print(f"{'通过' if cond else '不通过'}  {name}")
        ok = ok and bool(cond)

    # 1. 映射
    m = resolve_mapping(parse_mapping(None))
    check("默认映射：op_fia / op_pa → h2d，update_begin / update_end / event_record → record，stream_sync → sync",
          action_for(m, "op_fia") == "h2d" and action_for(m, "op_pa") == "h2d" and action_for(m, "update_begin") == "record"
          and action_for(m, "update_end") == "record" and action_for(m, "event_record") == "record" and action_for(m, "stream_sync") == "sync")
    check("replay / stream_scope_enter / pa_get_workspace 默认不发调用",
          action_for(m, "replay") is None and action_for(m, "stream_scope_enter") is None and action_for(m, "pa_get_workspace") is None)
    m2 = resolve_mapping(parse_mapping("op_*=none,update_begin=sync"))
    check("--acl-map 覆盖：op_*=none 后算子不发调用，update_begin 改成 sync",
          action_for(m2, "op_fia") is None and action_for(m2, "update_begin") == "sync")
    bad = False
    try:
        parse_mapping("op_*=bogus")
    except ValueError:
        bad = True
    check("非法动作名被拒绝", bad)

    # 2. 字节数
    T = mock_npu.Tensor
    n = nbytes_of({"query": T([1] * 64), "kv": [T([1] * 8), T([1] * 8)], "scale": 0.5, "mask": None, "layout": "TND"})
    check(f"nbytes_of：64 元素张量 512 + 两个 8 元素张量 128 + 两个标量 16 + None 0 = 656（实际 {n}）", n == 656)

    # 3. 接口假实现
    fb = FakeBackend(sync_every=3)
    fb.load()
    for _ in range(2):
        fb.emit("update_begin"); fb.emit("op_fia", nbytes=64); fb.emit("update_end"); fb.emit("event_record"); fb.emit("replay")
    fb.emit("stream_sync")
    check("FakeBackend：按映射计数，replay 不计，stream_sync 也计一次",
          fb.counts == {"update_begin": 2, "op_fia": 2, "update_end": 2, "event_record": 2, "stream_sync": 1}
          and fb.action_counts() == {"record": 6, "h2d": 2, "sync": 1})
    check(f"FakeBackend：每 3 次入队做一次保护性同步（8 次入队 → 2 次），加 1 次 stream_sync（实际 syncs={fb.syncs}，safety={fb.safety_syncs}）",
          fb.safety_syncs == 2 and fb.syncs == 3)

    # 4. 注入与还原：原替身函数不变，attach 后计数照旧、后端收到同样的调用，detach 后完全还原
    counts = mock_npu.Counts()
    mods = mock_npu.install(counts)
    npu, tn = mods.npu, mods.torch_npu
    before = (npu.graph_task_update_begin, npu.graph_task_update_end, tn.npu_fused_infer_attention_score.out, tn._npu_paged_attention,
              mock_npu.Event.record, mock_npu.Stream.synchronize, mock_npu.Event.wait, mock_npu.Tensor.to, mock_npu.NPUGraph.replay)
    fb = FakeBackend(sync_every=512)
    mock_npu.attach(fb)
    s = npu.Stream()
    e = npu.Event()
    s.synchronize()
    npu.graph_task_update_begin(s, "h")
    fia = dict.fromkeys(("query", "key", "value", "atten_mask", "block_table", "input_layout", "block_size", "actual_seq_lengths",
                         "actual_seq_lengths_kv", "num_key_value_heads", "num_heads", "pre_tokens", "next_tokens", "scale",
                         "sparse_mode", "workspace"), T([1] * 4))
    tn.npu_fused_infer_attention_score.out(out=1, **fia)
    npu.graph_task_update_end(s)
    e.record(s)
    e.wait(s)
    npu.NPUGraph().replay()
    mock_npu.detach()
    after = (npu.graph_task_update_begin, npu.graph_task_update_end, tn.npu_fused_infer_attention_score.out, tn._npu_paged_attention,
             mock_npu.Event.record, mock_npu.Stream.synchronize, mock_npu.Event.wait, mock_npu.Tensor.to, mock_npu.NPUGraph.replay)
    check("attach 期间：替身计数不变（stream_sync / update_begin / op_fia / update_end / event_record / event_wait / replay 各 1）",
          counts.calls == {"stream_sync": 1, "update_begin": 1, "op_fia": 1, "update_end": 1, "event_record": 1, "event_wait": 1, "replay": 1})
    check("attach 期间：后端收到同样次数的调用（replay 除外）",
          fb.counts == {"stream_sync": 1, "update_begin": 1, "op_fia": 1, "update_end": 1, "event_record": 1, "event_wait": 1})
    check("detach 后：全部函数 / 方法对象与 attach 之前是同一个", before == after)
    counts.reset()
    snap = dict(fb.counts)
    s.synchronize(); npu.graph_task_update_begin(s, "h"); e.record(s)
    check("detach 后：后端不再被调用，替身仍正常计数",
          fb.counts == snap and counts.calls == {"stream_sync": 1, "update_begin": 1, "event_record": 1})
    mock_npu.attach(fb); mock_npu.attach(fb); mock_npu.detach()
    check("重复 attach 不会把包装函数包两层（detach 一次即还原）", mock_npu.Event.record is before[4])
    mock_npu.install(counts)  # 没有 attach 时 install 的默认行为：模块属性就是原替身
    check("没 attach 时 install() 装进去的是原替身函数", sys.modules["torch.npu"].graph_task_update_begin is mock_npu.graph_task_update_begin
          and sys.modules["torch_npu"]._npu_paged_attention is mock_npu._pa)
    fb2 = FakeBackend(); mock_npu.attach(fb2); mock_npu.install(counts)
    sys.modules["torch.npu"].graph_task_update_end(mock_npu.Stream())
    check("attach 后再次 install()：新模块对象上的替身仍是包装（后端收得到调用），detach 后还原",
          fb2.counts == {"update_end": 1} and mock_npu._C is counts)
    mock_npu.detach()
    check("detach 后新模块对象上的也是原替身", sys.modules["torch.npu"].graph_task_update_end is mock_npu.graph_task_update_end)

    # 5. 真实实现类 × 假库：控制流、错误处理、清理顺序
    lib = FakeAclLib()
    be = CtypesAclBackend(lib, "h2d=1,d2h=2", sync_every=4, buffer_bytes=1 << 20, device_id=0)
    be.load()
    check("load：aclInit → aclrtSetDevice → 流 → 3 个事件 → 锁页内存 → 设备内存，顺序正确",
          lib.log[:4] == ["aclInit", "aclrtSetDevice", "aclrtCreateStream", "aclrtCreateEvent"] and lib.log.count("aclrtCreateEvent") == 3
          and "aclrtMallocHost" in lib.log and "aclrtMalloc" in lib.log)
    for _ in range(3):
        be.emit("update_begin"); be.emit("op_fia", kwargs={"q": T([1] * 8)}); be.emit("update_end"); be.emit("event_record")
    check(f"emit：12 次入队，每 4 次保护性同步 → 3 次（实际 safety={be.safety_syncs}，h2d 字节 {be.bytes_h2d}）",
          be.safety_syncs == 3 and be.action_counts() == {"h2d": 3, "record": 9} and be.bytes_h2d == 3 * 64 + 64)
    be.emit("op_pa", nbytes=1 << 30)
    check("超过缓冲区的字节数被截到缓冲区大小并记数", be.clamped == 1 and be.bytes_h2d == 3 * 64 + 64 + (1 << 20))
    be.close(); be.close()
    check("close：先同步并销毁流，再销毁 3 个事件，再释放设备 / 锁页内存，reset_device，最后 aclFinalize；重复调用无副作用",
          lib.log[-9:] == ["aclrtSynchronizeStream", "aclrtDestroyStream", "aclrtDestroyEvent", "aclrtDestroyEvent", "aclrtDestroyEvent",
                           "aclrtFree", "aclrtFreeHost", "aclrtResetDevice", "aclFinalize"]
          and lib.log.count("aclFinalize") == 1 and lib.log.count("aclrtDestroyStream") == 1 and lib.log.count("aclrtFreeHost") == 1)

    lib = FakeAclLib(fail_at="aclrtCreateStream")
    try:
        CtypesAclBackend(lib, "h2d=1,d2h=2").load()
        failed = False
    except AclBackendError:
        failed = True
    check("中途失败（建流失败）会逆序清理已创建的资源并 aclFinalize，然后抛 AclBackendError",
          failed and lib.log[-2:] == ["aclrtResetDevice", "aclFinalize"] and "aclrtDestroyEvent" not in lib.log)
    lib = FakeAclLib(fail_at="aclrtRecordEvent")
    be = CtypesAclBackend(lib, "h2d=1,d2h=2"); be.load()
    try:
        be.emit("event_record"); failed = False
    except AclBackendError:
        failed = True
    check("运行中 ACL 调用返回错误码时抛 AclBackendError（不静默吞掉）", failed)
    be.close()

    # 6. 探测文件门禁
    import tempfile
    good = {"schema": "acl_capabilities/1", "ok": True, "capabilities": {k: True for k in REQUIRED_CAPABILITIES},
            "memcpy_kind_layout": "h2d=1,d2h=2", "library": {"path": "/x/libacl_rt.so"}, "device_id": 0}
    with tempfile.TemporaryDirectory() as d:
        p = Path(d, "c.json")
        p.write_text(json.dumps(good), encoding="utf-8")
        try:
            cap = load_capabilities(p); fine = cap["device_id"] == 0
        except AclBackendUnavailable:
            fine = False
        check("合格的探测文件通过门禁", fine)
        for name, mutate in (("ok=false", lambda c: c.update(ok=False)), ("缺 record_event", lambda c: c["capabilities"].pop("record_event")),
                             ("没有 memcpy_kind_layout", lambda c: c.pop("memcpy_kind_layout")), ("没有库路径", lambda c: c["library"].clear()),
                             ("schema 不对", lambda c: c.update(schema="x"))):
            c = json.loads(json.dumps(good)); mutate(c)
            p.write_text(json.dumps(c), encoding="utf-8")
            try:
                load_capabilities(p); rejected = False
            except AclBackendUnavailable:
                rejected = True
            check(f"不合格的探测文件被拒绝：{name}", rejected)
        try:
            load_capabilities(Path(d, "missing.json")); rejected = False
        except AclBackendUnavailable:
            rejected = True
        check("探测文件不存在被拒绝", rejected)
    check("create('fake') 返回接口假实现，create(不存在的文件) 抛 AclBackendUnavailable", isinstance(create("fake"), FakeBackend) and _raises_unavailable("nope.json"))

    print("acl_backend.py 自检：" + ("通过" if ok else "不通过"))
    return 0 if ok else 1


def _raises_unavailable(spec):
    try:
        create(spec)
        return False
    except AclBackendUnavailable:
        return True


if __name__ == "__main__":
    if "--selftest" in sys.argv:
        sys.exit(_selftest())
    print(__doc__)
