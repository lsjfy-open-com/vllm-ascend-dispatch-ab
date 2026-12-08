# 鲲鹏与 x86 的推理主机开销研究

[双机研究方向初筛](docs/screen-20261207.md)记录每个试次从启动起的核预算、源码来源、逐步调度验收和候选取舍。

[12 月 7 日源码补丁实测](docs/live-20261207.md)对照了固定图配置下的状态索引与 GDN 布局修改。

**已实测 prefill 分段图对首 token 的影响。** [首 token 研究](docs/live-prefill.md)。**暖启动、众核和 NUMA 候选已上机。** [双机优化实测](docs/live-optimization.md)。**首轮双机基线已实测。** [12 月 4 日结果与 profiling](docs/live-20261204.md) 记录实际硬件、指标和启动及下发发现。以下为预先制定的实验设计。 首轮按鲲鹏 920 和 x86 各配一张同型号、同容量昇腾卡，TP=1，每个模型实例用一张卡。历史主机回放已观察到下发差距；真实服务上的跨架构差距、众核补偿能力与优化是否成功，等双机数据决定。

- [主机侧占用与空等分析](../鲲鹏920_主机侧占用与空等分析.md) 用 profiler 时间线把 decode 与 prefill 拆成"设备在算 / 设备等人 / 谁在跑"，并给出 prefill 逐算子优化设计与众核部署优先级。配图见 [时间线图](docs/timeline.html)，读法见该文 7.5。
- [HTML 研究报告](index.html) 可以直接用浏览器打开。含历史证据、实现顺序、两核追平所需条件、实验选择与决策口径。
- [设计与代码落点](docs/design.md) 解释编译、图下发、并行准备和 ARM 原生指令各在哪一层做，以及依赖、回退与社区来源。
- [双机执行手册](RUNBOOK.md) 从机器准备到同时派发、profiling 和回收。服务执行入口为 [service_trial.py](tools/service_trial.py)，主机阶段回放为 [host_replay.py](tools/host_replay.py)。
- [测量与分析](docs/measurement.md) 说明配对运行、逐请求指标、样本量、重复噪声与正确性检查。[四格分析器](tools/gap.py) 同时给出两平台原版/候选绝对值和差距变化。
- [实验台账](docs/experiments.md) 登记已核实的历史实验、本次工程验证、待做的上机顺序和每次试验要填的字段。[原表索引与校验值](evidence/sources.csv) 对应仓库根目录的历史归档。

## 租机前的决策

优先匹配历史环境的 Ascend 910B2 64 GB 和同一软件栈。请供应方确认 x86 主机也支持该型号卡、驱动和同版 CANN、torch-npu、vLLM-Ascend。核对整卡或分片、PCI/NUMA 亲和、独享物理核心和 cgroup 配额。第一轮单卡不涉及集合通信。若卡型无法匹配，两机可先做纯主机阶段实验；不同卡型的服务数据仅报告为整机差异。若模型无法单卡运行，优先选能单卡容纳的共同模型；只有目标改为双 rank/HCCL、或目标生产模型确实需要 TP2 时，再安排每架构两卡的独立实验。

建议从本地的同一份 Qwen3.5-4B 权重开始，核实版本再决定是否沿用历史栈。负载分为并发 1、8、32，不混算。短请求便于暴露 host gap，长 prefill 用于检验收益是否被设备计算覆盖。两台机器同期执行每一格，A/B 在每台机上顺反序轮换。新增核数的实验固定 NPU、服务实例、有效请求量和正确输出，分别报告速度、核数与每千 token CPU 秒。卡费是各机计费时长乘各自单卡小时价之和。先为两端各留一次短 trace，确认能采到实际 worker，再开长轮次。

## 本地自检

从本目录执行。需要 Python 3.10 或更高版本；服务实测还需要目标机已安装可用的推理栈。单元测试使用临时目录与 HTTP 夹具，不能给出推理性能。

```sh
python3 -B -m unittest discover -s tests -v
python3 tools/run_pair.py --help
python3 tools/host_replay.py --help
python3 tools/analyze.py --help
```

双机采集结果存入本地 `collected/<trial>/{arm,x86}/`。大体积 trace 保留原件并随台账记录位置与摘要。这个目录是研究与测试入口，被测服务来自每台机器固定版本的 vLLM-Ascend 环境。
