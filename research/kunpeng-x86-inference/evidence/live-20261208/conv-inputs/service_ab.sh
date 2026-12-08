set -eu
cd /data/kp1207/conv-layout01
base=/usr/local/python3.12.16/lib/python3.12/site-packages
mkdir -p ab/modified
cp -a "$base/fla_npu" ab/modified/
python3 - <<'PY'
from pathlib import Path
p=Path("ab/modified/fla_npu/ops/ascendc/_stable.py")
s=p.read_bytes()
a=b'    result = op(\n        x, weight, bias, conv_states,'
start=s.index(b'def npu_causal_conv1d_fn(')
nl=b'\r\n' if b'\r\n' in s else b'\n'
a=a.replace(b'\n',nl)
i=s.index(a,start)
insert=b'    import torch\n    if (x.ndim == 2 and x.stride(1) == 1 and x.stride(0) > x.size(1)\n            and not x.is_contiguous() and not torch.is_grad_enabled()):\n        x = x.contiguous()\n'
p.write_bytes(s[:i]+insert.replace(b'\n',nl)+s[i:])
PY
export TEST_PY=/data/kp1207/isa1208/py-pgo/bin/python3.12 BENCH_MODEL="$2" HF_HUB_OFFLINE=1 TRANSFORMERS_OFFLINE=1 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 TOKENIZERS_PARALLELISM=false VLLM_WORKER_MULTIPROC_METHOD=spawn
export LD_LIBRARY_PATH="/data/kp1207/isa1208/py-pgo/lib:${LD_LIBRARY_PATH:-}"
basepath=${PYTHONPATH:-}
for trial in 1-original 2-modified 3-modified 4-original; do
    dir=$PWD/ab/$trial
    export PYTHONPATH="$PWD/ab/${trial#*-}:/data/kp1207/original:/data/kp1207:$basepath"
    export BENCH_TRIAL_DIR="$dir" VLLM_CACHE_ROOT=/data/kp1207/isa1208/cache
    mkdir -p "$dir"
    "$TEST_PY" -c 'import fla_npu.ops.ascendc._stable as s; print(s.__file__)' > "$dir/module-path"
    /data/kp1207/lock_cpu_budget "$1" 8 /usr/local/python3.12.16/bin/python3.12 /data/kp1207/multi_batch_trial.py --port 18881 --input-len 64 --output-len 16 --rounds 4 -- bash "$PWD/serve.sh" >"$dir/run.log" 2>&1
done
