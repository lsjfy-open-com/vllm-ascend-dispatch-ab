#!/bin/bash
set -eu
cd /data/kp1207/subgraph1208
while [[ ! -s builders/final-npu.txt && ! -e builders-finished ]]; do sleep 2; done
start=144
if [[ $1 = x86 ]]; then start=0; fi
cd om
g++ -std=c++17 -O2 ../om_load.cpp -I"$ASCEND_HOME_PATH/include" -L"$ASCEND_HOME_PATH/lib64" -lascendcl -o om_load
/data/kp1207/lock_cpu_budget "$start" 8 ./om_load silu-96.om 96 silu-128.om 128 silu-96.om 96m silu-128.om 128m > load-a.jsonl
/data/kp1207/lock_cpu_budget "$start" 8 ./om_load silu-128.om 128m silu-96.om 96m silu-128.om 128 silu-96.om 96 > load-b.jsonl
npu-smi info > shutdown.txt
