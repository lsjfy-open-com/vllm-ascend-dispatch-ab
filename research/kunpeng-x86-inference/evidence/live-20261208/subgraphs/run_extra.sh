#!/bin/bash
set -eu
cd /data/kp1207/subgraph1208
while [[ ! -s om/submit-final.txt && ! -e submit-finished ]]; do sleep 2; done
start=144
export BENCH_MODEL=/mnt/moark-models/Qwen3.5-4B
if [[ $1 = x86 ]]; then export BENCH_MODEL=/data/kp1207/model; start=0; fi
export VLLM_WORKER_MULTIPROC_METHOD=spawn OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 HF_HUB_OFFLINE=1 TOKENIZERS_PARALLELISM=false
export PYTHONPATH="$PWD/src:/data/kp1207:${PYTHONPATH:-}"
mkdir aligned
export VARIANT=capture RESULT_DIR="$PWD/aligned" VLLM_CACHE_ROOT="$PWD/cache/aligned"
sed 's/if trial == "compile":/if trial == "capture":/' probe.py > probe_aligned.py
if /data/kp1207/lock_cpu_budget "$start" 8 python3 probe_aligned.py > aligned/service.log 2>&1; then echo ok > aligned/status; else echo failed > aligned/status; fi
mkdir policy policy-src
cp -a src/vllm_ascend policy-src/
python3 policy.py policy-src/vllm_ascend/worker/model_runner_v1.py
diff -u --label a/vllm_ascend/worker/model_runner_v1.py --label b/vllm_ascend/worker/model_runner_v1.py src/vllm_ascend/worker/model_runner_v1.py policy-src/vllm_ascend/worker/model_runner_v1.py > policy/runner.patch || test $? -eq 1
export PYTHONPATH="$PWD/policy-src:/data/kp1207:${PYTHONPATH:-}" RESULT_DIR="$PWD/policy" VLLM_CACHE_ROOT="$PWD/cache/policy"
dd if=/dev/zero of=policy/switch bs=1 count=1 status=none
/data/kp1207/lock_cpu_budget "$start" 8 python3 probe_policy.py > policy/service.log 2>&1
npu-smi info > policy/final-npu.txt
