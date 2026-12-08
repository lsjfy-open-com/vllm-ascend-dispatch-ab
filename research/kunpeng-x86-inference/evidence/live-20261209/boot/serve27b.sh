#!/bin/bash
# 27B w8a8 minimal load check. Usage: bash serve27b.sh FIRST_CPU OUTPUT_DIR LOCAL_MODEL
# Same request waves as the 4B ledger (single request x20, four concurrent x6; 64 in / 16 out).
set -u
out=$2
model=$3
root=/data/kp1207/gdn-ledger
mkdir -p "$out"
export TEST_PY=/data/kp1207/isa1208/py-pgo/bin/python3.12 BENCH_MODEL="$model"
export LD_LIBRARY_PATH="/data/kp1207/isa1208/py-pgo/lib:${LD_LIBRARY_PATH:-}" HF_HUB_OFFLINE=1 TRANSFORMERS_OFFLINE=1
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 TOKENIZERS_PARALLELISM=false VLLM_WORKER_MULTIPROC_METHOD=spawn
export VLLM_CACHE_ROOT=/data/kp1207/isa1208/cache PYTHONDONTWRITEBYTECODE=1 PYTHONPATH="/data/kp1207/original:/data/kp1207:${PYTHONPATH:-}"
date +%H:%M:%S > "$out/start.time"
# one SSH line, no "vllm serve" text
BENCH_TRIAL_DIR="$out" \
/data/kp1207/lock_cpu_budget "$1" 8 /usr/local/python3.12.16/bin/python3.12 "$root/ledger_trial.py" \
    --port 18881 --input-len 64 --output-len 16 -- "$TEST_PY" -m vllm.entrypoints.cli.main serve "$BENCH_MODEL" \
    --served-model-name research-model --host 127.0.0.1 --port 18881 --tensor-parallel-size 1 --seed 42 \
    --quantization ascend --dtype bfloat16 \
    --max-model-len 8192 --max-num-seqs 4 --max-num-batched-tokens 512 --gpu-memory-utilization 0.85 \
    --language-model-only --no-enable-prefix-caching --additional-config '{"enable_cpu_binding":false}' \
    --compilation-config '{"cudagraph_mode":"FULL_AND_PIECEWISE","cudagraph_capture_sizes":[1,2,4,16,64,256]}' \
    > "$out/run.log" 2>&1
echo "$(date +%H:%M:%S) exit=$? $(tail -1 "$out/run.log" | cut -c1-90)" >> "$out/chain.log"
echo CHAIN_DONE >> "$out/chain.log"
