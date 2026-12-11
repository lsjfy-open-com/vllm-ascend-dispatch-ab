set -euo pipefail
cd /data/gdn-cpython-study/aarch64-exact-call.E95zqr
git -C src apply -R "$PWD/aarch64-exact-call-aligned-countdown-cpython311.patch"
git -C src apply "$PWD/aarch64-keyword-neon-scan-cpython311.patch"
sha256sum src/Python/ceval.c aarch64-keyword-neon-scan-cpython311.patch
cd build
taskset -c 145-152 make -j8 > ../keyword-neon-build.log 2>&1
cp -p python python-arm-keyword-neon
objdump -dl --disassemble=initialize_locals python-arm-keyword-neon > ../keyword-neon-initialize.asm
for v in base arm-keyword-neon; do
  PYTHONMALLOC=debug taskset -c 148 "./python-$v" ../probe_aarch64_keywords.py --variant "$v"
  taskset -c 148 "./python-$v" -m test test_call test_extcall test_keyword test_inspect test_positional_only_arg test_keywordonlyarg
done > ../keyword-neon-regression.log 2>&1
cat /sys/fs/cgroup/cpu/cpu.stat > ../keyword-neon-cpu-before.txt
for v in base arm-keyword-neon arm-keyword-neon base base arm-keyword-neon arm-keyword-neon base; do
  taskset -c 148 "./python-$v" ../probe_aarch64_keywords.py --variant "$v" --iterations 150000
done > ../microbench-keyword-neon.jsonl
cat /sys/fs/cgroup/cpu/cpu.stat > ../keyword-neon-cpu-after.txt
echo AARCH64_KEYWORD_NEON_COMPLETE
