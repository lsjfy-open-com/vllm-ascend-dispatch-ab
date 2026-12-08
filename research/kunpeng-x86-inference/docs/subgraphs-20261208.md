# 子图预编译、运行时重放与主机下发

**贡献口径。** 分段图、捕获档与异步调度均属社区能力。切换这些配置得到的改善只记入工程基线。257 路由开关用于隔离实验变量，未证明相对同档社区配置有新增价值。框架贡献候选须对照已启用相同社区优化的原版，验证新增机制、上游查重、跨负载收益与正确性。

**257 仅保留为图覆盖边界的诊断样本，撤回为该长度单独建档的建议。** 基线最大捕获档为 256，257 是越界的第一个整数；没有业务频率依据。 在同一服务中，仅对单条无历史前缀的 257-token 首次 prefill 路由到精确 257 档，鲲鹏返回 1 个 token 的墙钟中位数由 128.00 降到 66.52 ms（−48.0%），Xeon 为 38.46 → 38.67 ms。每模式 12 次计时；另有 8 个种子、每次生成 16 token 的逐序列验收，每端均为 8/8。两端各另测 10 次邻近或对照输入（192/256/258/272/273，各两个种子），全部保持一致。当前证据限 TP1、单请求、同一模型和这批种子，不覆盖并发混合流量或线上尾延迟。将该候选与独立 shape 编译作业池、GDN 只读元数据预计算分别评估。两端原始包已过 SHA-256 校验。[鲲鹏原始数据](../collected/subgraphs1208/arm/result-archive.tar.gz) · [Xeon 原始数据](../collected/subgraphs1208/x86/result-archive.tar.gz)

## 为什么从这里切入

12 月 4 日同步调度的 Qwen3.5-4B 时间线中，两端 decode 的设备任务并集中位数均为 9.96 ms，步长相差 5.12 ms。鲲鹏 prefill 窗口记录到 1,076 次主机 launch。这为减少下发和填充提供了测量目标。主机 API 时间区间可以包含阻塞，设备空窗与主机活动重叠不能确定依赖方向。旧图的 28 次 decode launch 与 1,076 次 prefill launch 对应不同工作量。已修订图下注释。[原始时间线](timeline.html)

## 磁盘、主机内存与 HBM 各装什么

1. vLLM 为 FX 图及其编译配置建立 cache key。此版本默认的 Ascend fusion pass 返回 callable 和空的后端持久化 handle；vLLM 外层仍可写 AOT 文件。可选 npugraph_ex 后端的保存逻辑会跳过含进程内 Triton 表索引的子图。两台镜像均未安装该可选模块。此次同一目录、同图档重启时，两端都找到 AOT 文件，但在恢复 Triton wrapper 时失败，随后重新编译并重新捕获。相同九档配置冷建 / 目录复用的 torch.compile 时间为鲲鹏 31.32 / 30.44 秒、Xeon 12.37 / 11.99 秒；整个离线引擎 ready 分别为 133.99 / 113.77 秒、64.69 / 53.53 秒。故即使第二次 ready 更快，也不能把全部差值记作 AOT 命中。文件存在、编译缓存成功恢复、运行时重放是三个独立事件。[后端源码](https://github.com/vllm-project/vllm-ascend/blob/c09d3e20b9c45c80b34ae3781440d90904a44023/vllm_ascend/compilation/compiler_interface.py) · [已验证的具名算子暖启动方案](live-optimization.md)
2. ACLGraphWrapper 在 worker 内按 BatchDescriptor 查运行实例，包含设备侧上下文、内存池中的输入输出以及流上的任务；源码可在 debug 模式核对输入地址。普通重放要求本 worker 已建立对应实例。此次未找到把该实例原样序列化、换进程后重定位 KV/state 地址并重放的入口。torch-npu 的 debug dump 也不是该路径。热请求应查驻留实例，不能把读磁盘计作一次图命中。[Ascend wrapper 源码](https://github.com/vllm-project/vllm-ascend/blob/c09d3e20b9c45c80b34ae3781440d90904a44023/vllm_ascend/compilation/acl_graph.py) · [CANN 捕获与执行](https://www.hiascend.com/document/detail/en/CANNCommunityEdition/910/others/acldevg/runtime_doc_dev_0045.html)
3. 对导出边界、输入输出类型明确的子图，GE/ATC 可以预编译 OM 文件。新进程从文件加载，或先把文件读到主机缓冲再用 aclmdlLoadFromMem，获得进程内的 model ID。执行时把设备输入输出地址绑定到 dataset，同一 ID 可多次使用。装载包含 runtime 初始化模型资源的工作，直接从文件加载也不能据此断言存在 SSD → HBM 的直达 DMA。此轮以固定输入形状的 SiLU 子图验证这条独立路径；未把 Qwen 的 KV cache、循环状态或 GDN 融合算子导出成 OM。实验未清 Linux 页缓存，读文件时间不代表冷 SSD 物理带宽。[GE 离线模型接口](https://www.hiascend.com/doc_center/source/zh/CANNCommunityEdition/81RC1alpha002/apiref/ascendgraphapi/CANN%20%E7%A4%BE%E5%8C%BA%E7%89%88%208.1.RC1.alpha002%20%E5%9B%BE%E5%BC%80%E5%8F%91%E6%8E%A5%E5%8F%A3%E5%8F%82%E8%80%83%2001.pdf#page=105)

## 试次与判据

两端单卡、TP1、相同权重、同一异步引擎，限制到卡近端 8 个物理核。基线图档 1/2/4/16/64/256。三个新增的中间档是 96/128/192，另测最大档 272。输入为单请求 64/95/96/127/128/192/257 token。每档交错四次，报告离线 generate 返回一个输出 token 的墙钟中位数，包含调度和返回，不是 HTTP 流式 TTFT。另用相同提示生成 16 token 比较完整输出，并记录每次 forward 的 padded tokens、运行模式、实际命中的驻留 wrapper 个数。采样在独立诊断轮次开启。每配置一次服务启动，固定权重与输入，不同实例、宿主驱动及卡型使绝对差距包含整机因素。整个进程从导入 vLLM 至 LLM 构造完成的墙钟计入 ready。基线与新档隔离 vLLM 缓存，系统与其他工具链缓存可复用。[试次定义](../evidence/live-20261208/subgraphs/probe.py) · [重放计数](../evidence/live-20261208/subgraphs/trace.py) · [逐形状结果](../evidence/live-20261208/subgraphs/shapes.csv)

compile_sizes 用于静态专门化，capture sizes 用于运行实例的尺寸与补齐，两者有实现约束。实机 vLLM 的 dispatcher 校验，位于最大捕获尺寸之内的 compile size 要求映射到自身；只增 compile_sizes、不增 capture 时，96 在本配置会补到 256。两端试次在更早的 PyTorch SHAPE_ENV guard 构造阶段已因符号缺少来源而失败。随后将 compile sizes 与 capture sizes 对齐，两端仍在同一个 SHAPE_ENV / symbol_to_source 查询处失败。因而不能把首次失败只归因于 padding，也没有得到该路径可复用的静态编译产物。没有关闭 shape guard。[vLLM 对两类尺寸的说明](https://docs.vllm.ai/en/v0.26.0/api/vllm/config/compilation/)

## 热档位的选择

在原六档上，64/95/96/127/128/192 的首个 forward 均命中 33 个驻留分段，最后五个长度都补到 256；257 走 NONE。增加 96/128/192 后，前六种的命中率仍相同。以 96 为例，鲲鹏一 token 返回墙钟从 67.22 变为 65.93 ms，Xeon 从 32.15 变为 27.78 ms。未改变有效档位的 64-token 对照在鲲鹏也移动了约 1.24 ms，因此不能将鲲鹏全部差值归因于少算 padding。192 改用精确档后，两个架构都从第二个生成 token 偏离原六档；原始输入相同。生产策略需按具体输入、调度状态与数值验收筛选。

最大档从 256 加到 272 后，257 的 prefill 从 NONE 转为 PIECEWISE，每次重放 33 个驻留子图，两台的等权测试覆盖数由 6/7 到 7/7。鲲鹏 128.79 → 67.68 ms，x86 38.46 → 38.59 ms。但在一个保持所有图驻留的服务里，用源码开关只放行“单请求、无历史状态、无 LoRA 的首次完整 257-token prefill”，在两端，补到 272 的 8 个种子有相同的 2 个产生 token 差异：921 从第 13 个、923 从第 2 个 token 开始。鲲鹏在这种同进程对照中由 132.58 降到 69.24 ms；Xeon 38.74 → 38.74 ms。两端按精确 257 档重放后均为 8/8 一致。即使只有 15 个 padding token，也应把数值验收纳入图路由策略。六种边界及两种模式的完整结果见下表文件。诊断是同服务交错开关，测试中只改一处路由；已有 capture 和 fallback 共存，未调整精度或采样参数。[runner 源码差异](../evidence/live-20261208/subgraphs/guarded-prefill.patch) · [分种子复核结果汇总](../evidence/live-20261208/subgraphs/guarded-policy.csv)

## 热路径中的预计算

GDN 候选从真实 prefill 构建器中移出只依赖分段长度的工作。初始化时一个线程生成六份只读的 64-token 分块索引；服务期间按值取用。两端诊断窗均记录六种形状各命中三次。鲲鹏六档单 token 返回墙钟改善 1.0–1.8 ms，Xeon 五档改善 0.14–0.35 ms、一档回退约 0.01 ms。两端各 7 条 16-token 序列在开关之间完全一致，包括 257 的回退路径。每模式每长度三次；当前还没有多进程独立重复。后台构建的工作量很小，这个结果优先支持移出热路径与复用，不能据此宣称辅助核提升了稳态并行度。[热窗明细](../evidence/live-20261208/subgraphs/host-plans.csv)

## 实际文件加载与编译成本

ATC 对一个 Sigmoid + Mul 的 SiLU 子图分别编译 96×128 和 128×128 FP32 输入，得到约 20 KiB 的 OM。在两端用上万个输入值核对，最大绝对误差 0.00219，通过预设 0.005 容差。数值是容差验证，未达到逐位相同。下面用同进程四次装载、两个独立进程颠倒顺序，区分首次 runtime 模型装载和已有设备上下文中的后续装载。每次都先绑定输入输出、拷入输入，再做 1 次首次执行、100 次驻留执行。执行延迟不含主机与设备间的输入输出拷贝；包裹 aclmdlLoadFromFile / aclmdlLoadFromMem 的计时排除了显式 aclInit 和 set_device。

- **鲲鹏** 首次装载 886–889 ms，同上下文后续装载 7.56–7.94 ms。显式读到主机内存耗时 0.026–0.066 ms，已驻留的同步执行约 0.03 ms。
- **Xeon** 首次装载 537–540 ms，后续 4.71–4.93 ms。显式读文件 0.018–0.040 ms，驻留执行也约 0.03 ms。
- 两种执行入口都成功，结果支持把常用子图在服务就绪前或请求到达前加载。图越大，实际文件读取、设备装载与显存压力会变化；这份小文件的测量不能推出整模 I/O。若要按命中加载，需要比较“预计重复次数 × 每次相对 fallback 节省”与装载开销，并把并发请求的等待计入 P99。[双机加载明细](../evidence/live-20261208/subgraphs/om-load.csv) · [两种加载方式](../evidence/live-20261208/subgraphs/om_load.cpp)

**多核 AOT 作业池。** 同一架构内给完全相同的两个 ATC 构建任务同样的总核数，从初始化锁定编译进程树，单 worker 用全部预算，两 worker 各用一半且 CPU 集合无重叠。每任务单独创建编译缓存与工作目录，系统文件缓存允许复用。执行顺序 1、2、2、1 workers；每份编译产物另起进程加载并做数值验证。鲲鹏八核总预算的双形状构建墙钟均值 38.90 → 25.46 秒（−34.6%），Xeon 四核总预算 24.66 → 19.50 秒（−20.9%）。这证明离线独立 shape 可以用更多核缩短整体构建周期，在线下发和单个 shape 的服务延迟另计。编译缓存目录初次未创建导致的 Xeon 失败试次没有纳入。[编译作业池实现](../evidence/live-20261208/subgraphs/build_pool.py) · [逐次构建墙钟](../evidence/live-20261208/subgraphs/compile-pool.csv)

**ARM 主机提交代码。** 对同一个驻留 OM、同一设备流与同一组缓冲，连续 16 次 aclmdlExecuteAsync，再统一同步。交错 24 轮比较 Python 逐次调用、一次进入 C++ 通用循环、同一循环用主机 native 选项编译。鲲鹏提交区间中位数为 83.12 / 66.21 / 66.12 µs，含设备完成为 181.67 / 185.38 / 184.19 µs。Xeon 提交为 34.04 / 28.68 / 29.40 µs，完成为 180.04 / 180.53 / 180.26 µs。减少语言边界有可测的主机收益，单独启用鲲鹏 -mcpu=native 在这里几乎没有额外收益；设备完成没有提速。需先在真实 trace 上选出主机供给确实拖住设备的一段，再将一个批量提交 stub 纳入 lowering；该微基准未集成进 vLLM 的 graph replay。[提交源码](../evidence/live-20261208/subgraphs/submits.cpp) · [各模式时延](../evidence/live-20261208/subgraphs/native-submit.csv)

## 工程归属与候选方向

- **vLLM / vLLM-Ascend** 掌握每步真实的请求组成、padding、KV/循环状态以及捕获预算。可在发布前从真实流量统计每种描述符的频次和回退率，按“频次 × 同形状实测节省”排序，同时约束启动时间、图池 HBM 和逐 token 验收。只有命中次数提高、却让端到端变慢的形状应剔除。权重、LoRA、分布式切分、模型与算子版本也要进入复用边界。没有生产流量分布时，本轮 7 个形状的等权命中率只描述测试集。
- **主机元数据的串行拆分** 可以在输入长度确定后抢先构造不依赖模型结果的 chunk 描述符。本次实现用独立工作线程在初始化阶段为六个常见单请求长度生成不可变 host 元组；运行时只读这些值，并为每次调用新建元数据对象。运行中 KV 地址、初始状态、投机结果、设备 tensor 与动态行号继续按步生成。其他形状走原路径。该实现同时改变了预计算与复用，收益不能全部归给多用一核。系统已有的位置索引辅助线程实测接近零收益。下一种临界路径候选是调度器发布只读批次快照后，并行准备两套较粗的 attention/GDN 描述符；需测主线程等待 future 的净时间，并在 H2D 前检查 generation，在设备最后读取前禁止缓冲复用。[本次 runner 后端补丁](../evidence/live-20261208/subgraphs/gdn-host-plans.patch) · [此前的位置准备结果](screen-20261207.md)
- **PyTorch / torch-npu** 负责 Dynamo guard、图切分及算子表示、设备 dispatch、流和事件绑定。具名算子可以给缓存提供跨进程稳定身份。将多个已经证实可连发的提交降成一个本地函数，可以在固定参数布局与流依赖后少跨几次 Python/C 边界。张量地址、工作区、状态和事件都要按本次请求更新；不能提前执行依赖采样 token 的部分，也不能拆除实际保障前后 replay 和 attention 更新顺序的同步。
- **GE / ATC / CANN** 适合编译可导出的设备子图及生成驻留执行对象。可将独立 shape 的离线构建交给不同 CPU 核；单一图中有依赖关系的 pass 仍按拓扑执行。首次请求触发昂贵装载时可选择已经驻留的保底路径，在后台构建和加载，并在新实例就绪后原子发布。多 worker 隔离、HBM 回收与最后一个使用者、版本失效和正确性检查是上线前提。本轮未实现跨请求的动态 OM 替换。
- **CPython / AArch64 主机编译器** 可改变 Python 调用边界、解释器开销和主机 native stub 的代码生成；设备内核针对的是 Ascend SoC。先测 host submit CPU、同步等待与端到端，然后再决定是否值得做 ARM 专门化。对已经压成一次 replay 的路径，进一步改主机指令只影响剩余主机段。

## 建议的实现边界

服务级策略可以拆为两个表。磁盘表记录模型和代码版本、设备 SoC 和运行时版本、算子 ABI、dtype/布局、可接受的输入约束、数值验收样本和产物摘要；运行时表记录本 worker 已加载且可执行的形状描述符、工作区、流依赖以及最近使用时间。对不同请求复用的是图的结构和不可变参数，KV slot、序列长度、采样状态在每步更新。动态 batch 的 key 还要区分 prefill/decode、有效请求数、是否有前缀状态或投机 token。一个 shape 可以匹配一个带 padding 的批图，batch 内序列共享这次执行。

从真实流量挑选 top shapes 时，先分别计量 eager、当前已驻留 bucket、新的精确 bucket，再用留出流量估计收益。加入一个形状的收益是它改变路由的**所有**请求上的加权时延差，可包含负值。启动成本、每 worker 的常驻内存增量和同一量级生产尾延迟应同时验收。离线编译作业可按无依赖边界并发；对本运行时，进程内 replay 的最终捕获和地址绑定仍由拥有输入缓冲及设备流的 worker 完成。
