#!/usr/bin/env bash
# 在有 NPU 的宿主机上，用官方 docker run 参数起 vllm-ascend 容器，并挂上本仓库。
#
#   HW=a2   IMAGE=vllm-ascend-dev:main-28e99314 bash real/run_container.sh                 # 进 bash
#   HW=a2   IMAGE=... DEVICE=0 bash real/run_container.sh python3 /ab/real/verify_env.py  # 直接跑命令
#   HW=310p IMAGE=... RUNTIME=ascend bash real/run_container.sh                            # 装了 Ascend Docker Runtime 的简化写法
#   CPUS=0-31 MEMS=0 ...                                                                   # 绑到一路（S1 绑核用），默认不绑
#
# HW 按摸底结果选（npu-smi info 的型号）：
#   a2    = Atlas 800T/900/200T/300T/800I A2 等 910B 系列     设备：/dev/davinci0
#   a3    = Atlas 800T A3 / 900 A3 等                          设备：/dev/davinci0 + davinci1（一颗 NPU 是两个 DIE）
#   310p  = Atlas 300I Duo / Atlas 200I Pro
#   a5    = 950DT 系列（Atlas 850E / 650E / 850 / 650）
# 设备与挂载参数来自 vllm-ascend 官方文档 "without Ascend Docker Runtime" 一节（main，2026-12-02）。
set -euo pipefail
HW=${HW:?请设置 HW=a2|310p|a3|a5}
IMAGE=${IMAGE:?请设置 IMAGE=镜像名:标签}
DEVICE=${DEVICE:-0}
ROOT=$(cd "$(dirname "$0")/.." && pwd)
RUNTIME=${RUNTIME:-}
MODELS=${MODELS:-}
CACHE=${CACHE:-$HOME/.cache}
SHM=${SHM:-32g}
NAME=${NAME:-vllm-ascend-ab}

ARGS=(--name "$NAME" --shm-size="$SHM" --net=host
      -v "$ROOT:/ab" -v "$CACHE:/root/.cache"
      -e TASK_QUEUE_ENABLE="${TASK_QUEUE_ENABLE:-1}" -e OMP_NUM_THREADS="${OMP_NUM_THREADS:-1}")
[ -n "$MODELS" ] && ARGS+=(-v "$MODELS:/models")
[ -n "$CPUS" ] && ARGS+=(--cpuset-cpus="$CPUS")
[ -n "$MEMS" ] && ARGS+=(--cpuset-mems="$MEMS")

if [ "$RUNTIME" = "ascend" ]; then
  ARGS+=(-e ASCEND_VISIBLE_DEVICES="$DEVICE")
else
  case "$HW" in
    a2)
      ARGS+=(--device /dev/davinci0 --device /dev/davinci_manager --device /dev/devmm_svm --device /dev/hisi_hdc
             -v /usr/local/dcmi:/usr/local/dcmi -v /usr/local/bin/npu-smi:/usr/local/bin/npu-smi
             -v /usr/local/Ascend/driver/lib64/:/usr/local/Ascend/driver/lib64/
             -v /usr/local/Ascend/driver/version.info:/usr/local/Ascend/driver/version.info
             -v /etc/ascend_install.info:/etc/ascend_install.info) ;;
    a3)
      ARGS+=(--device /dev/davinci0 --device /dev/davinci1 --device /dev/davinci_manager --device /dev/devmm_svm --device /dev/hisi_hdc
             -v /usr/local/dcmi:/usr/local/dcmi -v /usr/local/bin/npu-smi:/usr/local/bin/npu-smi
             -v /usr/local/Ascend/driver/lib64/:/usr/local/Ascend/driver/lib64/
             -v /usr/local/Ascend/driver/version.info:/usr/local/Ascend/driver/version.info
             -v /etc/ascend_install.info:/etc/ascend_install.info) ;;
    310p)
      ARGS+=(--device /dev/davinci0 --device /dev/davinci_manager --device /dev/devmm_svm --device /dev/hisi_hdc
             -v /usr/local/dcmi:/usr/local/dcmi -v /usr/local/bin/npu-smi:/usr/local/bin/npu-smi
             -v /usr/local/Ascend/driver/lib64/:/usr/local/Ascend/driver/lib64/
             -v /usr/local/Ascend/driver/version.info:/usr/local/Ascend/driver/version.info
             -v /etc/ascend_install.info:/etc/ascend_install.info) ;;
    a5)
      ARGS+=(--device /dev/davinci0 --device /dev/davinci_manager --device /dev/hisi_hdc
             --device /dev/ummu --device /dev/uburma
             -v /usr/local/dcmi:/usr/local/dcmi -v /usr/local/bin/npu-smi:/usr/local/bin/npu-smi
             -v /usr/local/sbin:/usr/local/sbin
             -v /usr/local/Ascend/driver:/usr/local/Ascend/driver
             -v /etc/ascend_install.info:/etc/ascend_install.info) ;;
    *) echo "未知 HW=$HW"; exit 2 ;;
  esac
fi

docker rm -f "$NAME" >/dev/null 2>&1 || true
TTY=; [ -t 0 ] && [ -t 1 ] && TTY=-it
echo "docker run ${TTY:-} ${ARGS[*]} ${IMAGE} $*"
exec docker run $TTY "${ARGS[@]}" "$IMAGE" "$@"
