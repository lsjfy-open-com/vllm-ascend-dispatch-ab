# 内网 agent 任务书：鲲鹏 920 上跑图下发主机侧 A/B 测试

> 读者是没有上下文、不能联网的 coding agent。照本文做即可，不需要再去查资料。
> 所有脚本只依赖 Python 标准库和 bash，不装包、不联网、不改系统配置。

## 0. 任务一句话

在这台服务器上把仓库里的 **CPU 侧 A/B 对比测试** 跑完，核对结果有效，把结果包交回。**不修改任何被测代码。**

---

## 1. 这个仓库在测什么（10 分钟，只为让你知道自己在跑什么）

vllm-ascend 在 FULL 图的 decode 步里，主机要逐层更新图参数（"图下发"）。这段主机 Python 在鲲鹏 920 上每步花多少时间、我们的优化能省多少，目前没有数据。这个测试在**没有 NPU 的机器上**回答这个问题：

| 组 | 是什么 |
|---|---|
| **A** | vllm-ascend main（`21cbba2b`）的真实源码，原样 import。源码在 `dispatch_ab_mock/source/`，启动时校验 sha256 |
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

### 第 4 步：核对报告

打开 `dispatch_ab_mock/results/ab_*.md`，逐项对照第 4 节的验收表。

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
- 异常：<没有就写"无"；有就写现象和你做了什么>
```

### 第 6 步：重新打包并回传

```bash
bash intranet/pack.sh
```

把最后打印的两个文件（`bundle_<主机名>_<时间>.tar.gz` 和它的 `.sha256`）拷出来交回。

---

## 4. 验收表（第 4 步用）

| # | 看什么 | 在哪 | 通过标准 |
|---|---|---|---|
| 1 | 源码校验 | 报告"环境"节 | `5 个文件 sha256 校验通过`，commit `21cbba2bbc8f` |
| 2 | 不是开发模式 | 整份报告 | **不应出现**"开发模式"或 `--dev-py39` 字样；包名不应带 `DEVMODE_` |
| 3 | 正确性核对 | 报告末尾 | 三行都是 `N 组通过`（N > 0），没有 AssertionError |
| 4 | 跨界计数 | 报告"跨界计数"节 | FIA 夹具：`update_begin` = `update_end` = `op_fia` = `event_record` = 层数；三个变体相同 |
| 5 | 核数 | 报告表格的 CPU 列 | 默认应有 3 个不同 CPU；和 `cpu_plan.txt` 对应 |
| 6 | 轮数 | 报告"参数"行 | `rounds=15 loops=200 矩阵=full`（默认） |
| 7 | 数字合理 | "全部夹具"表 | 同一夹具 B step < A step；B+ step ≤ B step（允许个别夹具 B+ 略大，记下来即可）；层数翻倍时 A resolve 大致翻倍 |
| 8 | 抖动 | JSON 的 `stats` | 任选一个夹具，`A/step` 的 p75 与 p25 之比 < 1.5；否则在报告里注明"机器可能不空闲" |
| 9 | perf | `perf_*.csv` | 有则已；没有（perf.log 写明原因）也算通过 |

任一项不过：**不要修代码，不要重跑到好看为止**。把现象写进执行报告，连同产物一起回传。

---

## 5. 回传内容

| 文件 | 内容 |
|---|---|
| `ab_*.md` | 中文报告，先看这个 |
| `ab_*.json` | 全部数据：每个夹具每阶段的逐轮原始值（`raw_us`）、分位数、跨界计数、灵敏度表、环境 |
| `ab_*.paired.csv` | 逐轮配对值（`workload,metric,unit,block,variant,value`），供配对块分析 |
| `perf_*.csv` | 每步的 cycles / instructions 等硬件计数器（perf 可用时） |
| `host_env.txt` | 宿主机 `lscpu`、`numactl -H`、cpuinfo、docker 镜像列表 |
| `check_env.txt`、`cpu_plan.txt` | 自检输出、选核依据 |
| `run_all.log`、`perf.log` | 完整运行日志 |
| `agent_report.md` | 你写的执行报告 |

---

## 6. 可选加测（主测试通过后，时间允许才做）

- **每个 NUMA 节点各一核**：`CPUS="0 32 64 96 128 160 192 224" bash intranet/run_all.sh`（编号按 `lscpu -e=CPU,NODE,SOCKET` 的实际输出改）。用来画"跨节点代价"。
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

---

## 8. 禁止事项

1. 不改 `dispatch_ab_mock/source/`、`mock_npu.py`、`variant_b.py`、`main_src.py`、`run_ab.py`。有想法写进执行报告。
2. 不用 `--dev-py39` / `DEV=1` 出汇报数字。
3. 不 `pip install`、不联网、不改系统配置（governor、 irqbalance、防火墙等）。
4. 测试期间不并行其他重负载。
5. 不挑选、不修饰结果：跑几次就回传几次。

---

## 9. 第二阶段：在真机（有 NPU）上给 vllm-ascend 打补丁并测试——**现在不要做**

这个仓库目前**只有 CPU 侧的代理测试**。真机那一步需要三样东西，仓库里都还没有：

1. **B 的真机补丁**。`variant_b.py` 只是测试里的一个类，不是能装进 vllm-ascend 的补丁。
2. **版本前提**。A 是 main（含 UpdatableGraph #16798、#21191、#15579）。如果真机装的是 v0.23，没有这些，B 无处可打——要么真机升到 main，要么先把这三项回移到 v0.23。这是一个待决定的事项。
3. **真机采集脚本**：S0 打点（①–⑥ 环节起止时间戳）、真机进程里的调用计数壳、profiler 采集。schema 见 `.research/kunpeng920_pack/templates/step_trace.csv`。

在收到明确的第二阶段指令之前，不要在真机上改 vllm-ascend，也不要自行打补丁。
