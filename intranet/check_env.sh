#!/usr/bin/env bash
# 内网环境自检。只读。Python < 3.10 时退出码 1（测试跑不了）；其他问题只警告。
set -u
BANNER=${BANNER:-}
echo "== 时间：$(date '+%Y-%m-%dT%H:%M:%S%z')"
echo "== 是否在容器内：$([ -f /.dockerenv ] && echo 是 || echo 否)   hostname=$(hostname)"
echo
echo "== Python"
if command -v python3 >/dev/null 2>&1; then
  python3 - <<'EOF'
import os, sys
v = sys.version_info
print(f"python3 = {sys.version.split()[0]}  ({sys.executable})")
print("绑核支持 =", "是" if hasattr(os, "sched_setaffinity") else "否")
if hasattr(os, "sched_getaffinity"):
    a = sorted(os.sched_getaffinity(0))
    print(f"允许的 CPU = {len(a)} 个：{a[0]}-{a[-1]}" + ("" if len(a) == a[-1] - a[0] + 1 else f"（不连续，共 {len(a)} 个）"))
if v < (3, 10):
    print("!! 需要 Python >= 3.10：main 源码用了 dataclass(slots=True)")
    if os.environ.get("ALLOW_PY39") != "1":
        sys.exit(1)
    print("!! ALLOW_PY39=1：开发模式，结果不可用于汇报")
EOF
  RC=$?
  [ $RC -ne 0 ] && { echo; echo "环境不满足：请换 python3 >= 3.10 的镜像或环境后重试。"; exit 1; }
  [ -n "$BANNER" ] && echo "$BANNER"
else
  echo "!! 没有 python3"; exit 1
fi
echo
echo "== CPU 与拓扑"
grep -m1 -E "^(model name|Model)" /proc/cpuinfo 2>/dev/null || grep -m1 "^CPU implementer" /proc/cpuinfo 2>/dev/null
grep -m1 "^CPU part" /proc/cpuinfo 2>/dev/null
echo "逻辑核：$(grep -c '^processor' /proc/cpuinfo 2>/dev/null)"
command -v lscpu >/dev/null 2>&1 && lscpu | grep -E "^(Architecture|CPU\(s\)|NUMA node\(s\)|Socket\(s\)|Thread|Core|NUMA node[0-9]+ CPU|Model name|BIOS Model name)" | sed 's/^/  /' || echo "  无 lscpu"
command -v numactl >/dev/null 2>&1 && numactl -H | grep -E "available|^(  0|  1|  2|  3|  4|  5|  6|  7|  8|  9| 10| 11| 12| 13| 14| 15):" | sed 's/^/  /' || echo "  无 numactl（不影响测试）"
echo
echo "== 当前负载（应接近空闲）"
cat /proc/loadavg 2>/dev/null | sed 's/^/  loadavg: /'
echo "  运行中的 CPU 密集进程数（D/R 状态）：$(ps -eo stat= 2>/dev/null | grep -c '^[DR]')"
GOV=$(cat /sys/devices/system/cpu/cpu0/cpufreq/scaling_governor 2>/dev/null)
[ -n "$GOV" ] && echo "  cpufreq governor(cpu0) = $GOV  当前频率 = $(cat /sys/devices/system/cpu/cpu0/cpufreq/scaling_cur_freq 2>/dev/null) kHz" || echo "  无 cpufreq（服务器通常定频，正常）"
echo
echo "== perf（可选，用于 cycles / instructions 计数）"
if command -v perf >/dev/null 2>&1; then
  P=$(cat /proc/sys/kernel/perf_event_paranoid 2>/dev/null)
  echo "  perf 版本：$(perf --version 2>/dev/null)   perf_event_paranoid=$P"
  if perf stat -e cycles -x, true 2>/dev/null | grep -q "^ *[0-9]"; then
    echo "  能计数 cycles：是"
  else
    echo "  能计数 cycles：否（容器内常见；需要 CAP_PERFMON 或宿主机上跑。跳过 perf 不影响主测试）"
  fi
else
  echo "  无 perf（跳过 perf 不影响主测试）"
fi
echo
echo "== 自检通过"
