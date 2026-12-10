#!/bin/bash
# Fetch the torch_npu source matching the installed wheel (v2.10.0.post7) with submodules.
# Usage: setsid nohup bash clone.sh > clone.log 2>&1 < /dev/null &
set -u
base=/data/kp1207/tnpu-src
mkdir -p "$base" && cd "$base" || exit 1
echo "start $(date +%T)"
[ -d src/.git ] || git clone -b v2.10.0.post7 --depth 1 https://gitee.com/ascend/pytorch.git src || { echo CLONE_EXIT=$?; exit 1; }
cd src
git submodule update --init --recursive --depth 1
echo "submodule_exit=$?"
git submodule status --recursive | head -20
echo "done $(date +%T) size=$(du -sh "$base" | cut -f1)"
