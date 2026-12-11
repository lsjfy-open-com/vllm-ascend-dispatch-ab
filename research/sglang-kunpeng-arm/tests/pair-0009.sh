#!/bin/sh
# Paired runs for patch 0009 on the real card: original sglang 1.0.0 (arm A) against 1.0.0 + patch 0009 (arm B).
# usage: sh pair-0009.sh <pairs> <order AB|BA>   -- each run takes about 4 minutes (most of it loading the model)
# Both arms: 27B-w8a8, 1 request, 64 input tokens, 16 output tokens, cores 1-8, the two work-arounds of card_host_or_device.py.
PAIRS=${1:-3}
ORDER=${2:-AB}
SEED=${3:-}   # optional: fix the random input tokens so outputs of two runs can be compared
B=/data/kp1207/sglang
cd /tmp
i=1
while [ $i -le $PAIRS ]; do
  for arm in $(echo "$ORDER" | sed 's/./& /g'); do
    if [ "$arm" = A ]; then SRC=$B/src-v1/python; else SRC=$B/src-v1-patched/python; fi
    echo "PAIR $i $arm BEGIN $(date -u +%T) CPUSTAT-BEFORE $(grep -E "nr_throttled|throttled_time" /sys/fs/cgroup/cpu/cpu.stat | tr "\n" " ")"
    HOSTCARD_SEED=$SEED \
    SGLANG_MAMBA_SSM_DTYPE=bfloat16 HOSTCARD_ARGMAX_TORCH_NATIVE=1 HOSTCARD_NO_COUNT=1 HOSTCARD_PRESYNC=0 \
      PYTHONPATH=$B/kernel-dist/site-plus:$SRC taskset -c 1-8 $B/venv/bin/python $B/tests/card_host_or_device.py \
      --model-path /data/models/Qwen3.8-27B-w8a8 --batch-size 1 --input-len 64 --output-len 16 2>&1
    echo "PAIR $i $arm END $(date -u +%T) CPUSTAT-AFTER $(grep -E "nr_throttled|throttled_time" /sys/fs/cgroup/cpu/cpu.stat | tr "\n" " ")"
  done
  i=$((i + 1))
done
