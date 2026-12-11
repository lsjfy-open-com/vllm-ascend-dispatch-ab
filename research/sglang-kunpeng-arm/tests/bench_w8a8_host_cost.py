"""量“主机发出一次 8 位量化 / 8 位矩阵乘调用”的时间，并拆开看花在哪。

不起服务，直接调算子。每个数都是主机一侧的用时（发出调用到返回，不等卡算完），单位微秒。
两种量法：
  isolated     每次调用前先等卡空闲，再计时（之前 bench_w8a8_native_dispatch.py 的量法）
  back_to_back 只在开头等一次，然后连续调用并逐次计时（更接近服务里的情况）
运行：python bench_w8a8_host_cost.py  → 每行一个 JSON
"""
import json
import os
import statistics
from time import perf_counter_ns

import torch
import torch_npu

W = int(os.getenv("W8A8_WIDTH", "5120"))
NZ = os.getenv("W8A8_NZ", "1") == "1"
KEEP = os.getenv("W8A8_KEEP", "0") == "1"
torch_npu.npu.config.allow_internal_format = NZ
dev = "npu:0"
torch.manual_seed(517)
Q = lambda d: json.dumps(d, ensure_ascii=False)


def sync():
    torch.npu.synchronize()


def timeit(fn, n=100, mode="isolated"):
    xs = []
    if mode == "isolated":
        for _ in range(n + 20):
            sync()
            a = perf_counter_ns()
            fn()
            xs.append((perf_counter_ns() - a) / 1000)
        xs = xs[20:]
    else:
        sync()
        a = perf_counter_ns()
        for _ in range(n + 20):
            b = perf_counter_ns()
            fn()
            xs.append((perf_counter_ns() - b) / 1000)
        total = (perf_counter_ns() - a) / 1000
        sync()
        total_sync = (perf_counter_ns() - a) / 1000
        xs = xs[20:]
    d = {"median": statistics.median(xs), "mean": statistics.fmean(xs),
         "min": min(xs), "p90": sorted(xs)[int(len(xs) * 0.9)]}
    if mode != "isolated":
        d["mean_total"] = total / (n + 20)
        d["mean_total_incl_sync"] = total_sync / (n + 20)
    return d


def report(tag, **d):
    print(Q({"tag": tag, **d}), flush=True)


report("env", torch=torch.__version__, arch=os.uname().machine, width=W, nz=NZ,
       nz_mode="format_cast_29",
       pagesize=os.sysconf("SC_PAGESIZE"), affinity=sorted(os.sched_getaffinity(0))[:8])

with torch.inference_mode():
    weight = torch.randint(-8, 8, (W, W), dtype=torch.int8).to(dev)
    if NZ:
        weight = torch_npu.npu_format_cast(weight, 29)
    scale = torch.full((W,), 0.01, dtype=torch.float32).to(dev)
    act = {t: torch.randn(t, W, dtype=torch.bfloat16).to(dev) for t in (1, 64, 256, 1024)}
    quant = {t: torch.ops.npu.npu_dynamic_quant(act[t]) for t in act}
    one_npu = torch.ones(1, device=dev)
    one_cpu = torch.ones(1)
    keep = []

    # 1. 参照：只走调度器、不碰卡的调用；以及只走 Python 的空调用
    report("ref", item="Python 空函数调用", **timeit(lambda: None, n=1000, mode="back_to_back"))
    report("ref", item="1 个数的 CPU 张量加法（调度器，不下发）", **timeit(lambda: one_cpu + 1, n=300))
    report("ref", item="1 个数的 NPU 张量加法（调度器 + 下发，卡上几乎不算）", **timeit(lambda: one_npu + 1, n=300))
    report("ref", item="NPU 上建一个空张量（调度器 + 设备内存分配）",
           **timeit(lambda: torch.empty(64, W, dtype=torch.bfloat16, device=dev), n=300))
    report("ref", item="scales.flatten()（只做视图，不下发）", **timeit(lambda: quant[64][1].flatten(), n=300))

    # 2. 单个算子，看主机用时是否随词数变化
    for t in act:
        x = act[t]; q, s = quant[t]
        for name, fn in (("npu_dynamic_quant", lambda x=x: torch.ops.npu.npu_dynamic_quant(x)),
                         ("npu_quant_matmul", lambda q=q, s=s: torch.ops.npu.npu_quant_matmul(
                             q, weight, scale, pertoken_scale=s.flatten(), bias=None, output_dtype=torch.bfloat16))):
            for mode in ("isolated", "back_to_back"):
                report("op", op=name, tokens=t, mode=mode, **timeit(fn, n=100, mode=mode))

    # 3. 两次调用连起来（服务里每个量化层的写法），输出留住 vs 释放
    def pair(x):
        q, s = torch.ops.npu.npu_dynamic_quant(x)
        return torch.ops.npu.npu_quant_matmul(q, weight, scale, pertoken_scale=s.flatten(), bias=None,
                                              output_dtype=torch.bfloat16)

    def pair_keep(x):
        r = pair(x)
        keep.append(r)
        return r

    for t in (64, 256):
        for mode in ("isolated", "back_to_back"):
            report("pair", tokens=t, mode=mode, keep=False, **timeit(lambda t=t: pair(act[t]), n=100, mode=mode))
            del keep[:]
            report("pair", tokens=t, mode=mode, keep=True, **timeit(lambda t=t: pair_keep(act[t]), n=100, mode=mode))
            del keep[:]

    # 4. 卡忙的时候，主机发出调用会不会变慢
    big = torch.randn(1024, W, dtype=torch.bfloat16).to(dev)
    for _ in range(5):
        pair(big)
    xs = []
    for _ in range(40):
        sync()
        for _ in range(60):
            pair(big)          # 卡上排了 120 个任务
        b = perf_counter_ns()
        pair(act[64])
        xs.append((perf_counter_ns() - b) / 1000)
        sync()
    report("busy", item="卡上已排 120 个任务时，再发一组量化 + 矩阵乘", median=statistics.median(xs), min=min(xs))

    # 5. 预编译：把“量化 + 矩阵乘”录成一张图，之后按图重放
    try:
        static_x = act[64].clone()
        s = torch.npu.Stream()
        s.wait_stream(torch.npu.current_stream())
        with torch.npu.stream(s):
            for _ in range(3):
                static_out = pair(static_x)
        torch.npu.current_stream().wait_stream(s)
        g = torch.npu.NPUGraph()
        with torch.npu.graph(g):
            static_out = pair(static_x)
        static_x.copy_(torch.randn(64, W, dtype=torch.bfloat16).to(dev))
        g.replay()
        sync()
        eager = pair(static_x)
        sync()
        same = torch.equal(static_out, eager)
        report("graph", item="录入 + 重放", supported=True, tokens=64, output_same=same)
        for mode in ("isolated", "back_to_back"):
            report("graph", item="一组量化 + 矩阵乘的图重放", mode=mode, **timeit(g.replay, n=100, mode=mode))
        # 10 组连成一张图：看每组的主机用时会不会更低
        static_x10 = torch.randn(64, W, dtype=torch.bfloat16).to(dev)
        with torch.npu.stream(s):
            for _ in range(3):
                y = static_x10
                for _ in range(10):
                    y = pair(y)
        torch.npu.current_stream().wait_stream(s)
        g10 = torch.npu.NPUGraph()
        with torch.npu.graph(g10):
            y = static_x10
            for _ in range(10):
                y = pair(y)
        report("graph", item="10 组连成一张图的重放", per_group_back_to_back=None, **timeit(g10.replay, n=100, mode="back_to_back"))
        with torch.npu.graph(g20 := torch.npu.NPUGraph()):
            y = static_x10
            for _ in range(20):
                y = pair(y)
        report("graph", item="20 组连成一张图的重放", **timeit(g20.replay, n=100, mode="back_to_back"))
    except Exception as e:  # noqa: BLE001
        report("graph", item="录入 + 重放", supported=False, error=str(e)[:300])
