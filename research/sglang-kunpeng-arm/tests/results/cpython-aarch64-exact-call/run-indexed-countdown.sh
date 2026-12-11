set -euo pipefail
cd /data/gdn-cpython-study/aarch64-exact-call.E95zqr
for v in base arm-pair arm-neon-count; do
  echo "OWNERSHIP $v"
  PYTHONMALLOC=debug taskset -c 148 "./build/python-$v" probe_aarch64_frame_ownership.py
done > ownership-regression.log 2>&1
for v in base arm-pair; do
  for n in 0 1 2 3 4 6 9; do
    echo "TRACE $v $n"
    timeout 10s taskset -c 148 ./step_exact_call "./build/python-$v" 0x421a64 0x41cf74 arm_exact_call_breakpoint.py "$n"
  done
done > full-opcode-registers.txt
git -C src apply -R "$PWD/aarch64-exact-call-neon-countdown-cpython311.patch"
git -C src apply "$PWD/aarch64-exact-call-indexed-countdown-cpython311.patch"
sha256sum src/Python/ceval.c aarch64-exact-call-indexed-countdown-cpython311.patch
cd build
taskset -c 145-152 make -j8 > ../indexed-countdown-build.log 2>&1
cp -p python python-arm-indexed
objdump -dl --disassemble=_PyEval_EvalFrameDefault python-arm-indexed > ../arm-indexed-eval.asm
PYTHONMALLOC=debug taskset -c 148 ./python-arm-indexed ../probe_aarch64_frame_ownership.py >> ../ownership-regression.log
taskset -c 148 ./python-arm-indexed -m test test_call test_extcall test_descr test_functools test_frame test_sys_settrace > ../indexed-countdown-regression.log 2>&1
cat /sys/fs/cgroup/cpu/cpu.stat > ../indexed-countdown-cpu-before.txt
for v in base arm-indexed arm-indexed base base arm-indexed arm-indexed base; do
  taskset -c 148 "./python-$v" ../probe_aarch64_exact_call.py --variant "$v" --iterations 500000
  taskset -c 148 "./python-$v" ../probe_aarch64_exact_call.py --variant "$v" --iterations 500000 --constant-return
done > ../microbench-indexed-countdown.jsonl
cat /sys/fs/cgroup/cpu/cpu.stat > ../indexed-countdown-cpu-after.txt
echo AARCH64_INDEXED_COUNTDOWN_COMPLETE
