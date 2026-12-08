#!/bin/bash
set -eu
cd /data/kp1207/subgraph1208
while [[ ! -s om/shutdown.txt ]]; do sleep 2; done
cd om
start=144
arch=-mcpu=native
if [[ $1 = x86 ]]; then arch=-march=native; start=0; fi
for variant in generic native; do
    flags=()
    if [[ $variant = native ]]; then flags+=("$arch"); fi
    g++ -O2 -shared -fPIC "${flags[@]}" -I"$ASCEND_HOME_PATH/include" -L"$ASCEND_HOME_PATH/lib64" ../submits.cpp -lascendcl -o "$variant.so"
done
/data/kp1207/lock_cpu_budget "$start" 8 python3 ../submit_probe.py > submit.jsonl
npu-smi info > submit-final.txt
