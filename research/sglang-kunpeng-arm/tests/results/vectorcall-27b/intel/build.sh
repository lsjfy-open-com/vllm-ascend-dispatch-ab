#!/usr/bin/env bash
set -euo pipefail
r=$1
baseline=/data/gdn-cpython-study
mkdir -p "$r/src" "$r/build"
tar xzf "$baseline/Python-3.11.15.tgz" --strip-components=1 -C "$r/src"
cd "$r/src"
sha256sum Objects/call.c
cp "$r/call.c.patched" Objects/call.c
sha256sum Objects/call.c
cd "$r/build"
unset CFLAGS CXXFLAGS CPPFLAGS
LDFLAGS="-Wl,-rpath,$r/install/lib" "$r/src/configure" --prefix="$r/install" --enable-shared --enable-optimizations --with-lto
make -j8
make -j8 install ENSUREPIP=no
"$r/install/bin/python3.11" -VV
ldd "$r/install/bin/python3.11" | grep libpython
echo BUILD_COMPLETE
