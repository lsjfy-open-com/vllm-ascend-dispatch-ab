#!/bin/bash
# GDN host ledger. Usage: bash run.sh FIRST_CPU OUTPUT_DIR LOCAL_MODEL [TRIALS]
# Six independent server processes by default: plain / probe alternating, three each.
# Plain arm has no probe on PYTHONPATH and measures the probe's own overhead.
set -u
out=$2
model=$3
root=/data/kp1207/gdn-ledger
mkdir -p "$out"
export TEST_PY=/data/kp1207/isa1208/py-pgo/bin/python3.12 BENCH_MODEL="$model"
export LD_LIBRARY_PATH="/data/kp1207/isa1208/py-pgo/lib:${LD_LIBRARY_PATH:-}" HF_HUB_OFFLINE=1 TRANSFORMERS_OFFLINE=1
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 TOKENIZERS_PARALLELISM=false VLLM_WORKER_MULTIPROC_METHOD=spawn
export VLLM_CACHE_ROOT=/data/kp1207/isa1208/cache PYTHONDONTWRITEBYTECODE=1
basepath=${PYTHONPATH:-}
unset PYTHONPATH
for trial in ${4:-1-plain 2-probe 3-plain 4-probe 5-plain 6-probe}; do
    variant=${trial#*-}
    dir="$out/$trial"; trial=${trial%%-*}-$variant
    mkdir "$dir"
    export KP_GDN_PROBE_VARIANT=${variant#probe-}   # empty for the full probe
    variant=${variant%%-*}
    pp="${KP_OVERLAY:-/data/kp1207/original}:/data/kp1207:$basepath"
    probe=
    if [[ $variant == probe ]]; then pp="$root:$pp"; probe="$dir/gdn"; fi
    # one SSH line, no "vllm serve" text
    PYTHONPATH="$pp" KP_GDN_PROBE="$probe" BENCH_TRIAL_DIR="$dir" \
    /data/kp1207/lock_cpu_budget "$1" 8 /usr/local/python3.12.16/bin/python3.12 "$root/ledger_trial.py" \
        --port 18881 --input-len 64 --output-len 16 -- "$TEST_PY" -m vllm.entrypoints.cli.main serve "$BENCH_MODEL" \
        --served-model-name research-model --host 127.0.0.1 --port 18881 --tensor-parallel-size 1 --seed 42 \
        --max-model-len 1024 --max-num-seqs 4 --max-num-batched-tokens 512 --gpu-memory-utilization 0.5 \
        --language-model-only --no-enable-prefix-caching --additional-config '{"enable_cpu_binding":false}' \
        --compilation-config '{"cudagraph_mode":"FULL_AND_PIECEWISE","cudagraph_capture_sizes":[1,2,4,16,64,256]}' \
        > "$dir/run.log" 2>&1
    echo "$(date +%H:%M:%S) $trial exit=$? $(tail -1 "$dir/run.log" | cut -c1-70)" >> "$out/chain.log"
done
echo CHAIN_DONE >> "$out/chain.log"
