#!/bin/sh
# Start the sglang server for one source tree (with the two work-arounds needed on 910B), read real answers with the
# end-to-end client (single request, then four at once), stop the server.
# usage: sh e2e-correct-run.sh <source dir under /data/kp1207/sglang> <model path> <tag> [port]
B=/data/kp1207/sglang
SRC=$1; MODEL=$2; TAG=$3; PORT=${4:-30000}
export SGLANG_MAMBA_SSM_DTYPE=bfloat16 KP_LAUNCHER=$B/tests/kp_serve.py
echo "E2E-CORRECT BEGIN $(date -u +%T) src=$SRC tag=$TAG"
sh $B/tests/serve-any.sh $SRC $MODEL $PORT $TAG
if curl -s -f -m 5 http://127.0.0.1:$PORT/health >/dev/null 2>&1; then
  cd /tmp
  echo "--- 单并发: 1 次预热 + 2 批测量"
  taskset -c 1-8 $B/venv/bin/python $B/tests/e2e_client.py 1 2 $PORT 1 2>&1 | grep "^HOSTCARD" | cut -c1-2600
  echo "--- 四并发: 1 批"
  taskset -c 1-8 $B/venv/bin/python $B/tests/e2e_client.py 0 1 $PORT 4 2>&1 | grep "^HOSTCARD" | cut -c1-3600
else
  echo "E2E-CORRECT SKIPPED: server not ready"
fi
kill -TERM $(cat $B/tests/serve-$TAG.pid) 2>/dev/null
sleep 12
pkill -9 -f "[k]p_serve.py --model-path $MODEL" 2>/dev/null
pkill -9 -f "[s]glang.launch_server --model-path $MODEL" 2>/dev/null
sleep 5
echo "E2E-CORRECT END $(date -u +%T) leftover=$(pgrep -fc "[k]p_serve|[s]glang::")"
