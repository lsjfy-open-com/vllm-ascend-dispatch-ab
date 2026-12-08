set -eu
cd /data/kp1207/native-fla01
base=/usr/local/python3.12.16/lib/python3.12/site-packages
python=/usr/local/python3.12.16/bin/python3.12
for variant in original generic tuned; do
    if [ "$variant" = tuned ] && [ "$(uname -m)" != aarch64 ]; then continue; fi
    mkdir -p "$variant/src/fla_npu/ops/ascendc" "$variant/pkg"
    cp -a csrc "$variant/src/"
    if [ "$variant" != original ]; then (cd "$variant/src"; patch -p1 < ../../optional-meta.patch); fi
    # Symlinks for immutable vendor files, ordinary private directories for replaced files.
    cp -as "$base/fla_npu" "$variant/pkg/"
    pushd "$variant" >/dev/null
    args=()
    if [ "$variant" = tuned ]; then
        printf '%s\n' '#!/bin/sh' 'exec g++ -mtune=tsv110 "$@"' > tuned-cxx
        chmod +x tuned-cxx
        args+=(--compiler "$PWD/tuned-cxx")
    fi
    "$python" src/csrc/build_stable.py --out "$PWD/libfla_npu_stable.so" "${args[@]}" >build.log 2>&1
    ln -sfn "$PWD/libfla_npu_stable.so" pkg/fla_npu/libfla_npu_stable.so
    ln -sfn "$PWD/src/fla_npu/ops/ascendc/_stable_hash.py" pkg/fla_npu/ops/ascendc/_stable_hash.py
    cat src/fla_npu/ops/ascendc/_stable_hash.py | tail -1
    sha256sum libfla_npu_stable.so
    popd >/dev/null
done
