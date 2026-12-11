"""Compare repeated row lookups for one prefill batch, using extracted CPU helper."""
from pathlib import Path
from statistics import median
from time import perf_counter_ns
import os

source = Path(__file__).with_name("bench_gdn_paired_cpu.py").read_text()
exec(source.split('"""Compare CPU count')[0])

device = os.environ.get("GDN_BENCH_DEVICE", "cpu")
if device == "npu":
    import torch_npu
print("boundary tensor device:", device, flush=True)

host_count = os.getenv("GDN_HOST_COUNT") == "1"
print("candidate:", "host lengths" if host_count else "cached rows", flush=True)

for layers in (1, 8, 48):
    results = [[], []]
    before_sync = [[], []]
    sync = [[], []]
    for iteration in range(220):
        lengths = [1, 64 + iteration % 3, 128 + iteration % 65]
        expected = sum((n + 63) // 64 for n in lengths)
        for patched in (iteration % 2, 1 - iteration % 2):
            cu = torch.tensor([0, *torch.tensor(lengths).cumsum(0).tolist()])
            cu = cu.to(device)
            if device == "npu":
                torch.npu.synchronize()
            rows = None
            start = perf_counter_ns()
            if patched and host_count:
                rows = sum((n + 63) // 64 for n in lengths)
            for _ in range(layers):
                if not patched or rows is None:
                    rows = len(prepare_chunk_indices(cu, 64))
            submitted = perf_counter_ns()
            if device == "npu":
                torch.npu.synchronize()
            finished = perf_counter_ns()
            elapsed = finished - start
            assert rows == expected
            if iteration >= 20:
                results[patched].append(elapsed / 1000)
                before_sync[patched].append((submitted - start) / 1000)
                sync[patched].append((finished - submitted) / 1000)
    for label, observations in (("total", results), ("before_sync", before_sync), ("sync", sync)):
        print(layers, label, *(round(median(r), 3) for r in observations), flush=True)
