#!/usr/bin/env bash
# 内网一键执行：自检 → 采拓扑 → 自动选核 → 全矩阵 A/B → （可选）perf 计数 → 打包。
# 写完 results/agent_report.md 之后可以再单独跑 `bash intranet/pack.sh` 重新打包。
#
#   bash intranet/run_all.sh                          # 默认：全矩阵，15 轮，自动选 3 个核，perf 能用就跑
#   CPUS="0 32 64" bash intranet/run_all.sh           # 指定核
#   MATRIX=default ROUNDS=10 bash intranet/run_all.sh # 缩小规模
#   PERF=0 bash intranet/run_all.sh                   # 跳过 perf
#   DEV=1 bash intranet/run_all.sh                    # 仅开发用：允许 Python 3.9，包名带 DEVMODE_，结果不可汇报
#
# 结束后打印回传清单。所有产物在 dispatch_ab_mock/results/，打包成一个 tar.gz。
set -euo pipefail
HERE=$(cd "$(dirname "$0")" && pwd)
ROOT=$(cd "$HERE/.." && pwd)
# 开头打印一行仓库版本（tools/repo_version.py 读根目录 VERSION）；找不到时打印"仓库版本：未知"并继续
if [ -f "$ROOT/tools/repo_version.py" ] && v=$(python3 "$ROOT/tools/repo_version.py" 2>/dev/null) && [ -n "$v" ]; then echo "$v"; else echo "仓库版本：未知"; fi
PKG="$ROOT/dispatch_ab_mock"
RESULTS="$PKG/results"
MATRIX=${MATRIX:-full}
ROUNDS=${ROUNDS:-15}
LOOPS=${LOOPS:-200}
PERF=${PERF:-auto}
CPUS=${CPUS:-}
DEV=${DEV:-0}
EXTRA=()
PREFIX=""
if [ "$DEV" = "1" ]; then
  export ALLOW_PY39=1
  EXTRA+=(--dev-py39)
  PREFIX="DEVMODE_"
  echo "!!! DEV=1：开发模式，结果不可用于汇报"
fi

mkdir -p "$RESULTS"
echo "### 1/5 环境自检"
BANNER="!! DEV=1 开发模式：结果不可用于汇报" bash "$HERE/check_env.sh" | tee "$RESULTS/check_env.txt"

echo
echo "### 2/5 宿主机拓扑"
bash "$PKG/collect_env.sh"

echo
echo "### 3/5 选核"
if [ -n "$CPUS" ]; then
  python3 "$HERE/pick_cpus.py" --describe $CPUS --plan-out "$RESULTS/cpu_plan.txt"
  echo "使用指定的核：$CPUS"
else
  CPUS=$(python3 "$HERE/pick_cpus.py" --plan-out "$RESULTS/cpu_plan.txt")
  echo "自动选核：$CPUS"
fi
cat "$RESULTS/cpu_plan.txt"
CPU_ARGS=()
for c in $CPUS; do CPU_ARGS+=(--cpu "$c"); done

echo
echo "### 4/5 A/B 测试（矩阵 $MATRIX，$ROUNDS 轮 × $LOOPS 步，核：$CPUS）"
START=$(date +%s)
( cd "$PKG" && python3 run_ab.py "${CPU_ARGS[@]}" ${EXTRA[@]+"${EXTRA[@]}"} --matrix "$MATRIX" --rounds "$ROUNDS" --loops "$LOOPS" --output "$RESULTS" ) > "$RESULTS/run_all.log" 2>&1 || {
  echo "!! run_ab.py 失败，日志末尾："; tail -30 "$RESULTS/run_all.log"; exit 1; }
grep -E "组通过|已写出" "$RESULTS/run_all.log"
echo "耗时 $(( $(date +%s) - START )) s"

echo
echo "### 5/5 perf 计数（可选）"
if [ "$PERF" = "0" ]; then
  echo "PERF=0，跳过"
else
  PERF_CPUS=""
  for c in $CPUS; do PERF_CPUS="$PERF_CPUS $c"; done
  if [ -z "$PERF_CPUS" ]; then
    echo "平台不支持绑核，跳过 perf"
  else
    python3 "$HERE/perf_ab.py" --cpus $PERF_CPUS --output "$RESULTS/perf_$(hostname -s 2>/dev/null || hostname | cut -d. -f1).csv" 2>&1 | tee "$RESULTS/perf.log" || echo "!! perf 步骤出错（见 perf.log），主测试结果不受影响"
  fi
fi

bash "$HERE/pack.sh"
