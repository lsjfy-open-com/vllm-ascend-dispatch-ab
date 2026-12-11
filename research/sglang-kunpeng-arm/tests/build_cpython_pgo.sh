#!/usr/bin/env bash
# Build into an isolated prefix from a verified CPython 3.11.15 source tree.
# Usage: build_cpython_pgo.sh SOURCE BUILD PREFIX [generic|tsv110]
set -euo pipefail

source_dir=$(realpath "${1:?source directory}")
build_dir=$(realpath -m "${2:?build directory}")
install_prefix=$(realpath -m "${3:?installation prefix}")
variant=${4:-generic}
case "$variant" in
    generic) flags= ;;
    tsv110)
        test "$(uname -m)" = aarch64
        flags=-mtune=tsv110
        ;;
    *) echo "Unknown build variant $variant" >&2; exit 2 ;;
esac
if [[ "$source_dir" == "$build_dir" || "$build_dir" == "$install_prefix" ]]; then
    echo "Use separate source, build, and installation directories" >&2
    exit 2
fi

mkdir -p "$build_dir"
cd "$build_dir"
env CFLAGS="$flags" LDFLAGS="-Wl,-rpath,$install_prefix/lib" \
    "$source_dir/configure" --prefix="$install_prefix" --enable-shared \
    --enable-optimizations --with-lto --with-ensurepip=no
make -j"${BUILD_JOBS:-4}"
make -j"${BUILD_JOBS:-4}" install
"$install_prefix/bin/python3.11" -VV
ldd "$install_prefix/bin/python3.11" | grep libpython
