#!/usr/bin/env bash
# 用 vllm-ascend 镜像起一个测试容器，把本仓库挂进去。不挂卡、不改镜像、不联网。
#
#   IMAGE=<镜像名:标签> bash acl/run_container_023.sh                      # 进 bash（交互）
#   IMAGE=... CMD="bash /ab/acl/run_acl.sh" bash acl/run_container_023.sh  # 直接跑一条命令，跑完容器就删
#   IMAGE=... ASCEND=1 CMD="python3 /ab/acl/acl_probe.py" bash acl/run_container_023.sh
#                                                                          # 只读挂驱动库（让 ACL 运行时库能加载）；仍然不挂设备
#   NAME=vllm-ab-023 bash acl/run_container_023.sh                        # 固定容器名，便于另开终端 docker exec
#
# 它做了什么、没做什么：
#   做：--entrypoint bash 覆盖镜像自带的入口；把仓库挂到 /ab（可写，结果写回 dispatch_ab_mock/results/）；
#       --network none（内网也不需要联网）；--cpus / --memory 可选限制资源，避免挤到同机的其他服务。
#   不做：不挂 /dev/davinci*、/dev/davinci_manager、不 --privileged、不改驱动。容器里看不到卡，别人的推理服务不受影响。
#   ASCEND=1 时只多挂两样只读文件：驱动的 lib64 目录和 version.info。这是"加载 ACL 库、aclInit、读设备数"所需的；
#         没有设备节点，aclrtSetDevice 会失败，这是预期（我们本来也不碰卡）。
#
# 常用变量（都可不设）：
#   IMAGE   镜像，必填
#   NAME    容器名，默认 vllm-ab-<标签>
#   CMD     不设就进交互 bash
#   ASCEND  1 = 只读挂驱动库并设 LD_LIBRARY_PATH / ASCEND 环境变量
#   CPUS    传给 --cpus，例如 8；MEM 传给 --memory，例如 32g
#   RM      默认 --rm（退出即删）；要保留容器写 RM=0
set -uo pipefail
HERE=$(cd "$(dirname "$0")" && pwd)
ROOT=$(cd "$HERE/.." && pwd)
IMAGE=${IMAGE:?请设置 IMAGE=<镜像名:标签>（先运行 IMAGE=... bash acl/inspect_image.sh 确认镜像可用）}
TAG=${IMAGE//[:\/]/_}
NAME=${NAME:-vllm-ab-$TAG}
ASCEND=${ASCEND:-0}
RM=${RM:-1}
CMD=${CMD:-}

command -v docker >/dev/null || { echo "!! 没有 docker"; exit 1; }
docker image inspect "$IMAGE" >/dev/null 2>&1 || { echo "!! 镜像不存在：$IMAGE"; exit 1; }
if docker ps -a --format '{{.Names}}' | grep -qx "$NAME"; then
  echo "!! 已有同名容器 $NAME。换 NAME=…，或先 docker rm -f $NAME"; exit 1
fi

ARGS=(--name "$NAME" --network none -v "$ROOT:/ab" -w /ab)
[ "$RM" = "1" ] && ARGS+=(--rm)
[ -t 0 ] && [ -z "$CMD" ] && ARGS+=(-it)
[ -n "${CPUS:-}" ] && ARGS+=(--cpus "$CPUS")
[ -n "${MEM:-}" ] && ARGS+=(--memory "$MEM")
if [ "$ASCEND" = "1" ]; then
  [ -d /usr/local/Ascend/driver/lib64 ] || { echo "!! 宿主机没有 /usr/local/Ascend/driver/lib64：ASCEND=1 需要驱动目录"; exit 1; }
  ARGS+=(-v /usr/local/Ascend/driver/lib64:/usr/local/Ascend/driver/lib64:ro)
  [ -f /usr/local/Ascend/driver/version.info ] && ARGS+=(-v /usr/local/Ascend/driver/version.info:/usr/local/Ascend/driver/version.info:ro)
  ARGS+=(-e LD_LIBRARY_PATH=/usr/local/Ascend/driver/lib64:/usr/local/Ascend/driver/lib64/common:/usr/local/Ascend/driver/lib64/driver:/usr/local/Ascend/driver/lib64/drv/lib64:${LD_LIBRARY_PATH:-}
         -e ASCEND_DRIVER_ROOT=/usr/local/Ascend/driver)
fi

echo "镜像 $IMAGE → 容器 $NAME；仓库挂载在 /ab；不挂卡、不联网${ASCEND:+；只读挂驱动库（不挂设备节点）}"
if [ -n "$CMD" ]; then
  docker run "${ARGS[@]}" --entrypoint bash "$IMAGE" -c "$CMD"
else
  docker run "${ARGS[@]}" --entrypoint bash "$IMAGE"
fi
