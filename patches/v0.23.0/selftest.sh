#!/usr/bin/env bash
# patches/v0.23.0 的本机自检：拷贝 A → 每个补丁 `patch -p1 --dry-run` → 真打上 → 用 --source-dir 加载这份 B → 与 A 等价核对 + 计时对比。
# 不碰卡、不改 source_v0.23.0/（那是 A，不可手改）；全部在临时目录里做，退出时删掉。
#
#   bash patches/v0.23.0/selftest.sh            # 需要 Python >= 3.10
#   DEV=1 bash patches/v0.23.0/selftest.sh      # 开发模式：允许 Python 3.9（数字不可汇报）
#
# 第 5 步是补丁 120 的专项核对（回移 main #15579：每层算键、键变了才重新查 workspace）。
# 退出码：0 全部通过；1 任一补丁打不上 / 留下 .rej / 等价核对不通过 / --source-dir 加载失败 / 120 专项核对不通过。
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

echo "== 1/5 校验 A（source_v0.23.0/ 的 sha256）并拷贝到 $TMP"
"$PY" "$ROOT/dispatch_ab_mock/src_v023.py" --verify | tail -1
cp -R "$SRC/vllm_ascend" "$TMP/vllm_ascend"

echo "== 2/5 每个补丁 patch -p1 --dry-run"
for p in "$HERE"/*.patch; do
  (cd "$TMP" && patch -p1 --dry-run < "$p" >/dev/null) && echo "  dry-run 通过：$(basename "$p")" || { echo "  !! dry-run 失败：$(basename "$p")"; exit 1; }
done

echo "== 3/5 真打上（-r -：拒绝项写到 stdout 而不是 .rej；BSD patch 留下的 .orig 顺手删掉，A 的副本在临时目录里）"
for p in "$HERE"/*.patch; do
  (cd "$TMP" && patch -p1 -N -r - < "$p" >/dev/null) || { echo "  !! 打不上：$(basename "$p")"; exit 1; }
  echo "  已打：$(basename "$p")"
done
find "$TMP/vllm_ascend" -name "*.orig" -delete
if find "$TMP/vllm_ascend" -name "*.rej" | grep -q .; then echo "  !! 留下了 .rej 文件"; find "$TMP/vllm_ascend" -name "*.rej"; exit 1; fi
grep -q "AB-110" "$TMP/vllm_ascend/attention/attention_v1.py" && grep -q "AB-120" "$TMP/vllm_ascend/attention/attention_v1.py" \
  && echo "  两个标记都在：[AB-110] [AB-120]" || { echo "  !! 标记缺失"; exit 1; }
grep -q "pin_memory().to(self.device" "$TMP/vllm_ascend/attention/attention_v1.py" && { echo "  !! 原来的 pin_memory().to(device) 还在"; exit 1; } || echo "  原来的 pin_memory().to(device) 已不在"
# 120 必须是和 main #15579 一致的版本：每层算键（ws_key）、和上一次的键（step_ws_key）比较；旧的简化版（只在第一层查）不允许再出现
grep -q "step_ws_key" "$TMP/vllm_ascend/attention/attention_v1.py" && ! grep -q "if workspace is None:  # \[AB-120\]" "$TMP/vllm_ascend/attention/attention_v1.py" \
  && echo "  120 是 #15579 的键判断版本（step_ws_key / ws_key）" || { echo "  !! 120 不是 #15579 的键判断版本"; exit 1; }

echo "== 4/5 用 --source-dir 加载这份 B，和 A（vendored）比：等价核对 + 计时"
for op in fia pa; do
  "$PY" "$ROOT/acl/run_023_ab.py" --variant A --source vendored --op "$op" --batch 8 --rounds 3 --loops 50 --output "$TMP/out" "${DEVARG[@]}" | grep -E "^== |已写出"
  "$PY" "$ROOT/acl/run_023_ab.py" --variant A --source dir --source-dir "$TMP" --label B --op "$op" --batch 8 --rounds 3 --loops 50 --output "$TMP/out" "${DEVARG[@]}" | grep -E "^== |已写出"
  A=$(ls -t "$TMP"/out/ab023_*_A_"$op"_b8.json | head -1); B=$(ls -t "$TMP"/out/ab023_*_B_"$op"_b8.json | head -1)
  "$PY" "$ROOT/acl/run_023_ab.py" --compare "$A" "$B" | grep -E "等价核对|update A|对比结论"
done

echo "== 5/5 补丁 120 专项核对（回移 main #15579：每层算键，键变了才重新查 workspace）"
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
echo "patches/v0.23.0/selftest.sh：通过"
