"""量化层的另一种做法：用算子库里现成的合一算子 npu_quant_matmul_dequant（输入 16 位，内部完成量化和矩阵乘）。

2026-12-11 在鲲鹏机 910B2 上的结果：这个算子报 “support for Ascend910B is not implemented”，不能用（见 results/w8a8-fused-op-kunpeng.jsonl）。

和现在的做法（先 npu_dynamic_quant 再 npu_quant_matmul）比较：能不能跑、结果是否一致、主机每次调用用多久、卡上算多久。

不起服务，直接调算子。权重大小和格式与 27B 的量化层相同（5120 × 5120，int8，NZ 格式，每列一个比例）。
运行：python bench_w8a8_fused_op.py  → 每行一个 JSON
"""
import json
import os
import statistics
from time import perf_counter_ns

import torch
import torch_npu

W = int(os.getenv("W8A8_WIDTH", "5120"))
dev = "npu:0"
torch.manual_seed(517)
Q = lambda d: json.dumps(d, ensure_ascii=False)


def timeit(fn, n=100, mode="isolated"):
    xs = []
    if mode == "isolated":
        for _ in range(n + 20):
            torch.npu.synchronize()
            a = perf_counter_ns()
            fn()
            xs.append((perf_counter_ns() - a) / 1000)
    else:
        torch.npu.synchronize()
        for _ in range(n + 20):
            a = perf_counter_ns()
            fn()
            xs.append((perf_counter_ns() - a) / 1000)
        torch.npu.synchronize()
    xs = xs[20:]
    return {"median": statistics.median(xs), "mean": statistics.fmean(xs)}


def report(tag, **d):
    print(Q({"tag": tag, **d}), flush=True)


report("env", torch=torch.__version__, arch=os.uname().machine, width=W)
with torch.inference_mode():
    weight = torch.randint(-8, 8, (W, W), dtype=torch.int8).to(dev)
    weight = torch_npu.npu_format_cast(weight, 29)
    scale = torch.full((W,), 0.01, dtype=torch.float32).to(dev)
    for tokens in (64, 256):
        x = torch.randn(tokens, W, dtype=torch.bfloat16).to(dev)

        def current():
            q, s = torch.ops.npu.npu_dynamic_quant(x)
            return torch.ops.npu.npu_quant_matmul(q, weight, scale, pertoken_scale=s.flatten(), output_dtype=torch.bfloat16)

        try:
            fused = torch.ops.npu.npu_quant_matmul_dequant(x, weight, scale)
        except Exception as e:  # noqa: BLE001
            report("fused", tokens=tokens, supported=False, error=str(e)[:400])
            continue
        ref = current()
        torch.npu.synchronize()
        diff = (fused.float() - ref.float()).abs()
        report("fused", tokens=tokens, supported=True, exactly_equal=torch.equal(fused, ref),
               max_abs_diff=float(diff.max()), mean_abs_diff=float(diff.mean()), ref_abs_mean=float(ref.float().abs().mean()),
               same_dtype=fused.dtype == ref.dtype, same_shape=tuple(fused.shape) == tuple(ref.shape))
        for mode in ("isolated", "back_to_back"):
            report("host", tokens=tokens, mode=mode, entry="current (2 calls)", **timeit(current, mode=mode))
            report("host", tokens=tokens, mode=mode, entry="fused (1 call)", **timeit(fused, mode=mode))
        # 卡上耗时：连续发 50 次，等卡算完，取平均
        for name, fn in (("current (2 calls)", current), ("fused (1 call)", fused)):
            for _ in range(5):
                fn()
            torch.npu.synchronize()
            a = perf_counter_ns()
            for _ in range(50):
                fn()
            torch.npu.synchronize()
            report("device", tokens=tokens, entry=name, us_per_layer_incl_host=(perf_counter_ns() - a) / 1000 / 50)
