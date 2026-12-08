#!/bin/bash
# Same as serve.sh but with the recommended production graph config:
# prefill also captured (FULL_AND_PIECEWISE), capture sizes covering 16/64/256,
# async scheduling left at its default (on). Interpreter still comes from TEST_PY.
set -eu
prefix=$(dirname "$(dirname "$TEST_PY")")
export LD_LIBRARY_PATH="$prefix/lib:${LD_LIBRARY_PATH:-}"
cd /data/kp1207
exec "$TEST_PY" -m vllm.entrypoints.cli.main serve "$BENCH_MODEL" \
    --served-model-name research-model --host 127.0.0.1 --port 18881 \
    --tensor-parallel-size 1 --seed 42 --max-model-len 1024 --max-num-seqs 4 \
    --max-num-batched-tokens 512 --gpu-memory-utilization 0.5 --language-model-only \
    --no-enable-prefix-caching --additional-config '{"enable_cpu_binding":false}' \
    --compilation-config '{"cudagraph_mode":"FULL_AND_PIECEWISE","cudagraph_capture_sizes":[1,2,4,16,64,256]}'
