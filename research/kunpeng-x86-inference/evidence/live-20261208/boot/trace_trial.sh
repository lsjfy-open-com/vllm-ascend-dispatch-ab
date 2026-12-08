set -eu
export TEST_PY=/data/kp1207/isa1208/py-pgo/bin/python3.12
export HF_HUB_OFFLINE=1 TRANSFORMERS_OFFLINE=1 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 TOKENIZERS_PARALLELISM=false VLLM_WORKER_MULTIPROC_METHOD=spawn
export PYTHONPATH="/data/kp1207/original:/data/kp1207:${PYTHONPATH:-}" LD_LIBRARY_PATH="/data/kp1207/isa1208/py-pgo/lib:${LD_LIBRARY_PATH:-}"
export BENCH_TRIAL_DIR=$PWD BENCH_TRACE_DIR=$PWD/trace BENCH_PROFILE=torch-npu BENCH_MODEL=$2 VLLM_CACHE_ROOT=/data/kp1207/isa1208/cache
/data/kp1207/lock_cpu_budget "$1" 8 /usr/local/python3.12.16/bin/python3.12 trace_trial.py --port 18881 --input-len 64 --output-len 16 -- "$TEST_PY" -m vllm.entrypoints.cli.main serve "$BENCH_MODEL" --served-model-name research-model --host 127.0.0.1 --port 18881 --tensor-parallel-size 1 --seed 42 --max-model-len 1024 --max-num-seqs 4 --max-num-batched-tokens 512 --gpu-memory-utilization 0.5 --language-model-only --no-enable-prefix-caching --additional-config '{"enable_cpu_binding":false}' --compilation-config '{"cudagraph_mode":"FULL_AND_PIECEWISE","cudagraph_capture_sizes":[1,2,4,16,64,256]}'
