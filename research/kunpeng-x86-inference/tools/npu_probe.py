"""短窗口 CPU/NPU profile，界定实机采集覆盖。"""
import os
from pathlib import Path
import torch
import torch_npu
from torch_npu import profiler as ap
x = torch.ones((256, 256), dtype=torch.float16, device="npu:0")
for _ in range(4):
    y = x @ x
torch.npu.synchronize()
with ap.profile(activities=[ap.ProfilerActivity.CPU, ap.ProfilerActivity.NPU],
                on_trace_ready=ap.tensorboard_trace_handler(os.environ["BENCH_TRACE_DIR"])) as prof:
    for _ in range(8):
        y = x @ x
        torch.npu.synchronize()
        prof.step()
assert torch.all(y == 256).item()
print(torch.npu.get_device_name(0), "eight measured matmuls verified")
