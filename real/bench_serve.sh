#!/usr/bin/env bash
# 在容器内启动 vllm serve（A 基线，未改动的 main）。
#
#   MODEL=/models/Qwen/Qwen3-4B bash /ab/real/bench_serve.sh
#   VARIANT=A EXTRA=(--additional-config '{"ascend_scheduler_config":{"enabled":false}}') bash /ab/real/bench_serve.sh
#   S0=1 bash /ab/real/bench_serve.sh                       # S0 分环节打点：经 real/s0_tracer.py 启动，不改 vllm-ascend
#   NUMA_NODE=3 bash /ab/real/bench_serve.sh                # S1：vLLM 自带的 --numa-bind-nodes，引擎和 worker 绑到节点 3（NPU 所在节点）
#
# 日志落到 /ab/real/out/serve_<VARIANT>_<时间>.log；等日志出现 "Application startup complete" 再跑 bench_client.sh。
# S0=1 时每步记录落到 /ab/real/out/s0_<VARIANT>_<时间>/（s0_*.csv + .summary.md/.json），服务日志里每 100 步有一行 [s0-tracer]。
# 故意保持最小参数：TP=1、固定 seed、限制并发上限、固定上下文长度。不要加 --enable-prefix-caching 之类会改变主机路径的开关。
set -euo pipefail
MODEL=${MODEL:?请设置 MODEL=<模型目录，内网里用本地路径，不要用 HF 名>}
VARIANT=${VARIANT:-A}
PORT=${PORT:-8000}
S0=${S0:-0}
NUMA_NODE=${NUMA_NODE:-}
OUT=/ab/real/out
mkdir -p "$OUT"
EXTRA=${EXTRA:-}
LOG="$OUT/serve_${VARIANT}$( [ "$S0" = 1 ] && echo _s0 )$( [ -n "$NUMA_NODE" ] && echo "_numa${NUMA_NODE}" )_$(date +%Y%m%d_%H%M%S).log"
NUMA_ARGS=()
if [ -n "$NUMA_NODE" ]; then
  command -v numactl >/dev/null || { echo "!! 容器里没有 numactl：vLLM 的 --numa-bind-nodes 靠它生效，没装就不要开（外网构建镜像时装上 numactl）"; exit 2; }
  NUMA_ARGS=(--numa-bind-nodes "$NUMA_NODE")
  echo "NUMA：引擎 + worker 绑到节点 $NUMA_NODE（vLLM 自带 --numa-bind-nodes；要求 NPU 确实挂在这个节点，看 survey 里每张卡的 numa_node）"
fi

echo "模型：$MODEL"
[ -f "$MODEL/config.json" ] || { echo "!! $MODEL 下没有 config.json"; exit 2; }
python3 - "$MODEL" <<'EOF'
import json, sys
c = json.load(open(sys.argv[1] + "/config.json"))
print(f"  架构 {c.get('architectures')}  层数 {c.get('num_hidden_layers')}  hidden {c.get('hidden_size')}  "
      f"头 Q/KV {c.get('num_attention_heads')}/{c.get('num_key_value_heads')}  head_dim {c.get('head_dim')}  dtype {c.get('torch_dtype')}")
EOF
echo "日志：$LOG"
echo "启动中（加载权重 + 捕获 FULL 图，首次可能要几分钟）……"

SERVE_ARGS=(serve "$MODEL"
  --served-model-name bench-model
  --tensor-parallel-size 1
  --max-model-len 4096
  --max-num-seqs 64
  --gpu-memory-utilization 0.85
  --seed 920
  --port "$PORT"
  "${NUMA_ARGS[@]}")
if [ "$S0" = "1" ]; then
  export S0_TRACE_DIR="$OUT/s0_${VARIANT}_$(date +%Y%m%d_%H%M%S)"
  mkdir -p "$S0_TRACE_DIR"
  echo "S0 打点：开，逐步记录 → $S0_TRACE_DIR"
  # shellcheck disable=SC2086
  exec python3 /ab/real/s0_tracer.py launch "${SERVE_ARGS[@]}" $EXTRA > "$LOG" 2>&1
fi
# shellcheck disable=SC2086
exec vllm "${SERVE_ARGS[@]}" $EXTRA > "$LOG" 2>&1
