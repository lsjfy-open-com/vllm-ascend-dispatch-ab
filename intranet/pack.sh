#!/usr/bin/env bash
# 把 dispatch_ab_mock/results/ 下的产物打成一个 tar.gz 并生成 sha256，打印回传清单。
# run_all.sh 最后会自动调用；手写了 results/agent_report.md 之后再调一次即可把它带进包里。
set -euo pipefail
HERE=$(cd "$(dirname "$0")" && pwd)
ROOT=$(cd "$HERE/.." && pwd)
RESULTS="$ROOT/dispatch_ab_mock/results"
STAMP=$(date +%Y%m%d_%H%M%S)
HOSTTAG=$(hostname -s 2>/dev/null || hostname | cut -d. -f1)
PREFIX=""
{ grep -q "开发模式" "$RESULTS"/ab_*.md 2>/dev/null || grep -rq "开发模式" "$RESULTS"/numa_runs/ab_*.md "$RESULTS"/acl_runs/ab_*.md "$RESULTS"/acl_numa_runs/ab_*.md 2>/dev/null; } && PREFIX="DEVMODE_"
BUNDLE="$RESULTS/bundle_${PREFIX}${HOSTTAG}_${STAMP}"
FILES=$(cd "$RESULTS" && ls | grep -E "^(ab_.*\.(json|md|paired\.csv)|numa_.*\.(md|json)|numa_plan\.txt|numa_runs|acl_capabilities\.json|acl_probe\.txt|acl_env\.txt|acl_numa_plan\.txt|acl_runs|acl_numa_runs|host_env\.txt|check_env\.txt|cpu_plan\.txt|run_all\.log|perf_.*\.csv|perf\.log|agent_report\.md|report_text\.txt|npu_host_survey_.*\.txt)$" || true)
[ -z "$FILES" ] && { echo "results/ 下没有可打包的产物"; exit 1; }
echo "### 打包"
tar czf "$BUNDLE.tar.gz" -C "$RESULTS" $FILES
(cd "$RESULTS" && { sha256sum "$(basename "$BUNDLE").tar.gz" 2>/dev/null || shasum -a 256 "$(basename "$BUNDLE").tar.gz"; } > "$BUNDLE.tar.gz.sha256")
echo "打包完成：$BUNDLE.tar.gz ($(du -h "$BUNDLE.tar.gz" | cut -f1))"
echo
echo "### 回传清单（把这两个文件拷出来即可）"
echo "  $BUNDLE.tar.gz"
echo "  $BUNDLE.tar.gz.sha256"
echo
echo "包内文件："
tar tzf "$BUNDLE.tar.gz" | sed 's/^/  /'
