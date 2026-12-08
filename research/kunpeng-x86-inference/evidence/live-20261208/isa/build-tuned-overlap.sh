#!/bin/bash
set -eu
cd /data/kp1207/isa1208
root=$PWD
# pgo's whole-program LTO link uses one core for long stretches.
# Stage this independent build separately so no sources or profiles are shared.
mkdir build-tuned-parallel
cd build-tuned-parallel
CFLAGS=-mtune=tsv110 "$root/Python-3.12.16/configure" --enable-shared --enable-optimizations --with-lto --prefix="$root/py-tuned" LDFLAGS="-Wl,-rpath,$root/py-tuned/lib" > configure.log 2>&1
make -j6 > build.log 2>&1
make -j4 altinstall COMPILEALL_OPTS=-j4 > install.log 2>&1
while [[ ! -s "$root/pgo.ready" ]]; do sleep 3; done
"$root/py-tuned/bin/python3.12" -VV > "$root/tuned.ready"
