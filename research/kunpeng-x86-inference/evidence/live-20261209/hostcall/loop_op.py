"""Run one operator back-to-back for SECONDS so a sampler can profile the host side.
Run: python3 loop_op.py OP SECONDS
"""
import ctypes
import os
import sys
import time

if os.environ.get("KP_ALLOW_PTRACE"):  # let a non-parent profiler attach (Yama ptrace_scope=1): PR_SET_PTRACER, ANY
    libc = ctypes.CDLL(None, use_errno=True)
    libc.prctl(0x59616D50, ctypes.c_ulong(-1), 0, 0, 0)

import torch
import torch_npu  # noqa: F401

dev = torch.device("npu:0")
H, T = 5120, 64
x = torch.randn(T, H, dtype=torch.bfloat16, device=dev)
w8 = torch.randint(-127, 127, (H, H), dtype=torch.int8, device=dev)
ws = torch.rand(H, dtype=torch.float32, device=dev) * 0.01
q = torch.randn(1, T, 16, 128, dtype=torch.bfloat16, device=dev)
qx, ps = torch_npu.npu_dynamic_quant(x)
E, Dm = 8, 5120
logits = torch.randn(T, E, dtype=torch.float32, device=dev)


def w8a8():
    a, s = torch_npu.npu_dynamic_quant(x)
    return torch_npu.npu_quant_matmul(a, w8, ws, pertoken_scale=s, output_dtype=torch.bfloat16)


OPS = {
    "dynamic_quant": lambda: torch_npu.npu_dynamic_quant(x),
    "quant_matmul": lambda: torch_npu.npu_quant_matmul(qx, w8, ws, pertoken_scale=ps, output_dtype=torch.bfloat16),
    "w8a8_linear": w8a8,
    "transpose_contiguous": lambda: q.transpose(1, 2).contiguous(),
    "bf16_matmul": lambda: torch.matmul(x, x),
    "moe_route": lambda: torch.topk(torch.softmax(logits, dim=-1), 2, dim=-1),
}
op, seconds = OPS[sys.argv[1]], float(sys.argv[2])
torch.npu.synchronize()
t0 = time.perf_counter()
n = 0
while time.perf_counter() - t0 < seconds:
    op()
    n += 1
torch.npu.synchronize()
print("calls", n, "us_per_call", round((time.perf_counter() - t0) / n * 1e6, 1), flush=True)
