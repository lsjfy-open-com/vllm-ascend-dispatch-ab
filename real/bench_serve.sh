#!/usr/bin/env bash
# 在容器内启动 vllm serve（A 基线，未改动的 main）。
#
#   MODEL=/models/Qwen/Qwen3-4B bash /ab/real/bench_serve.sh
#   VARIANT=A EXTRA=(--additional-config '{"ascend_scheduler_config":{"enabled":false}}') bash /ab/real/bench_serve.sh
#
# 日志落到 /ab/real/out/serve_<VARIANT>_<时间>.log；等日志出现 "Application startup complete" 再跑 bench_client.sh。
# 故意保持最小参数：TP=1、固定 seed、限制并发上限、固定上下文长度。不要加 --enable-prefix-caching 之类会改变主机路径的开关。
set -euo pipefail
MODEL=${MODEL:?请设置 MODEL=<模型目录，内网里用本地路径，不要用 HF 名>}
VARIANT=${VARIANT:-A}
PORT=${PORT:-8000}
OUT=/ab/real/out
mkdir -p "$OUT"
EXTRA=${EXTRA:-}
LOG="$OUT/serve_${VARIANT}_$(date +%Y%m%d_%H%M%S).log"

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

# shellcheck disable=SC2086
exec vllm serve "$MODEL" \
  --served-model-name bench-model \
  --tensor-parallel-size 1 \
  --max-model-len 4096 \
  --max-num-seqs 64 \
  --gpu-memory-utilization 0.85 \
  --seed 920 \
  --port "$PORT" \
  $EXTRA > "$LOG" 2>&1
