# 鲲鹏与 Xeon 推理基线索引

后续实验先选与候选对应的一行，复用其负载和采集脚本。历史数值用于估计量级、检查复现；新补丁的收益用同一机器窗口重跑原版与候选计算。表内成对数字按鲲鹏 / Xeon 排列。Qwen3.5-4B 的结果限于语言模型推理，无法替代 27B 的基线。

| 要比较什么 | 可复用的原路径与指标 | 数据及复用入口 |
|---|---|---|
| 生产图配置下的 HTTP 服务 | 首选基线。PGO+LTO，单卡八核，分段 prefill、完整 decode 图、异步开、prefix cache 关，64 输入、16 输出。单并发 TTFT 72.07 / 28.04 ms，TPOT 9.86 / 9.97 ms；四并发 TTFT 155.73 / 63.17 ms。单次启动，先取无探针窗 | [启动命令](../evidence/live-20261208/boot/trace_trial.sh) · [请求窗与独立 trace 窗](../evidence/live-20261208/boot/trace_trial.py) · [原始服务目录](../collected/trace1796713701952/) |
| 源码改动的独立重启对照 | 同类生产配置下三对独立启动，基线单并发 TTFT 中位数 71.41 / 28.21 ms，四并发 155.11 / 62.61 ms；使用 base 列。每轮按 1/4/4/1 并发顺序取窗 | [逐对指标和输出](../evidence/live-20261208/boot/gdn-pairs.csv) · [试次脚本](../evidence/live-20261208/boot/gdn_pairs.sh)；Xeon 需用仓内 [serve-default.sh](../evidence/live-20261208/isa-decomp/serve-default.sh) |
| CPython 构建与 ISA | 诊断配置只捕获 decode、异步关。同源码普通构建六次 TTFT 123.10 / 35.23 ms；PGO+LTO 111.55 / 33.73 ms。区分镜像 stock、同源码 base 与 PGO。鲲鹏补充四臂和生产图配置分表 | [六轮汇总](../evidence/live-20261208/isa/initial-medians.csv) · [构建和负载](isa-20261208.md) · [四臂归因](isa-attribution-20261208.md) |
| 启动、加载与暖编译 | 早期冷启动 HTTP ready 202.19 / 78.07 s，日志编译 45.85 / 14.83 s。比较缓存复用时匹配 cache key、Triton 子图、加载失败和回退次数。编译、捕获和 HTTP 就绪分别计时 | [服务与各缓存状态](../evidence/live-20261204/service.csv) · [逐阶段暖编译](../evidence/warm-compile.csv) · [重新启动的编译与缓存日志](../evidence/live-20261208/isa/startup.csv) |
| 核数、NUMA、异步调度 | 鲲鹏 2/4/8/12 核对应 Xeon 1/2/4/6 核，初始化前约束；另有双方等八核结果。角色绑核实验须核验实际亲和性。硬锁核数的 seccomp 实现会禁止 worker 二次绑核 | [核预算配对](../evidence/live-20261207/screen/fair-pairs.csv) · [线程掩码](../evidence/live-20261207/screen/binding-masks.csv) · [异步与同步调度](../evidence/live-20261204/schedule-waves.csv) |
| 主机下发、prefill 与 decode | 同请求 trace，64→16；33 个 prefill 子图、15 个 decode 步。prefill 从首次提交到末图完成 62.65 / 22.79 ms；decode 提交到首个计算核中位数 22.75 / 22.00 µs。带探针的时间只与同探针结果比较 | [请求分段](../evidence/live-20261208/boot/profiled-request-timeline.csv) · [GDN 边界](../evidence/live-20261208/boot/boundary-ops.csv) · [decode](../evidence/live-20261208/boot/decode-submit.csv) |
| CANN/ACL 与编译器 | 原生与 Python 提交、离线 OM 首次加载及驻留重放、独立 shape 编译池。例：一次窗口提交 16 项，原生通用版主机提交 66.21 / 28.68 µs。ATC 为 SiLU 子图、鲲鹏八核 vs Xeon 四核 | [提交与墙钟](../evidence/live-20261208/subgraphs/native-submit.csv) · [OM](../evidence/live-20261208/subgraphs/om-load.csv) · [编译池](../evidence/live-20261208/subgraphs/compile-pool.csv) |
| 图覆盖与 shape 边界 | 257 是最大档 256 的越界探针；用于验证回退、输出和重放语义。图模式、257 开关与两种架构的真实生产频率分别记录 | [shape 扫描](../evidence/live-20261208/subgraphs/shapes.csv) · [三次独立启动](../evidence/live-20261208/boot/route-restarts.csv) |
| 主机元数据、复制及原生热段 | FIA 36 层主机回放、batch 32 小拷贝、GDN 只读描述符、近端双线程交接。每项使用各自分母：每步、每个窗口或每个任务 | [FIA 回放](../evidence/live-20261204/h1.csv) · [复制诊断](../evidence/copy-profile.csv) · [无探针对照](../evidence/copy-formal.csv) · [元数据](../evidence/live-20261208/subgraphs/host-plans.csv) · [交接](../evidence/live-20261208/boot/plan-handoff.csv) |
| 生成正确性 | 在线异步比较与固定批次、固定逐步调度轨迹比较应并列。固定批次原版对 GDN 补丁每端 41/41；在线四并发各 95/96。新输入需保存完整 token ID | [在线配对](../evidence/live-20261208/boot/gdn-pairs.csv) · [固定步序](../evidence/live-20261208/boot/frozen-gdn.csv) |

复用前记录模型分片与 tokenizer 摘要、torch/torch_npu/vLLM/插件版本、CANN 和驱动、卡型、TP、核掩码、PGO 版本、环境变量、缓存状态和请求种子。两端历史卡为 910B2 / 910B2C。主机 CPU、客户端 TTFT、设备 kernel、图捕获和编译日志分别报告。服务初次启动、CPU 饱和、在线调度变化或权重不一致时，应先查原因再归因。[权重校验](../evidence/live-20261204/model.sha256) · [离线开机检查](boot-validation-plan.md)

**torch_npu 与 CANN 运行时专用基线。** 新增真实 NPU 转置复制的队列开关与深度扫描、按 correlation_id 配对的入队与出队，以及双核 C++ 环形队列布局对照。三个实验的单位和作用范围各异，见[底层运行时实验](torch-npu-runtime-20261208.md)。

## FLA 运行时对照

Qwen3.5-4B，双机各用一张卡、八个本地 CPU 核，64-token 输入、16-token 输出。每端四个独立服务进程，原版和候选各两次。鲲鹏在原版的两次单请求 TTFT 中位数为 73.28、73.23 ms，并发四吞吐为 197.02、195.81 token/s。Xeon 对应为 27.99、28.21 ms 和 274.43、273.80 token/s。复用时按输入 token、并发和图配置配对。 [服务试次和 profiler](../evidence/live-20261208/conv-inputs/README.md) · [原生 C++ 构建和变体](../evidence/live-20261208/native-fla/README.md)

相同编译参数下，鲲鹏二维标量版两次并发四吞吐为 198.18、195.22 token/s，NEON 版为 195.92、193.99。单请求 NEON 首 token 延迟较低，算子和多请求吞吐缺少一致收益，保留原版作为默认。[架构对照](../evidence/live-20261208/native-fla/kunpeng/arm-service-summary.jsonl) · [鲲鹏通用补丁](../evidence/live-20261208/native-fla/kunpeng/service-summary.jsonl) · [Xeon 通用补丁](../evidence/live-20261208/native-fla/xeon/service-summary.jsonl) · [稳态重叠](../evidence/live-20261208/conv-inputs/services/prefill-overlap.jsonl)

固定批次复核完成。通用 C++ 补丁和鲲鹏 NEON 补丁分别与同源原版的 11/11 组调度轨迹一致，41/41 个序列逐 token 匹配。维持部署版。 [固定调度复核](../evidence/live-20261208/native-fla/kunpeng/frozen-summary.jsonl)
