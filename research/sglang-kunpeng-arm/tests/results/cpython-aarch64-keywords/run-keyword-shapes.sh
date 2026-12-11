set -euo pipefail
cd /data/gdn-cpython-study/aarch64-exact-call.E95zqr
for v in base arm-keyword-neon arm-keyword-four; do
    echo "CHECK $v"
    PYTHONMALLOC=debug taskset -c 148 "./build/python-$v" probe_aarch64_keywords.py --variant "$v"
    PYTHONMALLOC=debug taskset -c 148 "./build/python-$v" probe_sglang_keyword_binding.py --iterations 0 --variant "$v"
done > keyword-extended-checks.log
: > keyword-sglang-shapes.jsonl
: > keyword-forward-signature.jsonl
: > keyword-no-scan-control.jsonl
cat /sys/fs/cgroup/cpu/cpu.stat > keyword-shapes-cpu-before.txt
for spec in "11 base" "11 arm-keyword-neon" "11 arm-keyword-four"             "11 arm-keyword-four" "11 arm-keyword-neon" "11 base"             "29 base" "29 arm-keyword-four" "29 arm-keyword-neon"             "29 arm-keyword-neon" "29 arm-keyword-four" "29 base"; do
    read -r seed v <<< "$spec"
    PYTHONHASHSEED="$seed" taskset -c 148 "./build/python-$v" probe_sglang_keyword_binding.py --iterations 150000 --variant "$v" >> keyword-sglang-shapes.jsonl
    PYTHONHASHSEED="$seed" taskset -c 148 "./build/python-$v" probe_forward_batch_signature.py forward-batch-signature.json --iterations 20000 --variant "$v" >> keyword-forward-signature.jsonl
    PYTHONHASHSEED="$seed" taskset -c 148 "./build/python-$v" probe_vectorcall_dict.py --iterations 150000 |
      ./build/python-base -c 'import json,sys; x=json.load(sys.stdin); x["variant"]=sys.argv[1]; x["hash_seed"]=sys.argv[2]; print(json.dumps(x))' "$v" "$seed" >> keyword-no-scan-control.jsonl
done
cat /sys/fs/cgroup/cpu/cpu.stat > keyword-shapes-cpu-after.txt
echo AARCH64_KEYWORD_SHAPES_COMPLETE
