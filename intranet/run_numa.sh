#!/usr/bin/env bash
# 内网一键（NUMA 版）：自检 → 拓扑 → 生成 NUMA 放置方案矩阵 → 每个方案一个独立进程跑 A/B → 合成对比报告 → 打包。
#
#   bash intranet/run_numa.sh                               # 默认：默认矩阵，15 轮
#   MATRIX=full ROUNDS=10 bash intranet/run_numa.sh
#   ONLY="local cross_socket" bash intranet/run_numa.sh    # 只跑某几类方案
#   DEV=1 bash intranet/run_numa.sh                         # 仅开发：允许 Python 3.9，结果不可汇报
#
# 为什么每个方案一个进程：内存策略（set_mempolicy）只影响它之后新分配的页。同一个进程里换方案，
# 第一个方案分配的堆和字节码会被后面的方案继续用，"内存绑到节点 M"就不成立了。
set -euo pipefail
HERE=$(cd "$(dirname "$0")" && pwd)
ROOT=$(cd "$HERE/.." && pwd)
PKG="$ROOT/dispatch_ab_mock"
RESULTS="$PKG/results"
MATRIX=${MATRIX:-default}
ROUNDS=${ROUNDS:-15}
LOOPS=${LOOPS:-200}
ONLY=${ONLY:-}
DEV=${DEV:-0}
EXTRA=()
PREFIX=""
if [ "$DEV" = "1" ]; then export ALLOW_PY39=1; EXTRA+=(--dev-py39); PREFIX="DEVMODE_"; echo "!!! DEV=1：开发模式，结果不可用于汇报"; fi

mkdir -p "$RESULTS"
echo "### 1/4 环境自检"
BANNER=${BANNER:-} bash "$HERE/check_env.sh" | tee "$RESULTS/check_env.txt"
bash "$PKG/collect_env.sh"

echo
echo "### 2/4 NUMA 放置方案"
RUNS="$RESULTS/numa_runs"
rm -rf "$RUNS"; mkdir -p "$RUNS"
PLAN=$(python3 "$HERE/numa_plan.py" --plan-out "$RESULTS/numa_plan.txt")
cat "$RESULTS/numa_plan.txt"

echo
echo "### 3/4 逐个方案运行（矩阵 $MATRIX，$ROUNDS 轮 × $LOOPS 步）"
START=$(date +%s); N=0; FAILED=0
while IFS=';' read -r kind cpu mem note; do
  [ -z "$kind" ] && continue
  if [ -n "$ONLY" ] && ! grep -qw "$kind" <<<"$ONLY"; then continue; fi
  N=$((N + 1))
  ARGS=(); [ -n "$cpu" ] && ARGS+=(--cpu "$cpu"); [ -n "$mem" ] && ARGS+=(--membind "$mem")
  LOG="$RUNS/${kind}_c${cpu:-x}_m${mem:-x}.log"
  echo "--- [$N] $kind  cpu=${cpu:--} mem=${mem:--}  $note"
  if ( cd "$PKG" && python3 run_ab.py ${ARGS[@]+"${ARGS[@]}"} ${EXTRA[@]+"${EXTRA[@]}"} --placement-kind "$kind" --matrix "$MATRIX" --rounds "$ROUNDS" --loops "$LOOPS" --output "$RUNS" ) > "$LOG" 2>&1; then
    grep -E "组通过" "$LOG" | sed 's/^/      /'
  else
    FAILED=$((FAILED + 1)); echo "      !! 失败，日志末尾："; tail -5 "$LOG" | sed 's/^/      /'
  fi
done <<<"$PLAN"
echo "共 $N 个方案，失败 $FAILED 个，耗时 $(( $(date +%s) - START )) s"
[ "$N" -eq 0 ] && { echo "!! 没有可跑的方案"; exit 1; }

echo
echo "### 4/4 合成 NUMA 对比报告"
STAMP=$(date +%Y%m%d_%H%M%S); HOSTTAG=$(hostname -s 2>/dev/null || hostname | cut -d. -f1)
REPORT="$RESULTS/numa_${PREFIX}${HOSTTAG}_${STAMP}"
python3 "$PKG/numa_report.py" "$RUNS" --plan "$RESULTS/numa_plan.txt" --json "$REPORT.json" > "$REPORT.md" || { echo "!! 报告合成失败"; exit 1; }
sed -n '1,200p' "$REPORT.md"
echo "已写出：$REPORT.md / $REPORT.json"
bash "$HERE/pack.sh"
