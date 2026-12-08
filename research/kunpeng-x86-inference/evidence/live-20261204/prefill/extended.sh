#!/bin/bash
set -eu
exec taskset -c "$BENCH_CPU_SET" vllm serve "$BENCH_MODEL" --served-model-name research-model --host 127.0.0.1 --port 18881 --tensor-parallel-size 1 --seed 42 --max-model-len 1024 --max-num-seqs 4 --max-num-batched-tokens 512 --gpu-memory-utilization 0.5 --language-model-only --no-enable-prefix-caching --async-scheduling --additional-config '{"enable_cpu_binding":false}' --compilation-config '{"cudagraph_mode":"FULL_AND_PIECEWISE","cudagraph_capture_sizes":[1,2,4,16,64,128,256,512]}' "$@"
