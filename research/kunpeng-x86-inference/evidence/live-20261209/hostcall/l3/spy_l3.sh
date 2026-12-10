#!/bin/bash
# Profile the CPU-only framework cost of operator calls with py-spy (native stacks).
# Usage (login shell): bash spy_l3.sh FIRST_CPU OUT_DIR ARM...
cpu=$1; out=$2; shift 2
mkdir -p "$out"
export LD_LIBRARY_PATH="/data/kp1207/isa1208/py-pgo/lib:${LD_LIBRARY_PATH:-}"
PY=/data/kp1207/isa1208/py-pgo/bin/python3.12
SPY=/data/kp1207/isa1208/py-pgo/bin/py-spy
cd "$(dirname "$0")"
for arm in "$@"; do
    taskset -c "$cpu" "$PY" bench_l3.py --loop "$arm" 45 > "$out/$arm.loop.log" 2>&1 &
    sleep 14
    pid=$(pgrep -f "bench_l3.py --loop $arm " | tail -1)
    "$SPY" record --native --pid "$pid" --duration 8 --rate 1000 --format raw --output "$out/$arm.raw" > "$out/$arm.spy.log" 2>&1
    wait
    echo "== $arm $(tail -1 "$out/$arm.loop.log")"
done
