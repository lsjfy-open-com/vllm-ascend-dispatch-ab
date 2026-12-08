# 双机开机验证方案（B0–B6，约 3.5 h）

依据 `opencode-validation-brief.md`。**现阶段只编纂，不连机器、不下载、不复制权重。**
构建基线固定为已验证的 PGO+LTO 解释器（`py-pgo`）；本轮只研究"社区优化生效后鲲鹏仍暴露的主机等待"。

- 编写日期 2026-12-08；证据落 `evidence/live-<开机日>/boot/`
- 记法：`[K]` 鲲鹏 920、`[X]` x86+910B2C；`[只读]` 不启动服务；`[作业]` 占用卡
**开机实测（2026-12-08，已回填）**：两端 4B（`Qwen3.5-4B`）全量哈希一致 → A 级，可做双机对照；27B 两端均无 → 缺失，跳过 §3；
x86 系统解释器 `CONFIG_ARGS` 只有 `--enable-shared` → **确证无 PGO/LTO**，"部署态对比"口径定稿。
细节见 `evidence/live-20261209/boot/{preflight,identity}.md`。

- 本版已并入 Codex 对 §1 的审阅：两个根目录一次遍历、`text_config` 回退、分片边界校验、
  **模型目录严格只读**（摘要写到证据目录）、身份判定降级为"清单 → 结构指纹 → 不下结论"三级

---

## 0 开机后第一屏（复制执行，只读，10 min）

```bash
export HF_HUB_OFFLINE=1 TRANSFORMERS_OFFLINE=1                       # 两端都设
findmnt -T /mnt/moark-models -o TARGET,SOURCE,FSTYPE,OPTIONS          # [K]
findmnt -T /data/kp1207/model -o TARGET,SOURCE,FSTYPE,OPTIONS         # [X]
npu-smi info | head -20; npu-smi info -t memory | head -20            # 两端
uptime; cat /proc/loadavg
cat /sys/fs/cgroup/cpu.stat 2>/dev/null || cat /sys/fs/cgroup/cpu/cpu.stat   # v2 无则读 v1
pgrep -af 'measured|vllm|series|build-' || echo clean                 # 竞争检查
python3 -c 'import vllm, vllm_ascend; print(vllm.__version__, vllm_ascend.__file__)'
git -C "$(python3 -c 'import vllm_ascend,os;print(os.path.dirname(vllm_ascend.__file__))')" rev-parse --short HEAD 2>/dev/null || echo "no-git (用文件 sha256 作指纹)"
```

判读：`findmnt` 必须是本地块设备（不是 nfs/fuse 远端）；`nr_throttled` 非零要记进锁定表；
`pgrep` 有输出则本轮不启动，先记 `competition.log`。

---

## 1 B0 模型闸门（只读，两端各 5 min）

候选根目录：`[K] /mnt/moark-models`、`[X] /data/kp1207/model`。**只检查已存在目录，不做任何网络访问。**

```bash
for d in /mnt/moark-models /mnt/moark-models/*/ /data/kp1207/model /data/kp1207/model/*/; do
  [ -f "$d/config.json" ] || continue
  echo "== $d"; realpath "$d"; du -sh "$d"
  python3 - "$d" <<'PY'
import json, sys, pathlib
c = json.loads((pathlib.Path(sys.argv[1]) / 'config.json').read_text())
keys = ('model_type', 'architectures', 'num_hidden_layers', 'hidden_size',
        'num_attention_heads', 'num_key_value_heads', 'head_dim',
        'torch_dtype', 'quantization_config', 'vocab_size', 'max_position_embeddings')
print(json.dumps({k: c.get('text_config', {}).get(k, c.get(k)) for k in keys}, ensure_ascii=False))
PY
  ls "$d" | grep -E 'safetensors$|index.json|tokenizer|\.incomplete|\.lock' | head -20
  find "$d" -name '*.incomplete' -o -name '*.lock' | head -3          # 有则判为未下完
done
```

分片完整性与量化（**按 index 逐个分片核对，不猜**）。摘要一律写到证据目录，**模型目录保持只读**
（可能是只读挂载，也可能是两端共享的同一份数据）：

```bash
: "${D:?请先将 D 设为上一步找到的模型绝对路径}"
EVID="${EVID:-$(pwd)/boot-$(date +%m%d)}"; mkdir -p "$EVID"
python3 - "$D" <<'PY'
import json, sys, struct, pathlib
d = pathlib.Path(sys.argv[1])
idx = next(d.glob('*.safetensors.index.json'), None)
shards = sorted({v for v in json.loads(idx.read_text())['weight_map'].values()}) if idx else sorted(p.name for p in d.glob('*.safetensors'))
assert shards, "missing weights"
total, dtypes, tensors = 0, {}, 0
for name in shards:
    p = d / name
    with p.open('rb') as f:
        n = struct.unpack('<Q', f.read(8))[0]
        hdr = json.loads(f.read(n))
    assert p.stat().st_size > 8 + n, f'{name}: truncated'
    for k, v in hdr.items():
        if k == '__metadata__': continue
        assert 0 <= v["data_offsets"][0] <= v["data_offsets"][1] <= p.stat().st_size-8-n, name
        tensors += 1; dtypes[v['dtype']] = dtypes.get(v['dtype'], 0) + 1
        total += (v['data_offsets'][1] - v['data_offsets'][0])
print(json.dumps({'shards': len(shards), 'tensors': tensors,
                  'dtypes': dtypes, 'param_bytes': total}, ensure_ascii=False))
PY
# 实际可读性：每个分片首尾各读 8 MiB，失败即判不可用
for s in "$D"/*.safetensors; do
  sz=$(stat -c%s "$s"); dd if="$s" of=/dev/null bs=1M count=8 status=none || echo "READ-FAIL $s"
  dd if="$s" of=/dev/null bs=1M count=8 skip=$(( sz/1048576 > 8 ? sz/1048576 - 8 : 0 )) status=none || echo "READ-FAIL $s"
done
sha256sum "$D"/config.json "$D"/tokenizer*.json "$D"/*.index.json | tee "$EVID/identity.sha256"
# A 级身份（可选）：全量权重哈希，两端各跑一次、拉回本地 diff；不要在模型目录里落任何文件
# time sha256sum "$D"/*.safetensors | sed 's# .*/# #' | sort -k2 > "$EVID/weights.sha256" 
# tokenizer 与 config 是否自洽（防止换了 tokenizer 或截断词表）
python3 - "$D" <<'PY'
import json, sys, pathlib
d = pathlib.Path(sys.argv[1]); cfg = json.loads((d / 'config.json').read_text())
tj = d / 'tokenizer.json'
if tj.exists():
    vocab = json.loads(tj.read_text()).get('model', {}).get('vocab', {})
    print({'tokenizer_vocab': len(vocab), 'config_vocab': cfg.get('vocab_size'),
           'match': len(vocab) == cfg.get('vocab_size')})
for f in ('tokenizer_config.json', 'special_tokens_map.json'):
    p = d / f
    if p.exists():
        print(f, json.loads(p.read_text()).get('tokenizer_class') or 'ok')
PY
```

revision 探测顺序（有就记，没有就用内容摘要，不许留空）：

```bash
ls -d "$(dirname "$(dirname "$D")")"/snapshots/* 2>/dev/null | head -3   # HF 缓存：models--org--name/snapshots/<rev>
cat "$(dirname "$(dirname "$D")")"/refs/main 2>/dev/null
python3 -c 'import json,sys; print(json.load(open(sys.argv[1])).get("_name_or_path"))' "$D/config.json"
```

三者都拿不到时，revision 记为 `sha256:<$EVID/identity.sha256 的摘要>`，报告里必须注明"内容摘要，非上游发布号"。

**身份判定**（结论写进 `$EVID/identity.md`，不靠目录名）：

| 级别 | 依据 | 能下的结论 |
|---|---|---|
| **A 权重清单** | 发布方的 weight SHA-256 清单，或可信快照 revision + 两端全量哈希一致 | 同版同量化，**可做双机对照** |
| **B 结构指纹** | revision 相同 **且** `config/index/tokenizer` 摘要相同 **且** `dtypes`/`tensors`/`param_bytes` 相同 | 视为同版，标注"结构指纹一致，未做全量哈希" |
| **C 其余** | 只有目录名、大小、分片数相同 | **不下同版结论**；只做单机，报告写"权重一致性未确认" |

优先 A；拿不到清单就 B；B 也不成立就 C。**config 和 index 摘要只能初筛，不能单独证明权重相同**；
`dtypes` 或 `param_bytes` 不一致 → 直接判不同模型（不同量化），禁止混做双机对照。

| 情形 | 本轮做什么 | 记录 |
|---|---|---|
| 两端都有同版同量化 27B（A 级或 B 级） | **双机 27B 对照** | 两端完整指标；B 级注明"未做全量哈希" |
| 只有一端有 27B | 该端做 27B 单机定位；双机对照用 4B | 缺项写进报告"证据局限" |
| 两端都有 27B 但身份只到 C 级 | **不做 27B 双机对照**，各自单机 | 报告写"权重一致性未确认" |
| 两端都无 27B | **双机 4B 为主**（快速回归） | 27B 标记"缺失"，不估算 |
| 同型号但量化/分片不同 | 视为不同模型，禁止对照 | 分别记录 |

---

## 2 B1 锁定表（跑任何作业前填完，缺一项不许开始）

| 项 | [K] | [X] |
|---|---|---|
| 模型路径 / revision 或权重清单 | | |
| 量化（safetensors dtype 分布） | | |
| 卡型 / 卡数 | 910B2 ×2 | 910B2C ×? |
| 精度 (dtype) / TP | | |
| 图模式 / capture sizes | | |
| 异步调度 | | |
| 流量（并发 / 输入 / 输出 / 轮数） | | |
| **总物理核预算**（进程初始化前生效） | | |
| 软件提交（vllm / vllm-ascend / torch_npu / 系统解释器） | | |
| 解释器 | `/data/kp1207/isa1208/py-pgo` | stock |
| **社区项是否全开**（CPU binding / ACLGraph / 异步 / shape 路由） | 逐项已开/未开 + 日志行号 | 同左 |

**本轮基线的定义**（写死在表头，复查时不再讨论）：*社区项全开 + PGO+LTO 解释器 + 锁定配置*。
社区项逐个在 `server.log` 里找到生效痕迹（绑核日志、`cudagraph_mode`、async 开关、shape 分桶命中），
找不到就当"未生效"记在表里——**没记 = 没开**，后面所有"仍有主机等待"的结论都以这张表为前提。

服务只允许接收 B0 核实过的本地绝对路径；启动命令里显式带 `HF_HUB_OFFLINE=1 TRANSFORMERS_OFFLINE=1` 与 `--model <已核实路径>`，
**不写 model id**（写 id 就会触发解析/下载路径）。

核预算的两个数字先写死：**总配额 12 核（cgroup）＋ 测量亲和 8 核**。预算必须对**父进程**生效、
由子进程继承，运行中不允许再改（改了则该轮作废）：

```bash
# 启动前：cgroup 配额 + 亲和（沿用现有预算脚本；脚本对父进程设，spawn 出的 worker 继承）
/data/kp1207/lock_cpu_budget 144 8 <python> measured.py ...
# 启动后：逐个 PID 验证（含 spawn 出来的 worker）
for p in $(pgrep -f 'vllm|python3.12 .*api_server'); do
  echo "$p $(cat /proc/$p/status | grep -E 'Cpus_allowed_list|Mems_allowed_list' | tr '\n' ' ')"
done
LOG=/data/kp1207/isa-jl/results/base-1/server.log      # 换成该轮实际文件
grep -i 'cpu_bind\|binding' "$LOG" | head -5            # 社区绑核是否真的生效
```

判定：`Cpus_allowed_list` 必须是那 8 个核的集合（不是 0-191），`Mems_allowed_list` 必须与父进程一致；
若社区绑核又改了亲和（日志里能看到不同的核集），记录"社区绑核覆盖了预算"并按**社区结果**继续，
但这一条要写进报告，因为它让"总核数相同"的前提失效。

任一子进程与预算不符 → 该轮作废，先修启动方式。

---

## 3 B2 27B 单卡可行性（先算账，再决定要不要加载）

```
权重字节 = 参数量 × 每参字节            # 从 B0 的 dtypes 实测取：bf16=2、w8a8/int8=1、w4=0.5
KV 字节   = 2(K+V) × 层数 × kv_heads × head_dim × kv_bytes × 序列长度 × 最大并发
           # kv_bytes 取锁定表的 KV cache dtype（bf16=2）；序列长度 = 输入上限 + 输出上限
图捕获预留 ≈ 已验证的 4B 上界 × (27B/4B 的激活比)   # 只用实测比例，不拍脑袋
```
量级参考（bf16、8k 序列、并发 4）：27B 权重 ≈ 54 GB；KV ≈ 2×48 层×8 头×128×2B×8k×4 ≈ 6.3 GB。
**权重是主项**——量化版本能不能单卡，先看 `dtypes`，不要按"27B 就是 54 GB"直接判死。

闸门：`npu-smi` 空闲 HBM − (权重 + KV + 图预留) < 8 GiB → **记录阻塞，不加载、不扩租**，直接回落到 4B。
通过则 `[作业]` 只跑 1 次首字 + 1 次 16 字，记录 `compile_time`、峰值 HBM、是否 OOM。

---

## 4 B3 基线 + 关联 trace（无探针，两端各 1 组）

- 配置：锁定表的值；**单并发与并发 4 分开记录**（两次独立作业，不混）
- 采集：TTFT p50、TPOT p50、CPU/token、吞吐 tok/s、峰值 HBM、首次编译耗时、`correctness_digest`
- trace：同一步上的 **host enqueue / D2H / NPU kernel** 三段关联（每端 1 份即可，不采第二轮）
- 退出条件：digest 与锁定表不符、或 `nr_throttled` 增量 >0 → 该组作废重跑

输出位置：`evidence/live-<日>/boot/<端>/base-{c1,c4}/{metrics.json,trace/,server.log,loaded.json}`

---

## 5 B4 查重（只读，可与 B3 并行）

对**部署版本**与**上游提交**同时核对，每项给"已修 / 未修 / 版本不可比"三态，不猜：

| 目标 | 查什么 | 位置 |
|---|---|---|
| CPU binding | `enable_cpu_binding` 的实现、生效日志、绑核范围 | `vllm_ascend/` 内 grep `cpu_binding`；`server.log` |
| GDN FLA | `fla_gdn_prefill` 的 contiguous 数量、是否 required 而非 defensive | 部署版 `device/device_op.py`（快照 `collected/source-0.30.0-measured/`） |
| ACLGraph | 图捕获入口、`cudagraph_mode` 分支、capture sizes 处理 | `platform.py`、`config/compilation.py` |
| 异步准备 | 已有 async scheduling / overlap 的边界 | `v1/engine/core.py`、`worker/model_runner_v1.py` |
| shape 路由 | 精确 shape 表、保底路径、分桶 | `vllm_ascend/` 内 grep `shape`、`bucket`、`fallback` |

**"部署版"与"上游"必须各自锚定到可复现的提交**，否则三态判不出来：

```bash
# 部署版：服务实际加载的那份（不是 pip 说的那份）
python3 -c 'import vllm_ascend, vllm; print(vllm_ascend.__file__, vllm.__version__)'
python3 -c 'import importlib.metadata as m; print(m.version("vllm-ascend"))'
# 服务器上的源码目录若无 .git，就用文件 sha256 作为"部署版指纹"
sha256sum $(python3 -c 'import vllm_ascend,os;print(os.path.dirname(vllm_ascend.__file__))')/device/device_op.py
# 上游：记录 tag 与 commit，别只写分支名
# 例：vllm-project/vllm-ascend  v0.30.0 -> <commit sha>；文件级对照用 raw.githubusercontent 的固定 sha URL
```

三态定义（必须给证据形式，不能只写结论）：

| 结论 | 证据形式 |
|---|---|
| 已修 | 上游该函数/分支与部署版不同，且差异恰好覆盖我们提出的机制；给出 diff 行 |
| 未修 | 上游与部署版在该处一致（文件 sha256 相同或 diff 为空） |
| 版本不可比 | 该函数在部署版不存在 / 上游已重构；写清各自版本号，不做"应该修了"的推断 |

判定产物：`evidence/live-<日>/boot/dedup.md`，每条一行：`目标 | 部署版指纹 | 上游 tag+sha | 三态 | 证据链接`。

---

## 6 B5 候选 A/B（只测查重后仍成立的项）

优先级来自 `framework/next-queue.md`，但**本轮最多测 2 组**，按以下顺序：

1. **精确 shape 路由 / 保底路径**（已有证据支持，独立测试，单变量）
2. **众核候选**：必须先证明"下一步有可提前准备的只读字段"，通过下表才算证明；再做**总核数不变**的对照
   （8 核全用 vs 7 核干活 + 1 个近端准备核），总核数一变结论作废。

   | 证明项 | 要求 | 不满足时 |
   |---|---|---|
   | 字段名 | 具体到张量/标量名与来源（如 `slot_mapping`、`cu_seqlens`） | 不许进 A/B |
   | 读取点 | 函数名 + 行号，且能证明在下一步开始前就已可读 | 视为"不能提前准备" |
   | 是否只读 | 该字段在准备阶段不被写；有写依赖则放弃 | 放弃 |
   | 提前窗口 | 准备耗时 < 该次等待空洞的 50%（用 trace 的空洞长度作分母） | 收益为负，放弃 |
   | 失败回退 | 准备核失败时退回原路径且不改变结果（digest 一致） | 不许上线 |

每条按模板记：

| 字段 | 要求 |
|---|---|
| 基线 | 同一轮内相邻启动的对照臂 |
| 唯一变量 | 一句话；两处以上改动 → 拆开 |
| 命令 | 可直接复制的完整启动 + 测量命令 |
| 输出 | 目录约定 `.../<id>-<arm>-<rep>/` |
| 退出条件 | 先写死（如 "TTFT 改善 <4% 且 <5/6 同向 → 关闭"） |
| 轮次/顺序 | ≥6 轮，ABAB/ABBA 交替；单并发与并发 4 分开 |
| 正确性 | digest 必须等于基线，否则该轮作废 |

---

## 7 指标与算法（报告口径）

1. 每端先算**配对改善**：同轮内 `(臂−基线)/基线`，取中位数 + 同向轮数（不看均值、不跨窗口）。
2. 再算**绝对差变化**：`(K−X)` 优化前 vs 优化后，单独一行，**不与配对百分比混写**。
3. 四项分开报告：TTFT、TPOT、CPU/token、吞吐；另列 HBM 峰值、编译时间、digest。
4. 单并发与并发 4 各自成表，不做加权平均。

---

## 8 B6 收口与释放

- 原始件全部回传并 `sha256sum` 校验；`pgrep` 确认为空；记录实例 ID 与关机时间。
- 报告必须包含：目标配置（锁定表）、**证据局限**（单机单卡、邻居负载、无 perf、capture sizes 口径、27B 缺项）、
  以及"服务器可释放条件"（所有 raw 已归档 + 私仓已推 + 无残留进程）。
- 未通过闸门的项写"阻塞 + 原因"，不写估算值。

**缺项登记（没有就写"无"，留空视为未做）**

| 缺项 | 影响 | 处理 |
|---|---|---|
| 27B 仅一端有 / 两端都无 | 无法做 27B 双机对照 | 回落 4B，单列 |
| 同模型但量化不同 | 禁止对照 | 分别单机报告 |
| 图模式 / capture sizes 两端不一致 | 绝对差不可直接减 | 只报配对改善 |
| x86 凭据不可用 | 无双机基线 | 只做单机定位，结论降级 |
| 模型身份只到 C 级 | 无双机结论 | 各自单机，报告标注"权重一致性未确认" |
| 社区项未全开（§2 表有"未开"） | "残留主机等待"的前提不成立 | 先补开或明确降级为"默认配置"对照 |

**释放检查（五项全勾才关机）**

```bash
pgrep -af 'vllm|measured|series|build-' || echo NO-PROC
npu-smi info | head -5                       # 显存已释放
tar czf /tmp/raw-$(date +%m%d).tgz results results-* 2>/dev/null && sha256sum /tmp/raw-*.tgz
```
- [ ] raw 已拉回本地并校验 sha256
- [ ] 私仓已推（`vllm-ascend-dispatch-ab`）
- [ ] 报告已写：目标配置 + 证据局限 + 缺项登记
- [ ] 无残留进程、显存已释放
- [ ] 实例 ID 与关机时间已记录

---

## 9 时间表（开机后）

| 时段 | 内容 | 占卡 |
|---|---|---|
| 0–10 min | §0 只读第一屏 + 竞争检查 | 否 |
| 10–25 min | B0 模型闸门（两端） | 否 |
| 25–35 min | B1 锁定表 + 亲和验证 | 否 |
| 35–50 min | B2 27B 算账（可能直接回落 4B） | 短暂 |
| 50–110 min | B3 基线（单并发 + 并发 4） | 是 |
| 并行 | B4 查重（本地读） | 否 |
| 110–170 min | B5 两组候选 A/B | 是 |
| 170–200 min | B6 归档 + 释放 | 否 |

**本轮不做**：跨机复制/转换权重、自动下载、扩租、非同版模型对照、跨窗口比较、把配置项计入贡献。

---

## 10 与 brief 的条款对照（评审用）

| brief 条款 | 本文位置 | 状态 |
|---|---|---|
| 1 两端只读查模型 / findmnt / realpath / config / tokenizer / 全部分片 / 可读性 | §0、§1 | 覆盖，含 revision 探测与 tokenizer 自洽校验 |
| 1 身份、revision、量化、完整性 | §1 三级身份判定（清单 → 结构指纹 → 不下结论）+ safetensors 头 + 首尾读取 | 覆盖，摘要落证据目录，模型目录只读 |
| 1 离线约束、只收已核实本地路径、不下载/不复制/不转换 | §0、§2 | 覆盖（禁写 model id） |
| 1 27B 双机前提 / 单端定位 / 回落 4B / 记录缺项 | §1 判定表、§8 缺项登记 | 覆盖 |
| 1 不同模型或量化禁止混比 | §1 判定表末行 | 覆盖 |
| 2 27B 单卡 HBM/KV/图捕获预验，不适配记阻塞不扩租 | §3 | 覆盖（含 8 GiB 余量闸门） |
| 2 锁定模型/提交/卡型/精度/图模式/异步/流量/核预算 | §2 锁定表 | 覆盖 |
| 2 核预算在进程初始化前生效 | §2 机制段 | 覆盖（父进程 cgroup + 继承 + 不许中途改） |
| 2 验证子进程亲和、内存节点、社区绑核 | §2 验证段 | 覆盖（含"社区覆盖预算"的记录规则） |
| 3 查重到部署版与上游提交 | §5 | 覆盖（部署指纹 + 上游 tag+sha + 三态定义） |
| 3 首批无探针基线 + 同步 host enqueue/D2H/kernel trace | §4 | 覆盖 |
| 3 shape 路由/保底路径独立测试 | §6 第 1 项 | 覆盖 |
| 3 众核需先证明可提前准备的只读字段，同总核数对照 1 个准备核 | §6 第 2 项 + 证明表 | 覆盖 |
| 3 单并发与并发 4 分开 | §4、§7 | 覆盖 |
| 4 基线/唯一变量/命令/输出/退出/轮次与顺序 | §6 模板 | 覆盖 |
| 4 七项指标分开 | §7 | 覆盖 |
| 4 两端配对改善 + 绝对差变化 | §7 | 覆盖 |
| 4 目标配置/证据局限/可释放条件 | §8 | 覆盖 |
| 4 只编纂、不启动远程作业 | 全文 | 遵守 |

---

## 11 本版改动（相对上一版，便于评审）

| # | 改动 | 来源 | 为什么重要 |
|---|---|---|---|
| 1 | §1 两个根目录一次遍历，`config.json` 读不到 `text_config` 时自动回退 | Codex 审阅 | 同机只跑一条命令；VL/嵌套配置不再静默读空 |
| 2 | 分片循环加 `assert shards`、`data_offsets` 上界校验、`D` 变量守卫 | Codex 审阅 | 空索引/截断分片会当场失败，而不是加载到一半才报错 |
| 3 | 摘要改写到 `$EVID`，模型目录严格只读（去掉 `tee "$D/.identity.sha256"`） | Codex 审阅 | 共享/只读挂载上不会因写文件失败或污染数据 |
| 4 | 身份判定改为 A/B/C 三级：权重清单 → 结构指纹 → 不下结论 | Codex 审阅 | 原先"config+index 摘要相同即同版"过宽，可能把不同量化当对照 |
| 5 | §2 增加"社区项是否全开"一行 + 基线定义段 | 本轮补充 | 研究的是"社区优化生效后残留的主机等待"，社区项没开则整个结论不成立 |
| 6 | §0 增加版本/提交采集 | 本轮补充 | 部署指纹不复现时，B4 的三态判定没有锚点 |
| 7 | §9/§10 顺序修正（原文件把条款对照排在时间表前） | 本轮修正 | 阅读顺序与正文编号一致 |
