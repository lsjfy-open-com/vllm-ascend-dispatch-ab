#!/bin/bash
# Profile the host side with py-spy started as the PARENT of the benchmark process (works where ptrace_scope=1
# forbids attaching to unrelated processes). Also measures LD_BIND_NOW (eager dynamic-symbol binding).
# Usage (login shell): bash spy_run3.sh FIRST_CPU OUT_DIR
set -u
cpu=$1; out=$2
mkdir -p "$out"
export LD_LIBRARY_PATH="/data/kp1207/isa1208/py-pgo/lib:${LD_LIBRARY_PATH:-}"
PY=/data/kp1207/isa1208/py-pgo/bin/python3.12
SPY=/data/kp1207/isa1208/py-pgo/bin/py-spy
cd "$(dirname "$0")"
for tq in 1 0; do
    for op in dynamic_quant quant_matmul transpose_contiguous; do
        TASK_QUEUE_ENABLE=$tq "$SPY" record --native --duration 8 --rate 500 --format raw --output "$out/tq$tq-$op.raw" -- \
            taskset -c "$cpu" "$PY" loop_op.py "$op" 12 > "$out/tq$tq-$op.spy.log" 2>&1
        echo "== TASK_QUEUE_ENABLE=$tq $op"
        "$PY" spy_breakdown.py "$out/tq$tq-$op.raw" 6
    done
done
echo "== LD_BIND_NOW test (microseconds per call, unprofiled loop)"
for op in dynamic_quant quant_matmul transpose_contiguous; do
    a=$(taskset -c "$cpu" "$PY" loop_op.py "$op" 6 2>&1 | tail -1)
    b=$(LD_BIND_NOW=1 taskset -c "$cpu" "$PY" loop_op.py "$op" 6 2>&1 | tail -1)
    echo "LD_BIND_NOW_test $op default: $a | bind_now: $b"
done
