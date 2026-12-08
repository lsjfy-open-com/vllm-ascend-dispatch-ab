#!/bin/bash
# Does the torch_npu task queue change the host cost of a single op call?
# Usage (login shell): bash taskqueue_ab.sh FIRST_CPU OUT_FILE
cpu=$1; out=$2
export LD_LIBRARY_PATH="/data/kp1207/isa1208/py-pgo/lib:${LD_LIBRARY_PATH:-}"
cd "$(dirname "$0")"
for setting in default 0 1; do
    for op in dynamic_quant quant_matmul transpose_contiguous; do
        if [[ $setting == default ]]; then
            r=$(taskset -c "$cpu" /data/kp1207/isa1208/py-pgo/bin/python3.12 loop_op.py "$op" 6 2>&1 | tail -1)
        else
            r=$(TASK_QUEUE_ENABLE=$setting taskset -c "$cpu" /data/kp1207/isa1208/py-pgo/bin/python3.12 loop_op.py "$op" 6 2>&1 | tail -1)
        fi
        echo "TASK_QUEUE_ENABLE=$setting $op $r" | tee -a "$out"
    done
done
