#!/bin/bash
set -eu
cd "$(dirname "$0")"
out="$BENCH_TRIAL_DIR"
inc=$(python3 -c 'import sysconfig; print(sysconfig.get_path("include"))')
ext=$(python3 -c 'import sysconfig; print(sysconfig.get_config_var("EXT_SUFFIX"))')
flags=(-march=native)
if [[ $(uname -m) = aarch64 ]]; then flags=(-mcpu=tsv110); fi
for build in scalar normal; do
 mkdir "$out/$build"
 extra=(); if [[ $build = scalar ]]; then extra=(-DSCALAR_ONLY); fi
 gcc -O3 "${flags[@]}" "${extra[@]}" -shared -fPIC -I"$inc" kp_decode.c -o "$out/$build/kp_decode$ext"
 taskset -c "$BENCH_CPU_ID" python3 check.py "$out/$build" "$out/$build.json"
done
