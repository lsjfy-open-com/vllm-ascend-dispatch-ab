#!/bin/sh
# Start the sglang server for any model with a chosen source tree and wait until /health answers.
# usage: sh serve-any.sh <source dir under /data/kp1207/sglang> <model path> [port] [tag]
# No work-around is applied inside this script; set environment variables in the calling command if needed.
# KP_LAUNCHER: set to the path of kp_serve.py to start through it (switches the sampling operator).
# KP_EXTRA_ARGS: extra server arguments.
B=/data/kp1207/sglang
SRC=$B/$1/python
PORT=${3:-30000}
TAG=${4:-$1-$(basename $2)}
cd /tmp
echo "SERVER BEGIN $(date -u +%T) CPUSTAT-BEFORE $(grep -E "nr_throttled|throttled_time" /sys/fs/cgroup/cpu/cpu.stat | tr "\n" " ")"
echo "SERVER CMD PYTHONPATH=$B/kernel-dist/site-plus:$SRC $B/venv/bin/python -m sglang.launch_server --model-path $2 --device npu --port $PORT"
PYTHONPATH=$B/kernel-dist/site-plus:$SRC taskset -c 1-8 $B/venv/bin/python ${KP_LAUNCHER:--m sglang.launch_server} \
  --model-path "$2" --device npu --port $PORT --host 127.0.0.1 ${KP_EXTRA_ARGS:-} > $B/tests/serve-$TAG.log 2>&1 &
PID=$!
echo $PID > $B/tests/serve-$TAG.pid
i=0
while [ $i -lt 900 ]; do
  if curl -s -f -m 10 http://127.0.0.1:$PORT/health >/dev/null 2>&1; then echo "SERVER HEALTH OK after ${i}s"; break; fi
  if ! kill -0 $PID 2>/dev/null; then echo "SERVER EXITED after ${i}s"; break; fi
  sleep 5; i=$((i + 5))
done
[ $i -ge 900 ] && echo "SERVER STILL NOT READY after ${i}s"
echo "SERVERPID $PID"
echo "SERVER END $(date -u +%T) CPUSTAT-AFTER $(grep -E "nr_throttled|throttled_time" /sys/fs/cgroup/cpu/cpu.stat | tr "\n" " ")"
grep -n "Traceback" -A 30 $B/tests/serve-$TAG.log | grep -v "^\s*$" | tail -14 | cut -c1-200
tail -3 $B/tests/serve-$TAG.log | cut -c1-200
