# 内网 agent 任务书：鲲鹏 920 上跑图下发主机侧 A/B 测试

> 读者是没有上下文、不能联网的 coding agent。照本文做即可，不需要再去查资料。
> 所有脚本只依赖 Python 标准库和 bash，不装包、不联网、不改系统配置。

## 0. 任务一句话

在这台服务器上把仓库里的 **CPU 侧 A/B 对比测试** 跑完，再做一遍 **NUMA 放置方案矩阵**（鲲鹏每路 4 个 NUMA 节点、两路 8 个，这是鲲鹏区别于其他机器的核心特征），核对结果有效，把结果包交回。**不修改任何被测代码。**

> 这份任务书的前提：**这台机器没有 NPU 卡、没有驱动、没有 CANN**（鲲鹏 950 测试机）。仓库里另有两份任务书对应另外两台机器，它们的前提和这份互不依赖，不要套用：
> `acl/AGENT_TASK.md`（鲲鹏 920，有 HDK + CANN + 卡，但不允许跑模型：只用 ctypes 做极轻的 ACL 运行时探测与调用）、`real/AGENT_TASK.md`（完整真机测试，暂停）。本文所有步骤都不需要卡，也不要去找卡。

---

## 1. 这个仓库在测什么（10 分钟，只为让你知道自己在跑什么）

vllm-ascend 在 FULL 图的 decode 步里，主机要逐层更新图参数（"图下发"）。这段主机 Python 在鲲鹏 920 上每步花多少时间、我们的优化能省多少，目前没有数据。这个测试在**没有 NPU 的机器上**回答这个问题：

| 组 | 是什么 |
|---|---|
| **A** | vllm-ascend main（`28e99314`）的真实源码，原样 import。源码在 `dispatch_ab_mock/source/`，启动时校验 sha256 |
| **B** | 我们对 main 的主机侧优化版（捕获期建计划、同一元数据只解析一次、只覆盖变化的字段、内联提交循环） |
| **B+** | 优化版进阶（任务间共享 kwargs），需真机验证，只作参考 |

NPU 侧（torch、torch_npu、驱动）被替换成"只计数、不耗时"的同签名函数，所以三个组向设备发出的调用次数和顺序完全一样，差别只在主机 Python。

**测到的**：一个 decode 步里，主机 Python 为图下发做的事——元数据构建、参数解析与绑定、提交循环。
**测不到的**：torch_npu/CANN 内部、驱动、设备执行、`synchronize()` 的真实等待。这些要用真机数据折算。
**它不是**：对 vllm-ascend 的功能测试或端到端测试。它不加载模型，不跑 forward。

细节在 `dispatch_ab_mock/对比测试方案.md`，可读可不读。

---

## 2. 环境要求

| 项 | 要求 | 说明 |
|---|---|---|
| Python | **≥ 3.10** | main 源码用了 `dataclass(slots=True)`，3.9 跑不了，脚本会拒绝 |
| 依赖 | 无 | 不需要 torch、CANN、NPU、pip、网络 |
| 在哪跑 | 宿主机最好；容器里也可以 | 容器里 perf 通常没权限（会自动跳过），可见 CPU 受 cpuset 限制（脚本会按允许集合选核） |
| 机器状态 | 尽量空闲 | 测试期间不要并行跑其他重负载；不要改 CPU governor / 频率 |

---

## 3. 执行步骤

在仓库根目录执行。

### 第 0 步：记录版本

```bash
git log -1 --format='%H %cd' && git status --short | head
```

把输出记下来，写进最后的执行报告。`git status` 应为空（或只有 `results/`）；如果 `dispatch_ab_mock/source/` 下有改动，**停下来**，不要继续。

### 第 1 步：环境自检（只读）

```bash
bash intranet/check_env.sh
```

看到最后一行 `== 自检通过` 才继续。它会打印 Python 版本、允许的 CPU、拓扑、当前负载、perf 是否可用。

### 第 2 步：冒烟（约 1 分钟）

```bash
cd dispatch_ab_mock && python3 run_ab.py --quick && cd ..
```

输出末尾"正确性核对"下应该有三行 `N 组通过`。有 `Traceback` 就停下，把完整输出发回来。

### 第 3 步：正式运行（一键，约 15–30 分钟）

```bash
bash intranet/run_all.sh
```

它依次做：自检 → 采集宿主机拓扑 → 自动挑 3 个核（同一路两个 NUMA 节点各一个 + 另一路一个）→ 每个核跑全矩阵 → perf 计数（能用就跑）→ 打包。
想要别的核：`CPUS="0 32 64" bash intranet/run_all.sh`。缩小规模：`MATRIX=default ROUNDS=10 bash intranet/run_all.sh`。

### 第 3b 步：NUMA 放置方案矩阵（必做，一键，约 20–40 分钟）

```bash
bash intranet/run_numa.sh
```

它依次做：自检 → 读拓扑 → 自动生成放置方案（鲲鹏两路 8 节点上是 14 个：不绑 1 个、本地 8 个、只绑核 1 个、同路跨节点 2 个、跨路 2 个；容器 cpuset 受限时按允许范围少生成几个，属正常）→ **每个方案单独起一个进程**跑默认矩阵 → 合成 `numa_*.md` 对比报告 → 打包。

为什么要单独一步：第 3 步只绑核不控内存，而 Linux 默认的内存策略是"第一次写到哪一页，就落在当时运行的核所在节点"，所以进程启动时分配的堆、后导入的字节码落在哪个节点是不可控的。这一步用 `set_mempolicy(MPOL_BIND)` 把进程内存严格绑到指定节点，并**逐页实测验证**页真的在那儿。设计和读法见 `dispatch_ab_mock/NUMA测试设计.md`。

在**宿主机**上跑这一步最好（容器 cpuset 常常只给一部分核和内存节点，跨节点方案会被裁掉）。容器里也能跑，能生成几个方案是几个。

### 第 4 步：核对报告

打开 `dispatch_ab_mock/results/ab_*.md` 和 `results/numa_*.md`，逐项对照第 4 节的验收表。

### 第 5 步：写执行报告

把下面内容写成 `dispatch_ab_mock/results/agent_report.md`（纯文本即可）：

```markdown
# 执行报告
- 仓库 commit：<第 0 步的输出>
- 机器：<lscpu 的 Model name / BIOS Model name、Socket 数、NUMA 节点数、每节点核数、主频>
- 环境：<宿主机 / 容器；openEuler 版本；Python 版本>
- 执行时间：<起止>；当时负载：<loadavg>
- 命令：<实际执行的命令，按顺序>
- 验收表：<第 4 节每一项的实际值>
- 选核：<cpu_plan.txt 的内容>
- NUMA：<numa_plan.txt 的内容>；run_numa.sh 在宿主机还是容器里跑的
- 异常：<没有就写"无"；有就写现象和你做了什么>
```

### 第 6 步：生成文字汇报并回传（**必做**）

```bash
bash intranet/pack.sh          # 能把文件带出内网时，把 bundle 一起带上
bash intranet/report_text.sh   # 打印约 40 行纯文字汇报，同时存到 results/report_text.txt
```

**如果文件带不出内网，这块文字就是全部交付物。** 把 `report_text.sh` 打印的从 `<<<鲲鹏图下发主机侧测试 文字汇报 v1>>>` 到 `<<<结束>>>` 的整段**原样抄出来**（可以截图后再录入），注意：

- 一行一项，不要合并、不要删行；`NA` 表示没有这一项，照抄。
- 数字原样抄，不要四舍五入、不要换单位。
- 抄完在最后附上你自己的两三句话：机器当时是否空闲、有没有报错、你做了什么处置。
- 如果汇报里 `run_all` 段是 `NA`（没跑第 3 步）或 `numa` 段只有 `NA`（没跑第 3b 步），先补跑再生成。

能带出文件时，把 `bundle_<主机名>_<时间>.tar.gz` 和它的 `.sha256` 也一并带上。

---

## 4. 验收表（第 4 步用）

| # | 看什么 | 在哪 | 通过标准 |
|---|---|---|---|
| 1 | 源码校验 | 报告"环境"节 | `5 个文件 sha256 校验通过`，commit `28e99314da8b` |
| 2 | 不是开发模式 | 整份报告 | **不应出现**"开发模式"或 `--dev-py39` 字样；包名不应带 `DEVMODE_` |
| 3 | 正确性核对 | 报告末尾 | 三行都是 `N 组通过`（N > 0），没有 AssertionError |
| 4 | 跨界计数 | 报告"跨界计数"节 | FIA 夹具：`update_begin` = `update_end` = `op_fia` = `event_record` = 层数；三个变体相同 |
| 5 | 核数 | 报告表格的 CPU 列 | 默认应有 3 个不同 CPU；和 `cpu_plan.txt` 对应 |
| 6 | 轮数 | 报告"参数"行 | `rounds=15 loops=200 矩阵=full`（默认） |
| 7 | 数字合理 | "全部夹具"表 | 同一夹具 B step < A step；B+ step ≤ B step（允许个别夹具 B+ 略大，记下来即可）；层数翻倍时 A resolve 大致翻倍 |
| 8 | 抖动 | JSON 的 `stats` | 任选一个夹具，`A/step` 的 p75 与 p25 之比 < 1.5；否则在报告里注明"机器可能不空闲" |
| 9 | perf | `perf_*.csv` | 有则已；没有（perf.log 写明原因）也算通过 |
| 10 | NUMA 方案数 | `numa_plan.txt` | 鲲鹏两路 8 节点、宿主机上跑 → 14 个；少于这个数就把 `numa_plan.txt` 里的"允许的 CPU / 内存节点"那行抄进执行报告 |
| 11 | 内存绑定实测验证 | `numa_*.md` 的"内存验证"列 | 每个 `local` / `same_socket` / `cross_socket` 方案都是 `大块 100% 在节点 N`；**不是 100% 的行不要当数字用**，写进执行报告 |
| 12 | NUMA 报告里正确性 | `results/numa_runs/*.log` | 每个方案的日志都有三行 `N 组通过`；`run_numa.sh` 末尾"失败 0 个" |

| 13 | 文字汇报 | `results/report_text.txt` | 有 `<<<…v1>>>` 和 `<<<结束>>>` 两行；`devmode=0`；`sha_ok=1`；`correct=` 三个数都不是 0；`r|` 行数 = 第 3 步的核数，`nr|` 行数 = `numa_plan.txt` 的方案数 |

任一项不过：**不要修代码，不要重跑到好看为止**。把现象写进执行报告（文字汇报里 `anomaly=` 那一行也要写），连同产物一起回传。

---

## 5. 回传内容

**最低交付：第 6 步的文字汇报（整段抄出）。** 能带出文件时再加上：

| 文件 | 内容 |
|---|---|
| `report_text.txt` | 文字汇报的存档（和抄出来的一致） |
| `ab_*.md` | 中文报告，先看这个 |
| `ab_*.json` | 全部数据：每个夹具每阶段的逐轮原始值（`raw_us`）、分位数、跨界计数、灵敏度表、环境 |
| `ab_*.paired.csv` | 逐轮配对值（`workload,metric,unit,block,variant,value`），供配对块分析 |
| `perf_*.csv` | 每步的 cycles / instructions 等硬件计数器（perf 可用时） |
| `numa_*.md` / `numa_*.json` | NUMA 放置方案对比报告（主表："按类型汇总"）和结构化版 |
| `numa_plan.txt` | 生成了哪些放置方案、依据（拓扑、允许的 CPU / 内存节点） |
| `numa_runs/` | 每个方案一份完整 `ab_*.json`（含逐轮原始值）和运行日志 |
| `host_env.txt` | 宿主机 `lscpu`、`numactl -H`、cpuinfo、docker 镜像列表 |
| `check_env.txt`、`cpu_plan.txt` | 自检输出、选核依据 |
| `run_all.log`、`perf.log` | 完整运行日志 |
| `agent_report.md` | 你写的执行报告 |

---

## 6. 可选加测（主测试通过后，时间允许才做）

- **NUMA 全矩阵**：`MATRIX=full ROUNDS=10 bash intranet/run_numa.sh`（默认矩阵只有 8 个夹具）。
- **只重跑某几类**：`ONLY="local cross_socket" bash intranet/run_numa.sh`。
- **重复三次**（间隔半小时以上），看漂移。每次的包都回传，不要只回传一次。

---

## 7. 故障对照

| 现象 | 原因 | 怎么办 |
|---|---|---|
| `需要 Python >= 3.10` | Python 3.9（openEuler 22.03 自带） | 换 3.10+ 的环境；**不要**加 `--dev-py39` |
| `--cpu N 不在当前进程允许的 CPU 集合里` | 容器 cpuset 限制 | 不要传 `CPUS`，让脚本自动选；或按报错里列出的允许集合指定 |
| `源码 sha256 不匹配` | `dispatch_ab_mock/source/` 被改动 | 停下，回传 `git status` 和 `git diff`，不要继续 |
| `AssertionError` 在正确性核对 | 脚本或环境有问题 | 停下，回传完整输出 |
| 报告里 CPU 列只有一个值、`cpu_plan.txt` 写"拓扑未知" | 读不到 `/sys` 和 `lscpu` | 照常回传，在执行报告里手工写明 CPU 编号与 NUMA 节点的对应（`lscpu -e`） |
| perf 跳过 | 容器无权限或没装 perf | 正常，不影响主测试；想要计数器就在宿主机上再跑一次 `run_all.sh` |
| p75/p25 抖动大 | 机器不空闲或变频 | 在执行报告里注明 loadavg；不要自行结束别人的进程 |
| `--membind N 不在当前进程允许的内存节点里` | 容器 `--cpuset-mems` 只给了部分节点 | `numa_plan.py` 本来就只在允许范围内生成；若仍出现，照常回传，在执行报告里写明 |
| `内存绑定失败：set_mempolicy ...` | 内核 / 容器 seccomp 禁了该系统调用 | 照常回传；在宿主机上（不进容器）再跑一次 `run_numa.sh` |
| NUMA 报告里某行"内存验证"不是 100% | 绑定没完全生效 | 这一行的数字不要用；写进执行报告，连同 `numa_runs/` 回传 |
| `numa_plan.txt` 只有 1–2 个方案 | 容器 cpuset 限到了一个节点 / 这台机器确实只有 1 个节点 | 看 `lscpu` 的 `NUMA node(s)`：是 8 就在宿主机上重跑；是 1 就照常回传并在报告写明 |

---

## 8. 禁止事项

1. 不改 `dispatch_ab_mock/source/`、`mock_npu.py`、`variant_b.py`、`main_src.py`、`run_ab.py`、`numa_policy.py`。有想法写进执行报告。
2. 不用 `--dev-py39` / `DEV=1` 出汇报数字。
3. 不 `pip install`、不联网、不改系统配置（governor、irqbalance、`kernel.numa_balancing`、防火墙等）。`numa_policy.py` 只改**本进程**的内存策略，进程退出即消失，这是允许的。
4. 测试期间不并行其他重负载。
5. 不挑选、不修饰结果：跑几次就回传几次。

---

## 9. 真机阶段（暂停中，只做摸底）

这台测试服务器**没有 NPU 卡**，真机阶段在内网里有 NPU 的鲲鹏宿主机上做，入口是 `real/AGENT_TASK.md`。它目前**暂停**（外网没有机器构建镜像），你现在只做一件事：

```bash
bash real/survey_npu_host.sh > real/out/npu_host_survey_$(hostname -s).txt 2>&1      # 在 NPU 宿主机上，只读
```

把生成的文件和其他结果一起交回。**不要**在真机上加载镜像、起容器、改 vllm-ascend、打补丁、动驱动。

仓库里已经备好真机阶段要用的三样东西（`real/bench_serve.sh` 的 `S0=1` 分环节打点、`NUMA_NODE=` 绑到 NPU 所在节点、`real/s0_tracer.py`），现在**不要跑**；摸底文件里每张卡的 `numa_node` 就是将来 `NUMA_NODE=` 要填的值。

另有一份介于两者之间的任务书 `acl/AGENT_TASK.md`，针对**另一台**机器（鲲鹏 920，有 HDK + CANN + 卡，但同样不允许跑模型）：它只用 ctypes 做极轻的 ACL 运行时探测和 KB 级拷贝，把驱动入口成本加回这份 mock 测试。如果你所在的机器其实有卡、有 CANN，而任务安排你做那一项，就改按 `acl/AGENT_TASK.md`；两份任务书不要在同一台机器上混着做。
