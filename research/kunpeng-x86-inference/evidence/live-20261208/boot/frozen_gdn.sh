set -eu
root=$PWD
export BENCH_MODEL=$2 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 HF_HUB_OFFLINE=1 TRANSFORMERS_OFFLINE=1 TOKENIZERS_PARALLELISM=false VLLM_WORKER_MULTIPROC_METHOD=spawn
export LD_LIBRARY_PATH="/data/kp1207/isa1208/py-pgo/lib:${LD_LIBRARY_PATH:-}"
basepath=${PYTHONPATH:-}
cp /data/kp1207/frozen_cohorts.py /data/kp1207/step_prompt.py .
for variant in original patched; do
    mkdir -p "$variant/src"
    cp -a /data/kp1207/original/vllm_ascend "$variant/src/"
    if [[ $variant == patched ]]; then (cd "$variant/src" && patch -p1 < "$root/gdn-layout.patch"); fi
    cat step_prompt.py >> "$variant/src/vllm_ascend/worker/model_runner_v1.py"
    export BENCH_TRIAL_DIR="$root/$variant" KP_STEP_TRACE="$root/$variant/steps.jsonl" PYTHONPATH="$root/$variant/src:/data/kp1207:$basepath" VLLM_CACHE_ROOT="$root/cache-$variant"
    /data/kp1207/lock_cpu_budget "$1" 8 /data/kp1207/isa1208/py-pgo/bin/python3.12 frozen_cohorts.py > "$variant/run.log" 2>&1
    touch "$variant/complete"
done
