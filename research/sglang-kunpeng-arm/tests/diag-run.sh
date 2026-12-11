#!/bin/sh
# Start the sglang server with the two work-arounds needed on 910B (16-bit recurrent state, other sampling
# implementation), run the diagnosis client against it, then stop the server.
# usage: sh diag-run.sh <source dir under /data/kp1207/sglang> <model path> <tag> [port]
# Extra server arguments go in the environment variable KP_EXTRA_ARGS.
# KP_CLIENT: the client script to run after the server is up (default tests/diag_client.py).
B=/data/kp1207/sglang
SRC=$1; MODEL=$2; TAG=$3; PORT=${4:-30000}
export SGLANG_MAMBA_SSM_DTYPE=bfloat16 KP_LAUNCHER=$B/tests/kp_serve.py
echo "DIAG BEGIN $(date -u +%T) tag=$TAG extra_args=[$KP_EXTRA_ARGS]"
sh $B/tests/serve-any.sh $SRC $MODEL $PORT $TAG
if curl -s -f -m 5 http://127.0.0.1:$PORT/health >/dev/null 2>&1; then
  cd /tmp && taskset -c 1-8 $B/venv/bin/python ${KP_CLIENT:-$B/tests/diag_client.py} $MODEL $PORT $TAG 2>&1 | cut -c1-1500
else
  echo "DIAG SKIPPED: server not ready"
fi
kill -TERM $(cat $B/tests/serve-$TAG.pid) 2>/dev/null
sleep 12
pkill -9 -f "[k]p_serve.py --model-path $MODEL" 2>/dev/null
pkill -9 -f "[s]glang.launch_server --model-path $MODEL" 2>/dev/null
sleep 5
echo "DIAG END $(date -u +%T) leftover=$(pgrep -fc "[k]p_serve|[s]glang::")"
