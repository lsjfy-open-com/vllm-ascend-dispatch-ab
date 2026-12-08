#!/bin/bash
set -eu
cd /data/kp1207/isa1208
# Small raw inputs needed to reproduce the conclusions; CPython source and objects are reproducible.
extras=()
for p in reproduction archive-runtime.sh extend.log audit.sh mapped.py sha.py audit mapped.json sha-ab.json sha-repeat.json tiling/comparison.json tiling/run.log preflight-base source.sha256 end-pgo-npu.txt end-extended-npu.txt build.sh build-tuned-overlap.sh series.sh series-template.sh extend.sh serve.sh measured.py x86scripts smoke-base.log base.ready pgo.ready tuned.ready; do
    if [[ -e "$p" ]]; then extras+=("$p"); fi
done
for dir in build-base build-pgo build-tuned build-tuned-parallel; do
    if [[ -e "$dir/Makefile" ]]; then
        extras+=("$dir/Makefile" "$dir/configure.log" "$dir/build.log" "$dir/install.log")
    fi
done
tar czf isa-results.tgz results end-npu.txt "${extras[@]}"
sha256sum isa-results.tgz > isa-results.sha256
