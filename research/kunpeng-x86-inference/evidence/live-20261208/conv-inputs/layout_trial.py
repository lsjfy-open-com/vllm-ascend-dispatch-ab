"""Compare native implicit layout conversion to explicit packing and a dense producer."""
import json
import os
import sys
import time
from pathlib import Path
import torch
import torch_npu
from fla_npu.ops.ascendc import causal_conv1d_fn

torch.manual_seed(480)
layouts = [json.loads(line)["tensors"] for line in Path(sys.argv[1]).read_text().splitlines()]
sample = next(row for row in layouts if row["x"][0][0] == 64)
(tokens, width), strides, offset, contiguous, dtype = sample["x"]
assert len(strides) == 2 and not contiguous and strides[1] == 1
kind = getattr(torch, dtype.split(".")[-1])
base = torch.randn((tokens, strides[0]), dtype=kind, device="npu")
x = base[:, :width]
assert list(x.stride()) == strides
weight = torch.randn(sample["weight"][0], dtype=kind, device="npu")
dense = x.contiguous()
initial = torch.randn((3, weight.size(0)-1, width), dtype=kind, device="npu")
def meta(seq):
    return torch.tensor(seq, device="npu", dtype=torch.int32)
starts, slots, initialized = meta([0, tokens]), meta([1]), meta([1])
def invoke(inp, state):
    return causal_conv1d_fn(inp, weight, None, conv_states=state, query_start_loc=starts,
                            cache_indices=slots, has_initial_state=initialized,
                            head_num=0, activation="silu", null_block_id=0)

with torch.inference_mode():
    refstate = initial.clone()
    reference = invoke(x, refstate)
    for mode in ["implicit", "explicit", "dense"]:
        state = initial.clone()
        result = invoke(dense if mode == "dense" else x.contiguous() if mode == "explicit" else x, state)
        assert torch.equal(reference.cpu(), result.cpu()) and torch.equal(state.cpu(), refstate.cpu())
    for repeat in range(6):
        for mode in (["implicit", "explicit", "dense"] if repeat % 2 == 0 else ["dense", "explicit", "implicit"]):
            state = initial.clone()
            torch.npu.synchronize()
            start = time.perf_counter_ns()
            for i in range(24):
                invoke(dense if mode == "dense" else x.contiguous() if mode == "explicit" else x, state)
            submitted = time.perf_counter_ns()
            torch.npu.synchronize()
            print(json.dumps(dict(repeat=repeat, mode=mode, host_ns=(submitted-start)/24,
                                  wall_ns=(time.perf_counter_ns()-start)/24)), flush=True)
