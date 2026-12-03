#!/usr/bin/env bash
# patches/v0.23.0 的本机自检：拷贝 A → 按文件名顺序每个补丁 `patch -p1 --dry-run` → 真打上 → 用 --source-dir 加载这份 B → 与 A 等价核对 + 计时对比。
# 不碰卡、不改 source_v0.23.0/（那是 A，不可手改）；全部在临时目录里做，退出时删掉。
# 没有 patch 命令的机器请用 `python3 acl/patch_overlay.py --selftest`，它会把内置应用器和 patch 的结果逐字节比较。
#
#   bash patches/v0.23.0/selftest.sh            # 需要 Python >= 3.10
#   DEV=1 bash patches/v0.23.0/selftest.sh      # 开发模式：允许 Python 3.9（数字不可汇报）
#
# 第 5 步是补丁 120 的专项核对（回移 main #15579：每层算键、键变了才重新查 workspace）。
# 第 6 步是补丁 210 / 211（本仓库提出的优化原型，⑤ FIA v1 分支的参数模板）的专项核对：36 次算子调用的 kwargs 逐项与 A 相同、
#   c8 量化分支、元数据键每步重新判断、重新捕获图后模板重建（三种情形）。
# 退出码：0 全部通过；1 任一补丁打不上 / 留下 .rej / 等价核对不通过 / --source-dir 加载失败 / 120、210 / 211 专项核对不通过。
set -euo pipefail
HERE=$(cd "$(dirname "$0")" && pwd)
ROOT=$(cd "$HERE/../.." && pwd)
SRC="$ROOT/dispatch_ab_mock/source_v0.23.0"
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT
DEVARG=()
if [ "${DEV:-0}" = "1" ]; then export ALLOW_PY39=1; DEVARG+=(--dev-py39); echo "!!! DEV=1：开发模式，数字不可汇报"; fi
PY=python3
"$PY" - "${ALLOW_PY39:-0}" <<'EOF' || exit 2
import sys
if sys.version_info < (3, 10) and not (len(sys.argv) > 1 and sys.argv[1] == "1"):
    sys.exit("需要 Python >= 3.10；只是验证脚本请加 DEV=1")
EOF

echo "== 1/6 校验 A（source_v0.23.0/ 的 sha256）并拷贝到 $TMP"
"$PY" "$ROOT/dispatch_ab_mock/src_v023.py" --verify | tail -1
cp -R "$SRC/vllm_ascend" "$TMP/vllm_ascend"

echo "== 2/6 按文件名顺序：每个补丁先 patch -p1 --dry-run，再真打上（211 以 210 打上之后的文件为基准，所以必须按顺序、打一个验一个）"
for p in "$HERE"/*.patch; do
  (cd "$TMP" && patch -p1 --dry-run < "$p" >/dev/null) && echo "  dry-run 通过：$(basename "$p")" || { echo "  !! dry-run 失败：$(basename "$p")"; exit 1; }
  (cd "$TMP" && patch -p1 -N -r - < "$p" >/dev/null) || { echo "  !! 打不上：$(basename "$p")"; exit 1; }   # -r -：拒绝项写到 stdout 而不是 .rej
  echo "  已打：$(basename "$p")"
done
find "$TMP/vllm_ascend" -name "*.orig" -delete
if find "$TMP/vllm_ascend" -name "*.rej" | grep -q .; then echo "  !! 留下了 .rej 文件"; find "$TMP/vllm_ascend" -name "*.rej"; exit 1; fi
for m in AB-110 AB-120 AB-210 AB-211; do
  grep -q "\[$m\]" "$TMP/vllm_ascend/attention/attention_v1.py" || { echo "  !! 标记缺失：[$m]"; exit 1; }
done
echo "  四个标记都在：[AB-110] [AB-120] [AB-210] [AB-211]"
grep -q "pin_memory().to(self.device" "$TMP/vllm_ascend/attention/attention_v1.py" && { echo "  !! 原来的 pin_memory().to(device) 还在"; exit 1; } || echo "  原来的 pin_memory().to(device) 已不在"
# 120 必须是和 main #15579 一致的版本：每层算键（ws_key）、和上一次的键（step_ws_key）比较；旧的简化版（只在第一层查）不允许再出现
grep -q "step_ws_key" "$TMP/vllm_ascend/attention/attention_v1.py" && ! grep -q "if workspace is None:  # \[AB-120\]" "$TMP/vllm_ascend/attention/attention_v1.py" \
  && echo "  120 是 #15579 的键判断版本（step_ws_key / ws_key）" || { echo "  !! 120 不是 #15579 的键判断版本"; exit 1; }

echo "== 4/6 用 --source-dir 加载这份 B，和 A（vendored）比：等价核对 + 计时"
for op in fia pa; do
  "$PY" "$ROOT/acl/run_023_ab.py" --variant A --source vendored --op "$op" --batch 8 --rounds 3 --loops 50 --output "$TMP/out" "${DEVARG[@]}" | grep -E "^== |已写出"
  "$PY" "$ROOT/acl/run_023_ab.py" --variant A --source dir --source-dir "$TMP" --label B --op "$op" --batch 8 --rounds 3 --loops 50 --output "$TMP/out" "${DEVARG[@]}" | grep -E "^== |已写出"
  A=$(ls -t "$TMP"/out/ab023_*_A_"$op"_b8.json | head -1); B=$(ls -t "$TMP"/out/ab023_*_B_"$op"_b8.json | head -1)
  "$PY" "$ROOT/acl/run_023_ab.py" --compare "$A" "$B" | grep -E "等价核对|update A|对比结论"
done

echo "== 5/6 补丁 120 专项核对（回移 main #15579：每层算键，键变了才重新查 workspace）"
# A = vendored 原样，B = 上面打好补丁的 $TMP。三个用例：
#   ① 36 层键相同：每步 pa_get_workspace 计数 36 → 1，36 次 _npu_paged_attention 的 kwargs 逐项相同
#   ② 第 35 层 num_heads=16（其余 32）：那一层重新查询，计数 2（第 0、35 层）
#   ③ 特殊层在中间（第 5 层）：计数 3（第 0、5、6 层 —— #15579 只记住上一次的键，第 6 层要查回来）
if ! "$PY" - "$ROOT" "$TMP" "${ALLOW_PY39:-0}" <<'PY120'
import sys
from pathlib import Path
root, tmp, dev = Path(sys.argv[1]), Path(sys.argv[2]), sys.argv[3] == "1"
sys.path.insert(0, str(root / "acl"))
import run_023_ab as ab  # noqa: E402  设置好 sys.path、加载 mock_npu / run_ab / src_v023
import mock_npu  # noqa: E402

counts = mock_npu.Counts()
api_a, _, _ = ab.load_variant("A", "vendored", None, ab.DEFAULT_PATCHES, counts)
api_b, _, _ = ab.load_variant("A", "dir", tmp, ab.DEFAULT_PATCHES, counts)  # 已经打过补丁的目录：variant 只决定要不要再拷贝打补丁
ok = True
for name, odd, want_b in (("① 36 层键相同", None, 1), ("② 第 35 层 num_heads=16", (35, 16), 2), ("③ 特殊层在中间（第 5 层）", (5, 16), 3)):
    n_a, n_b, same, d = ab.workspace_check(counts, api_a, api_b, odd)
    good = n_a == 36 and n_b == want_b and same
    ok = ok and good
    print(f"  {'通过' if good else '不通过'}  {name}：pa_get_workspace A {n_a} → B {n_b}（预期 B {want_b}）；36 次 _npu_paged_attention 的 kwargs {'逐项相同' if same else '第 %s 层起不同' % d}")
sys.exit(0 if ok else 1)
PY120
then echo "  !! 补丁 120 专项核对不通过"; exit 1; fi

echo "== 6/6 补丁 210 / 211 专项核对（⑤ FIA v1 分支的参数模板：B = 上面打好全部补丁的 $TMP）"
# ① 两步 ⑤ FIA：每步 36 次算子调用、36 × begin / end / record，每次调用的 kwargs（张量形状 / dtype、标量、两个列表的内容、block_table）逐项与 A 相同
# ② 快路径取的是本步的列表和 block_table（第二步的值随步输入变化）
# ③ c8 量化分支（input_layout=BNSD + 5 个 antiquant 关键字）
# ④ 元数据键每步重新判断（层名第一步不在 attn_metadata 里、第二步在）
# ⑤ 重新捕获图：换成新的捕获参数（32 头 → 16 头）后模板重建，三种情形 —— 同一个 GraphParams 对象 + 新 workspace / 同一个对象 + 沿用旧 workspace / 换成新的对象
if ! "$PY" - "$ROOT" "$TMP" "${ALLOW_PY39:-0}" <<'PY210'
import sys
from pathlib import Path
root, tmp, dev = Path(sys.argv[1]), Path(sys.argv[2]), sys.argv[3] == "1"
sys.path.insert(0, str(root / "acl"))
import run_023_ab as ab  # noqa: E402  设置好 sys.path、加载 mock_npu / run_ab / src_v023
import mock_npu  # noqa: E402

counts = mock_npu.Counts()
api_a, _, _ = ab.load_variant("A", "vendored", None, ab.DEFAULT_PATCHES, counts)
api_b, _, _ = ab.load_variant("A", "dir", tmp, ab.DEFAULT_PATCHES, counts)  # 已经打过补丁的目录：variant 只决定要不要再拷贝打补丁
ok = True

def check(name, cond, detail=""):
    global ok
    ok = ok and bool(cond)
    print(f"  {'通过' if cond else '不通过'}  {name}" + (f"  ← {str(detail)[:300]}" if not cond and detail else ""))

r = ab.plan_check(counts, api_a, api_b)
check("① 两步 ⑤ FIA：每步 36 次算子调用，36 × begin / end / record，每次调用的 kwargs 逐项与 A 相同",
      r["kwargs_same"] and r["op_calls_a"] == r["op_calls_b"] == [36, 36] and r["crossings36"], r)
check("② 快路径取的是本步的列表和 block_table（第二步的值随步输入变化，且与 A 相同）", r["lists_follow_step"], r)
r = ab.plan_check(counts, api_a, api_b, c8=True)
check("③ c8 量化分支（input_layout=BNSD + 5 个 antiquant 关键字）：36 次调用的 kwargs 逐项与 A 相同", r["kwargs_same"] and r["crossings36"], r)
same, switched, n = ab.keyvary_check(counts, api_a, api_b)
check("④ 元数据键每步重新判断：层名第一步不在 attn_metadata 里、第二步在 → B 改用那个键下的元数据，kwargs 与 A 相同",
      same and switched and n == [36, 36], {"kwargs_same": same, "switched": switched, "calls": n})
for label, kw in (("同一个 GraphParams 对象 + 新 workspace", {}), ("同一个对象 + 沿用旧 workspace（只能靠 param 元组的身份发现）", {"keep_workspace": True}),
                  ("换成新的 GraphParams 对象", {"same_object": False})):
    fresh, changed, n = ab.recapture_check(counts, api_b, **kw)
    check(f"⑤ 重新捕获图（{label}）：模板重建，36 次调用用的都是新的 16 头张量", fresh and changed and n == [36, 36],
          {"fresh": fresh, "changed": changed, "calls": n})
sys.exit(0 if ok else 1)
PY210
then echo "  !! 补丁 210 / 211 专项核对不通过"; exit 1; fi
echo "patches/v0.23.0/selftest.sh：通过"
