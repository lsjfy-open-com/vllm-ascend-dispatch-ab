#!/bin/bash
set -eu
cd /data/kp1207/isa1208
root=$PWD
names=(base pgo tuned)
if [[ ${1:-arm} = x86 ]]; then names=(base pgo); fi
for name in "${names[@]}"; do
    mkdir "build-$name"
    cd "build-$name"
    flags=()
    if [[ $name != base ]]; then flags+=(--enable-optimizations --with-lto); fi
    if [[ $name = tuned ]]; then export CFLAGS="-mtune=tsv110"; else unset CFLAGS; fi
    "$root/Python-3.12.16/configure" --enable-shared --prefix="$root/py-$name" LDFLAGS="-Wl,-rpath,$root/py-$name/lib" "${flags[@]}" > configure.log 2>&1
    make -j10 > build.log 2>&1
    make -j4 altinstall COMPILEALL_OPTS="-j4" > install.log 2>&1
    "$root/py-$name/bin/python3.12" -VV > "$root/$name.ready"
    cd "$root"
done
