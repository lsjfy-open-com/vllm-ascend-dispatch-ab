set -euo pipefail
cd /data/gdn-cpython-study/aarch64-exact-call.E95zqr
git -C src apply -R "$PWD/aarch64-exact-call-arg-copy-zero-guard-cpython311.patch"
git -C src apply "$PWD/aarch64-exact-call-pair-countdown-cpython311.patch"
sha256sum src/Python/ceval.c aarch64-exact-call-pair-countdown-cpython311.patch
cd build
taskset -c 145-152 make -j8 > ../pair-build.log 2>&1
cp -p python python-arm-pair
objdump -dl --disassemble=_PyEval_EvalFrameDefault python-arm-pair > ../arm-pair-eval.asm
for v in base arm-pair; do
  PYTHONMALLOC=debug taskset -c 148 "./python-$v" ../probe_aarch64_exact_call.py --variant "$v"
  PYTHONMALLOC=debug taskset -c 148 "./python-$v" ../probe_aarch64_exact_call.py --variant "$v" --constant-return
  taskset -c 148 "./python-$v" -m test test_call test_extcall test_descr test_functools test_frame test_sys_settrace
done > ../pair-regression.log 2>&1
for v in base arm-pair arm-pair base base arm-pair arm-pair base; do
  taskset -c 148 "./python-$v" ../probe_aarch64_exact_call.py --variant "$v" --iterations 500000
  taskset -c 148 "./python-$v" ../probe_aarch64_exact_call.py --variant "$v" --iterations 500000 --constant-return
done > ../microbench-pair-countdown.jsonl
echo AARCH64_PAIR_COUNTDOWN_COMPLETE
