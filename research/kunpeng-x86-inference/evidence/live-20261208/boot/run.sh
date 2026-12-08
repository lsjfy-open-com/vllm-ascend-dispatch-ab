set -eu
cd /data/kp1207/subgraph1208
d=$1
start=$2
export BENCH_MODEL=$3 RESULT_DIR="$PWD/$d" VLLM_CACHE_ROOT="$PWD/cache/exact" VARIANT=capture
export PYTHONPATH="$PWD/policy-src:/data/kp1207:${PYTHONPATH:-}" HF_HUB_OFFLINE=1 TRANSFORMERS_OFFLINE=1 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 TOKENIZERS_PARALLELISM=false VLLM_WORKER_MULTIPROC_METHOD=spawn
export LD_LIBRARY_PATH="/data/kp1207/isa1208/py-pgo/lib:${LD_LIBRARY_PATH:-}"
cd "$BENCH_MODEL"
sha256sum -c /data/kp1207/model.sha256 > "$RESULT_DIR/weights.log"
cd "$RESULT_DIR"
dd if=/dev/zero of=switch bs=1 count=1 status=none
/data/kp1207/lock_cpu_budget "$start" 8 /data/kp1207/isa1208/py-pgo/bin/python3.12 probe.py > service.log 2>&1
npu-smi info > end-npu.txt
