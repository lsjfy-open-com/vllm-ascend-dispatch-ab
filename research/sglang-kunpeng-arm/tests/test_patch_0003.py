"""Stand-in test for patches/0003 (count the pages a prefill batch needs without copying a result back from the device).

The NPU allocator's prefill allocation computes "how many pages" with device tensors and then copies the number back,
which makes the host wait for the device. The patch counts on the CPU copies of the lengths instead. No card: everything
runs on CPU tensors, the vendor's index kernel is replaced by the framework's own naive implementation of it, and the
calls are counted exactly. A copy-back shows up here as a `_local_scalar_dense` call.

Run (Kunpeng):   python test_patch_0003.py
"""
import json
import sys
import types

import torch
from torch.utils._python_dispatch import TorchDispatchMode

import nocard_prelude  # noqa: F401

from sglang.srt.hardware_backend.npu.allocator_npu import NPUPagedTokenToKVPoolAllocator
from sglang.srt.mem_cache.allocator import alloc_extend_naive

PAGE = 128
POOL_PAGES = 4096


def _stand_in(prefix_lens, seq_lens, last_loc, free_pages, page_size, out_indices, *args, **kwargs):
    alloc_extend_naive(prefix_lens, seq_lens, last_loc, free_pages, out_indices, page_size, out_indices.device)
    return out_indices


mem_cache = types.ModuleType("sgl_kernel_npu.operators.mem_cache")
mem_cache.alloc_extend_indices = _stand_in
sys.modules["sgl_kernel_npu.operators.mem_cache"] = mem_cache


class Counter(TorchDispatchMode):
    def __init__(self):
        self.names = []
        self.copy_backs = 0

    def __torch_dispatch__(self, func, types, args=(), kwargs=None):
        self.names.append(func.overloadpacket.__name__)
        if func.overloadpacket.__name__ == "_local_scalar_dense" and args[0].device.type != "cpu":
            self.copy_backs += 1
        return func(*args, **(kwargs or {}))


def make():
    return NPUPagedTokenToKVPoolAllocator(
        size=POOL_PAGES * PAGE, page_size=PAGE, dtype=torch.bfloat16, device="cpu", kvcache=None, need_sort=False
    )


def pages(n):
    return (n + PAGE - 1) // PAGE


def main():
    free_pages = make().free_pages
    total = passed = 0
    for bs in (1, 4, 16, 64):
        for case in ("new requests", "cached prefix, unaligned", "nothing new"):
            prefix = [(0 if case == "new requests" else (300 + 37 * i)) for i in range(bs)]
            seq = [(len_ + 64 + 7 * i) for i, len_ in enumerate(prefix)]
            if case == "nothing new":
                # Five new tokens that all fit in each request's last, not yet full page.
                prefix = [pages(s) * PAGE - 5 for s in seq]
                seq = [p + 5 for p in prefix]
            prefix_lens_cpu = torch.tensor(prefix, dtype=torch.int64)
            seq_lens_cpu = torch.tensor(seq, dtype=torch.int64)
            last_loc = torch.tensor([p - 1 if p > 0 else 0 for p in prefix], dtype=torch.int64)
            num_tokens = sum(s - p for s, p in zip(seq, prefix))
            expected_pages = sum(pages(s) - pages(p) for s, p in zip(seq, prefix))

            reference = torch.empty(num_tokens, dtype=torch.int32)
            alloc_extend_naive(prefix_lens_cpu, seq_lens_cpu, last_loc, make().free_pages, reference, PAGE, torch.device("cpu"))

            a = make()
            a.free_pages = free_pages
            with Counter() as c:
                out = a.alloc_extend(prefix_lens_cpu, prefix_lens_cpu, seq_lens_cpu, seq_lens_cpu, last_loc, num_tokens)
            ok = (torch.equal(out, reference) and len(a.free_pages) == POOL_PAGES - expected_pages
                  and c.copy_backs == 0)
            total += 1
            passed += ok
            print(json.dumps({"bs": bs, "case": case, "tokens": num_tokens, "pages_needed": expected_pages,
                              "tensor_calls": len(c.names), "scalar_reads_on_cpu": c.names.count("_local_scalar_dense"), "copies_back_from_device": c.copy_backs,
                              "same_as_reference": bool(torch.equal(out, reference)),
                              "free_pages_left_ok": len(a.free_pages) == POOL_PAGES - expected_pages}))
    print(json.dumps({"tag": "summary", "total": total, "passed": passed}))


if __name__ == "__main__":
    main()
