"""PGO training driver — see docs/plan-20261209.md §3.

Usage:  <prefix>/bin/python3.12 train-workload.py <import|full>

  import : only import the serving stack (no weights, no forward)
  full   : import + two offline LLM.generate rounds (64-ish in / 16 out)

Why a driver and not the bench harness: libgcov flushes *.gcda from an atexit
hook, so the interpreter must reach a normal exit.  A SIGKILL'd server process
(what measured.py does at the end of a trial) would silently drop the profile.
"""
import os
import sys

os.environ.setdefault("TOKENIZERS_PARALLELISM", "false")
os.environ.setdefault("VLLM_WORKER_MULTIPROC_METHOD", "spawn")
os.environ.setdefault("HF_HUB_OFFLINE", "1")
os.environ.setdefault("OMP_NUM_THREADS", "1")
os.environ.setdefault("OPENBLAS_NUM_THREADS", "1")
os.environ.setdefault("VLLM_CACHE_ROOT", os.path.join(os.getcwd(), "cache-train"))

mode = sys.argv[1] if len(sys.argv) > 1 else "import"
if mode not in ("import", "full"):
    raise SystemExit(f"unknown mode {mode!r}")

import torch  # noqa: F401
import torch_npu  # noqa: F401
import vllm  # noqa: F401
import vllm_ascend  # noqa: F401

if mode == "import":
    print("train-workload: import-only done", flush=True)
    raise SystemExit(0)

from vllm import LLM, SamplingParams  # noqa: E402

llm = LLM(
    model=os.environ["BENCH_MODEL"],
    tensor_parallel_size=1,
    max_model_len=1024,
    max_num_seqs=4,
    max_num_batched_tokens=512,
    gpu_memory_utilization=0.5,
    disable_log_stats=True,
    seed=42,
)
prompt = "用一句话解释什么是流水线并行。" * 8
sampling = SamplingParams(max_tokens=16, temperature=0.0)
for i in range(2):
    out = llm.generate([prompt], sampling, use_tqdm=False)
    print(f"train-workload: round {i} -> {len(out[0].outputs[0].token_ids)} tokens", flush=True)
print("train-workload: full done", flush=True)
