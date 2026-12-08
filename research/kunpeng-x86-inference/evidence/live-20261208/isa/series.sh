#!/bin/bash
set -eu
cd /data/kp1207/isa1208
root=$PWD
stock=/usr/local/python3.12.16
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 HF_HUB_OFFLINE=1 TOKENIZERS_PARALLELISM=false VLLM_WORKER_MULTIPROC_METHOD=spawn
export PYTHONPATH="/data/kp1207/original:/data/kp1207:${PYTHONPATH:-}"
export VLLM_CACHE_ROOT="$PWD/cache"
export BENCH_MODEL=/mnt/moark-models/Qwen3.5-4B
start=144
if [[ $1 = x86 ]]; then export BENCH_MODEL=/data/kp1207/model; start=0; fi
one() {
    local name=$1 rep=$2
    export TEST_PY="$stock/bin/python3.12" BENCH_TRIAL_DIR="$root/results/$name-$rep" ISA_PROFILE=0
    if [[ $name != system ]]; then export TEST_PY="$root/py-$name/bin/python3.12"; fi
    if [[ $rep = 1 ]]; then export ISA_PROFILE=1; fi
    if [[ -f "$BENCH_TRIAL_DIR/completed" ]]; then return; fi
    mkdir -p "$BENCH_TRIAL_DIR"
    { date -Iseconds; uptime; cat /proc/loadavg; npu-smi info; } > "$BENCH_TRIAL_DIR/environment.txt"
    for phase in before after; do
        (cat /sys/fs/cgroup/cpu/cpu.stat 2>/dev/null || cat /sys/fs/cgroup/cpu.stat) > "$BENCH_TRIAL_DIR/quota-$phase"
        if [[ $phase = before ]]; then
            /data/kp1207/lock_cpu_budget "$start" 8 "$stock/bin/python3.12" measured.py --port 18881 --batch 1 --input-len 64 --output-len 16 --rounds 8 -- bash serve.sh > "$BENCH_TRIAL_DIR/run.log" 2>&1
        fi
    done
    touch "$BENCH_TRIAL_DIR/completed"
}
if [[ $1 = x86-builds ]]; then
    start=0
    export BENCH_MODEL=/data/kp1207/model
    while [[ ! -s pgo.ready ]]; do sleep 5; done
    for name in base pgo; do
        path="$root/py-$name/lib/python3.12/site-packages"
        printf 'import site, sys; site.addsitedir("%s/lib/python3.12/site-packages"); sys.path.append("%s/lib/python3.12/lib-dynload")\n' "$stock" "$stock" > "$path/stock-extensions.pth"
    done
    for rep in 1 2 3 4 5 6; do
        names=(base pgo)
        if (( rep % 2 == 0 )); then names=(pgo base); fi
        for name in "${names[@]}"; do one "$name" "$rep"; done
    done
    npu-smi info > end-pgo-npu.txt
    exit 0
fi
if [[ $1 = arm ]]; then
    while [[ ! -s tuned.ready ]]; do sleep 5; done
    for name in base pgo tuned; do
        path="$root/py-$name/lib/python3.12/site-packages"
        printf 'import site, sys; site.addsitedir("%s/lib/python3.12/site-packages"); sys.path.append("%s/lib/python3.12/lib-dynload")\n' "$stock" "$stock" > "$path/stock-extensions.pth"
    done
fi
one system 1
if [[ $1 = arm ]]; then
    for rep in 1 2 3 4 5 6; do
        names=(base pgo tuned)
        if (( rep % 2 == 0 )); then names=(tuned pgo base); fi
        for name in "${names[@]}"; do one "$name" "$rep"; done
        if [[ $rep = 3 ]]; then one system 2; fi
    done
else
    one system 2
fi
one system 3
npu-smi info > end-npu.txt
