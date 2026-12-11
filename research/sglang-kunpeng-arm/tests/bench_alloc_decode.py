"""No-card measurement: what one decode-step KV allocation costs on the host, NPU allocator vs. two rewrites.

The NPU allocator's decode allocation is ordinary torch calls, so it runs unchanged on CPU tensors. On a real card each
of those calls is a separate device call; here we count the calls exactly and time them on the CPU as a lower bound.

Run (Kunpeng, login shell):   python bench_alloc_decode.py > alloc-decode-ARM.jsonl
"""
import json
import statistics
import time

import torch
from torch.utils._python_dispatch import TorchDispatchMode

import torch_npu  # noqa: F401  (present on the server; registers nothing we call here)
from sglang.srt.hardware_backend.npu.allocator_npu import NPUPagedTokenToKVPoolAllocator
from sglang.srt.mem_cache.allocator import alloc_decode_naive
from sglang.srt.mem_cache.utils import get_num_new_pages

PAGE = 128
POOL_PAGES = 4096


class Counter(TorchDispatchMode):
    def __init__(self):
        self.calls = []

    def __torch_dispatch__(self, func, types, args=(), kwargs=None):
        self.calls.append(str(func.overloadpacket.__name__))
        return func(*args, **(kwargs or {}))


def make_allocator():
    a = NPUPagedTokenToKVPoolAllocator(
        size=POOL_PAGES * PAGE, page_size=PAGE, dtype=torch.bfloat16, device="cpu", kvcache=None, need_sort=False
    )
    return a


def variant_current(a, seq_lens, seq_lens_cpu, last_loc):
    """The allocator's own method, unchanged. It counts the needed pages itself from the CPU lengths."""
    return a.alloc_decode(seq_lens, seq_lens_cpu, last_loc)


def variant_int_pages(a, seq_lens, seq_lens_list, last_loc):
    """Same arithmetic, but 'how many pages' comes from Python integers, and nothing else is computed when none is needed."""
    n = sum(1 for s in seq_lens_list if s % a.page_size == 1)
    if n == 0:
        out = last_loc + 1
    else:
        need = (seq_lens % a.page_size == 1).int()
        end = torch.cumsum(need, 0)
        start = (end - need).clamp(max=n - 1)
        out = (last_loc + 1) * (1 - need) + a.free_pages[start] * a.page_size * need
    a.free_pages = a.free_pages[n:]
    return out.int()


def variant_fewer_calls(a, seq_lens, seq_lens_list, last_loc):
    """torch.where rewrite: no Python branch on the page count, fewer tensor calls when a page is needed."""
    n = sum(1 for s in seq_lens_list if s % a.page_size == 1)
    need = seq_lens % a.page_size == 1
    count = torch.cumsum(need, 0)
    # Only rows where a page is needed use `rank`; for the others `where` ignores it.
    rank = (count - 1).clamp(min=0)
    out = torch.where(need, a.free_pages[rank] * a.page_size, last_loc + 1)
    a.free_pages = a.free_pages[n:]
    return out.to(torch.int32)


def surrounding(seq_lens_gpu, seq_lens_cpu, req_pool_indices, req_to_token, out_cache_loc):
    """The lines alloc_for_decode_default runs around the allocator when the fused write is off."""
    last_loc = req_to_token[req_pool_indices, seq_lens_gpu - 1]
    seq_lens_next = seq_lens_gpu + 1
    locs = seq_lens_gpu.clone()
    req_to_token[req_pool_indices, locs] = out_cache_loc.to(torch.int32)
    seq_lens_cpu + 1
    return last_loc


def main():
    print(json.dumps({"tag": "env", "torch": torch.__version__, "page_size": PAGE, "device": "cpu (no card; call counts are exact, times are a lower bound)"}))
    for pages_case in (False, True):
      for bs in (1, 8, 32, 128):
        seq_lens_list = [64 + (7 * i) % 300 for i in range(bs)]
        if pages_case:
            seq_lens_list = [(s // PAGE) * PAGE + 1 if i % 4 == 0 else s for i, s in enumerate(seq_lens_list)]
        seq_lens_cpu = torch.tensor(seq_lens_list, dtype=torch.int64)
        seq_lens = seq_lens_cpu.clone()
        rng = torch.Generator().manual_seed(bs)
        last_loc = torch.randint(0, POOL_PAGES * PAGE, (bs,), generator=rng)
        reference = torch.empty(bs, dtype=torch.int64)
        n_ref = int((seq_lens_cpu % PAGE == 1).sum())
        alloc_decode_naive(seq_lens, last_loc, make_allocator().free_pages, reference, PAGE, n_ref)

        pages = make_allocator().free_pages
        for name, fn in (
            ("current_npu", lambda a=make_allocator(): variant_current(a, seq_lens, seq_lens_cpu, last_loc)),
            ("int_pages", lambda a=make_allocator(): variant_int_pages(a, seq_lens, seq_lens_list, last_loc)),
            ("fewer_calls", lambda a=make_allocator(): variant_fewer_calls(a, seq_lens, seq_lens_list, last_loc)),
        ):
            a = fn.__defaults__[0]
            a.free_pages = pages
            out = fn()
            with Counter() as c:
                a.free_pages = pages
                fn()
            device_calls = len(c.calls)
            times = []
            for _ in range(300):
                a.free_pages = pages
                t = time.perf_counter()
                fn()
                times.append((time.perf_counter() - t) * 1e6)
            print(json.dumps({
                "tag": "alloc_decode", "bs": bs, "case": "some_need_page" if pages_case else "none_need_page", "variant": name, "tensor_calls": device_calls,
                "same_as_reference": bool(torch.equal(out.to(torch.int64), reference)), "new_pages": n_ref,
                "us_median": round(statistics.median(times), 1), "us_min": round(min(times), 1),
                "calls": c.calls,
            }))

        req_pool_indices = torch.arange(bs)
        req_to_token = torch.zeros((bs, 2048), dtype=torch.int32)
        fn = lambda: surrounding(seq_lens, seq_lens_cpu, req_pool_indices, req_to_token, reference.to(torch.int32))
        with Counter() as c:
            fn()
        times = []
        for _ in range(300):
            t = time.perf_counter()
            fn()
            times.append((time.perf_counter() - t) * 1e6)
        print(json.dumps({"tag": "surrounding", "bs": bs, "tensor_calls": len(c.calls),
                          "us_median": round(statistics.median(times), 1), "calls": c.calls}))


if __name__ == "__main__":
    main()
