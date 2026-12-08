#!/bin/bash
set -eu
cd /data/kp1207/subgraph1208
while [[ ! -s cover/final-npu.txt && ! -e cover-finished ]]; do sleep 3; done
start=144
n=8
if [[ $1 = x86 ]]; then start=0; n=4; fi
# Restrict the orchestrator too. Children narrow their initial affinity before taking the lock.
taskset -c "$start-$((start+n-1))" python3 build_pool.py "$1"
npu-smi info > builders/final-npu.txt
