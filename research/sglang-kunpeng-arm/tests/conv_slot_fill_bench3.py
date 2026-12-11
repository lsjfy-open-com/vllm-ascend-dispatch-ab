"""Card micro-benchmark, third round: clear one slot of a big cache with an index that stays on the card, using the
Ascend operators that write by position. Each method is also checked: after filling the cache with 1 and running it,
only the chosen slot may be 0. Run:  python conv_slot_fill_bench3.py
"""
import time

import torch
import torch_npu

torch.npu.set_device(0)
DEV = "npu:0"
SHAPE = [48, 99, 48, 128, 128]
SLOT, NMAX = 5, 8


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


conv = torch.ones(SHAPE, dtype=torch.bfloat16, device=DEV)
idx64 = torch.tensor([SLOT], device=DEV)
idx32 = idx64.to(torch.int32)
zeros = torch.zeros([NMAX, 48, 48, 128, 128], dtype=torch.bfloat16, device=DEV)
zeros1 = zeros[:1]
layers = torch.arange(48, device=DEV).to(idx64.dtype)
pairs = torch.stack([layers, torch.full_like(layers, SLOT)], dim=1)  # [48, 2]: (layer, slot)


def run(name, fn):
    try:
        conv.fill_(1.0)
        fn()
        torch.npu.synchronize()
        ok = (bool((conv[:, SLOT] == 0).all().item()) and bool((conv[:, :SLOT] == 1).all().item())
              and bool((conv[:, SLOT + 1:] == 1).all().item()))
        med, lo, hi = bench(fn)
        print(f"HOSTCARD {{'tag': 'conv_fill_bench3', 'method': '{name}', 'median_ms': {med}, 'min_ms': {lo}, 'max_ms': {hi}, 'only_chosen_slot_cleared': {ok}}}")
    except Exception as e:  # noqa: BLE001
        print(f"HOSTCARD {{'tag': 'conv_fill_bench3', 'method': '{name}', 'error': {repr(e)[:200]!r}}}")


run("index_fill_ dim1 (sglang today)", lambda: conv.index_fill_(1, idx64, 0))
run("index_put_ with a scalar: conv[:, idx64] = 0", lambda: conv.__setitem__((slice(None), idx64), 0))
run("index_put_ with a zeros tensor: conv[:, idx64] = zeros", lambda: conv.__setitem__((slice(None), idx64), zeros1))
run("npu_scatter_nd_update_ with (layer, slot) pairs", lambda: torch_npu.npu_scatter_nd_update_(conv, pairs, zeros1[0]))
run("npu_scatter_list_ dim1", lambda: torch_npu.npu_scatter_list_(conv, [idx32], [zeros1], 1))
run("torch_npu.scatter_update_ dim1", lambda: torch_npu.scatter_update_(conv, idx64, zeros1, 1))
