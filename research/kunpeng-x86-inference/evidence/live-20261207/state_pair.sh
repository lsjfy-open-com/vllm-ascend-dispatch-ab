#!/usr/bin/env bash
set -eu
cd /data/kp1207
role=$1
export BENCH_CPU_SET=96-103 BENCH_MODEL=/mnt/moark-models/Qwen3.5-4B
if [[ "$role" = x86 ]]; then
    export BENCH_CPU_SET=0-7 BENCH_MODEL=$PWD/model
    until test -f verified-model; do sleep 3; done
fi
(cd "$BENCH_MODEL" && sha256sum -c /data/kp1207/model.sha256) > model-check.log
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 TOKENIZERS_PARALLELISM=false HF_HUB_OFFLINE=1
mkdir -p original results
cp -a /vllm-workspace/vllm-ascend/vllm_ascend original/
for variant in original candidate; do
    cat forward_diag.py >> "$variant/vllm_ascend/worker/model_runner_v1.py"
done
base_path=${PYTHONPATH:-}
for trial in 1-original 2-candidate 3-candidate 4-original; do
    variant=${trial#*-}
    export PYTHONPATH="$PWD/$variant:$base_path"
    export BENCH_TRIAL_DIR="$PWD/results/$trial"
    export VLLM_CACHE_ROOT="$PWD/cache/$variant"
    mkdir "$BENCH_TRIAL_DIR"
    python3 state_trial.py --port 18881 --input-len 64 --output-len 16 --rounds 8 -- bash piecewise.sh > "$BENCH_TRIAL_DIR/run.log" 2>&1
    echo "$trial completed"
done
