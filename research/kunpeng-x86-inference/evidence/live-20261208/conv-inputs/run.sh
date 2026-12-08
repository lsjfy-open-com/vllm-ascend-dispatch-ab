set -eu
cd /data/kp1207/conv-layout01
cp -a /data/kp1207/original/vllm_ascend .
python3 install_probe.py
export CONV_LAYOUT_OUTPUT=$PWD/layout.jsonl PYTHONPATH="$PWD:/data/kp1207:${PYTHONPATH:-}"
export TEST_PY=/data/kp1207/isa1208/py-pgo/bin/python3.12 BENCH_MODEL="$2"
export LD_LIBRARY_PATH="/data/kp1207/isa1208/py-pgo/lib:${LD_LIBRARY_PATH:-}" HF_HUB_OFFLINE=1 TRANSFORMERS_OFFLINE=1 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 TOKENIZERS_PARALLELISM=false VLLM_WORKER_MULTIPROC_METHOD=spawn
export BENCH_TRIAL_DIR="$PWD/trial" VLLM_CACHE_ROOT="$PWD/cache"
mkdir -p "$BENCH_TRIAL_DIR"
/data/kp1207/lock_cpu_budget "$1" 8 /usr/local/python3.12.16/bin/python3.12 /data/kp1207/multi_batch_trial.py --port 18881 --input-len 64 --output-len 16 --rounds 1 -- bash "$PWD/serve.sh"
