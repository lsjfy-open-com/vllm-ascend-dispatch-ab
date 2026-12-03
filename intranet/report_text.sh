#!/usr/bin/env bash
# 生成文字汇报：打印到屏幕，并存一份到 dispatch_ab_mock/results/report_text.txt（打包时一并带上）。
set -euo pipefail
HERE=$(cd "$(dirname "$0")" && pwd)
ROOT=$(cd "$HERE/.." && pwd)
# 开头打印一行仓库版本（tools/repo_version.py 读根目录 VERSION）；找不到时打印"仓库版本：未知"并继续
if [ -f "$ROOT/tools/repo_version.py" ] && v=$(python3 "$ROOT/tools/repo_version.py" 2>/dev/null) && [ -n "$v" ]; then echo "$v"; else echo "仓库版本：未知"; fi
mkdir -p "$HERE/../dispatch_ab_mock/results"
python3 "$HERE/report_text.py" | tee "$HERE/../dispatch_ab_mock/results/report_text.txt"
