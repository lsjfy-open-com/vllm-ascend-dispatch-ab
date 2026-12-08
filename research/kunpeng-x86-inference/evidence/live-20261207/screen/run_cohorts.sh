#!/bin/bash
set -eu
export VLLM_WORKER_MULTIPROC_METHOD=spawn
cd /data/kp1207
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 HF_HUB_OFFLINE=1 TOKENIZERS_PARALLELISM=false
export BENCH_MODEL=/mnt/moark-models/Qwen3.5-4B BENCH_CPU_SET=96-103
if [[ $1 = x86 ]]; then export BENCH_MODEL=$PWD/model BENCH_CPU_SET=0-7; fi
base_path=${PYTHONPATH:-}
for variant in original layout; do
    export BENCH_TRIAL_DIR="$PWD/screen/fixed-$variant"
    mkdir -p "$BENCH_TRIAL_DIR" "fixed-$variant"
    cp -a /vllm-workspace/vllm-ascend/vllm_ascend "fixed-$variant/"
    if [[ $variant = layout ]]; then (cd fixed-layout && patch -p1 < ../gdn-layout.patch); fi
    cat step_record.py >> "fixed-$variant/vllm_ascend/worker/model_runner_v1.py"
    export KP_STEP_TRACE="$BENCH_TRIAL_DIR/steps.jsonl" PYTHONPATH="$PWD/fixed-$variant:$base_path" VLLM_CACHE_ROOT="$PWD/cache/fixed-$variant"
    taskset -c "$BENCH_CPU_SET" python3 fixed_cohorts.py > "$BENCH_TRIAL_DIR/run.log" 2>&1
done
