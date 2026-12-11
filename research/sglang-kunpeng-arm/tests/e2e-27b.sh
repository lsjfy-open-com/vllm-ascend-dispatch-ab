#!/bin/sh
# End-to-end first-token latency, original sglang 1.0.0 (arm A, src-v1) against 1.0.0 + patch 0009 (arm B, src-v1-patched).
# usage: sh e2e-27b.sh <order, e.g. AB or ABAB> [warm-up batches per server start] [measured batches per server start] [requests sent at once]
# Each letter is one server start (about 2 minutes) followed by the requests. Cores 1-8 for server and client.
# Work-arounds (environment and test switches, not contributions): SGLANG_MAMBA_SSM_DTYPE=bfloat16 and kp_serve.py.
ORDER=$1
WARM=${2:-2}
N=${3:-5}
C=${4:-1}
B=/data/kp1207/sglang
r=0
for arm in $(echo "$ORDER" | sed 's/./& /g'); do
  r=$((r + 1))
  if [ "$arm" = A ]; then SRC=src-v1; else SRC=src-v1-patched; fi
  sh $B/tests/serve-27b.sh $SRC 30000 | grep -E "SERVER HEALTH|SERVER EXITED|NOT READY"
  if ! curl -s -f -m 10 http://127.0.0.1:30000/health >/dev/null 2>&1; then echo "ROUND $r $arm SERVER-FAILED"; continue; fi
  echo "ROUND $r $arm CONCURRENCY $C"
echo "ROUND $r $arm BEGIN $(date -u +%T) CPUSTAT-BEFORE $(grep -E "nr_throttled|throttled_time" /sys/fs/cgroup/cpu/cpu.stat | tr "\n" " ")"
  taskset -c 1-8 $B/venv/bin/python $B/tests/e2e_client.py $WARM $N 30000 $C 2>&1
  echo "ROUND $r $arm END $(date -u +%T) CPUSTAT-AFTER $(grep -E "nr_throttled|throttled_time" /sys/fs/cgroup/cpu/cpu.stat | tr "\n" " ")"
  PID=$(cat $B/tests/serve-$SRC.pid)
  kill -TERM $PID 2>/dev/null
  i=0
  while kill -0 $PID 2>/dev/null && [ $i -lt 60 ]; do sleep 2; i=$((i + 2)); done
  kill -0 $PID 2>/dev/null && kill -9 $PID
  sleep 8
  echo "ROUND $r $arm STOPPED leftover server processes: $(pgrep -fc "[k]p_serve.py")"
done
