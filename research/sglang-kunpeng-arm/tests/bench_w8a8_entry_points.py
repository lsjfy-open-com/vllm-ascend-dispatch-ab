"""同一对算子（8 位量化 + 8 位矩阵乘），三种发法的对比：Python 逐个调用 / 提前取好重载再调用 / 一次 C++ 调用。

主机一侧用时，微秒。需要 fastcall_real 扩展（源码见 patches/w8a8-fastcall.cpp.txt）。
运行：python bench_w8a8_entry_points.py
"""
import importlib.util
import json
import os
import statistics
from time import perf_counter_ns

import torch
import torch_npu

build = os.environ["FASTCALL_BUILD"]
lib, = [p for p in os.listdir(build) if p.startswith("fastcall_real") and p.endswith(".so")]
spec = importlib.util.spec_from_file_location("fastcall_real", os.path.join(build, lib))
ext = importlib.util.module_from_spec(spec)
spec.loader.exec_module(ext)
ext.init_handles()
W, T = 5120, 64
torch_npu.npu.config.allow_internal_format = True
q = lambda d: json.dumps(d, ensure_ascii=False)


def timeit(fn, n=200, mode="isolated"):
    xs = []
    if mode == "isolated":
        for _ in range(n + 30):
            torch.npu.synchronize()
            a = perf_counter_ns()
            fn()
            xs.append((perf_counter_ns() - a) / 1000)
    else:
        torch.npu.synchronize()
        for _ in range(n + 30):
            a = perf_counter_ns()
            fn()
            xs.append((perf_counter_ns() - a) / 1000)
        torch.npu.synchronize()
    xs = xs[30:]
    return {"median": statistics.median(xs), "mean": statistics.fmean(xs)}


with torch.inference_mode():
    w = torch.randint(-8, 8, (W, W), dtype=torch.int8).npu()
    w = torch_npu.npu_format_cast(w, 29)
    s = torch.full((W,), 0.01, dtype=torch.float32).npu()
    x = torch.randn(T, W, dtype=torch.bfloat16).npu()
    dq, qm = torch.ops.npu.npu_dynamic_quant, torch.ops.npu.npu_quant_matmul
    dq_default, qm_default = dq.default, qm.default

    def generic():
        a, b = dq(x)
        return qm(a, w, s, pertoken_scale=b.flatten(), bias=None, output_dtype=torch.bfloat16)

    def cached_overload():
        a, b = dq_default(x, smooth_scales=None, group_index=None, dst_type=None, quant_mode="pertoken", dst_type_max=0.0)
        return qm_default(a, w, s, offset=None, pertoken_scale=b.flatten(), bias=None, output_dtype=torch.bfloat16)

    def native():
        return ext.dynamic_quant_matmul(x, w, s, None, torch.int8, torch.bfloat16)

    ref = generic()
    torch.npu.synchronize()
    for name, fn in (("cached_overload", cached_overload), ("native", native)):
        torch.npu.synchronize()
        assert torch.equal(fn(), ref), name
    torch.npu.synchronize()
    for mode in ("isolated", "back_to_back"):
        for name, fn in (("generic", generic), ("cached_overload", cached_overload), ("native", native)):
            print(q({"tag": "entry", "arch": os.uname().machine, "tokens": T, "mode": mode, "entry": name, **timeit(fn, mode=mode)}), flush=True)
