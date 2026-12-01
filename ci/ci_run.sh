#!/usr/bin/env bash
# 在 Docker 容器里拉起指定镜像跑 dispatch_ab_mock/run_ab.py，结果落到 ci-results/<镜像名>/。
# GitHub Actions 调用；本地有 docker 时也能直接跑：ci/ci_run.sh openeuler/openeuler:24.03-lts full
#
# 退出码：0 = 跑完或"预期内的不可用"（镜像拉不到、架构不符、Python 太旧被脚本拒绝）；其他 = 脚本本身出错。
set -u
IMAGE=${1:?用法: ci/ci.sh <image> [matrix] [额外参数]}
MATRIX=${2:-full}
EXTRA=${3:-}
ROOT=$(cd "$(dirname "$0")/.." && pwd)
TAG=$(echo "$IMAGE" | tr '/:' '__')
OUT="$ROOT/ci-results/$(uname -m)/$TAG"   # x86_64 与 aarch64 的结果分目录，互不覆盖
RESULTS="$ROOT/dispatch_ab_mock/results"
mkdir -p "$OUT" "$RESULTS"
rm -f "$RESULTS"/ab_*
{
  echo "image: $IMAGE"
  echo "date: $(date -Is)"
  echo "runner_kernel: $(uname -srm)"
  # x86 有 "model name"；aarch64 只有 implementer / part（鲲鹏 920 是 0x48 / 0xd01）
  echo "runner_cpu: $(grep -m1 -E '^(model name|Model)' /proc/cpuinfo 2>/dev/null | cut -d: -f2- | sed 's/^ //')"
  echo "runner_cpu_impl_part: $(grep -m1 '^CPU implementer' /proc/cpuinfo 2>/dev/null | cut -d: -f2 | sed 's/ //') / $(grep -m1 '^CPU part' /proc/cpuinfo 2>/dev/null | cut -d: -f2 | sed 's/ //')"
  echo "runner_arch: $(uname -m)"
  echo "runner_cpus: $(nproc 2>/dev/null)"
  echo "docker: $(docker version --format '{{.Server.Version}}' 2>/dev/null)"
} > "$OUT/env.txt"

if ! docker pull "$IMAGE" > "$OUT/pull.log" 2>&1; then
  echo "status: PULL_FAILED" >> "$OUT/env.txt"
  echo "镜像拉取失败：$IMAGE（见 pull.log）"
  exit 0
fi
rm -f "$OUT/pull.log"
# 镜像架构与 runner 不一致（且没有 qemu）时记状态而不是报错
IMG_ARCH=$(docker image inspect --format '{{.Architecture}}' "$IMAGE" 2>/dev/null)
case "$(uname -m)" in x86_64) RUNNER_ARCH=amd64 ;; aarch64) RUNNER_ARCH=arm64 ;; *) RUNNER_ARCH=$(uname -m) ;; esac
echo "image_arch: $IMG_ARCH" >> "$OUT/env.txt"
if [ "$IMG_ARCH" != "$RUNNER_ARCH" ]; then
  echo "status: ARCH_MISMATCH" >> "$OUT/env.txt"
  echo "镜像 $IMAGE 是 $IMG_ARCH，runner 是 $RUNNER_ARCH，跳过（没有 qemu）"
  exit 0
fi
{
  echo "## 容器内"
  docker run --rm "$IMAGE" sh -c 'head -4 /etc/os-release; python3 --version' 2>&1
} >> "$OUT/env.txt"

set +e
docker run --rm -v "$ROOT/dispatch_ab_mock":/work "$IMAGE" python3 /work/run_ab.py \
  --matrix "$MATRIX" --output /work/results $EXTRA > "$OUT/run.log" 2>&1
rc=$?
set -e
if grep -q "需要 Python >= 3.10" "$OUT/run.log"; then
  echo "status: PY_TOO_OLD" >> "$OUT/env.txt"
  echo "镜像 $IMAGE 的 python3 低于 3.10，脚本按设计拒绝运行（main 源码用了 dataclass(slots=True)）。"
  rm -f "$OUT/run.log"
  exit 0
fi
if [ "$rc" -ne 0 ]; then
  echo "status: RUN_FAILED rc=$rc" >> "$OUT/env.txt"
  tail -30 "$OUT/run.log"
  exit "$rc"
fi
mv "$RESULTS"/ab_*.md "$OUT/report.md"
mv "$RESULTS"/ab_*.json "$OUT/report.json"
rm -f "$OUT/run.log"
echo "status: OK" >> "$OUT/env.txt"
grep -n "组通过" "$OUT/report.md"
