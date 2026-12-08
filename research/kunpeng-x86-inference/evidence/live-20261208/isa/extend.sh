#!/bin/bash
# Reuse the initial trial function and workload for an additional six paired restarts.
set -eu
host=$1
shift
variants=("$@")
cd /data/kp1207/isa1208
source <(sed '/^if \[\[ \$1 = x86-builds \]\]; then/,$d' series-template.sh) "$host"
for rep in {7..12}; do
    if (( rep % 2 )); then
        for name in "${variants[@]}"; do one "$name" "$rep"; done
    else
        for (( n=${#variants[@]}-1; n>=0; n-- )); do one "${variants[n]}" "$rep"; done
    fi
done
npu-smi info > end-extended-npu.txt
