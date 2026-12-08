set -eu
cd /data/kp1207/native-fla01
root=$PWD
py=/data/kp1207/isa1208/py-pgo
export LD_LIBRARY_PATH="$py/lib:${LD_LIBRARY_PATH:-}" OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 HF_HUB_OFFLINE=1 TRANSFORMERS_OFFLINE=1 TOKENIZERS_PARALLELISM=false VLLM_WORKER_MULTIPROC_METHOD=spawn PYTHONDONTWRITEBYTECODE=1
export BENCH_MODEL=/mnt/moark-models/Qwen3.5-4B VLLM_CACHE_ROOT=/data/kp1207/isa1208/cache
mkdir -p frozen/src
cp -a /data/kp1207/original/vllm_ascend frozen/src/
cat /data/kp1207/step_prompt.py >> frozen/src/vllm_ascend/worker/model_runner_v1.py
cat >> frozen/src/vllm_ascend/worker/model_runner_v1.py <<'PYHOOK'
_frozen_prepare = NPUModelRunner._prepare_inputs
_frozen_lib_verified = False
def _record_native_lib(self, *args, **kwargs):
    global _frozen_lib_verified
    if not _frozen_lib_verified:
        expected = _diag_os.environ["FLA_NPU_STABLE_LIB"]
        with open("/proc/self/maps") as source:
            matches = [line for line in source if line.rstrip().endswith(expected)]
        if matches:
            path = _diag_os.path.join(_diag_os.environ["BENCH_TRIAL_DIR"], "worker-libs")
            with open(path, "w") as target:
                target.writelines(matches)
            _frozen_lib_verified = True
    return _frozen_prepare(self, *args, **kwargs)
NPUModelRunner._prepare_inputs = _record_native_lib
PYHOOK
cp /data/kp1207/frozen_cohorts.py frozen/
base=${PYTHONPATH:-}
for v in original generic neon; do
    export FLA_NPU_STABLE_LIB="$root/$v/libfla_npu_stable.so" PYTHONPATH="$root/frozen/src:$root/$v/pkg:/data/kp1207:$base"
    export BENCH_TRIAL_DIR="$root/frozen/$v" KP_STEP_TRACE="$root/frozen/$v/steps.jsonl"
    mkdir "$BENCH_TRIAL_DIR"
    /data/kp1207/lock_cpu_budget 144 8 "$py/bin/python3.12" frozen/frozen_cohorts.py > "$BENCH_TRIAL_DIR/run.log" 2>&1
    test -s "$BENCH_TRIAL_DIR/worker-libs"
done
