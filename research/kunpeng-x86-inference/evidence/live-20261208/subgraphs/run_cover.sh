#!/bin/bash
set -eu
cd /data/kp1207/subgraph1208
while [[ ! -s om/final-npu.txt && ! -e om-finished ]]; do sleep 3; done
export VARIANT=capture RESULT_DIR="$PWD/cover" VLLM_CACHE_ROOT="$PWD/cache/cover"
export PYTHONPATH="$PWD/src:/data/kp1207:${PYTHONPATH:-}"
export VLLM_WORKER_MULTIPROC_METHOD=spawn OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 HF_HUB_OFFLINE=1 TOKENIZERS_PARALLELISM=false
export BENCH_MODEL=/mnt/moark-models/Qwen3.5-4B
start=144
if [[ $1 = x86 ]]; then export BENCH_MODEL=/data/kp1207/model; start=0; fi
mkdir cover
sed 's/hot = \[96, 128, 192\]/hot = [96, 128, 192, 272]/' probe.py > probe_cover.py
/data/kp1207/lock_cpu_budget "$start" 8 python3 probe_cover.py > cover/service.log 2>&1
du -sk "$VLLM_CACHE_ROOT" > cover/disk-kib.txt
npu-smi info > cover/final-npu.txt
