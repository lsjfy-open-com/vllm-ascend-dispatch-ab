"""Compare CPU count from scheduler lengths to cold/warm installed helper."""
import time, statistics
import torch
from sglang.kernels.ops.attention.fla.index import prepare_chunk_indices
for lens in ([64],[1,64,65],[0,63,129],[512]*8):
    cu=torch.tensor([0,*torch.tensor(lens).cumsum(0).tolist()])
    for mode in ('fresh','reuse','cpu_count'):
        samples=[]
        for i in range(201):
            arg=cu.clone() if mode=='fresh' else cu
            t=time.perf_counter_ns()
            n=sum((x+63)//64 for x in lens) if mode=='cpu_count' else len(prepare_chunk_indices(arg,64))
            samples.append(time.perf_counter_ns()-t)
            assert n==sum((x+63)//64 for x in lens)
        print(lens,mode,statistics.median(samples[1:])/1000,flush=True)
