#!/bin/sh
# Start the sglang server for the 27B model on the card and wait until /health answers.
# usage: sh serve-27b.sh <source-dir-under-/data/kp1207/sglang> [port]
# The server keeps running after this script ends; its pid is printed as SERVERPID and written to tests/serve-<dir>.pid.
# Work-around used (environment setting, not a contribution): SGLANG_MAMBA_SSM_DTYPE=bfloat16.
# Work-arounds used (environment and test switches, not contributions): SGLANG_MAMBA_SSM_DTYPE=bfloat16, and
# kp_serve.py, which points the sampling operator at its torch-native implementation.
B=/data/kp1207/sglang
SRC=$B/$1/python
PORT=${2:-30000}
cd /tmp
export SGLANG_MAMBA_SSM_DTYPE=bfloat16
echo "SERVER BEGIN $(date -u +%T) CPUSTAT-BEFORE $(grep -E "nr_throttled|throttled_time" /sys/fs/cgroup/cpu/cpu.stat | tr "\n" " ")"
PYTHONPATH=$B/kernel-dist/site-plus:$SRC taskset -c 1-8 $B/venv/bin/python $B/tests/kp_serve.py \
  --model-path /data/models/Qwen3.8-27B-w8a8 --device npu --port $PORT --host 127.0.0.1 > $B/tests/serve-$1.log 2>&1 &
PID=$!
echo $PID > $B/tests/serve-$1.pid
i=0
while [ $i -lt 1500 ]; do
  if curl -s -f -m 10 http://127.0.0.1:$PORT/health >/dev/null 2>&1; then echo "SERVER HEALTH OK after ${i}s"; break; fi
  if ! kill -0 $PID 2>/dev/null; then echo "SERVER EXITED after ${i}s"; break; fi
  sleep 5; i=$((i + 5))
done
[ $i -ge 1500 ] && echo "SERVER STILL NOT READY after ${i}s"
echo "SERVERPID $PID"
echo "SERVER END $(date -u +%T) CPUSTAT-AFTER $(grep -E "nr_throttled|throttled_time" /sys/fs/cgroup/cpu/cpu.stat | tr "\n" " ")"
tail -5 $B/tests/serve-$1.log | cut -c1-200
