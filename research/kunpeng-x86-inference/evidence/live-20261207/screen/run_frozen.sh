#!/bin/bash
set -eu
cd /data/kp1207
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 HF_HUB_OFFLINE=1 TOKENIZERS_PARALLELISM=false VLLM_WORKER_MULTIPROC_METHOD=spawn
export BENCH_MODEL=/mnt/moark-models/Qwen3.5-4B
start=96
if [[ $1 = x86 ]]; then start=0; export BENCH_MODEL=$PWD/model; fi
base_path=${PYTHONPATH:-}
for variant in original layout packed; do
    export BENCH_TRIAL_DIR="$PWD/screen/frozen-$variant"
    mkdir -p "$BENCH_TRIAL_DIR" "frozen-$variant"
    cp -a /vllm-workspace/vllm-ascend/vllm_ascend "frozen-$variant/"
    if [[ $variant != original ]]; then (cd "frozen-$variant" && patch -p1 < ../gdn-layout.patch); fi
    if [[ $variant = packed ]]; then python3 make_packed.py frozen-packed; fi
    cat step_prompt.py >> "frozen-$variant/vllm_ascend/worker/model_runner_v1.py"
    export KP_STEP_TRACE="$BENCH_TRIAL_DIR/steps.jsonl" PYTHONPATH="$PWD/frozen-$variant:$base_path" VLLM_CACHE_ROOT="$PWD/cache/fixed-$variant"
    ./lock_cpu_budget "$start" 8 python3 frozen_cohorts.py > "$BENCH_TRIAL_DIR/run.log" 2>&1
done
