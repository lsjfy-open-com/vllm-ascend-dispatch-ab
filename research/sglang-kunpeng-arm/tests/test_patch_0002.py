"""Stand-in test for patches/0002 (count the pages a decode step needs with Python integers).

The allocator's decode allocation is ordinary torch calls, so it runs unchanged on CPU tensors. On a real card each
tensor call is a separate device call; here the calls are counted exactly and every result is compared with the
framework's own reference implementation.

Run (Kunpeng):   python test_patch_0002.py
"""
import json

import torch
from torch.utils._python_dispatch import TorchDispatchMode

import nocard_prelude  # noqa: F401

from sglang.srt.hardware_backend.npu.allocator_npu import NPUPagedTokenToKVPoolAllocator
from sglang.srt.mem_cache.allocator import alloc_decode_naive

PAGE = 128
POOL_PAGES = 4096


class Counter(TorchDispatchMode):
    def __init__(self):
        self.names = []

    def __torch_dispatch__(self, func, types, args=(), kwargs=None):
        self.names.append(func.overloadpacket.__name__)
        return func(*args, **(kwargs or {}))


def make():
    return NPUPagedTokenToKVPoolAllocator(
        size=POOL_PAGES * PAGE, page_size=PAGE, dtype=torch.bfloat16, device="cpu", kvcache=None, need_sort=False
    )


def main():
    free_pages = make().free_pages
    total = passed = 0
    for bs in (1, 8, 32, 128, 257):
        for case in ("no page needed", "some need a page", "all need a page"):
            lengths = [64 + (7 * i) % 300 for i in range(bs)]
            if case == "some need a page":
                lengths = [(s // PAGE) * PAGE + 1 if i % 4 == 0 else s for i, s in enumerate(lengths)]
            elif case == "all need a page":
                lengths = [(s // PAGE) * PAGE + 1 for s in lengths]
            seq_lens_cpu = torch.tensor(lengths, dtype=torch.int64)
            seq_lens = seq_lens_cpu.clone()
            last_loc = torch.randint(0, POOL_PAGES * PAGE, (bs,), generator=torch.Generator().manual_seed(bs))
            n = sum(1 for s in lengths if s % PAGE == 1)
            reference = torch.empty(bs, dtype=torch.int64)
            alloc_decode_naive(seq_lens, last_loc, make().free_pages, reference, PAGE, n)

            a = make()
            a.free_pages = free_pages
            with Counter() as c:
                out = a.alloc_decode(seq_lens, seq_lens_cpu, last_loc)
            ok = torch.equal(out.to(torch.int64), reference) and out.dtype == torch.int32 and len(a.free_pages) == POOL_PAGES - n
            total += 1
            passed += ok
            print(json.dumps({"bs": bs, "case": case, "pages_needed": n, "tensor_calls": len(c.names),
                              "calls": c.names, "same_as_reference": bool(ok)}))
    print(json.dumps({"tag": "summary", "total": total, "passed": passed}))


if __name__ == "__main__":
    main()
