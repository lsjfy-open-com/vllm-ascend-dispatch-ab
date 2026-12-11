"""Card micro-benchmark: how long does clearing one slot of the linear-attention conv state cache take, by method?

The cache has the shape sglang uses for Qwen3.8-27B-w8a8 (read from a recorded run): [48, 99, 48, 128, 128].
sglang's clear_slots() does conv.index_fill_(1, idx64, 0) on the NPU path. Nothing is loaded from a model.
Run:  python conv_slot_fill_bench.py
"""
import time

import torch
import torch_npu

torch.npu.set_device(0)
DEV = "npu:0"
SHAPE = [48, 99, 48, 128, 128]


def bench(fn, n=7):
    for _ in range(3):
        fn()
    torch.npu.synchronize()
    ts = []
    for _ in range(n):
        t = time.perf_counter()
        fn()
        torch.npu.synchronize()
        ts.append((time.perf_counter() - t) * 1e3)
    ts.sort()
    return round(ts[len(ts) // 2], 3), round(ts[0], 3), round(ts[-1], 3)


conv = torch.zeros(SHAPE, dtype=torch.bfloat16, device=DEV)
idx = torch.tensor([5], device=DEV)
idx64 = idx.to(torch.int64)
idx_many = torch.arange(0, 40, device=DEV).to(torch.int64)
zeros1 = torch.zeros([48, 1, 48, 128, 128], dtype=torch.bfloat16, device=DEV)
slot_bytes = 48 * 128 * 128 * 2
print(f"HOSTCARD {{'tag': 'conv_fill_bench', 'shape': SHAPE, 'dtype': 'bfloat16', 'whole_GB': round(conv.numel() * 2 / 1e9, 2), 'one_slot_MB': round(slot_bytes / 1e6, 1)}}")


def run(name, fn):
    med, lo, hi = bench(fn)
    print(f"HOSTCARD {{'tag': 'conv_fill_bench', 'method': '{name}', 'median_ms': {med}, 'min_ms': {lo}, 'max_ms': {hi}}}")


run("index_fill_ dim1, 1 slot (sglang today)", lambda: conv.index_fill_(1, idx64, 0))
run("index_fill_ dim1, 40 slots", lambda: conv.index_fill_(1, idx_many, 0))
run("index_copy_ dim1, 1 slot", lambda: conv.index_copy_(1, idx64, zeros1))
run("slice then fill_, 1 slot", lambda: conv[:, 5:6].fill_(0))
run("narrow then zero_, 1 slot", lambda: conv.narrow(1, 5, 1).zero_())
run("select then fill_, 1 slot", lambda: conv.select(1, 5).fill_(0))
run("masked_fill_", lambda: conv.masked_fill_(torch.zeros([48, 99, 1, 1, 1], dtype=torch.bool, device=DEV), 0))
run("whole tensor fill_ (reference)", lambda: conv.fill_(0))
