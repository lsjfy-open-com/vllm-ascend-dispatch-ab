#!/bin/bash
# Same as spy_run.sh but with the torch_npu task queue off, so the calling thread does the whole launch
# (the profile then shows the synchronous host path), plus an optional LD_PRELOAD (allocator) test.
# Usage (login shell): bash spy_run2.sh FIRST_CPU OUT_DIR OPS...
set -u
cpu=$1; out=$2; shift 2
mkdir -p "$out"
export LD_LIBRARY_PATH="/data/kp1207/isa1208/py-pgo/lib:${LD_LIBRARY_PATH:-}" TASK_QUEUE_ENABLE=0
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
echo "== jemalloc availability"; ls /usr/lib64/libjemalloc*.so* /usr/lib/x86_64-linux-gnu/libjemalloc*.so* /usr/lib/aarch64-linux-gnu/libjemalloc*.so* 2>/dev/null | head -3
for pre in "" ; do :; done
