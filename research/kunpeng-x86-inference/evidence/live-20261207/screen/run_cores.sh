#!/bin/bash
set -eu
cd /data/kp1207
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 HF_HUB_OFFLINE=1 TOKENIZERS_PARALLELISM=false
export BENCH_MODEL=/mnt/moark-models/Qwen3.5-4B BENCH_CPU_SET=96-107
if [[ $1 = x86 ]]; then export BENCH_MODEL=$PWD/model BENCH_CPU_SET=0-5; fi
export PYTHONPATH="$PWD/original:${PYTHONPATH:-}" VLLM_CACHE_ROOT="$PWD/cache/original"
export BENCH_TRIAL_DIR="$PWD/screen/cores"
mkdir -p "$BENCH_TRIAL_DIR"
python3 core_pairs.py --port 18881 --input-len 64 --output-len 16 --batch 1 --rounds 5 -- bash piecewise.sh > "$BENCH_TRIAL_DIR/run.log" 2>&1
