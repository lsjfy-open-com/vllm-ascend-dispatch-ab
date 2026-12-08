import hashlib
import importlib.abc
import importlib.util
import json
import os
import sys
import time
from pathlib import Path

source = Path(sys.argv[1]).resolve()

class OpsFinder(importlib.abc.MetaPathFinder):
    def find_spec(self, fullname, path, target=None):
        if fullname == "torch._ops":
            return importlib.util.spec_from_file_location(fullname, source)

sys.meta_path.insert(0, OpsFinder())
import torch
import torch_npu

assert Path(torch._ops.__file__).resolve() == source
x = torch.ones(16, device="npu")
assert torch.equal(torch.ops.aten.add.Tensor(x, x, alpha=2).cpu(), torch.full((16,), 3.))
rows = []
for name, fn, args in [
    ("alias", torch.ops.aten.alias.default, (x,)),
    ("add", torch.ops.aten.add.Tensor, (x, x)),
    ("packet_alias", torch.ops.aten.alias, (x,)),
]:
    for block in range(9):
        torch.npu.synchronize()
        start = time.perf_counter_ns()
        for i in range(512):
            result = fn(*args)
        host = time.perf_counter_ns()
        torch.npu.synchronize()
        end = time.perf_counter_ns()
        if block:
            rows.append([name, (host-start)/512, (end-start)/512])
    assert torch.equal(result.cpu(), torch.full((16,), 2. if name=="add" else 1.))
print(json.dumps(dict(source=str(source), sha=hashlib.sha256(source.read_bytes()).hexdigest(),
                      cpus=sorted(os.sched_getaffinity(0)), rows=rows)))
