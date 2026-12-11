set -euo pipefail
cd /data/gdn-cpython-study/aarch64-exact-call.E95zqr
git -C src apply -R "$PWD/aarch64-exact-call-pair-countdown-cpython311.patch"
git -C src apply "$PWD/aarch64-exact-call-neon-countdown-cpython311.patch"
sha256sum src/Python/ceval.c aarch64-exact-call-neon-countdown-cpython311.patch
cd build
taskset -c 145-152 make -j8 > ../neon-countdown-build.log 2>&1
cp -p python python-arm-neon-count
objdump -dl --disassemble=_PyEval_EvalFrameDefault python-arm-neon-count > ../arm-neon-count-eval.asm
PYTHONMALLOC=debug taskset -c 148 ./python-arm-neon-count ../probe_aarch64_exact_call.py --variant arm-neon-count
taskset -c 148 ./python-arm-neon-count -m test test_call test_extcall test_descr test_functools test_frame test_sys_settrace > ../neon-countdown-regression.log 2>&1
cat /sys/fs/cgroup/cpu/cpu.stat > ../neon-countdown-cpu-before.txt
for v in base arm-neon-count arm-neon-count base base arm-neon-count arm-neon-count base; do
  taskset -c 148 "./python-$v" ../probe_aarch64_exact_call.py --variant "$v" --iterations 500000
  taskset -c 148 "./python-$v" ../probe_aarch64_exact_call.py --variant "$v" --iterations 500000 --constant-return
done > ../microbench-neon-countdown.jsonl
cat /sys/fs/cgroup/cpu/cpu.stat > ../neon-countdown-cpu-after.txt
echo AARCH64_NEON_COUNTDOWN_COMPLETE
