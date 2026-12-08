set -eu
trial=$PWD
export TEST_PY=/data/kp1207/isa1208/py-pgo/bin/python3.12 BENCH_MODEL=/mnt/moark-models/Qwen3.5-4B
export VLLM_CACHE_ROOT=/data/kp1207/isa1208/cache VLLM_WORKER_MULTIPROC_METHOD=spawn HF_HUB_OFFLINE=1 TRANSFORMERS_OFFLINE=1 TOKENIZERS_PARALLELISM=false OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1
export LD_LIBRARY_PATH="/data/kp1207/isa1208/py-pgo/lib:${LD_LIBRARY_PATH:-}"
basepath=${PYTHONPATH:-}
sed 's/"enable_cpu_binding":false/"enable_cpu_binding":true/' /data/kp1207/isa-jl/serve-default.sh > serve-bound.sh
for variant in original binding-fix; do
 export PYTHONPATH="/data/kp1207/$variant:/data/kp1207:$basepath" BENCH_TRIAL_DIR="$trial/$variant"
 mkdir "$BENCH_TRIAL_DIR"
 taskset -c 144-151 /usr/local/python3.12.16/bin/python3.12 /data/kp1207/bind_trial.py --port 18881 --input-len 64 --output-len 16 --rounds 4 -- bash serve-bound.sh > "$BENCH_TRIAL_DIR/run.log" 2>&1
done
