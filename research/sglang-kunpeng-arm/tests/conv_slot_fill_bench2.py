"""Card micro-benchmark, second round: clear one slot of a big cache with a device-side index, without the host
having to read the index (no host wait), faster than index_fill_ (15 ms for one slot of the 27B conv state cache).

Run:  python conv_slot_fill_bench2.py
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


def run(name, fn):
    try:
        med, lo, hi = bench(fn)
        print(f"HOSTCARD {{'tag': 'conv_fill_bench2', 'method': '{name}', 'median_ms': {med}, 'min_ms': {lo}, 'max_ms': {hi}}}")
    except Exception as e:  # noqa: BLE001
        print(f"HOSTCARD {{'tag': 'conv_fill_bench2', 'method': '{name}', 'error': {repr(e)[:160]!r}}}")


conv = torch.randn(SHAPE, dtype=torch.bfloat16, device=DEV)
idx = torch.tensor([5], device=DEV)
idx64 = idx.to(torch.int64)
idx32 = idx.to(torch.int32)
idx_many = torch.arange(0, 40, device=DEV).to(torch.int64)
S = [48, 1, 48, 128, 128]
idx_small = idx64.view(1, 1, 1, 1, 1).expand(S)
idx_small_many = idx_many.view(1, 40, 1, 1, 1).expand([48, 40, 48, 128, 128])


def check(fn):
    """The method must zero exactly the chosen slot: mark, run, compare."""
    conv.fill_(1.0)
    fn()
    torch.npu.synchronize()
    ok = bool((conv[:, 5] == 0).all().item()) and bool((conv[:, :5] == 1).all().item()) and bool((conv[:, 6:] == 1).all().item())
    conv.fill_(1.0)
    return ok


run("index_fill_ dim1 int64 (sglang today)", lambda: conv.index_fill_(1, idx64, 0))
run("index_fill_ dim1 int32", lambda: conv.index_fill_(1, idx32, 0))
run("index_put_ via conv[:, idx64] = 0", lambda: conv.__setitem__((slice(None), idx64), 0))
run("scatter_ dim1, index expanded to full shape, value", lambda: conv.scatter_(1, idx_small, 0))
run("scatter_ dim1, index shape [48,1,48,128,128] (no expand), value",
    lambda: conv.scatter_(1, idx64.view(48, 1, 48, 128, 128).contiguous(), 0))
run("scatter_ dim1, 40 slots, value", lambda: conv.scatter_(1, idx_small_many, 0))
run("scatter_ dim1 reduce=multiply, include_self=False, value 0", lambda: conv.scatter_(1, idx_small, 0, reduce="multiply", include_self=False))
run("index_fill_ dim1, 40 slots", lambda: conv.index_fill_(1, idx_many, 0))
print("HOSTCARD", {"tag": "conv_fill_bench2", "correct": {
    "index_fill_": check(lambda: conv.index_fill_(1, idx64, 0)),
    "index_put_": check(lambda: conv.__setitem__((slice(None), idx64), 0)),
    "scatter_expanded": check(lambda: conv.scatter_(1, idx_small, 0)),
    "scatter_reduce_multiply": check(lambda: conv.scatter_(1, idx_small, 0, reduce="multiply", include_self=False)),
}})
