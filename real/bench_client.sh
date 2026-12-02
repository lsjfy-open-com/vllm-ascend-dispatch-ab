#!/usr/bin/env bash
# 在容器内对已启动的服务跑 vllm bench serve：先预热，再重复 REPEAT 轮。并发 8 和 16 各跑一遍。
#
#   bash /ab/real/bench_client.sh                 # 并发 8 和 16，各 3 轮 × 64 条
#   CONC=16 REPEAT=5 NUM=128 bash /ab/real/bench_client.sh
#
# 用 /v1/completions + 随机数据集 + --ignore-eos：输入输出长度固定，TPOT 干净，不受 Qwen3 思考模式影响。
# 结果 JSON 落在 /ab/real/out/bench_<VARIANT>_c<并发>_r<轮>.json；汇总打印在最后。
set -euo pipefail
VARIANT=${VARIANT:-A}
PORT=${PORT:-8000}
MODEL=${MODEL:?请设置 MODEL=<模型目录，和 bench_serve.sh 一致，用作 tokenizer>}
CONCS=${CONCS:-"8 16"}
REPEAT=${REPEAT:-3}
NUM=${NUM:-64}
IN=${IN:-1024}
OUTLEN=${OUTLEN:-256}
OUT=/ab/real/out
mkdir -p "$OUT"

WAITED=0
until curl -s -m 3 "http://127.0.0.1:$PORT/health" >/dev/null 2>&1; do
  sleep 5; WAITED=$((WAITED + 5))
  [ "$WAITED" -ge 600 ] && { echo "!! 服务 10 分钟内没就绪，看 serve 日志"; exit 2; }
done
echo "服务就绪。预热……"
vllm bench serve --backend openai --endpoint /v1/completions --base-url "http://127.0.0.1:$PORT" \
  --model bench-model --tokenizer "$MODEL" --dataset-name random \
  --random-input-len "$IN" --random-output-len "$OUTLEN" --num-prompts 16 --max-concurrency 8 \
  --ignore-eos --seed 920 > /dev/null 2>&1 || { echo "!! 预热请求失败，看 serve 日志"; exit 2; }

for c in $CONCS; do
  for r in $(seq 1 "$REPEAT"); do
    F="$OUT/bench_${VARIANT}_c${c}_r${r}.json"
    echo "--- 并发 $c 第 $r/$REPEAT 轮 → $F"
    vllm bench serve --backend openai --endpoint /v1/completions --base-url "http://127.0.0.1:$PORT" \
      --model bench-model --tokenizer "$MODEL" --dataset-name random \
      --random-input-len "$IN" --random-output-len "$OUTLEN" --num-prompts "$NUM" --max-concurrency "$c" \
      --ignore-eos --seed 920 \
      --percentile-metrics ttft,tpot,itl,e2el --metric-percentiles "50,95,99" \
      --save-result --result-dir "$OUT" --result-filename "$(basename "$F")" > "$OUT/bench_${VARIANT}_c${c}_r${r}.log" 2>&1 \
      || { echo "!! bench 失败，见 $OUT/bench_${VARIANT}_c${c}_r${r}.log"; exit 2; }
  done
done

echo
echo "=== 汇总（$VARIANT）==="
python3 - "$OUT" "$VARIANT" <<'EOF'
import glob, json, statistics, sys
out, variant = sys.argv[1], sys.argv[2]
rows = {}
for f in sorted(glob.glob(f"{out}/bench_{variant}_c*_r*.json")):
    d = json.load(open(f))
    c = int(f.rsplit("_c", 1)[1].split("_")[0])
    rows.setdefault(c, []).append((d.get("request_throughput", 0), d.get("mean_ttft_ms", 0), d.get("median_ttft_ms", 0),
                                   d.get("mean_tpot_ms", 0), d.get("p95_tpot_ms", 0), d.get("p99_tpot_ms", 0),
                                   d.get("median_itl_ms", 0), d.get("p99_itl_ms", 0), d.get("completed", 0)))
print(f"{'并发':>4} {'轮':>2} {'req/s':>8} {'TTFT中位':>9} {'TPOT均值':>9} {'TPOT P95':>9} {'TPOT P99':>9} {'ITL中位':>9} {'ITL P99':>9}  单位 ms")
for c, rs in sorted(rows.items()):
    cols = list(zip(*rs))
    print(f"{c:>4} {len(rs):>2} {statistics.mean(cols[0]):>8.2f} {statistics.mean(cols[2]):>9.2f} "
          f"{statistics.mean(cols[3]):>9.3f} {statistics.mean(cols[4]):>9.3f} {statistics.mean(cols[5]):>9.3f} "
          f"{statistics.mean(cols[6]):>9.3f} {statistics.mean(cols[7]):>9.3f}   completed={cols[8][0]}")
    for i, r in enumerate(rs, 1):
        print(f"       r{i}: TPOT均值 {r[3]:.3f}  P95 {r[4]:.3f}  P99 {r[5]:.3f}")
EOF
echo "结果文件在 $OUT/bench_${VARIANT}_c*.json"
