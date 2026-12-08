"""Check loaded native code, output and paged state, then time steady dispatch."""
import hashlib
import json
import os
import statistics
import time
from pathlib import Path
import torch
import torch_npu
from fla_npu.ops.ascendc import causal_conv1d_fn

def digest(tensor):
    data = tensor.detach().contiguous().cpu().view(torch.uint8).numpy().tobytes()
    return hashlib.sha256(data).hexdigest()

def sample(tokens, batch):
    width = 8192
    kind = torch.bfloat16
    x = torch.randn(tokens, 12288, dtype=kind).to("npu")[:, :width]
    weight = torch.randn(4, width, dtype=kind).to("npu")
    # Reproduce observed distance between cache blocks, using just the required slots.
    buf = torch.zeros(batch+1, 1310720, dtype=kind, device="npu")
    state = buf[:, :3*width].view(batch+1, 3, width)
    init = torch.randn(state.shape, dtype=kind).to("npu")
    state.copy_(init)
    starts = torch.tensor([tokens*i//batch for i in range(batch+1)], dtype=torch.int32, device="npu")
    slots = torch.arange(1, batch+1, dtype=torch.int32, device="npu")
    flags = torch.ones(batch, dtype=torch.int32, device="npu")
    def call():
        return causal_conv1d_fn(x, weight, None, conv_states=state, query_start_loc=starts,
                                cache_indices=slots, has_initial_state=flags, head_num=0,
                                activation="silu", null_block_id=0)
    result = call()
    saved = [digest(result), digest(state)]
    samples = []
    for repeat in range(13):
        state.copy_(init)
        torch.npu.synchronize()
        start = time.perf_counter_ns()
        for i in range(16):
            call()
        host = time.perf_counter_ns()
        torch.npu.synchronize()
        wall = time.perf_counter_ns()
        if repeat:
            samples.append([(host-start)/16, (wall-start)/16])
    return dict(tokens=tokens,batch=batch,hashes=saved,ns=samples)

torch.manual_seed(9480)
with torch.inference_mode():
    cohorts=[sample(t,b) for t,b in [(64,1),(192,3),(17,1)]]
maps=Path("/proc/self/maps").read_text()
so=Path(os.environ["FLA_NPU_STABLE_LIB"]).resolve()
assert str(so) in maps, str(so)
print(json.dumps(dict(lib=str(so),sha=hashlib.sha256(so.read_bytes()).hexdigest(),
                      cpus=sorted(os.sched_getaffinity(0)),cohorts=cohorts)))
