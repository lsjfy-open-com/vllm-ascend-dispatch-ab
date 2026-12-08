#!/bin/bash
set -eu
cd /data/kp1207/subgraph1208
while [[ ! -s final-npu.txt ]]; do sleep 3; done
mkdir plans plans-src
cp -a src/vllm_ascend plans-src/
cat plans.py >> plans-src/vllm_ascend/ops/gdn_attn_builder.py
export RESULT_DIR="$PWD/plans" VARIANT=capture
export PYTHONPATH="$PWD/plans-src:/data/kp1207:${PYTHONPATH:-}" VLLM_CACHE_ROOT="$PWD/cache/plans"
export VLLM_WORKER_MULTIPROC_METHOD=spawn OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 HF_HUB_OFFLINE=1 TOKENIZERS_PARALLELISM=false
export BENCH_MODEL=/mnt/moark-models/Qwen3.5-4B
start=144
if [[ $1 = x86 ]]; then export BENCH_MODEL=/data/kp1207/model; start=0; fi
dd if=/dev/zero of="$RESULT_DIR/switch" bs=2 count=1 status=none
/data/kp1207/lock_cpu_budget "$start" 8 python3 probe_plans.py > plans/service.log 2>&1
npu-smi info > plans/final-npu.txt
