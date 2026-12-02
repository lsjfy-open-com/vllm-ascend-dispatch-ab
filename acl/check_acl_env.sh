#!/usr/bin/env bash
# 有卡的鲲鹏 920 上、跑 ACL 后端之前的环境自检。**只读**：不加载驱动、不初始化设备、不改任何配置。
# 输出写到 dispatch_ab_mock/results/acl_env.txt，和结果一起回传。
set -uo pipefail
HERE=$(cd "$(dirname "$0")" && pwd)
ROOT=$(cd "$HERE/.." && pwd)
PKG="$ROOT/dispatch_ab_mock"
mkdir -p "$PKG/results"
OUT="$PKG/results/acl_env.txt"
FAIL=0
line() { printf '%s\n' "$*"; }
hdr() { line; line "== $*"; }
note() { line "  $*"; }
bad() { note "!! $*"; FAIL=$((FAIL + 1)); }

{
hdr "基本信息"
note "主机 $(hostname)  时间 $(date '+%F %T')"
note "内核 $(uname -srm)"
if [ -r /etc/os-release ]; then note "系统 $(. /etc/os-release && echo "${PRETTY_NAME:-unknown}")"; fi
note "当前用户 $(id -un) uid=$(id -u)  组=$(id -Gn)"

hdr "Python（需要 ≥ 3.10：main 源码用了 dataclass(slots=True)）"
PY=$(command -v python3 || true)
if [ -z "$PY" ]; then bad "没有 python3"; else
  PYV=$(python3 -c 'import sys; print("%d.%d.%d" % sys.version_info[:3])' 2>/dev/null || echo "无法执行")
  note "$PY → $PYV"
  python3 -c 'import sys; sys.exit(0 if sys.version_info >= (3, 10) else 1)' 2>/dev/null || bad "Python $PYV < 3.10：不能跑 run_ab.py（探测脚本本身可以跑）"
fi

hdr "CPU / NUMA"
if command -v lscpu >/dev/null 2>&1; then
  lscpu | grep -E '^(Architecture|BIOS Model name|Model name|Socket\(s\)|NUMA node\(s\)|NUMA node[0-9]+ CPU\(s\)|Core\(s\) per socket|Thread\(s\) per core)' | sed 's/^/  /'
else
  note "没有 lscpu"
fi
note "loadavg $(cat /proc/loadavg 2>/dev/null || echo NA)"

hdr "NPU 硬件 / 驱动 / CANN（只读文件与查询命令）"
DEV=$(ls /dev/davinci* /dev/davinci_manager /dev/devmm_svm /dev/hisi_hdc 2>/dev/null | tr '\n' ' ')
[ -n "$DEV" ] && note "设备节点 $DEV" || bad "没有 /dev/davinci* 设备节点：没有卡、驱动没装，或容器没挂进来（容器需要 --device）"
for f in /usr/local/Ascend/driver/version.info /usr/local/Ascend/driver/version.cfg; do
  [ -r "$f" ] && { note "驱动 $f："; sed 's/^/      /' "$f"; }
done
for f in /usr/local/Ascend/ascend-toolkit/latest/version.cfg /usr/local/Ascend/cann/latest/version.cfg; do
  [ -r "$f" ] && { note "CANN $f："; grep -E '^(version|ascend_toolkit_version)' "$f" | sed 's/^/      /'; }
done
[ -d /usr/local/Ascend/ascend-toolkit/latest ] || [ -d /usr/local/Ascend/cann/latest ] || bad "没有 /usr/local/Ascend/ascend-toolkit/latest 或 /usr/local/Ascend/cann/latest：没装 CANN 工具包（只有 driver 也能试：acl_probe.py 会再去 driver/lib64 找库）"
if command -v npu-smi >/dev/null 2>&1; then
  note "npu-smi info（只读查询，不占用设备）："
  npu-smi info 2>&1 | sed 's/^/      /' | head -40
else
  note "没有 npu-smi"
fi

hdr "环境变量"
for v in ASCEND_HOME_PATH ASCEND_TOOLKIT_HOME ASCEND_OPP_PATH LD_LIBRARY_PATH LD_PRELOAD ACL_DEVICE_ID AB_ACL_BACKEND; do
  eval "val=\${$v-}"
  [ -n "$val" ] && note "$v=$val" || note "$v=（未设置）"
done
if [ -n "${LD_PRELOAD:-}" ]; then bad "设置了 LD_PRELOAD：可能有 CPU 侧算子库（如 libtiklt_opencl.so）劫持调用，先 unset 再跑"; fi

hdr "ACL 运行时库（只找文件，不加载）"
python3 - "$PKG" <<'PY' 2>&1 | sed 's/^/  /'
import sys
from pathlib import Path
sys.dont_write_bytecode = True
sys.path.insert(0, sys.argv[1])
import acl_backend
found = False
for path, why in acl_backend.library_candidates():
    if Path(path).is_file():
        print(f"找到  {path}  [{why}]")
        found = True
if not found:
    print("!! 一个都没找到（libacl_rt.so / libascendcl.so）。看上面列过的路径：CANN 没装、容器里没挂 /usr/local/Ascend，或 LD_LIBRARY_PATH 没带")
    sys.exit(1)
PY
[ "${PIPESTATUS[0]}" -eq 0 ] || FAIL=$((FAIL + 1))

hdr "脚本自检（不碰设备）"
for s in "$PKG/acl_backend.py" "$ROOT/acl/acl_probe.py" "$ROOT/acl/e2e_probe.py" "$ROOT/tools/compare_text_report.py"; do
  if python3 "$s" --selftest > "$PKG/results/.selftest.log" 2>&1; then
    note "$(tail -1 "$PKG/results/.selftest.log")  ← $s"
  else
    bad "$s --selftest 失败，末尾："; tail -5 "$PKG/results/.selftest.log" | sed 's/^/      /'
  fi
done
# B 补丁覆盖层的自检要打真的 patch 文件：没有 patch 命令时跳过（不是错误，E2E-H 第 3 步用不到这台机器也可以）
if command -v patch >/dev/null 2>&1 && command -v diff >/dev/null 2>&1; then
  if python3 "$ROOT/acl/patch_overlay.py" --selftest > "$PKG/results/.selftest.log" 2>&1; then
    note "$(tail -1 "$PKG/results/.selftest.log")  ← acl/patch_overlay.py"
  else
    bad "acl/patch_overlay.py --selftest 失败，末尾："; tail -5 "$PKG/results/.selftest.log" | sed 's/^/      /'
  fi
else
  note "acl/patch_overlay.py --selftest 跳过：没有 patch / diff 命令（做 B 补丁覆盖层前需要 yum install patch diffutils）"
fi
rm -f "$PKG/results/.selftest.log"

hdr "结论"
if [ "$FAIL" -eq 0 ]; then
  line "== ACL 自检通过：可以跑 bash acl/run_acl.sh"
else
  line "== ACL 自检未通过（$FAIL 项）。探测脚本仍可试一次：python3 acl/acl_probe.py（没有卡 / 没有库会以退出码 2 结束）"
fi
} 2>&1 | tee "$OUT"
exit $FAIL
