set -euo pipefail
cd /data/gdn-cpython-study/aarch64-exact-call.E95zqr
git -C src apply -R "$PWD/aarch64-keyword-neon-scan-cpython311.patch"
git -C src apply "$PWD/aarch64-keyword-neon-four-cpython311.patch"
sha256sum src/Python/ceval.c aarch64-keyword-neon-four-cpython311.patch
cd build
taskset -c 145-152 make -j8 > ../keyword-four-build.log 2>&1
cp -p python python-arm-keyword-four
objdump -dl --disassemble=initialize_locals python-arm-keyword-four > ../keyword-four-initialize.asm
PYTHONMALLOC=debug taskset -c 148 ./python-arm-keyword-four ../probe_aarch64_keywords.py --variant arm-keyword-four
taskset -c 148 ./python-arm-keyword-four -m test test_call test_extcall test_keyword test_inspect test_positional_only_arg test_keywordonlyarg > ../keyword-four-regression.log 2>&1
cat /sys/fs/cgroup/cpu/cpu.stat > ../keyword-four-cpu-before.txt
for v in base arm-keyword-four arm-keyword-four base base arm-keyword-four arm-keyword-four base; do
  taskset -c 148 "./python-$v" ../probe_aarch64_keywords.py --variant "$v" --iterations 150000
done > ../microbench-keyword-four.jsonl
cat /sys/fs/cgroup/cpu/cpu.stat > ../keyword-four-cpu-after.txt
echo AARCH64_KEYWORD_FOUR_COMPLETE
