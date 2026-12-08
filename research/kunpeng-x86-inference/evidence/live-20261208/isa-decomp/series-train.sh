#!/bin/bash
# Three-arm rotation for the PGO training-set question (docs/plan-20261209.md §3):
#   pgo      (T0) CPython's own `-m test --pgo`          (reused, already installed)
#   t-full   (T1) trained on import + offline generate
#   t-import (T2) trained on import only
# Serve config is the same diagnostic one as series-arms.sh (FULL_DECODE_ONLY,
# no async), which is where interpreter work is most visible.  A production
# config run can be added later with series-default.sh if needed.
set -eu
cd /data/kp1207/isa-jl
root=$PWD
stock=/usr/local/python3.12.16
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 HF_HUB_OFFLINE=1 TOKENIZERS_PARALLELISM=false VLLM_WORKER_MULTIPROC_METHOD=spawn
export PYTHONPATH="/data/kp1207/original:/data/kp1207:${PYTHONPATH:-}"
export VLLM_CACHE_ROOT="$root/cache"
export BENCH_MODEL=/mnt/moark-models/Qwen3.5-4B
start=144

guard() {
    if pgrep -f "isa1208/.*\.sh|series\.sh|extend\.sh|archive-runtime|series-arms\.sh|series-default\.sh" > /dev/null; then
        echo "COMPETITION: another series is running, stopping at $(date -Iseconds)" | tee -a "$root/competition.log"
        exit 3
    fi
}

one() {
    local name=$1 rep=$2
    guard
    export TEST_PY="$root/py-$name/bin/python3.12" BENCH_TRIAL_DIR="$root/results-train/$name-$rep" ISA_PROFILE=0
    if [[ -f "$BENCH_TRIAL_DIR/completed" ]]; then return 0; fi
    mkdir -p "$BENCH_TRIAL_DIR"
    { date -Iseconds; uptime; cat /proc/loadavg; npu-smi info; } > "$BENCH_TRIAL_DIR/environment.txt"
    /data/kp1207/lock_cpu_budget "$start" 8 "$stock/bin/python3.12" measured.py \
        --port 18881 --batch 1 --input-len 64 --output-len 16 --rounds 8 -- bash serve.sh \
        > "$BENCH_TRIAL_DIR/run.log" 2>&1
    touch "$BENCH_TRIAL_DIR/completed"
}

for name in pgo t-full t-import; do
    test -f "$root/py-$name/lib/python3.12/site-packages/stock-extensions.pth" \
        || { echo "missing stock-extensions.pth in $name" >&2; exit 5; }
    test -x "$root/py-$name/bin/python3.12" || { echo "missing interpreter $name" >&2; exit 5; }
done

reps=${1:-6}
for rep in $(seq 1 "$reps"); do
    names=(pgo t-full t-import)
    if (( rep % 2 == 0 )); then names=(t-import t-full pgo); fi
    for name in "${names[@]}"; do one "$name" "$rep"; done
done
npu-smi info > end-train-npu.txt
echo "series-train: done $(date -Iseconds)"
