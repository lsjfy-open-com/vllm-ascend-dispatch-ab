#!/bin/bash
# One-shot for tomorrow: build the two custom-training interpreters, then rotate.
# Usage: bash chain-train.sh [reps]      (default 6)
set -eu
cd /data/kp1207/isa-jl
reps=${1:-6}
echo "=== chain-train start $(date -Iseconds) load: $(cat /proc/loadavg) ==="
bash build-train.sh import
bash build-train.sh full
echo "=== measurement $(date -Iseconds) ==="
bash series-train.sh "$reps"
echo "=== chain-train end $(date -Iseconds) ==="
