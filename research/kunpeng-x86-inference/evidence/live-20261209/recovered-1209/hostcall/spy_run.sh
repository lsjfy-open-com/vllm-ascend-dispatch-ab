#!/bin/bash
# Profile the host side of single operator calls with py-spy (native stacks).
# Usage: bash spy_run.sh FIRST_CPU OUT_DIR OPS...     (run from a login shell so CANN env is set)
set -u
cpu=$1; out=$2; shift 2
mkdir -p "$out"
export LD_LIBRARY_PATH="/data/kp1207/isa1208/py-pgo/lib:${LD_LIBRARY_PATH:-}"
PY=/data/kp1207/isa1208/py-pgo/bin/python3.12
SPY=/data/kp1207/isa1208/py-pgo/bin/py-spy
cd "$(dirname "$0")"
for op in "$@"; do
    taskset -c "$cpu" "$PY" loop_op.py "$op" 20 > "$out/$op.loop.log" 2>&1 &
    sleep 6
    pid=$(pgrep -f "loop_op.py $op " | tail -1)
    "$SPY" record --native --pid "$pid" --duration 8 --rate 500 --format raw --output "$out/$op.raw" > "$out/$op.spy.log" 2>&1
    wait
    echo "== $op $(tail -1 "$out/$op.loop.log")"
    "$PY" spy_breakdown.py "$out/$op.raw" 8
done
