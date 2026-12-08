#!/bin/bash
set -eu
cd /data/kp1207/subgraph1208
while [[ ! -s plans/final-npu.txt && ! -e plans-finished ]]; do sleep 3; done
soc=Ascend910B2
start=144
if [[ $1 = x86 ]]; then soc=Ascend910B2C; start=0; fi
mkdir om
cd om
exec > stage.log 2>&1
g++ -std=c++17 -O2 "../om_probe.cpp" -I"$ASCEND_HOME_PATH/include" -L"$ASCEND_HOME_PATH/lib64" -lascendcl -o om_probe
for n in 96 128; do
    SECONDS=0
    /data/kp1207/lock_cpu_budget "$start" 8 atc --framework=5 --model=../silu.onnx --output="silu-$n" --input_shape="x:$n,128" --soc_version="$soc" > "$n.atc.log" 2>&1
    echo "$SECONDS" > "$n.compile-s"
    for pass in 1 2; do
        /data/kp1207/lock_cpu_budget "$start" 8 ./om_probe "silu-$n.om" "$n" > "$n.$pass.json"
    done
done
sha256sum *.om > sha256
npu-smi info > final-npu.txt
