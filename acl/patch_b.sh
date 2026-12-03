#!/usr/bin/env bash
# B 测试的"覆盖层"一键脚本：不编译、不改容器里的安装文件，把 site-packages/vllm_ascend 拷到 /ab/patched/<版本>/，
# 打 patches/<版本>/*.patch，校验 sha256 清单，然后（可选）以 PYTHONPATH 前置的方式运行一条命令。
#
# 用法：
#   bash acl/patch_b.sh build  <版本>                 # 拷贝 → 打补丁 → 写清单 / diff；最后打印要 export 的 PYTHONPATH
#   bash acl/patch_b.sh verify <版本>                 # 重新算 A / B 清单，和 build 时存的比对；启动测试前跑一次
#   bash acl/patch_b.sh run    <版本> <命令…>          # 没有 B 就先 build → verify → PYTHONPATH=<B> exec <命令…>
#   bash acl/patch_b.sh export <版本>                 # 只打印 `export PYTHONPATH=…` 那一行（给 eval 用）
# 例：
#   bash acl/patch_b.sh build v0.23.0
#   bash acl/patch_b.sh run v0.23.0 python3 -c "import vllm_ascend, sys; print(vllm_ascend.__file__)"
#   eval "$(bash acl/patch_b.sh export v0.23.0)"
#
# 环境变量（都可不设）：
#   AB_OVERLAY_ROOT     B 的根目录，默认 /ab/patched（容器里应是一个可写目录；没有就指到 /tmp/patched）
#   AB_SITE_PACKAGES    A 所在的 site-packages；不设则用当前 python3 的 purelib。editable 安装（site-packages 里没有 vllm_ascend/）会自动找到源码目录，不用再设
#   AB_PATCH_OUT        清单 / diff / json 的输出目录，默认 acl/overlay_out/<版本>/
#   AB_PATCH_PYTHON     用来找 site-packages 的解释器，默认 python3
#   AB_PATCH_SET        补丁集合名（patches/<版本>/sets.txt 里的一行）：只打这个集合列出的补丁，B 放到 <root>/<版本>-set-<集合名>；
#                       不设 = 目录下全部补丁按文件名顺序打（B 放到 <root>/<版本>，和以前一样）。acl/run_023.sh 在容器里按集合各建一份
#
# 退出码：0 成功；1 失败（找不到 A、有 patch 没打上、校验不一致、被运行的命令失败）；2 用法错误。
set -uo pipefail
HERE=$(cd "$(dirname "$0")" && pwd)
CMD=${1:-}
VER=${2:-}
usage() { sed -n '2,20p' "$0" | sed 's/^# \{0,1\}//'; exit 2; }
# 开头打印一行仓库版本（tools/repo_version.py 读根目录 VERSION）；找不到时打印"仓库版本：未知"并继续
if [ -f "$HERE/../tools/repo_version.py" ] && v=$(python3 "$HERE/../tools/repo_version.py" 2>/dev/null) && [ -n "$v" ]; then echo "$v" >&2; else echo "仓库版本：未知" >&2; fi
[ -z "$CMD" ] || [ -z "$VER" ] && usage
shift 2
ARGS=()
[ -n "${AB_SITE_PACKAGES:-}" ] && ARGS+=(--site-packages "$AB_SITE_PACKAGES")
[ -n "${AB_OVERLAY_ROOT:-}" ] && ARGS+=(--root "$AB_OVERLAY_ROOT")
[ -n "${AB_PATCH_OUT:-}" ] && ARGS+=(--out "$AB_PATCH_OUT")
[ -n "${AB_PATCH_PYTHON:-}" ] && ARGS+=(--python "$AB_PATCH_PYTHON")
[ -n "${AB_PATCH_SET:-}" ] && ARGS+=(--patch-set "$AB_PATCH_SET")
ROOT=${AB_OVERLAY_ROOT:-/ab/patched}
VDIR=$VER
[ -n "${AB_PATCH_SET:-}" ] && VDIR="$VER-set-$AB_PATCH_SET"
PYPATH="$ROOT/$VDIR"

case "$CMD" in
  build)
    python3 "$HERE/patch_overlay.py" build --version "$VER" "${ARGS[@]+"${ARGS[@]}"}" "$@" || exit 1
    ;;
  verify)
    python3 "$HERE/patch_overlay.py" verify --version "$VER" "${ARGS[@]+"${ARGS[@]}"}" "$@" || exit 1
    ;;
  export)
    echo "export PYTHONPATH=$PYPATH"
    ;;
  run)
    if [ ! -d "$PYPATH/vllm_ascend" ]; then
      echo "== 还没有 $PYPATH，先 build" >&2
      python3 "$HERE/patch_overlay.py" build --version "$VER" "${ARGS[@]+"${ARGS[@]}"}" || exit 1
    fi
    python3 "$HERE/patch_overlay.py" verify --version "$VER" "${ARGS[@]+"${ARGS[@]}"}" || { echo "== B 校验不一致：先 bash acl/patch_b.sh build $VER --force" >&2; exit 1; }
    [ $# -eq 0 ] && { echo "run 要给一条命令" >&2; exit 2; }
    echo "== PYTHONPATH=$PYPATH  执行：$*" >&2
    PYTHONPATH="$PYPATH${PYTHONPATH:+:$PYTHONPATH}" exec "$@"
    ;;
  *)
    usage
    ;;
esac
