#!/usr/bin/env bash
# 在 Docker 容器里拉起指定镜像跑 dispatch_ab_mock/run_ab.py 和 acl/run_023.sh（vllm-ascend 0.23.0 ⑤ 老路径 A/B），结果落到 ci-results/<镜像名>/。
# GitHub Actions 调用；本地有 docker 时也能直接跑：ci/ci_run.sh openeuler/openeuler:24.03-lts full
#
# 退出码：0 = 跑完或"预期内的不可用"（镜像拉不到、架构不符、Python 太旧被脚本拒绝）；其他 = 脚本本身出错，或容器里 run_023.sh 的等价核对不通过。
#
# run_023.sh 这一步（run023）：仓库整个挂到容器的 /ab，QUICK=1 跑一遍补丁集合 base / 210 / 211；QUICK 因为环境以外的原因失败时回退到
#   SETS="base 210 211" ROUNDS=3 LOOPS=50 再跑一次。容器里没有 patch 命令时 run_023.sh 自动用 acl/patch_overlay.py 的内置应用器打补丁（不再是"预期内的不可用"）；
#   Python < 3.10（22.03）仍是"预期内的不可用"：记进 env.txt 的 status，不让任务失败。
#   结果：report023.md = 各集合 B 的 Markdown 汇总；report023.txt = 文字汇报的 0.23 说明行 + r023| 行（一行一个夹具一个集合，带 set= / allocA= / allocB=）。
set -u
IMAGE=${1:?用法: ci/ci.sh <image> [matrix] [额外参数]}
MATRIX=${2:-full}
EXTRA=${3:-}
ROOT=$(cd "$(dirname "$0")/.." && pwd)
TAG=$(echo "$IMAGE" | tr '/:' '__')
OUT="$ROOT/ci-results/$(uname -m)/$TAG"   # x86_64 与 aarch64 的结果分目录，互不覆盖
RESULTS="$ROOT/dispatch_ab_mock/results"
mkdir -p "$OUT" "$RESULTS"
rm -f "$RESULTS"/ab_* "$RESULTS"/ab023_*

# run023：见文件开头的说明。$1 = 记状态用的前缀（run_ab.py 正常跑完之后调用时为空；Python 太旧提前退出时为 RUN_AB_PY_TOO_OLD_, 两个状态都留下）。
run023() {
  local tag=${1:-} how=quick rc=0
  echo "## 容器内 run_023.sh（vllm-ascend 0.23.0 ⑤ 老路径 A/B，补丁集合 base / 210 / 211）" >> "$OUT/env.txt"
  set +e
  if [ "${AB_CI_R023:-quick}" = full ]; then
    # 手动触发时选 full：A / B 交替 3 轮，每轮 4 × 60 步，n=3，用于出正式数字（约多 5 分钟）
    how=full
    docker run --rm -v "$ROOT":/ab -w /ab "$IMAGE" sh -c 'SETS="base 210 211" ROUNDS=4 LOOPS=60 AB_REPEATS=3 bash acl/run_023.sh' > "$OUT/run023.log" 2>&1
  else
    docker run --rm -v "$ROOT":/ab -w /ab "$IMAGE" sh -c 'QUICK=1 bash acl/run_023.sh' > "$OUT/run023.log" 2>&1
  fi
  rc=$?
  set -e
  if [ "$rc" -ne 0 ]; then
    if grep -q "需要 Python >= 3.10" "$OUT/run023.log"; then
      echo "${tag}status: RUN023_PY_TOO_OLD" >> "$OUT/env.txt"; echo "容器里的 python3 低于 3.10，run_023.sh 按设计拒绝运行"; rm -f "$OUT/run023.log"; return 0
    fi
    # 环境以外的原因（等价核对、计数、脚本）：按约定回退到显式参数再跑一次
    how=fallback
    echo "QUICK=1 没有通过（rc=$rc），回退到 SETS="base 210 211" ROUNDS=3 LOOPS=50" >> "$OUT/env.txt"
    set +e
    docker run --rm -v "$ROOT":/ab -w /ab "$IMAGE" sh -c 'SETS="base 210 211" ROUNDS=3 LOOPS=50 bash acl/run_023.sh' > "$OUT/run023-fallback.log" 2>&1
    rc=$?
    set -e
  fi
  if ls "$RESULTS"/ab023_*_B_*.md >/dev/null 2>&1 && [ -f "$RESULTS/report_text.txt" ]; then
    cat "$RESULTS"/ab023_*_B_*.md > "$OUT/report023.md"
    grep -E "^(# 0.23|r023\|)" "$RESULTS/report_text.txt" > "$OUT/report023.txt" || true
  fi
  rm -f "$RESULTS"/ab023_*
  if [ "$rc" -ne 0 ] || [ ! -s "$OUT/report023.txt" ]; then
    echo "${tag}status: RUN023_FAILED rc=$rc ($how)" >> "$OUT/env.txt"
    echo "容器里的 run_023.sh（$how）没有通过，rc=$rc："
    tail -30 "$OUT/run023.log" 2>/dev/null; tail -30 "$OUT/run023-fallback.log" 2>/dev/null
    return 1
  fi
  rm -f "$OUT"/run023*.log
  echo "${tag}status: RUN023_OK ($how)" >> "$OUT/env.txt"
  grep -c "^r023|" "$OUT/report023.txt" | sed 's/^/r023 行数：/'
}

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
  run023 RUN_AB_PY_TOO_OLD_    # 同一个容器里的 run_023.sh 也会因 Python 版本拒绝：留下它的状态（预期 RUN023_PY_TOO_OLD）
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
run023
