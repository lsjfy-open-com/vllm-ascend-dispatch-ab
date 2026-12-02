#!/usr/bin/env bash
# 生成文字汇报：打印到屏幕，并存一份到 dispatch_ab_mock/results/report_text.txt（打包时一并带上）。
set -euo pipefail
HERE=$(cd "$(dirname "$0")" && pwd)
python3 "$HERE/report_text.py" | tee "$HERE/../dispatch_ab_mock/results/report_text.txt"
