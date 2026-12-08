"""Test amortization of packing an unchanged strided NPU input within one reuse group."""
import json
from statistics import median
from time import perf_counter_ns
import torch, torch_npu

torch.npu.set_device(0)
with torch.inference_mode():
    backing = torch.arange(4096, dtype=torch.float32, device="npu").reshape(64,64)
    src = backing.T
    dst = torch.empty_like(backing)
    for n in (1,4,16):
        samples = {False:[],True:[]}
        for rep in range(25):
            for pack in ((False,True) if rep % 2 else (True,False)):
                # New contents invalidate any old packing. Packing cost belongs inside window.
                backing.add_(1)
                torch.npu.synchronize()
                t = perf_counter_ns()
                value = src.contiguous() if pack else src
                for i in range(n): dst.copy_(value)
                torch.npu.synchronize()
                elapsed = (perf_counter_ns()-t)/1000
                assert torch.equal(dst.cpu(), src.cpu())
                if rep: samples[pack].append(elapsed)
        print(json.dumps(dict(reuse=n,direct_us=median(samples[False]),packed_us=median(samples[True]))),flush=True)
