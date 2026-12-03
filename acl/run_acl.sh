#!/usr/bin/env bash
# 有卡的鲲鹏 920 上一键：自检 → 探测 → 假后端基线 → 真实 ACL 后端跑默认矩阵（A/B/B+）→ 可选 NUMA 放置 → 文字汇报 → 打包。
#
#   bash acl/run_acl.sh                                   # 默认：default 矩阵、15 轮 × 200 步、再做 local / cross_socket 两个 NUMA 放置
#   NUMA=0 bash acl/run_acl.sh                            # 不做 NUMA 放置（占卡时间更短）
#   MATRIX=full ROUNDS=10 bash acl/run_acl.sh
#   ACL_PLACEMENTS="local same_socket cross_socket" bash acl/run_acl.sh   # 自己选放置类型（每类取拓扑里的第一个）
#   ACL_NPU_NODE=2 bash acl/run_acl.sh                     # 再加一个 npu_local 放置：核与内存都在 NPU 所在的 NUMA 节点
#   DEV=1 bash acl/run_acl.sh                              # 仅开发：允许 Python 3.9，结果不可汇报
#   ACL_TOUCH_DEVICE=1 bash acl/run_acl.sh                 # 卡没有被别人的服务占用时才加：允许在卡上建上下文、做 KB 级拷贝
#
# 卡被别人的推理服务占用时（默认）：全程不 aclrtSetDevice、不申请设备内存。探测只做到"库能加载、aclInit、读到设备数"，
# 第 4、5 步（真实 ACL 后端）跳过，只出 count-only 和 acl-fake 的结果。
# 加了 ACL_TOUCH_DEVICE=1 时，在卡上做的事只有：一个上下文、1 MB 设备内存、一条流、三个事件、KB 级 H2D 拷贝和事件操作，
# 不跑任何 kernel、不加载算子库、不碰模型、不改驱动。
set -euo pipefail
HERE=$(cd "$(dirname "$0")" && pwd)
ROOT=$(cd "$HERE/.." && pwd)
# 开头打印一行仓库版本（tools/repo_version.py 读根目录 VERSION）；找不到时打印"仓库版本：未知"并继续
if [ -f "$ROOT/tools/repo_version.py" ] && v=$(python3 "$ROOT/tools/repo_version.py" 2>/dev/null) && [ -n "$v" ]; then echo "$v"; else echo "仓库版本：未知"; fi
PKG="$ROOT/dispatch_ab_mock"
RESULTS="$PKG/results"
MATRIX=${MATRIX:-default}
ROUNDS=${ROUNDS:-15}
LOOPS=${LOOPS:-200}
NUMA=${NUMA:-1}
TOUCH=${ACL_TOUCH_DEVICE:-0}
TOUCH_ARG=()
ACL_PLACEMENTS=${ACL_PLACEMENTS:-local cross_socket}
DEV=${DEV:-0}
EXTRA=()
PREFIX=""
if [ "$DEV" = "1" ]; then export ALLOW_PY39=1; EXTRA+=(--dev-py39); PREFIX="DEVMODE_"; echo "!!! DEV=1：开发模式，结果不可用于汇报"; fi

mkdir -p "$RESULTS"
CAP="$RESULTS/acl_capabilities.json"

echo "### 1/6 环境自检（只读）"
bash "$HERE/check_acl_env.sh" || echo "!! 自检有未通过项，继续尝试探测；探测会给出最终结论"

echo
if [ "$TOUCH" = "1" ]; then
  echo "### 2/6 ACL 能力探测 + 单价（约 1 分钟；在卡上建一个上下文、1 MB 设备内存、KB 级拷贝）"
  TOUCH_ARG=(--touch-device)
else
  echo "### 2/6 ACL 能力探测（不碰卡：库能加载、aclInit、读设备数；不做 aclrtSetDevice）"
fi
set +e
python3 "$HERE/acl_probe.py" "${TOUCH_ARG[@]+"${TOUCH_ARG[@]}"}" --output "$CAP" 2>&1 | tee "$RESULTS/acl_probe.txt"
RC=${PIPESTATUS[0]}
set -e
if [ "$RC" -ne 0 ]; then
  echo "!! 探测未通过（退出码 $RC）。按 acl/AGENT_TASK.md 第 7 节的故障对照处理，把 $RESULTS/acl_probe.txt 与 $CAP 一起回传。不跑后面的步骤。"
  exit "$RC"
fi

echo
echo "### 3/6 假后端基线（acl-fake：同机、同注入逻辑、不碰驱动；用于扣除注入逻辑本身的 Python 开销）"
RUNS="$RESULTS/acl_runs"
mkdir -p "$RUNS"
LOG="$RUNS/fake_auto.log"
if ( cd "$PKG" && python3 run_ab.py --acl-backend fake --placement-kind auto --matrix "$MATRIX" --rounds "$ROUNDS" --loops "$LOOPS" \
     ${EXTRA[@]+"${EXTRA[@]}"} --output "$RUNS" ) > "$LOG" 2>&1; then
  grep -E "组通过" "$LOG" | sed 's/^/      /'
else
  echo "!! 假后端基线失败，日志末尾："; tail -8 "$LOG" | sed 's/^/      /'; exit 1
fi

if [ "$TOUCH" != "1" ]; then
  echo
  echo "### 4/6、5/6 真实 ACL 后端 + NUMA 放置：跳过（没有 ACL_TOUCH_DEVICE=1，不在卡上建上下文）"
else
echo
echo "### 4/6 真实 ACL 后端（acl-h2d：矩阵 $MATRIX，$ROUNDS 轮 × $LOOPS 步，变体 A/B/B+）"
LOG="$RUNS/acl_h2d_auto.log"
START=$(date +%s)
if ( cd "$PKG" && python3 run_ab.py --acl-backend "$CAP" --placement-kind auto --matrix "$MATRIX" --rounds "$ROUNDS" --loops "$LOOPS" \
     ${EXTRA[@]+"${EXTRA[@]}"} --output "$RUNS" ) > "$LOG" 2>&1; then
  grep -E "组通过" "$LOG" | sed 's/^/      /'
  grep -E "mock=acl-h2d|探测文件|本次共发" "$LOG" | sed 's/^/      /'
else
  echo "!! 真实 ACL 后端失败，日志末尾："; tail -12 "$LOG" | sed 's/^/      /'; exit 1
fi
echo "      耗时 $(( $(date +%s) - START )) s"

echo
echo "### 5/6 NUMA 放置（每个方案一个独立进程；锁页主机内存随进程的内存策略落在指定节点）"
NRUNS="$RESULTS/acl_numa_runs"
rm -rf "$NRUNS"; mkdir -p "$NRUNS"
if [ "$NUMA" = "1" ] && [ -n "$ACL_PLACEMENTS" ]; then
  PLAN=$(python3 "$ROOT/intranet/numa_plan.py" --plan-out "$RESULTS/acl_numa_plan.txt" 2>/dev/null || true)
  # ACL_NPU_NODE=N：NPU 所在的 NUMA 节点号（npu-smi info -t topo 或 /sys/bus/pci/devices/<BDF>/numa_node，只读）。
  # 给了就在它旁边加一个 npu_local 放置：核和内存都放在 NPU 所在节点。H2D 的锁页内存在哪个节点对 PCIe / NUMA 距离最敏感。
  if [ -n "${ACL_NPU_NODE:-}" ]; then
    cpu=$(lscpu -p=CPU,NODE 2>/dev/null | grep -v '^#' | awk -F, -v n="$ACL_NPU_NODE" '$2==n {print $1; exit}')
    [ -n "$cpu" ] && PLAN="$PLAN"$'\n'"npu_local;$cpu;$ACL_NPU_NODE;核与内存都在 NPU 所在节点 $ACL_NPU_NODE" || echo "      !! 节点 $ACL_NPU_NODE 上找不到 CPU，忽略 ACL_NPU_NODE"
  fi
  N=0; FAILED=0
  for kind in $ACL_PLACEMENTS; do
    line=$(grep -E "^$kind;" <<<"$PLAN" | head -1 || true)
    if [ -z "$line" ]; then echo "      -- 拓扑里没有 $kind 方案，跳过"; continue; fi
    IFS=';' read -r _ cpu mem _note <<<"$line"
    N=$((N + 1))
    LOG="$NRUNS/acl_h2d_${kind}_c${cpu:-x}_m${mem:-x}.log"
    echo "--- [$N] $kind  cpu=${cpu:--} mem=${mem:--}"
    ARGS=(); [ -n "$cpu" ] && ARGS+=(--cpu "$cpu"); [ -n "$mem" ] && ARGS+=(--membind "$mem")
    if ( cd "$PKG" && python3 run_ab.py --acl-backend "$CAP" --placement-kind "$kind" ${ARGS[@]+"${ARGS[@]}"} --matrix "$MATRIX" --rounds "$ROUNDS" --loops "$LOOPS" \
         ${EXTRA[@]+"${EXTRA[@]}"} --output "$NRUNS" ) > "$LOG" 2>&1; then
      grep -E "组通过" "$LOG" | sed 's/^/      /'
    else
      FAILED=$((FAILED + 1)); echo "      !! 失败，日志末尾："; tail -8 "$LOG" | sed 's/^/      /'
    fi
  done
  echo "共 $N 个放置方案，失败 $FAILED 个"
else
  echo "跳过（NUMA=0 或 ACL_PLACEMENTS 为空）"
fi
fi

echo
echo "### 6/6 文字汇报 + 打包"
bash "$ROOT/intranet/report_text.sh"
bash "$ROOT/intranet/pack.sh"
echo
echo "完成。文字汇报里的 acl= 应为 acl-h2d，aclp| 行应有 probe、auto、以及各 NUMA 放置的整步 µs。"
