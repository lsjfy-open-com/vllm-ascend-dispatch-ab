#!/bin/bash
set -eu
export VLLM_WORKER_MULTIPROC_METHOD=spawn
cd /data/kp1207
role=$1
export BENCH_CPU_SET=96-103 BENCH_MODEL=/mnt/moark-models/Qwen3.5-4B
if [[ "$role" = x86 ]]; then export BENCH_CPU_SET=0-7 BENCH_MODEL=$PWD/model; fi
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 TOKENIZERS_PARALLELISM=false HF_HUB_OFFLINE=1
mkdir -p packed
cp -a layout/vllm_ascend packed/
python3 make_packed.py packed
python3 check_packed.py > screen/packed-device.log 2>&1
for f in vllm_ascend/device/device_op.py vllm_ascend/ops/gdn.py; do
    diff -u --label "a/$f" --label "b/$f" "layout/$f" "packed/$f" || test $? -eq 1
done > screen/packed.patch
base_path=${PYTHONPATH:-}
for variant in packed layout; do
    export BENCH_TRIAL_DIR="$PWD/screen/http-$variant" VLLM_CACHE_ROOT="$PWD/cache/$variant"
    export PYTHONPATH="$PWD/$variant:$base_path"
    mkdir "$BENCH_TRIAL_DIR"
    python3 state_trial.py --port 18881 --input-len 64 --output-len 16 --rounds 8 -- bash piecewise.sh > "$BENCH_TRIAL_DIR/run.log" 2>&1
done
export BENCH_TRIAL_DIR="$PWD/screen/fixed-packed"
mkdir -p "$BENCH_TRIAL_DIR" fixed-packed
cp -a fixed-layout/vllm_ascend fixed-packed/
python3 make_packed.py fixed-packed
export KP_STEP_TRACE="$BENCH_TRIAL_DIR/steps.jsonl" PYTHONPATH="$PWD/fixed-packed:$base_path" VLLM_CACHE_ROOT="$PWD/cache/fixed-packed"
taskset -c "$BENCH_CPU_SET" python3 fixed_cohorts.py > "$BENCH_TRIAL_DIR/run.log" 2>&1
