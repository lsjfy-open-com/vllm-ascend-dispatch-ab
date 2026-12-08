#!/bin/bash
set -eu
cd /data/kp1207/subgraph1208
export PYTHONPATH="$PWD/src:/data/kp1207:${PYTHONPATH:-}"
export VLLM_WORKER_MULTIPROC_METHOD=spawn OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 HF_HUB_OFFLINE=1 TOKENIZERS_PARALLELISM=false
mkdir -p src
cp -a /vllm-workspace/vllm-ascend/vllm_ascend src/
cat trace.py >> src/vllm_ascend/worker/model_runner_v1.py
export BENCH_MODEL=/mnt/moark-models/Qwen3.5-4B
start=144
if [[ $1 = x86 ]]; then export BENCH_MODEL=/data/kp1207/model; start=0; fi
npu-smi info -t topo > topo.txt
for trial in base compile capture warm; do
    export VARIANT="$trial" RESULT_DIR="$PWD/$trial" VLLM_CACHE_ROOT="$PWD/cache/$trial"
    if [[ $trial = warm ]]; then export VARIANT=capture VLLM_CACHE_ROOT="$PWD/cache/capture"; fi
    mkdir "$RESULT_DIR"
    if /data/kp1207/lock_cpu_budget "$start" 8 python3 probe.py > "$RESULT_DIR/service.log" 2>&1; then
        echo ok > "$RESULT_DIR/status"
    else
        echo failed > "$RESULT_DIR/status"
    fi
    du -sk "$VLLM_CACHE_ROOT" > "$RESULT_DIR/disk-kib.txt" || true
done
npu-smi info > final-npu.txt
