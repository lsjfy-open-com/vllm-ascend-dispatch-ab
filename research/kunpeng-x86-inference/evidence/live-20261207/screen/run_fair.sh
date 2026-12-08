#!/bin/bash
set -eu
cd /data/kp1207
gcc -O2 -Wall -Werror lock_cpu_budget.c -o lock_cpu_budget
sed 's/exec taskset -c "\$BENCH_CPU_SET" vllm/exec vllm/' piecewise.sh > fair-server.sh
if grep -q taskset fair-server.sh; then exit 1; fi
start=96
counts=(12 2 8 4)
if [[ $1 = x86 ]]; then start=0; counts=(6 1 4 2); fi
for n in "${counts[@]}"; do
    ./lock_cpu_budget "$start" "$n" bash fair_entry.sh "$1" "$n"
done
