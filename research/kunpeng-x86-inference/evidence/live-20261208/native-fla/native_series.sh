set -eu
cd /data/kp1207/native-fla01
py=/data/kp1207/isa1208/py-pgo
export LD_LIBRARY_PATH="$py/lib:${LD_LIBRARY_PATH:-}" PYTHONDONTWRITEBYTECODE=1 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1
base=/usr/local/python3.12.16/lib/python3.12/site-packages
variants="vendor original generic generic original vendor"
if [ "$(uname -m)" = aarch64 ]; then
    bash arm_build_extra.sh
    variants="vendor original generic tuned rank2 neon neon rank2 tuned generic original vendor"
fi
mkdir -p trials
i=0
for v in $variants; do
    i=$((i+1))
    export PYTHONPATH="$PWD/$v/pkg:$base" FLA_NPU_STABLE_LIB="$PWD/$v/libfla_npu_stable.so"
    if [ "$v" = vendor ]; then export FLA_NPU_STABLE_LIB="$base/fla_npu/libfla_npu_stable.so"; fi
    /data/kp1207/lock_cpu_budget "$1" 8 "$py/bin/python3.12" native_trial.py > "trials/$i-$v.json"
done
