#!/bin/bash
set -eu
cd /data/kp1207
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 HF_HUB_OFFLINE=1 TOKENIZERS_PARALLELISM=false
export BENCH_MODEL=/mnt/moark-models/Qwen3.5-4B BENCH_CPU_SET=96-103
export PYTHONPATH="$PWD/original:${PYTHONPATH:-}" VLLM_CACHE_ROOT="$PWD/cache/original"
sed 's/"enable_cpu_binding":false/"enable_cpu_binding":true/' piecewise.sh > binding.sh
for variant in native manual; do
    export BENCH_TRIAL_DIR="$PWD/screen/bind-$variant"
    mkdir -p "$BENCH_TRIAL_DIR"
    cmd=piecewise.sh
    if [[ $variant = native ]]; then cmd=binding.sh; fi
    python3 bind_trial.py --port 18881 --input-len 64 --output-len 16 --rounds 8 -- bash "$cmd" > "$BENCH_TRIAL_DIR/run.log" 2>&1
done
