#!/bin/bash
# Build the two extra interpreters needed to attribute --enable-optimizations.
#   sem     : base flags + -fno-semantic-interposition          (isolates the flag)
#   pgoonly : sem + PGO, no LTO                                 (isolates LTO by pgo - pgoonly)
# base and pgo are the already-built arms from /data/kp1207/isa1208 (symlinked).
set -eu
cd /data/kp1207/isa-jl
root=$PWD
src=/data/kp1207/isa1208/Python-3.12.16
for name in sem pgoonly; do
    if [[ -x "$root/py-$name/bin/python3.12" ]]; then
        echo "skip $name: already installed"
        continue
    fi
    rm -rf "build-$name"
    mkdir "build-$name"
    cd "build-$name"
    flags=()
    if [[ $name = sem ]]; then
        export CFLAGS="-fno-semantic-interposition"
    else
        unset CFLAGS || true
        flags+=(--enable-optimizations)
    fi
    "$src/configure" --enable-shared --prefix="$root/py-$name" \
        LDFLAGS="-Wl,-rpath,$root/py-$name/lib" "${flags[@]}" > configure.log 2>&1
    make -j10 > build.log 2>&1
    make -j4 altinstall COMPILEALL_OPTS="-j4" > install.log 2>&1
    cd "$root"
    "$root/py-$name/bin/python3.12" -VV > "$name.ready"
done
ln -sfn /data/kp1207/isa1208/py-base "$root/py-base"
ln -sfn /data/kp1207/isa1208/py-pgo "$root/py-pgo"

# Flag audit: refuse to measure a build that is not the arm it claims to be.
check() {
    local name=$1 want_sem=$2 want_lto=$3 want_pgo=$4 log=$5
    local sem lto pgo
    sem=$(grep -c "fno-semantic-interposition" "$log" || true)
    lto=$(head -200 "$log" | grep -c -- "-flto" || true)
    pgo=$(grep -c "fprofile-use" "$log" || true)
    printf '%-8s sem=%-4s lto=%-3s pgo=%-4s (want %s/%s/%s)\n' "$name" "$sem" "$lto" "$pgo" "$want_sem" "$want_lto" "$want_pgo"
    if [[ $sem -eq 0 && $want_sem -eq 1 ]] || [[ $lto -gt 0 && $want_lto -eq 0 ]] \
        || [[ $pgo -eq 0 && $want_pgo -eq 1 ]]; then
        echo "FATAL: $name build flags do not match the intended arm" >&2
        exit 4
    fi
}
check sem    1 0 0 build-sem/build.log
check pgoonly 1 0 1 build-pgoonly/build.log
check base   0 0 0 /data/kp1207/isa1208/build-base/build.log
check pgo    1 1 1 /data/kp1207/isa1208/build-pgo/build.log
for name in sem pgoonly; do
    ls -l "build-$name/libpython3.12.so.1.0"
    size -A "build-$name/libpython3.12.so.1.0" | awk '/^\.text/{printf "  .text %.2f MiB\n", $2/1048576}'
done
echo "build-arms: done $(date -Iseconds)"
