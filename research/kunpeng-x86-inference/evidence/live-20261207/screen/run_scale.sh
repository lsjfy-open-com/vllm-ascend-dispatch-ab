#!/bin/bash
set -eu
cd /data/kp1207
role=$1
export BENCH_CPU_SET=96-103 BENCH_MODEL=/mnt/moark-models/Qwen3.5-4B
if [[ $role = x86 ]]; then export BENCH_CPU_SET=0-7 BENCH_MODEL=$PWD/model; fi
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 HF_HUB_OFFLINE=1 TOKENIZERS_PARALLELISM=false
export PYTHONPATH="$PWD/positions:${PYTHONPATH:-}" VLLM_CACHE_ROOT="$PWD/cache/scale"
export BENCH_TRIAL_DIR="$PWD/screen/scale" KP_BATCHES=4,16,32
mkdir -p "$BENCH_TRIAL_DIR"
export KP_POSITION_MODE="$BENCH_TRIAL_DIR/mode"
dd if=/dev/zero of="$KP_POSITION_MODE" bs=1 count=1 status=none
sed -e 's/--max-num-seqs 4 /--max-num-seqs 32 /' -e 's/\[1,2,4,16,64,256\]/[1,2,4,8,16,32,64,128,256,512]/' piecewise.sh > scale-server.sh
python3 position_waves.py --port 18881 --input-len 64 --output-len 16 --rounds 4 -- bash scale-server.sh > "$BENCH_TRIAL_DIR/run.log" 2>&1
