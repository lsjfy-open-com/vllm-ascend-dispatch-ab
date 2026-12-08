set -eu
cd /data/kp1207/conv-layout01
export TEST_PY=/data/kp1207/isa1208/py-pgo/bin/python3.12 BENCH_MODEL="$2" HF_HUB_OFFLINE=1 TRANSFORMERS_OFFLINE=1 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 TOKENIZERS_PARALLELISM=false VLLM_WORKER_MULTIPROC_METHOD=spawn
export LD_LIBRARY_PATH="/data/kp1207/isa1208/py-pgo/lib:${LD_LIBRARY_PATH:-}" VLLM_CACHE_ROOT=/data/kp1207/isa1208/cache BENCH_PROFILE=torch-npu
sed '$s/$/ "$@"/' serve.sh > serve-profile.sh
basepath=${PYTHONPATH:-}
for variant in original modified; do
    export PYTHONPATH="$PWD/ab/$variant:/data/kp1207/original:/data/kp1207:$basepath"
    export BENCH_TRIAL_DIR="$PWD/profile-$variant" BENCH_TRACE_DIR="$PWD/profile-$variant/trace"
    mkdir -p "$BENCH_TRIAL_DIR"
    /data/kp1207/lock_cpu_budget "$1" 8 /usr/local/python3.12.16/bin/python3.12 /data/kp1207/service_trial.py --port 18881 --input-len 64 --output-len 16 --batch 1 --rounds 1 -- bash "$PWD/serve-profile.sh" >"$BENCH_TRIAL_DIR/run.log" 2>&1
done
