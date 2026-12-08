"""Host-side cost of single operator calls on NPU (w8a8 linear and MoE paths).

Run: python3 bench_ops.py [TAG]     (prints one JSON line per operator)
Each operator is launched back-to-back N times without synchronising in between,
so the loop speed is the host launch cost whenever the host is the bottleneck.
"async_us" = wall time per call in that loop; "sync_us" = wall per call when
every call is followed by a stream synchronise (host + device).
"""
import json
import sys
import time

import torch
import torch_npu  # noqa: F401

torch.manual_seed(0)
dev = torch.device("npu:0")
tag = sys.argv[1] if len(sys.argv) > 1 else ""
H, I, T = 5120, 17408, 64
N = 2000


def timeit(fn, sync):
    fn()
    torch.npu.synchronize()
    t0 = time.perf_counter_ns()
    for _ in range(N):
        fn()
        if sync:
            torch.npu.synchronize()
    if not sync:
        torch.npu.synchronize()
    return (time.perf_counter_ns() - t0) / N / 1e3


def report(name, fn):
    try:
        fn()
        out = await_stream_drain(fn)
    except Exception as e:  # noqa: BLE001
        out = dict(error=str(e)[:160])
    print(json.dumps(dict(tag=tag, op=name, **out)), flush=True)


def await_stream_drain(fn):
    """Loop without sync (host-bound if host is slower than the device), loop with sync."""
    return dict(async_us=round(timeit(fn, False), 2), sync_us=round(timeit(fn, True), 2))


x = torch.randn(T, H, dtype=torch.bfloat16, device=dev)
x1 = torch.randn(1, H, dtype=torch.bfloat16, device=dev)
w8 = torch.randint(-127, 127, (H, H), dtype=torch.int8, device=dev)
ws = torch.rand(H, dtype=torch.float32, device=dev) * 0.01  # per-output-channel scale, flattened as vllm-ascend does
w8i = torch.randint(-127, 127, (I, H), dtype=torch.int8, device=dev)
wsi = torch.rand(I, dtype=torch.float32, device=dev) * 0.01
wbf = torch.randn(H, H, dtype=torch.bfloat16, device=dev)

report("dynamic_quant_x64", lambda: torch_npu.npu_dynamic_quant(x))
report("dynamic_quant_x1", lambda: torch_npu.npu_dynamic_quant(x1))
qx, ps = torch_npu.npu_dynamic_quant(x)
qx1, ps1 = torch_npu.npu_dynamic_quant(x1)
report("quant_matmul_x64", lambda: torch_npu.npu_quant_matmul(qx, w8, ws, pertoken_scale=ps, output_dtype=torch.bfloat16))
report("quant_matmul_x1", lambda: torch_npu.npu_quant_matmul(qx1, w8, ws, pertoken_scale=ps1, output_dtype=torch.bfloat16))
report("quant_matmul_x64_5120to17408", lambda: torch_npu.npu_quant_matmul(qx, w8i, wsi, pertoken_scale=ps, output_dtype=torch.bfloat16))
report("bf16_matmul_x64", lambda: torch.matmul(x, wbf))
def w8a8_pair():
    q, s = torch_npu.npu_dynamic_quant(x)
    return torch_npu.npu_quant_matmul(q, w8, ws, pertoken_scale=s, output_dtype=torch.bfloat16)


report("w8a8_linear_pair_x64", w8a8_pair)

# MoE path: tokens dispatched to experts, then one grouped matmul over all experts.
E, TOPK, Dm = 8, 2, 5120
tok = torch.randn(T, Dm, dtype=torch.bfloat16, device=dev)
logits = torch.randn(T, E, dtype=torch.float32, device=dev)
probs = torch.softmax(logits, dim=-1)
topk_w, topk_idx = torch.topk(probs, TOPK, dim=-1)
ew = torch.randn(E, Dm, Dm, dtype=torch.bfloat16, device=dev)
group_list = [T * TOPK // E] * E
report("moe_route_topk_x64", lambda: torch.topk(torch.softmax(logits, dim=-1), TOPK, dim=-1))
report("moe_grouped_matmul_x64", lambda: torch_npu.npu_grouped_matmul(tok, ew, group_list=group_list, group_type=0,
                                                                     split_item=2, output_dtype=torch.bfloat16))

# GDN prefill path references (shapes as in the 4B ledger: 64 tokens, 24 heads, 128 dims).
q = torch.randn(1, 64, 16, 128, dtype=torch.bfloat16, device=dev)
qk = q.transpose(1, 2)
report("transpose_contiguous_x64", lambda: q.transpose(1, 2).contiguous())
st4 = torch.randn(4, 16, 128, 128, dtype=torch.float32, device=dev)
report("state_transpose_contiguous", lambda: st4.transpose(-1, -2).contiguous())
report("to_float32_contiguous_x64", lambda: q.to(torch.float32).contiguous())
