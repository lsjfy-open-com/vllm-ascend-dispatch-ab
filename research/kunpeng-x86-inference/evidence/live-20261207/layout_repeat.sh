#!/usr/bin/env bash
set -eu
cd /data/kp1207
role=$1
export BENCH_CPU_SET=96-103 BENCH_MODEL=/mnt/moark-models/Qwen3.5-4B
if [[ "$role" = x86 ]]; then export BENCH_CPU_SET=0-7 BENCH_MODEL=$PWD/model; fi
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 TOKENIZERS_PARALLELISM=false HF_HUB_OFFLINE=1
export PYTHONPATH="$PWD/layout:${PYTHONPATH:-}"
export BENCH_TRIAL_DIR="$PWD/results/7-layout" VLLM_CACHE_ROOT="$PWD/cache/layout"
mkdir "$BENCH_TRIAL_DIR"
python3 state_trial.py --port 18881 --input-len 64 --output-len 16 --rounds 8 -- bash piecewise.sh > "$BENCH_TRIAL_DIR/run.log" 2>&1
