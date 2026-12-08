#!/bin/bash
set -eu
cd /data/kp1207
mkdir -p binding-fix
cp -a original/vllm_ascend binding-fix/
f=vllm_ascend/cpu_binding.py
python3 make_binding.py "binding-fix/$f"
diff -u --label "a/$f" --label "b/$f" "original/$f" "binding-fix/$f" > screen/bind-topology.patch || test $? -eq 1
npu-smi info -m > screen/management.txt
npu-smi info -t topo > screen/topo.txt
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 HF_HUB_OFFLINE=1 TOKENIZERS_PARALLELISM=false
export BENCH_MODEL=/mnt/moark-models/Qwen3.5-4B BENCH_CPU_SET=96-103
export PYTHONPATH="$PWD/binding-fix:${PYTHONPATH:-}" VLLM_CACHE_ROOT="$PWD/cache/original"
export BENCH_TRIAL_DIR="$PWD/screen/bind-fix"
mkdir -p "$BENCH_TRIAL_DIR"
python3 bind_trial.py --port 18881 --input-len 64 --output-len 16 --rounds 8 -- bash binding.sh > "$BENCH_TRIAL_DIR/run.log" 2>&1
