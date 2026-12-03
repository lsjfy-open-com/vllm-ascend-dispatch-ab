#!/usr/bin/env bash
# vllm-ascend v0.23.0 的 ⑤ 图参数更新老路径一键 A/B（NPU 调用全部 mock；不碰卡、不改容器里的安装文件）。
#
#   bash acl/run_023.sh                         # 本机 / CI：源码自动选 vendored（仓库里的 source_v0.23.0 = A），B = 它的副本 + patches/v0.23.0/*.patch
#   AB_SOURCE=installed bash acl/run_023.sh     # 容器：A = 装好的 vllm_ascend，B = acl/patch_b.sh 的覆盖层（build → verify → PYTHONPATH 前置）
#                                               #   AB_SOURCE 不设时自动判断：python3 能 import vllm_ascend → installed，否则 vendored（开头会打印用了哪一种）
#   DEV=1 bash acl/run_023.sh                   # 仅开发：允许 Python 3.9（结果不可汇报）
#   LAYERS=28 bash acl/run_023.sh                # 按测试模型的层数跑（Qwen3-0.6B 应为 28 层，以它的 config.json 为准）；默认 36（Qwen3-4B）
#   ROUNDS=15 LOOPS=200 bash acl/run_023.sh     # 每个进程的轮数 × 每轮步数（默认 15 × 200）
#   AB_REPEATS=3 bash acl/run_023.sh            # A / B 交替几轮（默认 2）：每一轮 A 一个进程、B 一个进程，各跑 ROUNDS 轮；每轮结束做一次等价核对
#   OPS="fia" BATCHES="8" bash acl/run_023.sh   # 只跑部分夹具（默认 FIA / PA × 8 / 16）
#   QUICK=1 bash acl/run_023.sh                 # 冒烟：1 轮交替 × 2 轮 × 20 步
#   SETS="base 210" bash acl/run_023.sh        # 补丁集合（patches/v0.23.0/sets.txt 里的一行），默认 "base 210 211"：每个集合各跑一遍
#                                               #   空白对照 → A → B 交替，结果文件名带 _set<集合名>，r023| 行带 set=<集合名>
#                                               #   base = 110 + 120（回移）；210 = base + 210（⑤ FIA 模板，每步 copy）；211 = base + 210 + 211（字典常驻，不 copy）
#                                               #   容器里（AB_SOURCE=installed）B 的覆盖层按集合分开：/ab/patched/v0.23.0-set-<集合名>
#   AB_RESULTS=/tmp/r bash acl/run_023.sh      # 结果目录（默认 dispatch_ab_mock/results；CI 容器里指到挂载的可写目录）
#   AB_PATCH_TOOL=python bash acl/run_023.sh   # 打补丁的工具：python = acl/patch_overlay.py 的内置应用器（纯标准库），external = patch 命令，auto = 有 patch 用 patch、
#                                               #   没有用内置的（默认）。开头会打印一行"打补丁工具：…"。vendored 和容器里（AB_SOURCE=installed）两条路径都用它
#
# 顺序：自检 → 每个补丁集合：空白对照（B 的流程、空集合 blank，标签 blank）→ 每个夹具 A → B 交替 AB_REPEATS 轮 → 每轮 --compare → 文字汇报。
# 结果：dispatch_ab_mock/results/ab023_<主机>_<时间>_<A|B|blank>_<op>_b<batch>_set<集合名>.json / .md；report_text.sh 把它们汇成 r023| 行。
# 退出码：0 全部通过；1 有不通过（等价核对、计数、脚本）；2 用法 / 环境错误。
set -uo pipefail
HERE=$(cd "$(dirname "$0")" && pwd)
ROOT=$(cd "$HERE/.." && pwd)
PKG="$ROOT/dispatch_ab_mock"
RESULTS=${AB_RESULTS:-$PKG/results}
SRC=${AB_SOURCE:-vendored}
ROUNDS=${ROUNDS:-15}
LAYERS=${LAYERS:-36}
LOOPS=${LOOPS:-200}
REPEATS=${AB_REPEATS:-2}
SETS=${SETS:-"base 210 211"}
NSETS=$(echo $SETS | wc -w | tr -d ' ')
OPS=${OPS:-"fia pa"}
BATCHES=${BATCHES:-"8 16"}
DEV=${DEV:-0}
QUICK=${QUICK:-0}
EXTRA=()
if [ "$QUICK" = "1" ]; then ROUNDS=2; LOOPS=20; REPEATS=1; fi
if [ "$DEV" = "1" ]; then
  export ALLOW_PY39=1; EXTRA+=(--dev-py39); echo "!!! DEV=1：开发模式（Python 3.9），结果不可用于汇报，只看趋势"
fi
PY=python3
VER=v0.23.0
mkdir -p "$RESULTS"
FAIL=0
A_JSON=(); B_JSON=()
SET_FAIL=()   # 每个集合通过与否，最后汇总

say() { printf '\n== %s\n' "$*"; }
note() { echo "  $*"; }
fail() { echo "  !! $*"; FAIL=1; }

# ---- 版本号 -------------------------------------------------------------------------------------
# 开头打印一行仓库版本（tools/repo_version.py 读根目录 VERSION）；找不到文件或脚本出错时打印"仓库版本：未知"并继续，不影响测试
if [ -f "$ROOT/tools/repo_version.py" ] && v=$("$PY" "$ROOT/tools/repo_version.py" 2>/dev/null) && [ -n "$v" ]; then echo "$v"; else echo "仓库版本：未知"; fi

# ---- 0. 环境 ------------------------------------------------------------------------------------

# 源码来源：AB_SOURCE 设了就用它；没设时自动判断 —— python3 能 import vllm_ascend 就用 installed（容器里），否则 vendored（本机 / CI）。
# 这一步只做 import，不碰卡；和下面的 Python 版本检查相互独立，先后顺序不影响结果。
if [ -z "${AB_SOURCE:-}" ]; then
  VA_VER=$("$PY" -c "import vllm_ascend; print(getattr(vllm_ascend, '__version__', '') or '')" 2>/dev/null)
  if [ -n "$VA_VER" ] && [ "${VA_VER#0.23.}" = "$VA_VER" ]; then
    # 装的是别的版本：补丁是按 v0.23.0 写的，不能打到它上面。改用仓库里的 0.23 源码副本，并且明说
    SRC=vendored; why="容器里装的 vllm_ascend 是 $VA_VER，不是 0.23，补丁不适用；改用仓库里的 source_v0.23.0"
  elif "$PY" -c "import vllm_ascend" >/dev/null 2>&1; then
    SRC=installed; why="python3 能 import vllm_ascend $VA_VER（容器里：A = 装好的 vllm_ascend，B = 覆盖层）"
  else
    SRC=vendored; why="python3 不能 import vllm_ascend（本机 / CI：A = 仓库里的 source_v0.23.0）"
  fi
  note "源码来源：$SRC（没有设 AB_SOURCE，自动判断：$why）"
else
  note "源码来源：$SRC（AB_SOURCE 指定）"
fi

case "$SRC" in
  vendored|installed) ;;
  *) echo "AB_SOURCE 只能是 vendored / installed（当前 $SRC）"; exit 2 ;;
esac
# 打补丁工具：有 patch 命令就用它，没有就用 acl/patch_overlay.py 的内置应用器（纯标准库，和 patch 的结果逐字节相同）；
# AB_PATCH_TOOL=python|external|auto 可强制（auto 是默认）。工具由 patch_overlay.py --print-patch-tool 解析，下面打印一行用了哪种。
if PATCH_TOOL=$("$PY" "$HERE/patch_overlay.py" --print-patch-tool 2>/dev/null); then
  # vendored 和 installed 两条路径都由 run_023_ab.py / patch_overlay.py 按同一个选择打补丁
  case "$PATCH_TOOL" in
    external) note "打补丁工具：patch 命令（源码来源 $SRC）" ;;
    python)   note "打补丁工具：内置应用器（没有 patch 命令；acl/patch_overlay.py 的 apply_unified_diff，纯标准库；源码来源 $SRC）" ;;
  esac
else
  echo "无法确定打补丁工具：AB_PATCH_TOOL 只能是 auto / external / python（当前 '${AB_PATCH_TOOL:-}'）"; exit 2
fi
"$PY" - "${ALLOW_PY39:-0}" <<'EOF' || exit 2
import sys
if sys.version_info < (3, 10) and not (len(sys.argv) > 1 and sys.argv[1] == "1"):
    sys.exit("需要 Python >= 3.10（0.23 源码的类体注解在 3.10+ 才能求值）；只是验证脚本请加 DEV=1")
EOF
if [ "$SRC" = "installed" ]; then
  "$PY" -c "import vllm_ascend, sys; print('  容器里的 vllm_ascend：' + vllm_ascend.__file__)" 2>/dev/null \
    || { echo "AB_SOURCE=installed 需要 sys.path 上有 vllm_ascend：本机没有安装，这一项只能在装了 vllm-ascend 0.23 的容器里跑"; exit 2; }
fi

# run_variant <A|B|blank> <op> <batch> <集合名> [额外参数…]：按源码来源决定 B 怎么起；集合名写进结果（set=<集合名>，文件名带 _set<集合名>）
run_variant() {
  local v=$1 op=$2 batch=$3 pset=$4; shift 4
  local label=$v
  [ "$v" = "blank" ] && label=blank
  local common=(--source "$SRC" --op "$op" --batch "$batch" --layers "$LAYERS" --rounds "$ROUNDS" --loops "$LOOPS" --output "$RESULTS"
                --patch-set "$pset" "${EXTRA[@]+"${EXTRA[@]}"}" "$@")
  if [ "$v" = "blank" ]; then
    # 空白对照 = B 的流程，但集合 blank 是空的（sets.txt 里 "blank="）：一个补丁都不打，数字应与 A 相同。
    # 以前的空白对照传的是当前集合，量的其实是 B；文字汇报里 blank 按算子 + 批大小 + 层数对齐，不按集合
    common[14]="--patch-set"; common[15]=blank
    "$PY" "$HERE/run_023_ab.py" --variant B --label blank --patches-dir "$ROOT/patches/$VER" "${common[@]}"
  elif [ "$v" = "B" ] && [ "$SRC" = "installed" ]; then
    # 容器：B 走覆盖层（拷贝 site-packages/vllm_ascend → 按集合打补丁（patch 命令或内置应用器）→ sha256 校验 → PYTHONPATH 前置），原装文件一个字节不动
    AB_PATCH_SET="$pset" bash "$HERE/patch_b.sh" run "$VER" "$PY" "$HERE/run_023_ab.py" --variant B "${common[@]}"
  else
    "$PY" "$HERE/run_023_ab.py" --variant "$v" "${common[@]}"
  fi
}

# latest_json <A|B|blank> <op> <batch> <集合名>：这个标签在这个集合下最近写出的一份 json
latest_json() {
  ls -t "$RESULTS"/ab023_*_"$1"_"$2"_b"$3"_set"$4".json 2>/dev/null | head -1
}

# ---- 1. 自检 ------------------------------------------------------------------------------------
say "1/4 自检：run_023_ab.py --selftest（vendored A / B / blank，FIA + PA，等价核对、计数、计时、json、r023| 行）"
if "$PY" "$HERE/run_023_ab.py" --selftest "${EXTRA[@]+"${EXTRA[@]}"}"; then note "自检通过"; else fail "自检不通过"; fi

# ---- 2–3. 每个补丁集合：空白对照 → A / B 交替 --------------------------------------------------------------------------------
n=0
for pset in $SETS; do
  n=$((n + 1))
  before=$FAIL
  say "[$n/$NSETS 集合 $pset] 2/4 空白对照（blank = B 的流程，但集合 blank 是空的；数字应与 A 相同）"
  for op in $OPS; do
    for batch in $BATCHES; do
      note "set=$pset  blank $op b$batch"
      run_variant blank "$op" "$batch" "$pset" | grep -E "^== |已写出" || fail "set=$pset blank $op b$batch 运行失败"
    done
  done

  say "[$n/$NSETS 集合 $pset] 3/4 A / B 交替 $REPEATS 轮（每轮每夹具：A 一个进程 → B 一个进程 → --compare 等价核对 + 时间对比）"
  for r in $(seq 1 "$REPEATS"); do
    for op in $OPS; do
      for batch in $BATCHES; do
        note "set=$pset  第 $r/$REPEATS 轮  $op b$batch  A"
        run_variant A "$op" "$batch" "$pset" | grep -E "^== |已写出" || { fail "set=$pset A $op b$batch 运行失败"; continue; }
        note "set=$pset  第 $r/$REPEATS 轮  $op b$batch  B"
        run_variant B "$op" "$batch" "$pset" | grep -E "^== |补丁|已写出" || { fail "set=$pset B $op b$batch 运行失败"; continue; }
        a=$(latest_json A "$op" "$batch" "$pset"); b=$(latest_json B "$op" "$batch" "$pset")
        if "$PY" "$HERE/run_023_ab.py" --compare "$a" "$b" | grep -vE "^A = |^B = |仓库版本"; then note "set=$pset 第 $r 轮 $op b$batch：等价核对通过"; else fail "set=$pset 第 $r 轮 $op b$batch：等价核对不通过"; fi
      done
    done
  done
  if [ "$FAIL" -eq "$before" ]; then SET_FAIL+=("$pset:通过"); else SET_FAIL+=("$pset:不通过"); fi
done

# ---- 4. 文字汇报 ----------------------------------------------------------------------------------
say "4/4 文字汇报（report_text.sh：ab023_*.json → r023| 行，按补丁集合分组）"
if AB_RESULTS="$RESULTS" bash "$ROOT/intranet/report_text.sh" | grep -E "^(r023\||# 0.23)"; then note "report_text.sh 完成"; else fail "report_text.sh 没有输出 r023| 行"; fi

echo
if [ "$FAIL" -eq 0 ]; then
  echo "run_023.sh：全部通过（集合 $(printf '%s ' "$SETS")| $REPEATS 轮 × $ROUNDS 轮 × $LOOPS 步；源码 $SRC）"
else
  echo "run_023.sh：有不通过项，见上面的 !! 行（各集合：${SET_FAIL[*]}）"
fi
exit "$FAIL"
