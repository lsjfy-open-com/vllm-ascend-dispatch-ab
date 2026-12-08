#!/bin/bash
# Phase A: interpreter attribution (base / sem / pgoonly / pgo), 6 paired rounds.
# Waits for Codex's extend + archive to finish so the two datasets stay separable.
set -eu
cd /data/kp1207/isa-jl
root=$PWD
deadline=$(( $(date +%s) + 2400 ))
while pgrep -f "extend\.sh|archive-runtime" > /dev/null; do
    (( $(date +%s) < deadline )) || { echo "timeout waiting for Codex"; exit 6; }
    sleep 15
done
sleep 20
echo "=== start $(date -Iseconds) load: $(cut -d' ' -f1-3 /proc/loadavg) ==="
bash build-arms.sh
bash series-arms.sh 6
echo "=== end $(date -Iseconds) ==="
