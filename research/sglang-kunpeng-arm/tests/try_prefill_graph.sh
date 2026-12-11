#!/usr/bin/env bash
# Feasibility check of the prefill (piecewise) graph on a dedicated one-NPU host: does the server start with the
# given extra server arguments, how long does the start take, and does the answer stay the same?
# Required: MODEL, LAUNCHER, BASE_PY, BASE_SRC, KERNEL_SITE, CLIENT. Usage: try_prefill_graph.sh <OUT_DIR> [args...]
# The server is stopped when the script ends. The measured comparison is run_27b_service_ab.sh, not this script.
set -uo pipefail
: "${MODEL:?}" "${LAUNCHER:?}" "${BASE_PY:?}" "${BASE_SRC:?}" "${KERNEL_SITE:?}" "${CLIENT:?}"
out=$1; shift
port=${PORT:-31289}
cpus=${CPUS:-1-8}
mkdir -p "$out"
worker=
stop_server() {
    if [[ -n "$worker" ]]; then
        kill -TERM -- "-$worker" 2>/dev/null || true
        sleep 3
        kill -KILL -- "-$worker" 2>/dev/null || true
        wait "$worker" 2>/dev/null || true
        worker=
    fi
}
trap stop_server EXIT
trap 'exit 130' INT TERM

export SGLANG_MAMBA_SSM_DTYPE=bfloat16 OMP_NUM_THREADS=1 MKL_NUM_THREADS=1
export SGLANG_EXPERIMENT_GDN_HOST_CHUNK_COUNT=off SGLANG_EXPERIMENT_W8A8_NATIVE_DISPATCH=0 SGLANG_EXPERIMENT_GDN_TRACK_ROWS=0 SGLANG_EXPERIMENT_HOST_BLOCK_TABLE_WIDTH=0
export PYTHONPATH="$KERNEL_SITE:$BASE_SRC${PYTHONPATH:+:$PYTHONPATH}"
printf '%s\n' "$BASE_PY" "$BASE_SRC" "$cpus" "$*" >"$out/runtime.txt"
if curl -fsS -m2 "http://127.0.0.1:$port/health" >/dev/null 2>&1; then
    echo "An existing server is answering on port $port" >&2
    exit 1
fi
npu-smi info >"$out/npu-start.txt"
start=$(date +%s)
setsid taskset -c "$cpus" "$BASE_PY" "$LAUNCHER" --model-path "$MODEL" --device npu --port "$port" --host 127.0.0.1 "$@" >"$out/server.log" 2>&1 </dev/null &
worker=$!
ready=0
for ((attempt=0; attempt<600; attempt++)); do
    if curl -fsS -m2 "http://127.0.0.1:$port/health" >/dev/null 2>&1; then ready=1; break; fi
    if ! kill -0 "$worker" 2>/dev/null; then break; fi
    sleep 2
done
echo "READY $ready after $(( $(date +%s) - start )) s"
npu-smi info >"$out/npu-ready.txt"
grep -E "Capture|capture|graph|Graph|Error|ERROR|Traceback" "$out/server.log" | tail -40 | cut -c1-260
if [[ "$ready" != 1 ]]; then
    tail -40 "$out/server.log" | cut -c1-260
    exit 1
fi
"$BASE_PY" "$CLIENT" 2 8 "$port" 1 >"$out/c1.jsonl" 2>"$out/c1.err"
echo "CLIENT exit $?"
tail -3 "$out/c1.err" | cut -c1-260
"$BASE_PY" - "$out/c1.jsonl" <<'SUM'
import json, statistics, sys
rows = [json.loads(l[9:]) for l in open(sys.argv[1]) if l.startswith("HOSTCARD ")]
per = [r for x in rows for r in x["per_request"]]
ttft = [r["first_token_ms"] for r in per if r["first_token_ms"] is not None]
print("REQUESTS", len(per), "TTFT median/min/max",
      round(statistics.median(ttft), 2) if ttft else None, min(ttft) if ttft else None, max(ttft) if ttft else None)
print("OUTPUT_SHA", sorted({r["output_sha1_8"] for r in per}), "TOKENS", sorted({r["prompt_tokens"] for r in per}))
SUM
