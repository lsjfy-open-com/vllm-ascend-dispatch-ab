set -o pipefail
python3 -m py_compile acl/*.py dispatch_ab_mock/acl_backend.py dispatch_ab_mock/mock_npu.py dispatch_ab_mock/run_ab.py
python3 dispatch_ab_mock/acl_backend.py --selftest   # 映射、字节数、注入 / 还原、真实实现类对假库的控制流
python3 acl/acl_probe.py --selftest                  # 探测脚本自己的控制流、清理顺序、退出码
if compgen -G '/dev/davinci*' >/dev/null; then echo "runner 上竟有 NPU 设备节点，停止：CI 不应在有卡的机器上初始化设备"; exit 1; fi
rc=0; out=$(python3 acl/acl_probe.py --output /tmp/acl_cap.json 2>&1) || rc=$?   # 期望 2：bash -e 下不能写 out=$(…); rc=$?（赋值语句会带着 2 直接退出）
echo "$out" | tail -4
[ "$rc" -eq 2 ] && python3 -c "import json; c=json.load(open('/tmp/acl_cap.json')); assert c['schema']=='acl_capabilities/1' and c['failed_at']=='load_library' and not c['ok'] and not any(c['capabilities'].values())" \
  && echo "acl_probe.py：无卡 runner 上按设计以退出码 2 结束，结果文件 schema 正确、所有能力 false"
bash acl/check_acl_env.sh > /tmp/acl_env.txt 2>&1 || true   # 只读自检在无卡机器上也要能跑完
grep -q "== ACL 自检未通过" /tmp/acl_env.txt && echo "check_acl_env.sh：无卡机器上给出未通过并继续，不崩溃"
cd dispatch_ab_mock && python3 run_ab.py --quick --acl-backend fake --output /tmp/acl_fake 2>&1 | grep -E "组通过|mock=acl-fake" ; cd ..
# E2E-H 可行性探测 + B 补丁覆盖层。runner 上除了没有卡，也没有 torch / vllm_ascend：探测应以退出码 2 结束。
python3 acl/e2e_probe.py --selftest                  # 临时目录里放假的 torch / torch_npu / vllm / vllm_ascend / safetensors 包：全流程、json schema、退出码 2、策略子进程超时
python3 acl/patch_overlay.py --selftest             # 临时假包：拷贝、patch -p1、A/B sha256 清单校验、diff -ru 存档
# vllm-ascend 0.23.0 的 ⑤ 老路径 A/B：vendored 源码校验 + 加载、夹具自检（A / B / 空白对照等价核对、36 × begin/end/算子、json、r023| 行）、补丁 dry-run
python3 -m py_compile dispatch_ab_mock/src_v023.py acl/run_023_ab.py acl/patch_overlay.py
python3 dispatch_ab_mock/src_v023.py --selftest
python3 dispatch_ab_mock/src_v023.py --verify | tail -1
# r3：仓库版本号（VERSION）、掉图自检（在 vendored 的 platform.py / vllm/config/vllm.py 上原样执行上游函数）、S0 打点（含掉图记录）
python3 -m py_compile tools/repo_version.py acl/check_capture_ladder.py
python3 tools/repo_version.py --selftest
python3 acl/check_capture_ladder.py --selftest
python3 real/s0_tracer.py --selftest
rc=0; out=$(python3 acl/check_capture_ladder.py --max-num-seqs 12) || rc=$?   # 期望 1：12 不在捕获阶梯上，9–12 掉图（bash -e 下不能写 out=$(…); rc=$?）
echo "$out" | grep -E "捕获的批大小|结论"
[ "$rc" -eq 1 ] && echo "check_capture_ladder.py：--max-num-seqs 12 按设计以退出码 1 指出掉图的批大小"
python3 acl/run_023_ab.py --selftest --dev-py39
bash -n patches/*/*.sh
rc=0; out=$(bash patches/v0.23.0/selftest.sh 2>&1) || rc=$?      # 期望 0：拷贝 → patch -p1 --dry-run → 打上 → --source-dir 加载 → 与 A 等价核对（bash -e 下不能写 out=$(…); rc=$?）
echo "$out" | grep -E "dry-run|已打|等价核对|通过  [①②③④⑤]|selftest.sh"
[ "$rc" -eq 0 ] && echo "patches/v0.23.0/selftest.sh：四个补丁 dry-run / 打上 / 加载 / 等价核对（110、120 回移 + 210、211 优化原型）通过"
rc=0; out=$(python3 acl/e2e_probe.py --output /tmp/e2e_probe.json 2>&1) || rc=$?   # 期望 2：没有 torch / vllm_ascend（同样不能写 out=$(…); rc=$?）
echo "$out" | head -1
[ "$rc" -eq 2 ] && python3 -c "import json; r=json.load(open('/tmp/e2e_probe.json')); assert r['schema']=='acl_e2e_probe/1' and r['exit_code']==2 and r['prerequisites']['env']['verdict']=='false' and 'torch' in r['prerequisites']['env']['reason']" \
  && echo "e2e_probe.py：无 torch / vllm_ascend 的 runner 上按设计以退出码 2 结束，结果文件 schema 正确、env.verdict=false"
