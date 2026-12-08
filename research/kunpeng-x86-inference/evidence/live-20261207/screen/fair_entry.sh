#!/bin/bash
set -eu
cd /data/kp1207
case "$1" in
    arm) start=96; export BENCH_MODEL=/mnt/moark-models/Qwen3.5-4B ;;
    x86) start=0; export BENCH_MODEL=$PWD/model ;;
    *) exit 2 ;;
esac
n=$2
export KP_CPUS=$(seq -s, "$start" "$((start+n-1))")
export BENCH_TRIAL_DIR="$PWD/screen/fair-c$n"
mkdir "$BENCH_TRIAL_DIR"
cd "$BENCH_TRIAL_DIR"
cat /proc/self/status > initial-status.txt
lscpu -p=CPU,CORE,SOCKET,NODE > topology.csv
for f in /sys/fs/cgroup/cpu.max /sys/fs/cgroup/cpu/cpu.cfs_quota_us /sys/fs/cgroup/cpu/cpu.cfs_period_us; do
    if test -r "$f"; then echo "$f $(cat "$f")"; fi
done > container-quota.txt
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 TOKENIZERS_PARALLELISM=false HF_HUB_OFFLINE=1
export MAX_JOBS="$n" TORCHINDUCTOR_COMPILE_THREADS=1
export VLLM_CACHE_ROOT="$PWD/cache/vllm" TRITON_CACHE_DIR="$PWD/cache/triton" TORCHINDUCTOR_CACHE_DIR="$PWD/cache/inductor" ASCEND_CACHE_PATH="$PWD/cache/ascend" XDG_CACHE_HOME="$PWD/cache/xdg"
cd /data/kp1207
export PYTHONPATH="$PWD/original:${PYTHONPATH:-}"
python3 fair_trial.py --port 18881 --input-len 64 --output-len 16 --rounds 8 --startup-timeout 1500 -- bash fair-server.sh > "$BENCH_TRIAL_DIR/run.log" 2>&1
