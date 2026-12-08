set -eu
cd /data/kp1207/native-fla01
export TEST_PY=/data/kp1207/isa1208/py-pgo/bin/python3.12 BENCH_MODEL="$2" HF_HUB_OFFLINE=1 TRANSFORMERS_OFFLINE=1 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 TOKENIZERS_PARALLELISM=false VLLM_WORKER_MULTIPROC_METHOD=spawn PYTHONDONTWRITEBYTECODE=1
export LD_LIBRARY_PATH="/data/kp1207/isa1208/py-pgo/lib:${LD_LIBRARY_PATH:-}" VLLM_CACHE_ROOT=/data/kp1207/isa1208/cache
basepath=${PYTHONPATH:-}
FIRST_CPU=$1
shift 2
for trial in "$@"; do
    variant=${trial#*-}
    export PYTHONPATH="$PWD/$variant/pkg:/data/kp1207/original:/data/kp1207:$basepath"
    export FLA_NPU_STABLE_LIB="$PWD/$variant/libfla_npu_stable.so"
    export BENCH_TRIAL_DIR="$PWD/services/$trial"
    mkdir -p "$BENCH_TRIAL_DIR"
    /data/kp1207/lock_cpu_budget "$FIRST_CPU" 8 /usr/local/python3.12.16/bin/python3.12 /data/kp1207/multi_batch_trial.py --port 18881 --input-len 64 --output-len 16 --rounds 4 -- bash /data/kp1207/conv-layout01/serve.sh >"$BENCH_TRIAL_DIR/run.log" 2>&1 &
    job=$!
    while kill -0 "$job" 2>/dev/null; do
        pid=$(sed -n 's/.*(EngineCore pid=\([0-9]*\)).*/\1/p' "$BENCH_TRIAL_DIR/server.log" 2>/dev/null | tail -1)
        if test -n "$pid" && test -r "/proc/$pid/maps" && grep -F "$FLA_NPU_STABLE_LIB" "/proc/$pid/maps" > "$BENCH_TRIAL_DIR/worker-libs.tmp"; then
            mv "$BENCH_TRIAL_DIR/worker-libs.tmp" "$BENCH_TRIAL_DIR/worker-libs"
            break
        fi
        sleep 1
    done
    wait "$job"
    test -s "$BENCH_TRIAL_DIR/worker-libs"
done
