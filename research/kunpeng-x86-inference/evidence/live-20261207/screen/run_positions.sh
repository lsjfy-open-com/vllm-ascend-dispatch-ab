#!/bin/bash
set -eu
cd /data/kp1207
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 HF_HUB_OFFLINE=1 TOKENIZERS_PARALLELISM=false
export BENCH_MODEL=/mnt/moark-models/Qwen3.5-4B BENCH_CPU_SET=96-103
if [[ $1 = x86 ]]; then export BENCH_MODEL=$PWD/model BENCH_CPU_SET=0-7; fi
export BENCH_TRIAL_DIR="$PWD/screen/positions"
mkdir -p "$BENCH_TRIAL_DIR" positions
cp -a original/vllm_ascend positions/
runner=vllm_ascend/worker/model_runner_v1.py
python3 make_positions.py "positions/$runner"
diff -u --label "a/$runner" --label "b/$runner" "original/$runner" "positions/$runner" > "$BENCH_TRIAL_DIR/positions.patch" || test $? -eq 1
export KP_POSITION_MODE="$BENCH_TRIAL_DIR/mode"
dd if=/dev/zero of="$KP_POSITION_MODE" bs=1 count=1 status=none
export PYTHONPATH="$PWD/positions:${PYTHONPATH:-}" VLLM_CACHE_ROOT="$PWD/cache/positions"
python3 position_waves.py --port 18881 --rounds 8 --input-len 64 --output-len 16 -- bash piecewise.sh > "$BENCH_TRIAL_DIR/run.log" 2>&1
