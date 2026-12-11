#!/usr/bin/env bash
# Run on a dedicated one-NPU host with no other active server on that card.
# Required: MODEL, LAUNCHER, BASE_PY, BASE_SRC, KERNEL_SITE, CLIENT, RESULT_DIR.
# Set each variant-specific source/build location when using that variant.
# CLIENT_CPUS pins the request driver separately, when supplied.
# PROFILE_WITH_DEVICE=1 captures the Ascend device timeline after measurement.
# MATRIX_CLIENT and MATRIX_MANIFEST select the expanded workload instead of c1/c4.
# MATRIX_SKIP_PROFILE=1 runs the fixed-batch replay without Ascend profiling.
# MATRIX_FOCUS_ONLY=1 records three diagnostic 64-token, concurrency-2 waves.
# Variants "graph" and "pgo_graph" start the server with the prefill piecewise graph
# (--cuda-graph-backend-prefill breakable), on the base and the PGO interpreter respectively.
# GRAPH_BUCKETS (space-separated token counts) narrows the captured buckets, for hosts whose driver keeps
# only a limited number of captured graphs alive (see tests/bench_graph_capture_limit.py).
set -euo pipefail
: "${MODEL:?}" "${LAUNCHER:?}" "${BASE_PY:?}" "${BASE_SRC:?}" "${KERNEL_SITE:?}" "${CLIENT:?}" "${RESULT_DIR:?}"
port=${PORT:-31287}
cpus=${CPUS:-1-8}
mkdir -p "$RESULT_DIR"
worker=
stop_server() {
    if [[ -n "$worker" ]]; then
        kill -TERM -- "-$worker" 2>/dev/null || true
        wait "$worker" || true
        worker=
    fi
}
trap stop_server EXIT
trap 'exit 130' INT TERM

export SGLANG_MAMBA_SSM_DTYPE=bfloat16 OMP_NUM_THREADS=1 MKL_NUM_THREADS=1
initial_path=${PYTHONPATH:-}
if [[ -r /sys/fs/cgroup/cpu.stat ]]; then
    cpu_stat=/sys/fs/cgroup/cpu.stat
else
    cpu_stat=/sys/fs/cgroup/cpu/cpu.stat
fi
uname -m >"$RESULT_DIR/architecture.txt"
lscpu -p=CPU,CORE,SOCKET,NODE >"$RESULT_DIR/topology.csv"
npu-smi info >"$RESULT_DIR/npu-start.txt"

index=0
for variant in "$@"; do
    index=$((index + 1))
    round="$RESULT_DIR/$index-$variant"
    mkdir -p "$round"
    py="$BASE_PY"
    src="$BASE_SRC"
    extra=
    extra_args=
    export SGLANG_EXPERIMENT_GDN_HOST_CHUNK_COUNT=off SGLANG_EXPERIMENT_W8A8_NATIVE_DISPATCH=0 SGLANG_EXPERIMENT_GDN_TRACK_ROWS=0 SGLANG_EXPERIMENT_HOST_BLOCK_TABLE_WIDTH=0
    case "$variant" in
        base) ;;
        pgo) py=${PGO_PY:?}; extra=${PGO_SITE:?} ;;
        pgo_tsv110) py=${PGO_TSV110_PY:?}; extra=${PGO_SITE:?} ;;
        pgo_vectorcall) py=${PGO_VECTORCALL_PY:?}; extra=${PGO_SITE:?} ;;
        gdn) src=${GDN_SRC:?}; export SGLANG_EXPERIMENT_GDN_HOST_CHUNK_COUNT=on ;;
        gdn_track) src=${GDN_TRACK_SRC:?}; export SGLANG_EXPERIMENT_GDN_TRACK_ROWS=1 ;;
        host_width) src=${HOST_WIDTH_SRC:?}; export SGLANG_EXPERIMENT_HOST_BLOCK_TABLE_WIDTH=1 ;;
        w8a8) src=${W8A8_SRC:?}; extra=${FASTCALL_SITE:?}; export SGLANG_EXPERIMENT_W8A8_NATIVE_DISPATCH=1 ;;
        graph) extra_args="--cuda-graph-backend-prefill breakable${GRAPH_BUCKETS:+ --cuda-graph-bs-prefill $GRAPH_BUCKETS}" ;;
        pgo_graph) py=${PGO_PY:?}; extra=${PGO_SITE:?}; extra_args="--cuda-graph-backend-prefill breakable" ;;
        *) echo "Unknown variant $variant" >&2; exit 2 ;;
    esac
    export PYTHONPATH="$KERNEL_SITE:$src${extra:+:$extra}${initial_path:+:$initial_path}"
    printf '%s\n' "$py" "$src" "$cpus" $extra_args >"$round/runtime.txt"
    if curl -fsS -m2 "http://127.0.0.1:$port/health" >/dev/null 2>&1; then
        echo "An existing server is answering on port $port" >&2
        exit 1
    fi
    cat "$cpu_stat" >"$round/cpu-before.txt"
    admin_args=()
    if [[ -n "${PROFILE_CLIENT:-}${MATRIX_CLIENT:-}" ]]; then
        (umask 077; openssl rand -hex 24 >"$round/admin")
        admin_args=(--admin-api-key "$(cat "$round/admin")")
    fi
    setsid taskset -c "$cpus" "$py" "$LAUNCHER" --model-path "$MODEL" --device npu --port "$port" --host 127.0.0.1 "${admin_args[@]}" ${extra_args} >"$round/server.log" 2>&1 </dev/null &
    worker=$!
    for ((attempt=0; attempt<150; attempt++)); do
        if curl -fsS -m2 "http://127.0.0.1:$port/health" >/dev/null 2>&1; then break; fi
        if ! kill -0 "$worker" 2>/dev/null; then
            tail -20 "$round/server.log" >&2
            exit 1
        fi
        sleep 2
    done
    curl -fsS -m4 "http://127.0.0.1:$port/health" >/dev/null
    ps -eo pid=,pgid=,comm= | awk -v group="$worker" '$2==group {print $1}' |
    while read -r pid; do
        printf 'PID %s\n' "$pid"
        grep -E '^(Cpus_allowed_list|Mems_allowed_list):' "/proc/$pid/status" || true
        grep -m1 '/lib/libpython' "/proc/$pid/maps" || true
    done >"$round/worker-runtime.txt"
    ps -eo pid=,pgid=,comm= | awk -v group="$worker" '$2==group {print $1}' |
    while read -r pid; do
        if [[ -r "/proc/$pid/numa_maps" ]]; then
            awk -v pid="$pid" '
                {for(i=1;i<=NF;i++) if($i~/^N[0-9]+=[0-9]+$/){
                    split($i,v,"="); pages[v[1]]+=v[2]
                }}
                END{for(n in pages) print pid,n,pages[n]}
            ' "/proc/$pid/numa_maps" | sort -k2
        fi
    done >"$round/worker-numa-pages.txt"
    cat "$cpu_stat" >"$round/cpu-before-requests.txt"
    client_launcher=("$BASE_PY")
    if [[ -n "${CLIENT_CPUS:-}" ]]; then
        client_launcher=(taskset -c "$CLIENT_CPUS" "$BASE_PY")
    fi
    if [[ -n "${MATRIX_CLIENT:-}" ]]; then
        if [[ "${MATRIX_FOCUS_ONLY:-0}" == 1 ]]; then
            "${client_launcher[@]}" "$MATRIX_CLIENT" profile "${MATRIX_MANIFEST:?}" "$round" --port "$port" --focus 64 2 --repeats 3 >"$round/profile.log"
        else
            matrix_args=()
            if (( index % 2 == 0 )); then
                matrix_args=(--reverse)
            fi
            "${client_launcher[@]}" "$MATRIX_CLIENT" run "${MATRIX_MANIFEST:?}" "$round" --port "$port" "${matrix_args[@]}" >"$round/matrix-progress.log"
        fi
    else
        for concurrency in 1 4; do
            auth=()
            if [[ -n "${PROFILE_CLIENT:-}" ]]; then
                auth=(-H "Authorization: Bearer $(cat "$round/admin")")
            fi
            curl -fsS -m10 "${auth[@]}" -X POST "http://127.0.0.1:$port/flush_cache" >"$round/flush-c$concurrency.txt"
            "${client_launcher[@]}" "$CLIENT" 2 "${BATCHES:-8}" "$port" "$concurrency" >"$round/c$concurrency.jsonl"
        done
    fi
    cat "$cpu_stat" >"$round/cpu-after.txt"
    if [[ -n "${MATRIX_CLIENT:-}" && "${MATRIX_SKIP_PROFILE:-0}" == 0 && "${MATRIX_FOCUS_ONLY:-0}" == 0 ]]; then
        if ! "${client_launcher[@]}" "$MATRIX_CLIENT" profile "$MATRIX_MANIFEST" "$round" --port "$port" >"$round/profile.log" 2>"$round/profile-errors.log"; then
            echo "Profiler failed for $round" >&2
        fi
    elif [[ -n "${PROFILE_CLIENT:-}" ]]; then
        printf '%s\n' "$worker" >"$round/pid"
        profile_args=()
        if [[ "${PROFILE_WITH_DEVICE:-0}" == 1 ]]; then
            profile_args=(--with-device --flush-cache)
        fi
        "$BASE_PY" "$PROFILE_CLIENT" --port "$port" --directory "$round" "${profile_args[@]}" >"$round/profile.log"
    fi
    echo "Completed $round"
    stop_server
done
