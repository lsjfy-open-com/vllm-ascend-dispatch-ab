#!/usr/bin/env bash
# 在宿主机上（容器外）采集硬件拓扑，结果追加到 results/host_env.txt。只读，不改任何配置。
# 鲲鹏 920：4 路 × 64 核，8 个 NUMA 节点。用它挑 --cpu：同一路里两个节点各取一核，跨路再取一核。
set -u
HERE=$(cd "$(dirname "$0")" && pwd)
OUT="$HERE/results/host_env.txt"
mkdir -p "$HERE/results"
{
  echo "# collected $(date '+%Y-%m-%dT%H:%M:%S%z')"
  echo "## uname -a"; uname -a
  echo "## /etc/os-release"; cat /etc/os-release 2>/dev/null
  echo "## lscpu"; lscpu 2>/dev/null
  echo "## lscpu -e=CPU,NODE,SOCKET,CORE,ONLINE"; lscpu -e=CPU,NODE,SOCKET,CORE,ONLINE 2>/dev/null
  echo "## numactl -H"; numactl -H 2>/dev/null || echo "numactl 不可用"
  echo "## /proc/cpuinfo (model / implementer / part 计数)"
  grep -E "^(model name|Model|CPU implementer|CPU part|CPU architecture)" /proc/cpuinfo 2>/dev/null | sort | uniq -c
  echo "## cpufreq governor (cpu0)"
  cat /sys/devices/system/cpu/cpu0/cpufreq/scaling_governor 2>/dev/null || echo "无 cpufreq"
  echo "## dmidecode -t processor (需要 root)"; dmidecode -t processor 2>/dev/null | grep -E "Socket Designation|Version|Core Count|Thread Count|Current Speed" || echo "无权限或无 dmidecode"
  echo "## docker"; docker --version 2>/dev/null; docker images --format '{{.Repository}}:{{.Tag}}  {{.ID}}  {{.Size}}' 2>/dev/null
  echo "## npu-smi info -t topo (若该机也有 NPU)"; npu-smi info -t topo 2>/dev/null || echo "无 npu-smi（纯 CPU 服务器，正常）"
} >> "$OUT" 2>&1
echo "已追加到 $OUT"
