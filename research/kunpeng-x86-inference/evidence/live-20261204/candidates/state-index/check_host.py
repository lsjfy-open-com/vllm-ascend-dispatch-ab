"""Compare archived host wrappers. A recorder substitutes for NPU kernel submission."""
import ast
import json
import math
import platform
import statistics
import subprocess
import tarfile
import tempfile
import time
from pathlib import Path
from types import SimpleNamespace

import torch

HERE = Path(__file__).resolve().parent
ARCHIVE = HERE.parents[3] / "collected/shutdown-archive/arm/serving-source.tar.gz"
MODULE = "vllm_ascend/ops/triton/mamba/state_index.py"


class Launch:
    def __init__(self):
        self.last = None

    def __getitem__(self, grid):
        self.grid = grid
        return self

    def __call__(self, *args, **kwargs):
        self.last = self.grid, args, kwargs


def load(source):
    tree = ast.parse(source)
    tree.body = [fn for fn in tree.body if isinstance(fn, ast.FunctionDef) and not fn.decorator_list]
    launch = Launch()
    env = dict(torch=torch, math=math, STATE_IO_BLOCK_SIZE=1024,
               triton=SimpleNamespace(cdiv=lambda a, b: (a+b-1)//b),
               _gather_ssm_states_kernel=launch, _scatter_ssm_states_kernel=launch)
    exec(compile(tree, MODULE, "exec"), env)
    return SimpleNamespace(**env), launch


def invoke(impl, op, args):
    api, launch = impl
    launch.last = None
    try:
        out = getattr(api, op)(*args)
    except (ValueError, TypeError) as e:
        return type(e).__name__, str(e)
    if launch.last is None:
        return "empty", None if out is None else (out.shape, out.dtype)
    grid, tensors, kw = launch.last
    def describe(x):
        if not isinstance(x, torch.Tensor):
            return x
        identity = next((i for i, t in enumerate(args) if t is x), "out")
        return identity, x.shape, x.stride(), x.dtype, x.device
    return grid, tuple(map(describe, tensors)), kw


with tarfile.open(ARCHIVE) as archive:
    original = archive.extractfile(MODULE).read()
with tempfile.TemporaryDirectory() as directory:
    src = Path(directory) / MODULE
    src.parent.mkdir(parents=True)
    src.write_bytes(original)
    subprocess.run(["git", "apply", "--directory=" + str(src.parent.relative_to(directory)),
                    "-p5", str(HERE/"state-index.patch")], cwd=directory, check=True)
    baseline, candidate = load(original), load(src.read_bytes())

dense = torch.empty(8, 8, 16)
padded = torch.empty(8, 9, 16)[:, :8]
idx = torch.tensor([3, 0])
mask = torch.tensor([True, False])
cases = 0
for state in [dense, padded, dense.transpose(1, 2), dense[:0], dense[:, :0],
              dense[:1].expand(8,-1,-1), dense[:, :1], dense.flatten()]:
    for ids in [idx, idx.int(), idx[:0], idx.float(), idx[None], torch.arange(4)[::2]]:
        for op, arg in [("gather_ssm_states", mask), ("gather_ssm_states", mask[:0]),
                        ("gather_ssm_states", mask.float()), ("scatter_ssm_states_", dense[:2]),
                        ("scatter_ssm_states_", padded[:2]), ("scatter_ssm_states_", dense[:0]),
                        ("scatter_ssm_states_", dense[:2].transpose(1,2))]:
            args = state, ids, arg
            assert invoke(baseline, op, args) == invoke(candidate, op, args)
            cases += 1

def timed(impl, args):
    api = impl[0]
    start = time.perf_counter_ns()
    for _ in range(1500):
        api.gather_ssm_states(args, idx, mask)
        api.scatter_ssm_states_(args, idx, dense[:2])
    return (time.perf_counter_ns() - start) / 1500 / 1000

result = dict(platform=platform.platform(), torch=torch.__version__, cases=cases)
for layout, state in [("dense",dense), ("padded",padded)]:
    times = [[], []]
    for i in range(12):
        for k in ((0,1) if i%2==0 else (1,0)):
            us = timed((baseline,candidate)[k], state)
            if i>=2:
                times[k].append(us)
    result[layout] = dict(zip(("baseline_us","candidate_us"), map(statistics.median,times)))
print(json.dumps(result,indent=2))
