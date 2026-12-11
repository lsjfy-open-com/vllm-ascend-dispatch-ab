set -euo pipefail
cd /data/gdn-cpython-study/aarch64-exact-call.E95zqr
cat /sys/fs/cgroup/cpu/cpu.stat > neighbors-cpu-before.txt
for v in base arm-indexed arm-aligned arm-aligned arm-indexed base base arm-aligned arm-indexed arm-indexed arm-aligned base; do
    taskset -c 148 "./build/python-$v" probe_aarch64_exact_call.py --variant "$v" --iterations 500000 --constant-return --arities 5 6 7 8 10 16 24
done > microbench-neighbors.jsonl
cat /sys/fs/cgroup/cpu/cpu.stat > neighbors-cpu-after.txt
echo AARCH64_NEIGHBORS_COMPLETE
