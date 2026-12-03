#!/usr/bin/env bash
# CI 的 "ACL 后端脚本自检"步骤的正文（workflow 里只负责调用它）。无卡 runner 上：编译、各自检、无卡时按设计退出 2 / 1 的检查。
# 失败时把带执行轨迹的末尾若干行追加到 $GITHUB_STEP_SUMMARY，这样不用下载完整日志也能从 API 看到失败原因。
# 本机也能跑：bash ci/host_selftest.sh（需要 Python >= 3.10；本机 3.9 传 DEV=1 时 run_023_ab.py 的自检加 --dev-py39）。
set -euo pipefail
cd "$(dirname "$0")/.."
LOG=${LOG:-/tmp/host_selftest.log}
rc=0
"${BASH:-bash}" -e -x "$(dirname "$0")/host_selftest_body.sh" > "$LOG" 2>&1 || rc=$?   # -e：和原来 workflow 的 run: | 一样，任一命令失败即停
if [ "$rc" -ne 0 ] && [ -n "${GITHUB_STEP_SUMMARY:-}" ]; then
  { echo; echo '## ACL 后端脚本自检：失败（末尾 60 行，带 + 的是执行到的命令）'; echo; echo '```'; tail -60 "$LOG" | cut -c1-400; echo '```'; } >> "$GITHUB_STEP_SUMMARY"
fi
# 同时留一份到 ci-results/<架构>/host_selftest.log（随"结果提交回仓库"进仓库；令牌没有下载日志的权限，靠它看失败原因）
RES="$PWD/ci-results/$(uname -m)/host_selftest.log"; mkdir -p "$(dirname "$RES")"
if [ "$rc" -ne 0 ]; then
  { echo "ACL 后端脚本自检：不通过（rc=$rc）。末尾 80 行，带 + 的是执行到的命令："; echo; tail -80 "$LOG" | cut -c1-400; } > "$RES"
  echo '!! ACL 后端脚本自检没有通过，末尾日志：' >&2; tail -40 "$LOG" | cut -c1-400 >&2
else
  echo "ACL 后端脚本自检：通过" > "$RES"
fi
exit "$rc"
