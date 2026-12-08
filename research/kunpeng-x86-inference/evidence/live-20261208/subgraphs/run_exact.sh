#!/bin/bash
set -eu
cd /data/kp1207/subgraph1208
while [[ ! -s policy/final-npu.txt ]]; do sleep 2; done
start=144
export BENCH_MODEL=/mnt/moark-models/Qwen3.5-4B
if [[ $1 = x86 ]]; then export BENCH_MODEL=/data/kp1207/model; start=0; fi
export VARIANT=capture VLLM_WORKER_MULTIPROC_METHOD=spawn OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 HF_HUB_OFFLINE=1 TOKENIZERS_PARALLELISM=false
export PYTHONPATH="$PWD/policy-src:/data/kp1207:${PYTHONPATH:-}" RESULT_DIR="$PWD/exact" VLLM_CACHE_ROOT="$PWD/cache/exact"
mkdir exact
dd if=/dev/zero of=exact/switch bs=1 count=1 status=none
sed 's/hot = \[272\]/hot = [257]/' probe_policy.py > probe_exact.py
/data/kp1207/lock_cpu_budget "$start" 8 python3 probe_exact.py > exact/service.log 2>&1
npu-smi info > exact/final-npu.txt
