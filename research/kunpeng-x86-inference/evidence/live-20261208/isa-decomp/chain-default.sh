#!/bin/bash
# Wait for the four-arm attribution series, then run the graph-config comparison.
set -eu
cd /data/kp1207/isa-jl
while pgrep -f "series-arms\.sh" > /dev/null; do sleep 10; done
sleep 10
echo "=== phase B start $(date -Iseconds) ==="
bash series-default.sh 6
echo "=== phase B end $(date -Iseconds) ==="
