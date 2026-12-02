#!/usr/bin/env bash
# 真机（有 NPU 的宿主机）只读摸底。不装东西、不改配置、不启动任何服务。
# 用法：bash real/survey_npu_host.sh > npu_host_survey.txt 2>&1     （root 最好；非 root 也能跑，部分项会显示"不可用"）
# 把整个输出文件交回。它决定：用哪个 Dockerfile、驱动版本够不够、镜像架构、磁盘放不放得下。
set -u
LIMIT=${LIMIT:-120}
command -v timeout >/dev/null 2>&1 || timeout() { shift; "$@"; }   # 极简环境没有 timeout 时直接执行
sec() { echo; echo "===== $1 ====="; }
run() { echo "\$ $*"; timeout 30 "$@" 2>&1 | head -n "$LIMIT"; local rc=${PIPESTATUS[0]}; [ "$rc" -eq 124 ] && echo "(超时 30s)"; return 0; }
runsh() { echo "\$ $1"; eval "timeout 30 $1" 2>&1 | head -n "$LIMIT"; return 0; }

sec "基本信息"
echo "时间：$(date '+%Y-%m-%dT%H:%M:%S%z')"
echo "主机：$(hostname)   容器内：$([ -f /.dockerenv ] && echo 是 || echo 否)   用户：$(id -un) (uid=$(id -u))"
run uname -a
echo "机器架构（决定镜像架构 x86_64 / aarch64）：$(uname -m)"
runsh "grep -E '^(NAME|VERSION|PRETTY_NAME|ID)=' /etc/os-release"

sec "CPU 与 NUMA（主机侧开销的测试对象）"
runsh "grep -m1 -E '^(model name|Model)' /proc/cpuinfo; grep -m1 '^CPU implementer' /proc/cpuinfo; grep -m1 '^CPU part' /proc/cpuinfo"
echo "逻辑核数：$(grep -c '^processor' /proc/cpuinfo 2>/dev/null)"
runsh "command -v lscpu >/dev/null && lscpu | grep -E '^(Architecture|CPU\(s\)|NUMA node\(s\)|Socket\(s\)|Core\(s\) per socket|Thread\(s\) per core|NUMA node[0-9]+ CPU|Model name|BIOS Model name|L3)'"
runsh "command -v numactl >/dev/null && numactl -H | head -40"
run cat /proc/loadavg

sec "内存与磁盘（镜像 + 模型 + 日志要放得下）"
runsh "free -g"
DOCKER_ROOT=$(docker info -f '{{.DockerRootDir}}' 2>/dev/null)
echo "docker 数据目录：${DOCKER_ROOT:-未知}"
runsh "df -h ${DOCKER_ROOT:-/var/lib/docker} / /home 2>/dev/null"

sec "NPU 设备节点"
runsh "ls -l /dev/davinci* /dev/davinci_manager /dev/devmm_svm /dev/hisi_hdc /dev/dcmi 2>&1"
runsh "ls -l /dev/ummu /dev/uburma 2>&1"

sec "npu-smi（型号、数量、健康、显存、驱动/固件版本）"
echo "npu-smi 路径：$(command -v npu-smi || ls /usr/local/bin/npu-smi 2>/dev/null || echo 未找到)"
run npu-smi info
run npu-smi info -m
echo "（下面两条在不同驱动版本上可能不支持，报错可忽略）"
run npu-smi info -t version -i 0
run npu-smi info -t board -i 0

echo
echo "每张 NPU 挂在哪个 NUMA 节点（真机绑核要绑到这个节点；厂商号 0x19e5 = 华为）："
for d in /sys/bus/pci/devices/*; do
  v=$(cat "$d/vendor" 2>/dev/null); [ "$v" = "0x19e5" ] || continue
  echo "  $(basename "$d")  class=$(cat "$d/class" 2>/dev/null)  numa_node=$(cat "$d/numa_node" 2>/dev/null)  $(cat "$d/vendor" "$d/device" 2>/dev/null | tr '\n' ' ')"
done
runsh "command -v lspci >/dev/null && lspci | grep -i -E 'huawei|19e5|accelerat|processing' | head -20"

sec "Ascend 驱动 / 固件 / 宿主机上的 CANN"
runsh "cat /usr/local/Ascend/driver/version.info 2>&1"
runsh "cat /etc/ascend_install.info 2>&1"
runsh "ls -l /usr/local/Ascend/ 2>&1"
runsh "ls -d /usr/local/Ascend/ascend-toolkit/* 2>&1 | head"
runsh "cat /usr/local/Ascend/ascend-toolkit/latest/version.cfg 2>&1 | head -20"
runsh "ls /usr/local/Ascend/driver/lib64 2>/dev/null | head -20"
runsh "rpm -qa 2>/dev/null | grep -i -E 'ascend|npu|dcmi|drv' | sort"

sec "Docker"
run docker version
runsh "docker info 2>/dev/null | grep -E 'Server Version|Storage Driver|Docker Root Dir|Runtimes|Default Runtime|Architecture|CPUs|Total Memory|Insecure'"
echo "Ascend Docker Runtime（决定起容器用哪种写法）："
runsh "docker info 2>/dev/null | grep -i ascend"
runsh "ls -d /usr/local/Ascend/Ascend-Docker-Runtime 2>&1"
runsh "systemctl is-active docker containerd 2>&1"
echo "已有的相关镜像："
runsh "docker images 2>/dev/null | grep -i -E 'REPOSITORY|cann|vllm|ascend|atlas' | head -20"
echo "正在运行的容器："
runsh "docker ps 2>&1 | head -10"
echo "已加载的镜像 tar（如果有）："
runsh "ls -lh /*.tar /*.tar.gz /root/*.tar* /home/*/*.tar* /data/*.tar* /opt/*.tar* 2>/dev/null | head"

sec "模型文件（内网里有没有已拷进来的模型）"
runsh "ls -lh /models /data/models /root/models /home/*/models 2>/dev/null | head -30"
runsh "find / -maxdepth 4 -name 'config.json' -path '*wen*' 2>/dev/null | head -10"

sec "内核与系统限制"
runsh "sysctl kernel.perf_event_paranoid kernel.numa_balancing kernel.sched_autogroup_enabled 2>&1"
runsh "cat /sys/devices/system/cpu/cpu0/cpufreq/scaling_governor 2>&1"
runsh "command -v perf && perf --version"
runsh "cat /proc/sys/kernel/shmmax 2>&1; df -h /dev/shm 2>&1"

echo
echo "===== 摸底结束：把本文件整个交回 ====="
