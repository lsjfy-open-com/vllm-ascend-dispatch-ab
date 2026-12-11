set -euo pipefail
cd /data/gdn-cpython-study/aarch64-exact-call.E95zqr
git -C src apply -R "$PWD/aarch64-exact-call-indexed-countdown-cpython311.patch"
git -C src apply "$PWD/aarch64-exact-call-aligned-countdown-cpython311.patch"
sha256sum src/Python/ceval.c aarch64-exact-call-aligned-countdown-cpython311.patch
cd build
taskset -c 145-152 make -j8 > ../aligned-countdown-build.log 2>&1
cp -p python python-arm-aligned
objdump -dl --disassemble=_PyEval_EvalFrameDefault python-arm-aligned > ../arm-aligned-eval.asm
PYTHONMALLOC=debug taskset -c 148 ./python-arm-aligned ../probe_aarch64_frame_ownership.py >> ../ownership-regression.log
taskset -c 148 ./python-arm-aligned -m test test_call test_extcall test_descr test_functools test_frame test_sys_settrace > ../aligned-countdown-regression.log 2>&1
cat /sys/fs/cgroup/cpu/cpu.stat > ../aligned-countdown-cpu-before.txt
for v in base arm-aligned arm-aligned base base arm-aligned arm-aligned base; do
  taskset -c 148 "./python-$v" ../probe_aarch64_exact_call.py --variant "$v" --iterations 500000
  taskset -c 148 "./python-$v" ../probe_aarch64_exact_call.py --variant "$v" --iterations 500000 --constant-return
done > ../microbench-aligned-countdown.jsonl
cat /sys/fs/cgroup/cpu/cpu.stat > ../aligned-countdown-cpu-after.txt
echo AARCH64_ALIGNED_COUNTDOWN_COMPLETE
