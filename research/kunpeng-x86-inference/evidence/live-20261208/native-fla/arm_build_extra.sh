set -eu
cd /data/kp1207/native-fla01
for v in rank2 neon; do
    mkdir -p "$v/src/fla_npu/ops/ascendc" "$v/pkg"
    cp -a generic/src/csrc "$v/src/"
    (cd "$v/src"; patch -p1 < "../../$v.patch")
    cp -as /usr/local/python3.12.16/lib/python3.12/site-packages/fla_npu "$v/pkg/"
    /usr/local/python3.12.16/bin/python3.12 "$v/src/csrc/build_stable.py" --compiler "$PWD/tuned/tuned-cxx" --out "$PWD/$v/libfla_npu_stable.so" > "$v/build.log" 2>&1
    ln -sfn "$PWD/$v/libfla_npu_stable.so" "$v/pkg/fla_npu/libfla_npu_stable.so"
    ln -sfn "$PWD/$v/src/fla_npu/ops/ascendc/_stable_hash.py" "$v/pkg/fla_npu/ops/ascendc/_stable_hash.py"
done
