set -eu
dest=$PWD
export TEST_PY=/data/kp1207/isa1208/py-pgo/bin/python3.12 BENCH_MODEL=$2
export LD_LIBRARY_PATH="/data/kp1207/isa1208/py-pgo/lib:${LD_LIBRARY_PATH:-}" HF_HUB_OFFLINE=1 TRANSFORMERS_OFFLINE=1 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 TOKENIZERS_PARALLELISM=false VLLM_WORKER_MULTIPROC_METHOD=spawn
basepath=${PYTHONPATH:-}
mkdir patched
cp -a /data/kp1207/original/vllm_ascend patched/
(cd patched && patch -p1 < ../gdn-layout.patch)
for trial in 1-original 1-patched 2-patched 2-original 3-original 3-patched; do
    variant=${trial#*-}
    src=/data/kp1207/original
    if [[ $variant == patched ]]; then src=$dest/patched; fi
    export PYTHONPATH="$src:/data/kp1207:$basepath" BENCH_TRIAL_DIR="$dest/$trial" VLLM_CACHE_ROOT="$dest/cache-$variant"
    mkdir "$trial"
    /data/kp1207/lock_cpu_budget "$1" 8 /usr/local/python3.12.16/bin/python3.12 /data/kp1207/multi_batch_trial.py --port 18881 --input-len 64 --output-len 16 --rounds 4 -- bash /data/kp1207/isa-jl/serve-default.sh > "$trial/run.log" 2>&1
    touch "$trial/complete"
done
