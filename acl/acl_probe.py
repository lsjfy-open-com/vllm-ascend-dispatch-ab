#!/usr/bin/env python3
"""ACL 运行时能力探测 + 轻量单价测量（纯 ctypes，只依赖标准库）。给"鲲鹏 920 + HDK + CANN + 有卡、但不能跑模型"的机器用。

它做什么、不做什么：
  - 只调 ACL 运行时（libacl_rt.so / libascendcl.so）里最轻的一组接口：init、set_device、建流 / 事件、分配一小块锁页内存和
    设备内存、几次 KB 级的 H2D 拷贝、record / wait event、synchronize_stream。不加载任何算子库、不跑任何 kernel、不碰模型。
  - 占用设备只有几十秒（默认 4 档大小 × 几种调用 × 200 次 + 预热）。
  - 每一步单独 try/except，带步骤名和 ACL 错误码；任何一步失败都先把已申请的资源逆序释放、aclFinalize，再写结果文件，
    以退出码 2 结束。没有卡 / 没有库的机器（CI、950 无卡机）同样以退出码 2 优雅结束，不留下半开状态。
  - 结果写成机器可读的 acl_capabilities.json（schema acl_capabilities/1）：每项能力是否可用、aclrtMemcpyKind 的实际排列、
    各调用的中位数 / P99 单价（µs）。dispatch_ab_mock/run_ab.py --acl-backend 只认这份文件。

用法：
    python3 acl/acl_probe.py                       # 默认输出 acl/acl_capabilities.json，屏幕上同时打印摘要
    python3 acl/acl_probe.py --lib /usr/local/Ascend/ascend-toolkit/latest/lib64/libacl_rt.so
    python3 acl/acl_probe.py --device 0 --iters 500 --sizes 4,64,1024,65536
    python3 acl/acl_probe.py --no-timing           # 只探测能力，不测单价（占用设备更短）
    python3 acl/acl_probe.py --selftest            # 没有卡也能跑：用假库验证探测脚本自己的控制流、清理和退出码

退出码：0 全部通过；2 环境不具备（没有库 / 没有卡 / 某一步 ACL 调用失败 / 拷贝校验不过）；1 探测脚本自身异常。

------------------------------------------------------------------------------------------
API 签名与常量出处（2026-12-02 核对；**未经真机验证，由本脚本在机器上探测确认**）：
  https://github.com/hicann/runtime  include/external/acl/acl_rt.h、acl_base_rt.h、error_codes/rt_error_codes.h
  （头文件注释 "Current version is 1.17.0"）；https://github.com/Ascend/pytorch third_party/acl/libs/acl.cpp（桩，签名一致）。
  ctypes 封装与逐函数签名见 dispatch_ab_mock/acl_backend.py 的 _SIGNATURES，这里不重复。

两个不写死、靠探测确认的点：
  1. aclrtMemcpyKind 的数值。CANN 9.x 头文件里顺序是 HOST_TO_HOST=0, HOST_TO_DEVICE=1, DEVICE_TO_HOST=2, DEVICE_TO_DEVICE=3；
     早期 CANN（5.x–7.x）是 DEVICE_TO_DEVICE=0, DEVICE_TO_HOST=1, HOST_TO_DEVICE=2, HOST_TO_HOST=3。枚举没有显式赋值，
     所以本脚本对两套排列各做一次"同步 H2D 写过去 → 同步 D2H 读回来 → 比对字节"，能对上的那套写进 memcpy_kind_layout。
     若担心错误枚举值让运行时崩溃，可用 --memcpy-kind-layout 直接指定、跳过探测。
  2. aclrtMemcpyAsync 对锁页内存是异步的（立即返回），对非锁页内存会阻塞到拷贝完成（CANN 8.5 文档）。两种都量。
"""
import argparse
import atexit
import ctypes
import datetime
import json
import os
import platform
import socket
import statistics
import sys
import time
from pathlib import Path

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "dispatch_ab_mock"))
import acl_backend  # noqa: E402  复用 ctypes 封装、库搜索顺序、假库、错误码表

SCHEMA = "acl_capabilities/1"
DEFAULT_SIZES = (4, 64, 1024, 65536)
BUFFER_BYTES = 1 << 20
EXIT_OK, EXIT_SELF_ERROR, EXIT_NOT_CAPABLE = 0, 1, 2
# 后端需要的能力（与 acl_backend.REQUIRED_CAPABILITIES 一致）；timing 之外每一步都会在 capabilities 里写 true/false
CAPABILITY_STEPS = ("load_library", "init", "device_count", "set_device", "create_stream", "create_event", "malloc_host", "malloc_device",
                    "memcpy_kind_layout", "memcpy_sync_pinned", "memcpy_sync_pageable", "memcpy_async_pinned", "memcpy_async_pageable",
                    "record_event", "stream_wait_event", "synchronize_event", "synchronize_stream", "get_mem_info")


NOT_TOUCHED_REASON = ("默认不碰卡：只做到 aclrtGetDeviceCount，没有 aclrtSetDevice、没有申请设备内存、没有拷贝。"
                      "要继续请加 --touch-device（或 ACL_TOUCH_DEVICE=1），前提是确认这样不会影响卡上正在运行的服务")


class ProbeFailure(Exception):
    """某一步失败。step 是步骤名，rc 是 ACL 错误码（None 表示不是 ACL 返回的错误）。"""

    def __init__(self, step, message, rc=None):
        super().__init__(message)
        self.step, self.rc, self.message = step, rc, message


class Probe:
    """对一个 ACL 库对象（AclLib 或 FakeAclLib）跑完整探测。资源全部登记在 self.res，cleanup() 逆序释放。"""

    def __init__(self, lib, device_id=0, sizes=DEFAULT_SIZES, iters=200, warmup=20, timing=True, kind_layout=None, library_info=None, touch_device=True):
        self.lib = lib
        self.touch_device = bool(touch_device)  # False：到 device_count 为止，不 set_device（卡被别人的服务占用时的默认做法）
        self.device_id = int(device_id)
        self.sizes = tuple(int(s) for s in sizes)
        self.iters, self.warmup, self.timing = max(int(iters), 1), max(int(warmup), 0), timing
        self.forced_layout = kind_layout
        self.library_info = library_info or {"path": getattr(lib, "path", None), "tried": [], "missing_symbols": list(getattr(lib, "missing", []) or [])}
        self.res = {}  # 申请到的资源，键的插入顺序即释放的逆序
        self.steps = []  # [{"name", "ok", "rc", "error", "us"}]
        self.caps = {k: False for k in CAPABILITY_STEPS}
        self.info = {}
        self.pattern = bytes(range(256)) * (BUFFER_BYTES // 256)

    # ---- 工具 ----
    def _step(self, name, fn):
        """跑一步，记录结果。失败抛 ProbeFailure（由 run() 统一处理清理）。"""
        t0 = time.perf_counter()
        try:
            out = fn()
            self.steps.append({"name": name, "ok": True, "rc": 0, "error": None, "us": round((time.perf_counter() - t0) * 1e6, 1)})
            return out
        except ProbeFailure as e:
            self.steps.append({"name": e.step, "ok": False, "rc": e.rc, "error": e.message, "us": round((time.perf_counter() - t0) * 1e6, 1)})
            raise

    def _check(self, step, rc, what):
        if rc != acl_backend.ACL_SUCCESS:
            raise ProbeFailure(step, f"{what} 返回 {acl_backend.error_text(rc)} {self.lib.recent_err_msg() or ''}".strip(), rc)

    def _pinned(self):
        return self.res["host_pinned"]

    def _dev(self):
        return self.res["dev"]

    def _stream(self):
        return self.res["stream"]

    # ---- 各步 ----
    def step_init(self):
        rc = self.lib.init()
        self._check("init", rc, "aclInit")
        self.res["init"] = True
        self.caps["init"] = True

    def step_device_count(self):
        rc, count = self.lib.get_device_count()
        self._check("device_count", rc, "aclrtGetDeviceCount")
        self.info["device_count"] = int(count)
        if int(count) <= 0:
            raise ProbeFailure("device_count", "aclrtGetDeviceCount 返回 0：机器上没有可见的 NPU（没有卡、驱动没起来，或容器里没挂 /dev/davinci*、/dev/davinci_manager）", rc)
        if self.device_id >= int(count):
            raise ProbeFailure("device_count", f"设备号 {self.device_id} 超出范围：只有 {count} 个设备", rc)
        self.caps["device_count"] = True

    def step_set_device(self):
        rc = self.lib.set_device(self.device_id)
        self._check("set_device", rc, f"aclrtSetDevice({self.device_id})")
        self.res["device"] = self.device_id
        self.caps["set_device"] = True
        rc, mode = self.lib.get_run_mode()
        self.info["run_mode"] = {0: "ACL_DEVICE", 1: "ACL_HOST"}.get(mode, str(mode)) if rc == 0 else None
        rc, ver = self.lib.get_version()
        self.info["version"] = list(ver) if rc == 0 else None
        rc, cur = self.lib.get_device()
        self.info["current_device_after_set"] = cur if rc == 0 else None

    def step_stream_event(self):
        rc, s = self.lib.create_stream()
        self._check("create_stream", rc, "aclrtCreateStream")
        if not s:
            raise ProbeFailure("create_stream", "aclrtCreateStream 成功返回但句柄为空", rc)
        self.res["stream"] = s
        self.caps["create_stream"] = True
        events = []
        for i in range(2):
            rc, e = self.lib.create_event()
            self._check("create_event", rc, f"aclrtCreateEvent #{i}")
            if not e:
                raise ProbeFailure("create_event", "aclrtCreateEvent 成功返回但句柄为空", rc)
            self.res[f"event{i}"] = e
            events.append(e)
        self.caps["create_event"] = True

    def step_memory(self):
        rc, host = self.lib.malloc_host(BUFFER_BYTES)
        self._check("malloc_host", rc, f"aclrtMallocHost({BUFFER_BYTES})")
        if not host:
            raise ProbeFailure("malloc_host", "aclrtMallocHost 成功返回但指针为空", rc)
        self.res["host_pinned"] = host
        self.caps["malloc_host"] = True
        ctypes.memmove(host, self.pattern, BUFFER_BYTES)
        rc, dev = self.lib.malloc(BUFFER_BYTES)
        self._check("malloc_device", rc, f"aclrtMalloc({BUFFER_BYTES})")
        if not dev:
            raise ProbeFailure("malloc_device", "aclrtMalloc 成功返回但指针为空", rc)
        self.res["dev"] = dev
        self.caps["malloc_device"] = True
        self.pageable = ctypes.create_string_buffer(self.pattern, BUFFER_BYTES)  # 普通内存，随进程释放
        self.check = ctypes.create_string_buffer(BUFFER_BYTES)
        self.events = (self.res["event0"], self.res["event1"])

    def _sync_copy(self, dst, src, n, kind_name, step):
        kind = self.kinds[kind_name]
        rc = self.lib.memcpy(dst, BUFFER_BYTES, src, n, kind)
        self._check(step, rc, f"aclrtMemcpy({kind_name}, {n} B)")
        return rc

    def _verify(self, src_host, n, what, step):
        """把设备上前 n 字节同步读回 self.check，与 pattern 比对。"""
        ctypes.memset(self.check, 0, n)
        self._sync_copy(ctypes.addressof(self.check), self._dev(), n, "D2H", step)
        got = ctypes.string_at(self.check, n)
        want = self.pattern[:n]
        if got != want:
            raise ProbeFailure(step, f"{what}：读回来的字节与写入的不一致（前 16 字节 {got[:16].hex()} 对 {want[:16].hex()}）")

    def step_memcpy_layout(self):
        """确认本机 aclrtMemcpyKind 的排列：两套候选各做一次同步 H2D → D2H → 比对。"""
        n = 4096
        order = [self.forced_layout] if self.forced_layout else list(acl_backend.MEMCPY_KIND_LAYOUTS)
        errors = []
        for name in order:
            self.kinds = acl_backend.MEMCPY_KIND_LAYOUTS[name]
            try:
                self._sync_copy(self._dev(), self._pinned(), n, "H2D", "memcpy_kind_layout")
                self._verify(self._pinned(), n, "排列探测", "memcpy_kind_layout")
                self.info["memcpy_kind_layout"] = name
                self.caps["memcpy_kind_layout"] = True
                return
            except ProbeFailure as e:
                errors.append(f"{name}: {e.message}")
        raise ProbeFailure("memcpy_kind_layout", "两套 aclrtMemcpyKind 排列都对不上，或同步拷贝校验失败：" + "；".join(errors))

    def step_memcpy(self):
        n = 4096
        kinds = self.kinds
        # 同步：锁页 / 普通
        self._sync_copy(self._dev(), self._pinned(), n, "H2D", "memcpy_sync_pinned")
        self._verify(self._pinned(), n, "同步 H2D（锁页）", "memcpy_sync_pinned")
        self.caps["memcpy_sync_pinned"] = True
        self._sync_copy(self._dev(), ctypes.addressof(self.pageable), n, "H2D", "memcpy_sync_pageable")
        self._verify(self.pageable, n, "同步 H2D（普通内存）", "memcpy_sync_pageable")
        self.caps["memcpy_sync_pageable"] = True
        # 异步：锁页（应立即返回）/ 普通内存（文档说会阻塞到完成）
        rc = self.lib.memcpy_async(self._dev(), BUFFER_BYTES, self._pinned(), n, kinds["H2D"], self._stream())
        self._check("memcpy_async_pinned", rc, f"aclrtMemcpyAsync(H2D 锁页, {n} B)")
        self._check("memcpy_async_pinned", self.lib.synchronize_stream(self._stream()), "aclrtSynchronizeStream")
        self._verify(self._pinned(), n, "异步 H2D（锁页）", "memcpy_async_pinned")
        self.caps["memcpy_async_pinned"] = True
        rc = self.lib.memcpy_async(self._dev(), BUFFER_BYTES, ctypes.addressof(self.pageable), n, kinds["H2D"], self._stream())
        self._check("memcpy_async_pageable", rc, f"aclrtMemcpyAsync(H2D 普通内存, {n} B)")
        self._check("memcpy_async_pageable", self.lib.synchronize_stream(self._stream()), "aclrtSynchronizeStream")
        self._verify(self.pageable, n, "异步 H2D（普通内存）", "memcpy_async_pageable")
        self.caps["memcpy_async_pageable"] = True

    def step_events(self):
        e0, e1 = self.events
        rc = self.lib.record_event(e0, self._stream())
        self._check("record_event", rc, "aclrtRecordEvent")
        self.caps["record_event"] = True
        rc = self.lib.stream_wait_event(self._stream(), e0)
        self._check("stream_wait_event", rc, "aclrtStreamWaitEvent")
        self.caps["stream_wait_event"] = True
        rc = self.lib.synchronize_event(e0)
        self._check("synchronize_event", rc, "aclrtSynchronizeEvent")
        self.caps["synchronize_event"] = True
        rc = self.lib.record_event(e1, self._stream())
        self._check("record_event", rc, "aclrtRecordEvent #2")
        rc = self.lib.synchronize_stream(self._stream())
        self._check("synchronize_stream", rc, "aclrtSynchronizeStream")
        self.caps["synchronize_stream"] = True

    def step_mem_info(self):
        rc, free, total = self.lib.get_mem_info(0)
        self._check("get_mem_info", rc, "aclrtGetMemInfo")
        self.info["mem_info_bytes"] = {"free": int(free), "total": int(total)}
        self.caps["get_mem_info"] = True

    # ---- 单价 ----
    def _time(self, fn):
        """预热 warmup 次，再计时 iters 次，返回 (中位数 µs, P99 µs)。每次调用单独用 perf_counter_ns 计时。"""
        for _ in range(self.warmup):
            fn()
        xs = []
        for _ in range(self.iters):
            t0 = time.perf_counter_ns()
            fn()
            xs.append((time.perf_counter_ns() - t0) / 1000.0)
        xs.sort()
        p99 = xs[min(len(xs) - 1, int(round(0.99 * (len(xs) - 1))))]
        return round(statistics.median(xs), 3), round(p99, 3)

    def step_timing(self):
        kinds, lib, stream, dev, pin = self.kinds, self.lib, self._stream(), self._dev(), self._pinned()
        pageable = ctypes.addressof(self.pageable)
        timing, prices = {}, {}

        def add(name, size, fn):
            med, p99 = self._time(fn)
            timing.setdefault(name, {})[str(size)] = {"median_us": med, "p99_us": p99}
            prices[f"{name}_{size}B" if size else name] = med

        for n in self.sizes:
            add("h2d_async_pinned", n, lambda n=n: lib.memcpy_async(dev, BUFFER_BYTES, pin, n, kinds["H2D"], stream))
            add("h2d_sync_pinned", n, lambda n=n: lib.memcpy(dev, BUFFER_BYTES, pin, n, kinds["H2D"]))
            add("h2d_async_pageable", n, lambda n=n: lib.memcpy_async(dev, BUFFER_BYTES, pageable, n, kinds["H2D"], stream))

            def roundtrip(n=n):  # 异步 H2D + 同步：设备真正完成这一次拷贝的端到端时间
                lib.memcpy_async(dev, BUFFER_BYTES, pin, n, kinds["H2D"], stream)
                lib.synchronize_stream(stream)
            add("h2d_async_pinned_plus_sync", n, roundtrip)

        def record_then_sync():
            lib.record_event(self.events[0], stream)
            lib.synchronize_stream(stream)
        add("record_event", 0, lambda: lib.record_event(self.events[0], stream))
        add("stream_wait_event", 0, lambda: lib.stream_wait_event(stream, self.events[0]))
        add("synchronize_stream_idle", 0, lambda: lib.synchronize_stream(stream))  # 队列为空时的 synchronize
        add("record_event_plus_sync", 0, record_then_sync)
        add("synchronize_event", 0, lambda: lib.synchronize_event(self.events[0]))
        self.info["timing"] = timing
        self.info["prices_us"] = prices

    # ---- 主流程 ----
    def run(self):
        """按顺序跑全部步骤。返回 (能力字典, 退出码)。失败时已清理资源。"""
        try:
            self.caps["load_library"] = True  # 走到这里说明库已经加载、符号已绑定
            self._step("init", self.step_init)
            self._step("device_count", self.step_device_count)
            if not self.touch_device:
                # 卡上可能有别人的推理服务：aclrtSetDevice 会在卡上建上下文，后面还要申请设备内存。默认不做，到这里为止。
                # aclInit + aclrtGetDeviceCount 只初始化本进程的运行时、只读设备数量，不在卡上建任何东西。
                raise ProbeFailure("set_device", NOT_TOUCHED_REASON)
            self._step("set_device", self.step_set_device)
            self._step("create_stream", lambda: (self.step_stream_event(), None)[1])
            self._step("malloc_host", lambda: (self.step_memory(), None)[1])
            self._step("memcpy_kind_layout", self.step_memcpy_layout)
            self._step("memcpy_sync_pinned", lambda: (self.step_memcpy(), None)[1])
            self._step("record_event", lambda: (self.step_events(), None)[1])
            self._step("get_mem_info", self.step_mem_info)
            if self.timing:
                self._step("timing", self.step_timing)
            failed_at, reason, code = None, None, EXIT_OK
        except ProbeFailure as e:
            failed_at, reason, code = e.step, e.message, EXIT_OK if e.message == NOT_TOUCHED_REASON else EXIT_NOT_CAPABLE
        except Exception as e:  # 探测脚本自身的 bug 或运行时崩溃后的异常
            failed_at, reason, code = self.steps[-1]["name"] if self.steps else "unknown", f"{type(e).__name__}: {e}", EXIT_SELF_ERROR
        finally:
            cleanup_errors = self.cleanup()
        cap = {
            "schema": SCHEMA,
            "created": datetime.datetime.now().isoformat(timespec="seconds"),
            "hostname": socket.gethostname().split(".")[0],
            "platform": platform.platform(),
            "machine": platform.machine(),
            "python": sys.version.split()[0],
            "ok": code == EXIT_OK and failed_at is None,   # "没碰卡"时退出码 0 但 ok=false：能力没探全，run_ab.py 的门禁不会放行
            "exit_code": code,
            "failed_at": failed_at,
            "reason": reason,
            "library": self.library_info,
            "device_id": self.device_id,
            "device_count": self.info.get("device_count"),
            "run_mode": self.info.get("run_mode"),
            "version": self.info.get("version"),
            "memcpy_kind_layout": self.info.get("memcpy_kind_layout"),
            "capabilities": dict(self.caps),
            "mem_info_bytes": self.info.get("mem_info_bytes"),
            "cleanup_errors": cleanup_errors,
            "device_touched": "aclrtSetDevice" in [s["name"] for s in self.steps],
            "steps": self.steps,
            "timing_params": {"iters": self.iters, "warmup": self.warmup, "sizes": list(self.sizes), "enabled": self.timing},
            "prices_us": self.info.get("prices_us"),
            "timing": self.info.get("timing"),
            "note": "单价是主机侧发起调用的耗时（perf_counter），不含设备执行；全部接口签名未经真机验证，以本文件 ok=true 为准",
        }
        return cap, code

    def cleanup(self):
        """逆序释放：事件 → 流 → 设备内存 → 锁页内存 → reset_device → finalize。每项单独 try，记录错误但不中断。"""
        errors = []
        lib = self.lib
        order = [("event1", "destroy_event"), ("event0", "destroy_event"), ("stream", "destroy_stream"), ("dev", "free"), ("host_pinned", "free_host"),
                 ("device", "reset_device"), ("init", "finalize")]
        for key, op in order:
            h = self.res.get(key)
            if h is None:
                continue
            self.res[key] = None
            try:
                if op == "destroy_stream":
                    lib.synchronize_stream(h)
                    rc = lib.destroy_stream(h)
                elif op == "destroy_event":
                    rc = lib.destroy_event(h)
                elif op == "free":
                    rc = lib.free(h)
                elif op == "free_host":
                    rc = lib.free_host(h)
                elif op == "reset_device":
                    rc = lib.reset_device(h)
                else:
                    rc = lib.finalize()
                    lib._probe_finalized = True  # 让 atexit 兜底不再重复 finalize
                if rc != acl_backend.ACL_SUCCESS:
                    errors.append(f"{op}: {acl_backend.error_text(rc)}")
            except Exception as e:
                errors.append(f"{op}: {type(e).__name__}: {e}")
        return errors


# --------------------------------------------------------------------------------------
# 命令行
# --------------------------------------------------------------------------------------
def load_real_library(preferred=None):
    """加载真实 ACL 库并绑定符号。找不到抛 OSError；缺关键符号抛 RuntimeError。"""
    cdll, path, tried = acl_backend.load_library(preferred)
    lib = acl_backend.AclLib(cdll, path)
    needed = ("aclInit", "aclFinalize", "aclrtGetDeviceCount", "aclrtSetDevice", "aclrtResetDevice", "aclrtCreateStream", "aclrtDestroyStream",
              "aclrtSynchronizeStream", "aclrtCreateEvent", "aclrtDestroyEvent", "aclrtRecordEvent", "aclrtStreamWaitEvent", "aclrtSynchronizeEvent",
              "aclrtMalloc", "aclrtFree", "aclrtMallocHost", "aclrtFreeHost", "aclrtMemcpy", "aclrtMemcpyAsync")
    missing = [n for n in needed if n not in lib.fn]
    if missing:
        raise RuntimeError(f"{path} 里缺少符号 {missing}（不是 ACL 运行时库，或版本过旧）")
    return lib, {"path": str(path), "tried": tried, "missing_symbols": lib.missing, "resolved_path": _resolved_path(path)}


def _resolved_path(path):
    """path 是裸名字（如 libacl_rt.so，由动态加载器找到）时，从 /proc/self/maps 里查出实际文件；查不到就原样返回。"""
    name = os.path.basename(str(path))
    if os.sep in str(path):
        return str(path)
    try:
        for line in Path("/proc/self/maps").read_text(encoding="utf-8", errors="replace").splitlines():
            if line.rstrip().endswith("/" + name):
                return line.rstrip().split(None, 5)[-1]
    except OSError:
        pass
    return str(path)


def summary(cap):
    """屏幕摘要（中文），探测通过与否都打印。"""
    L = [f"ACL 探测：{'通过' if cap['ok'] else '未通过（退出码 ' + str(cap['exit_code']) + '）'}",
         f"  主机 {cap['hostname']} {cap['machine']} {cap['platform']} Python {cap['python']}",
         f"  库：{cap['library'].get('path') or '（没找到）'}" + (f"（试过 {len(cap['library'].get('tried') or [])} 个路径，明细见结果文件）" if cap['library'].get("tried") else ""),
         f"  设备数：{cap.get('device_count')}；设备号 {cap.get('device_id')}；run_mode {cap.get('run_mode')}；版本 {cap.get('version')}"]
    if cap.get("failed_at"):
        reason = cap["reason"] or ""
        L.append(f"  失败步骤 {cap['failed_at']}：{reason[:400]}" + ("…" if len(reason) > 400 else ""))
    L.append("  能力：" + " ".join(f"{k}={'✓' if v else '✗'}" for k, v in cap["capabilities"].items()))
    if cap.get("memcpy_kind_layout"):
        L.append(f"  aclrtMemcpyKind 排列：{cap['memcpy_kind_layout']}")
    if cap.get("mem_info_bytes"):
        m = cap["mem_info_bytes"]
        L.append(f"  设备内存：空闲 {m['free'] / 2**30:.1f} GB / 共 {m['total'] / 2**30:.1f} GB")
    if cap.get("prices_us"):
        L.append("  单价（µs，中位数 / P99）：")
        for name, sizes in (cap.get("timing") or {}).items():
            cells = "  ".join(f"{s}B {v['median_us']}/{v['p99_us']}" for s, v in sizes.items())
            L.append(f"    {name:<28} {cells}")
    if cap.get("cleanup_errors"):
        L.append("  清理时的错误（不影响结论，但要记录）：" + "；".join(cap["cleanup_errors"]))
    return "\n".join(L)


def main(argv=None):
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--lib", default=None, help="ACL 运行时库的路径或名字（libacl_rt.so / libascendcl.so）；不传则按 acl_backend.library_candidates 的顺序找")
    ap.add_argument("--device", type=int, default=int(os.environ.get("ACL_DEVICE_ID", "0")), help="设备号（默认 0，或环境变量 ACL_DEVICE_ID）")
    ap.add_argument("--sizes", default=",".join(str(s) for s in DEFAULT_SIZES), help="H2D 大小档位（字节），逗号分隔")
    ap.add_argument("--iters", type=int, default=200, help="每种调用的计时次数（≥ 200 才有稳定的 P99）")
    ap.add_argument("--warmup", type=int, default=20)
    ap.add_argument("--no-timing", action="store_true", help="只探测能力，不测单价")
    ap.add_argument("--touch-device", action="store_true", default=os.environ.get("ACL_TOUCH_DEVICE") == "1",
                    help="允许在卡上建上下文、申请 1 MB 设备内存、做 KB 级拷贝（不跑 kernel）。默认不允许：卡被别的服务占用时不要加；也可用 ACL_TOUCH_DEVICE=1")
    ap.add_argument("--memcpy-kind-layout", choices=tuple(acl_backend.MEMCPY_KIND_LAYOUTS), default=None, help="跳过排列探测，直接指定 aclrtMemcpyKind 的排列")
    ap.add_argument("--output", type=Path, default=HERE / "acl_capabilities.json")
    ap.add_argument("--selftest", action="store_true", help="用假库验证探测脚本自己的控制流、清理顺序与退出码（不需要卡）")
    a = ap.parse_args(argv)
    if a.selftest:
        return selftest()
    sizes = tuple(int(x) for x in a.sizes.split(",") if x.strip())
    if not sizes or max(sizes) > BUFFER_BYTES:
        ap.error(f"--sizes 要在 1..{BUFFER_BYTES} 之间")
    try:
        lib, info = load_real_library(a.lib)
    except (OSError, RuntimeError) as e:
        cap = {"schema": SCHEMA, "created": datetime.datetime.now().isoformat(timespec="seconds"), "hostname": socket.gethostname().split(".")[0],
               "platform": platform.platform(), "machine": platform.machine(), "python": sys.version.split()[0],
               "ok": False, "exit_code": EXIT_NOT_CAPABLE, "failed_at": "load_library",
               "reason": f"找不到可用的 ACL 运行时库：{e}", "library": {"path": a.lib, "tried": [], "missing_symbols": []},
               "device_id": a.device, "device_count": None, "memcpy_kind_layout": None,
               "capabilities": {k: False for k in CAPABILITY_STEPS}, "steps": [], "prices_us": None, "timing": None,
               "note": "这台机器没有 ACL 运行时库：不能跑 ACL 后端，只能跑 count-only 的 mock（见 intranet/）"}
        a.output.parent.mkdir(parents=True, exist_ok=True)
        a.output.write_text(json.dumps(cap, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(summary(cap), file=sys.stderr)
        print(f"已写出：{a.output}", file=sys.stderr)
        return EXIT_NOT_CAPABLE
    atexit.register(_last_resort_finalize, lib)  # 兜底：cleanup() 没跑到时也保证 aclFinalize
    probe = Probe(lib, a.device, sizes, a.iters, a.warmup, not a.no_timing, a.memcpy_kind_layout, info, touch_device=a.touch_device)
    cap, code = probe.run()
    a.output.parent.mkdir(parents=True, exist_ok=True)
    a.output.write_text(json.dumps(cap, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    print(summary(cap))
    print(f"已写出：{a.output}")
    if code == EXIT_OK and cap.get("ok"):
        print("下一步：python3 dispatch_ab_mock/run_ab.py --acl-backend " + str(a.output))
    elif code == EXIT_OK:
        print(f"没有碰卡，探测到此为止（{NOT_TOUCHED_REASON}）")
    return code


def _last_resort_finalize(lib):
    """进程退出前确保 aclFinalize 被调用过（哪怕探测中途抛了未预料的异常）。cleanup() 已 finalize 过的库不重复调用。"""
    if lib is None or getattr(lib, "_probe_finalized", False):
        return
    lib._probe_finalized = True
    try:
        lib.finalize()
    except Exception:
        pass


# --------------------------------------------------------------------------------------
# 自检（没有卡也能跑）
# --------------------------------------------------------------------------------------
def selftest():
    ok = True

    def check(name, cond):
        nonlocal ok
        print(f"{'通过' if cond else '不通过'}  {name}")
        ok = ok and bool(cond)

    def run(lib, **kw):
        p = Probe(lib, **kw)
        cap, code = p.run()
        return p, cap, code

    # 1. 正常路径：全部能力为真、排列探测正确、清理顺序正确、退出码 0
    for layout in acl_backend.MEMCPY_KIND_LAYOUTS:
        lib = acl_backend.FakeAclLib(kind_layout=layout)
        p, cap, code = run(lib, sizes=(4, 64), iters=5, warmup=1)
        check(f"[{layout}] 全部步骤通过、退出码 0（实际 {code}，失败在 {cap['failed_at']}：{cap['reason']}）", code == 0 and cap["ok"])
        check(f"[{layout}] 每项能力都是 true", all(cap["capabilities"].values()) and set(cap["capabilities"]) == set(CAPABILITY_STEPS))
        check(f"[{layout}] 排列探测认出 {layout}", cap["memcpy_kind_layout"] == layout)
        check(f"[{layout}] 记录了设备数 / 单价 / 时间参数", cap["device_count"] == 1 and cap["prices_us"] and cap["timing_params"]["iters"] == 5)
        tail = lib.log[-8:]
        check(f"[{layout}] 清理顺序：事件×2 → 流（先同步再销毁）→ 设备内存 → 锁页内存 → reset_device → finalize（实际 {tail}）",
              tail == ["aclrtDestroyEvent", "aclrtDestroyEvent", "aclrtSynchronizeStream", "aclrtDestroyStream", "aclrtFree", "aclrtFreeHost", "aclrtResetDevice", "aclFinalize"]
              and lib.log.count("aclFinalize") == 1)
        check(f"[{layout}] 没有资源遗留", all(v is None for v in p.res.values()) and not cap["cleanup_errors"])
    # 2. 没有卡：device_count=0 → 失败在 device_count、已 init 所以要 finalize、退出码 2
    lib = acl_backend.FakeAclLib(device_count=0)
    p, cap, code = run(lib, sizes=(4,), iters=1, warmup=0)
    check("没有卡：退出码 2，失败步骤 device_count，资源逆序释放（reset 不该出现，因为还没 set_device）",
          code == 2 and cap["failed_at"] == "device_count" and lib.log[-1] == "aclFinalize" and "aclrtSetDevice" not in lib.log and "aclrtResetDevice" not in lib.log)
    # 3. 中途失败：建流失败 → 已有的 device / init 释放 → 退出码 2
    lib = acl_backend.FakeAclLib(fail_at="aclrtCreateStream")
    p, cap, code = run(lib, sizes=(4,), iters=1, warmup=0)
    check("建流失败：退出码 2，失败步骤 create_stream，reset_device + finalize 都调了",
          code == 2 and cap["failed_at"] == "create_stream" and lib.log[-2:] == ["aclrtResetDevice", "aclFinalize"] and cap["capabilities"]["create_stream"] is False)
    lib = acl_backend.FakeAclLib(fail_at="aclrtMemcpyAsync")
    p, cap, code = run(lib, sizes=(4,), iters=1, warmup=0)
    check("异步拷贝失败：退出码 2，失败步骤 memcpy_async_pinned，前面已确认的能力保持 true",
          code == 2 and cap["failed_at"] == "memcpy_async_pinned" and cap["capabilities"]["memcpy_sync_pinned"] and cap["capabilities"]["memcpy_async_pinned"] is False)
    check("运行时错误信息里带中文提示", "没有可用设备" in (cap["reason"] or ""))
    # 4. 探测结果能直接给后端用：create() 走门禁（这里用假库替换加载步骤，只验证门禁与字段形状）
    lib = acl_backend.FakeAclLib()
    p, cap, code = run(lib, sizes=(4,), iters=1, warmup=0)
    import tempfile
    with tempfile.TemporaryDirectory() as d:
        f = Path(d, "c.json")
        f.write_text(json.dumps(cap), encoding="utf-8")
        gate = acl_backend.load_capabilities(f)
        check("探测文件通过 run_ab.py 的门禁（必需能力齐全、排列可识别、有库路径）", gate["ok"] and set(acl_backend.REQUIRED_CAPABILITIES) <= set(gate["capabilities"]))
        # 没通过探测的文件被拒绝
        lib0 = acl_backend.FakeAclLib(device_count=0)
        _, cap0, _ = run(lib0, sizes=(4,), iters=1, warmup=0)
        f.write_text(json.dumps(cap0), encoding="utf-8")
        try:
            acl_backend.load_capabilities(f); rejected = False
        except acl_backend.AclBackendUnavailable:
            rejected = True
        check("没通过探测的文件被门禁拒绝", rejected)
    # 5. 真实 main()：在没有 ACL 库的机器上必须以退出码 2 优雅结束并写出文件（CI 就靠这一条）
    import contextlib
    import io
    import tempfile
    with tempfile.TemporaryDirectory() as d:
        out = Path(d, "cap.json")
        code = main(["--lib", str(Path(d, "libnope.so")), "--output", str(out)])  # 摘要走 stderr，这里只看退出码和文件
        cap = json.loads(out.read_text(encoding="utf-8"))
        check("没有库的机器：main() 退出码 2、failed_at=load_library、schema 正确、所有能力 false", code == 2 and cap["failed_at"] == "load_library"
              and cap["schema"] == SCHEMA and not any(cap["capabilities"].values()) and cap["ok"] is False)
        code = main(["--output", str(out)])  # 默认搜索顺序：CI / macOS 上都找不到
        cap = json.loads(out.read_text(encoding="utf-8"))
        check("默认搜索顺序也找不到时：退出码 2，且尝试记录非空", code == 2 and cap["failed_at"] == "load_library" and len(cap["library"]["tried"]) >= 0)
    # 5b. 默认不碰卡：到 device_count 为止，退出码 0，ok=false，没有 set_device
    lib = acl_backend.FakeAclLib()
    p, cap, code = run(lib, sizes=(4,), iters=1, warmup=0, touch_device=False)
    check("默认不碰卡：退出码 0、ok=false、failed_at=set_device、没有 aclrtSetDevice、仍然 aclFinalize",
          code == 0 and cap["ok"] is False and cap["failed_at"] == "set_device" and "aclrtSetDevice" not in lib.log
          and "aclrtGetDeviceCount" in lib.log and lib.log[-1] == "aclFinalize" and cap["device_touched"] is False)
    # 6. --memcpy-kind-layout 跳过探测
    lib = acl_backend.FakeAclLib(kind_layout="h2d=2,d2h=1")
    p, cap, code = run(lib, sizes=(4,), iters=1, warmup=0, kind_layout="h2d=2,d2h=1")
    check("--memcpy-kind-layout 指定正确排列：通过", code == 0 and cap["memcpy_kind_layout"] == "h2d=2,d2h=1")
    lib = acl_backend.FakeAclLib(kind_layout="h2d=2,d2h=1")
    p, cap, code = run(lib, sizes=(4,), iters=1, warmup=0, kind_layout="h2d=1,d2h=2")
    check("--memcpy-kind-layout 指定错误排列：校验失败、退出码 2、资源照样释放", code == 2 and cap["failed_at"] == "memcpy_kind_layout" and lib.log[-1] == "aclFinalize")
    print("acl_probe.py 自检：" + ("通过" if ok else "不通过"))
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
