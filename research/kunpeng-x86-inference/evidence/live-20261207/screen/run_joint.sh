#!/bin/bash
set -eu
cd /data/kp1207
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 HF_HUB_OFFLINE=1 TOKENIZERS_PARALLELISM=false
export BENCH_MODEL=/mnt/moark-models/Qwen3.5-4B
start=96
if [[ $1 = x86 ]]; then start=0; export BENCH_MODEL=$PWD/model; fi
export BENCH_TRIAL_DIR="$PWD/screen/joint"
mkdir -p "$BENCH_TRIAL_DIR" joint
cp -a packed/vllm_ascend joint/
python3 tune_joint.py joint
export KP_JOINT_MODE="$BENCH_TRIAL_DIR/mode"
dd if=/dev/zero of="$KP_JOINT_MODE" bs=2 count=1 status=none
export PYTHONPATH="$PWD/joint:${PYTHONPATH:-}" VLLM_CACHE_ROOT="$PWD/cache/joint"
./lock_cpu_budget "$start" 8 python3 joint_waves.py --port 18881 --rounds 8 --input-len 64 --output-len 16 -- bash fair-server.sh > "$BENCH_TRIAL_DIR/run.log" 2>&1
