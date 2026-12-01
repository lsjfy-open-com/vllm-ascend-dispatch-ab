#!/usr/bin/env bash
# 不 build 镜像，直接用本地任何带 python3(>=3.10) 的镜像跑。
#
# 用法：
#   IMAGE=openeuler/openeuler:24.03-lts CPUS=0-3 MEMS=0 ./run_docker.sh [run_ab.py 参数...]
# 例：
#   IMAGE=openEuler:24.03 CPUS=0-3 MEMS=0 ./run_docker.sh --cpu 0 --cpu 64 --matrix full
#
# CPUS / MEMS 对应 docker 的 --cpuset-cpus / --cpuset-mems；MEMS 填 CPUS 所在的 NUMA 节点编号（numactl -H 查）。
# --cpu 的编号必须是 CPUS 范围内的核。
set -euo pipefail
HERE=$(cd "$(dirname "$0")" && pwd)
IMAGE=${IMAGE:?请指定 IMAGE，例如 IMAGE=openeuler/openeuler:24.03-lts}
OPTS=()
[[ -n "${CPUS:-}" ]] && OPTS+=(--cpuset-cpus="$CPUS")
[[ -n "${MEMS:-}" ]] && OPTS+=(--cpuset-mems="$MEMS")
exec docker run --rm ${OPTS[@]+"${OPTS[@]}"} -v "$HERE":/work "$IMAGE" python3 /work/run_ab.py "$@"
