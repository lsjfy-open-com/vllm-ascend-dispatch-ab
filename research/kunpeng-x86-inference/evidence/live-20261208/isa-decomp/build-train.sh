#!/bin/bash
# Build an interpreter whose PGO training set is our own workload instead of
# CPython's `-m test --pgo`.  Two passes, same build tree:
#   1) -fprofile-generate  -> install -> run train-workload.py (writes *.gcda)
#   2) -fprofile-use       -> make clean (keeps *.gcda) -> build -> install
#
# Usage: bash build-train.sh <import|full>
# Produces /data/kp1207/isa-jl/py-t-<mode>
set -eu
cd /data/kp1207/isa-jl
root=$PWD
src=/data/kp1207/isa1208/Python-3.12.16
stock=/usr/local/python3.12.16
mode=${1:?usage: build-train.sh <import|full>}
name=t-$mode
py="$root/py-$name"
build="$root/build-$name"

if [[ -x "$py/bin/python3.12" ]]; then
    echo "skip $name: already installed"
    exit 0
fi

export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 HF_HUB_OFFLINE=1 TOKENIZERS_PARALLELISM=false
export PYTHONPATH="/data/kp1207/original:/data/kp1207:${PYTHONPATH:-}"
export BENCH_MODEL=/mnt/moark-models/Qwen3.5-4B

configure_with() {  # $1 = extra compile/link flags, $2 = log tag
    CFLAGS="-O3 -g $1" LDFLAGS="$1 -Wl,-rpath,$py/lib" \
        "$src/configure" --enable-shared --prefix="$py" >"$build/$2.configure.log" 2>&1
}

rm -rf "$build"; mkdir "$build"; cd "$build"
configure_with "-fprofile-generate" gen
make -j10 > gen.build.log 2>&1
make -j4 altinstall COMPILEALL_OPTS="-j4" > gen.install.log 2>&1
cd "$root"

# The fresh prefix has no third-party packages; reuse the stock tree, same trick
# as series.sh does for base/pgo/tuned.
printf 'import site, sys; site.addsitedir("%s/lib/python3.12/site-packages"); sys.path.append("%s/lib/python3.12/lib-dynload")\n' \
    "$stock" "$stock" > "$py/lib/python3.12/site-packages/stock-extensions.pth"

echo "training ($mode) $(date -Iseconds)"
"$py/bin/python3.12" "$root/train-workload.py" "$mode" > "$root/train-$mode.log" 2>&1 \
    || { echo "FATAL: training run failed, see train-$mode.log" >&2; tail -20 "$root/train-$mode.log" >&2; exit 4; }

gcda=$(find "$build" -name '*.gcda' | wc -l)
echo "gcda files: $gcda"
if (( gcda < 200 )); then
    echo "FATAL: only $gcda .gcda files, training did not cover the build" >&2
    exit 5
fi

# Same tree, second pass.  `make clean` removes *.o only; *.gcda stay in place.
# IMPORTANT: do NOT re-run configure here.  Re-running it regenerates pyconfig.h and
# the resulting control flow no longer matches the profile, which gcc rejects with
# -Werror=coverage-mismatch.  Override the flags on the make command line instead.
cd "$build"
pflags="-fprofile-use -fprofile-correction -Wno-error=coverage-mismatch"
make clean > clean.log 2>&1
make -j10 CFLAGS="-O3 -g $pflags" LDFLAGS="$pflags -Wl,-rpath,$py/lib" > use.build.log 2>&1
make -j4 altinstall COMPILEALL_OPTS="-j4" > use.install.log 2>&1
cd "$root"

# Audit: refuse to measure a build that is not the arm it claims to be.
use=$(grep -c "fprofile-use" "$build/use.build.log" || true)
echo "flag audit: use=$use gcda=$gcda"
if (( use == 0 )); then
    echo "FATAL: $name does not carry -fprofile-use" >&2
    exit 6
fi
ls -l "$build/libpython3.12.so.1.0"
size -A "$build/libpython3.12.so.1.0" | awk '/^\.text/{printf "  .text %.2f MiB\n", $2/1048576}'
"$py/bin/python3.12" -VV > "$root/$name.ready"
echo "build-train $mode: done $(date -Iseconds)"
