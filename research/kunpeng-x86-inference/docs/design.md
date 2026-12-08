# 鲲鹏 920 推理主机的优化设计与实现边界

## 从一个有分母的差距出发

在已有同源 Python 回放中，36 层 FIA、batch 32、单 token decode 的上游源码基线 A 在鲲鹏主机为 **495.183 µs/步**，在 AMD EPYC 9V74 云实例为 **246.023 µs/步**。主机工作优化 B 后分别为 **263.657、138.362 µs/步**。绝对差从 249.160 降到 125.295 µs，耗时比从 2.013 降到 1.906。两端都受益，尚有差距。另一台 Arm 云实例同一夹具的 A 为 294.673 µs，仅为这台 EPYC 的 1.198 倍。三台机器的结果说明为什么需要写出具体 SKU、软件和被计时的代码。[鲲鹏原始样本](../../../.research/round3_20261203/ref-main/ab_117b977a68a6_20261203_140600.json) · [x86 原始样本](../../../.research/offline_20261203/reference/ci-results/x86_64/openeuler_openeuler_24.03-lts/report.json) · [Arm 云实例样本](../../../.research/offline_20261203/reference/ci-results/aarch64/openeuler_openeuler_24.03-lts/report.json)

A 在鲲鹏上的 `resolve` 和 `update` 单独计时分别为 254.300 和 205.917 µs，EPYC 为 121.935 和 108.486 µs。前者遍历 provider、构建 Python 参数对象，后者按捕获顺序进入计数替身。各阶段计时是分别重放的测量，不能相加还原整步。21 个夹具的 A 整步耗时比为 1.983–2.075，B 为 1.880–1.989；这是不同负载的取值范围。每台机器只有一个独立进程，15 轮 × 200 步估计进程内波动。没有实际驱动调用、卡执行、TP 通信和在线排队。鲲鹏宿主的容器 `/proc/cpuinfo` 显示 i7-8550U，与 AArch64 内核和独立采集的多节点 MIDR `0x481fd010` 不一致，CPU 归属取后者和拓扑记录。云 Arm 的 CPU implementer/part 为 `0x41/0xd49`。内核、频率、缓存、内存放置和运行时构建没有作同机反事实控制，现有数据不能分解它们各自贡献的百分比。[机器指纹](../../../.research/real_20261203/environment.txt) · [任务与字段实现](https://github.com/vllm-project/vllm-ascend/blob/28e99314da8b8854e6a915878910953abf8cc8dc/vllm_ascend/compilation/updatable_graph.py)

## 复算与再采集

以下命令从 **nano-vllm 根目录**执行。`compare` 输出每个夹具、每个阶段的两端中位数、µs 差和比值。它核对上游文件摘要、字段、计数、参数、解释器版本、亲和性和原始轮次中位数。`stderr` 提示旧报告未保存夹具程序本身的 SHA。新采集的 `run` 会额外记录夹具 Python 模块的 SHA。跨主机比较仍需核对真实 CPU 型号、原生运行、镜像摘要及负载干扰。[重放工具](../tools/host_replay.py)

```bash
export REPLAY=research/kunpeng-x86-inference/tools/host_replay.py
export CI=.research/offline_20261203/reference/ci-results
python3 "$REPLAY" compare .research/round3_20261203/ref-main/ab*.json \
    "$CI"/x86_64/openeuler_openeuler_24.03-lts/report.json > kunpeng-vs-epyc.csv
python3 "$REPLAY" compare "$CI"/aarch64/openeuler_openeuler_24.03-lts/report.json \
    "$CI"/x86_64/openeuler_openeuler_24.03-lts/report.json > cloud-arm-vs-epyc.csv
```

重新采集时，两端使用同一份 `dispatch_ab_mock` 目录和同版 CPython ≥3.10。下例针对本工作区固定的 `21cbba2b` 快照，输出写到新文件。在各主机将 `CPU_ID` 设为 cgroup 允许范围内的一颗空闲物理核，`OUT` 设为本次独立进程的结果路径。若使用与历史 CI 匹配的夹具，切换到含 `28e99314` 上游清单的实验库快照。工具要求两组新结果的夹具来源一致。[工作区上游清单](../../../dispatch_ab_mock/source/SOURCES.json) · [历史实验库快照](https://github.com/lsjfy-open-com/vllm-ascend-dispatch-ab/tree/bc1d0dccdaddd2bc40ecc49aa863554a8a2eb873/dispatch_ab_mock)

```bash
python3 "$REPLAY" run --mock-dir dispatch_ab_mock \
    --commit 21cbba2bbc8f4075195439fd8283ed7d9f7e72d6 \
    --cpu "$CPU_ID" --output "$OUT"
```

## 主机下发应怎样用多余的核

每步区分四件事：CPU 解析与填参数、Host→Device（H2D）传输、主机发出运行时调用、设备真正执行。按 rank 记录准备线程与提交线程的 CPU、墙钟，以及设备等待下一步输入的区间。单线程做 Python dict/对象分配的时间受实际频率、依赖加载、缓存未命中、解释器及分配器影响，新增空闲核不能自动并行这一段。用 `task-clock/cycles` 和有效频率筛查降频与抢占，用 `perf record` 找函数和调用次数，再用型号支持的 PMU 事件检查分支、缓存、TLB。跨 ISA 使用每 token、每请求、每步耗时作为分母；不同 PMU 对同名事件的定义和两种 ISA 的退休指令数未必相同。[鲲鹏主机调优实例](https://www.hikunpeng.com/developer/techArticles/20250602-1)

**第一阶段，在现有串行路径上降低工作量。** `21cbba2b/28e99314` 中捕获期 `register_task` 逐层保存 operation/kwargs/provider/handle/event，重放期 `resolve_tasks` 和 `update` 遍历任务。先将可确定的字段位置和 provider 序号在 capture 完成后固化；每步仅对确认为相同语义的元数据与 provider 配置解析一次，仍为每任务保留原独立字段、handle、event、捕获顺序。B 已在 mock 实现。B+ 的分组键没有覆盖每层所有静态 kwargs，真实 Q/K/V、输出、缓存或 workspace 可属于不同层；同一 provider 不足以证明可共用整份 kwargs。真实 NPU 候选默认沿用 B 的独立绑定，须给每层填不同地址、shape、滑窗、别名和 draft 序号做回归。PA 的 workspace 依赖上下文位置、形状等，跨步缓存需额外验证输入、地址和生命周期。无法证明相等时走原版 bind。成本仍为 O(L) 次有序下发，优化的是可重复的解析和 Python 分配；动机不能写成“把 L 次调用变 1 次”。[原实现](https://github.com/vllm-project/vllm-ascend/blob/28e99314da8b8854e6a915878910953abf8cc8dc/vllm_ascend/compilation/updatable_graph.py) · [现有候选](../../../dispatch_ab_mock/variant_b.py)

**第二阶段，明确剩余串行边界。** 0.30.0 MRV1 的 `_prepare_inputs` 第 1534 行附近已找到相邻的 req_indices、query_pos 和 num_scheduled_tokens 三份小输入。已有 `native_submit.cpp` 在 runner 原有 pinned 源、设备目标和当前 stream 上，把三次提交包进一个原生主机任务，或调用批量 ACL API；64 次回读含双 stream、容量尾部校验。现测 batch 32 目标段仅占同期进程 CPU 的 0.82%，同卡重启后的全局 CPU 收益换号。将此作为试验对照。全局上线前应给 Python capsule 的裸指针提供 tensor owner 的强引用，检查 dtype、容量、设备、stream、buffer 代数和卸载顺序，对已部分提交的错误须先排清流并使本代失效；直接重复提交整步会产生副作用。当前归档扩展具有实机原型证据，尚缺这些产品级约束。[现场代码](../../../.research/offline_20261203/source/vllm-workspace/vllm-ascend/vllm_ascend/worker/model_runner_v1.py) · [原生原型](../../../.research/round3_20261203/native_submit.cpp) · [配对结果](../../../.research/round3_20261203/dispatch-paired.csv)

**第三阶段，让一个额外物理核做有界的准备工作。** 建议先在每个 rank 旁给一个本地准备核，一次只允许下一代就绪。调度器保留请求录取、退出、取消、KV 页分配和回收的唯一写权限。只有在请求排序和 shape 已确定后才发布不可变快照，包含 step ID、请求/槽位代数、graph key、有效长度和目标 buffer。准备线程只读快照，写专属 pinned host 槽；它可计算 prefix sum、构造行号、转 dtype 和填字段，不可触碰当前图句柄。用 C++ 线程或释放 GIL 的数组操作做并行段，Python 字典构建先测 GIL 竞争。每个 rank 保留自己的提交线程和当前设备上下文，按 step ID 消费准备结果；同一 TP 组保持 collective 顺序一致。rank 0 可以发布公共不可变描述，各 rank 保留设备地址、KV 分片、workspace、event 及具体提交。先预构建本 rank 描述符，再单独对照 rank 0 广播，计入序列化、共享内存、远程访问和最慢 rank 延迟。DeepInfer 的源码先例限于 CP 组内 rank 0 写入公共输入后广播。[DeepInfer CP 输入](https://github.com/deepseek-ai/DeepInfer/blob/68f0edbe7f273b2465303b014a5b763b0d3643df/deepinfer/worker/cuda_graph_runner.py#L55-L67) · [xLLM 的分线程实现](https://docs.xllm-ai.com/en/features/async_schedule/) · [SGLang 仍在讨论的 owner/forward 线程 RFC](https://github.com/sgl-project/sglang/issues/44721)

**跨步时序。** 线程池返回 `prepared[step, rank, generation]` 后，提交线程检查 generation 和取消状态，等目标设备槽上一次消费完成，再发本步 H2D；replay 对需要的 H2D/event 建立设备依赖。host 源要保活到 DMA 读取完成，device 输入和 graph params 要保活到最后一个读者完成。每槽记录最后消费事件。若捕获固定了指针，一种做法是双 host 槽提前准备、仍在可用时拷回原有 device 地址；另一种是每槽各自 capture 对应持久地址和图实例，需计入第二次 capture/HBM 成本。若上一步采样决定下一步的真实 token、投机接受长度或停止，提前工作仅覆盖独立字段，在提交边界按真实结果修补或丢弃。`_updatable_graph_replay` 的 enpu 分支是 update→replay，另一分支是 replay→update；向当前模型移植须保留各模式已有顺序和 event 语义，不能统一为“先更新后 replay”。shared source/draft、prefill→decode、混合步、取消/扩缩容、capture 重建和未知 backend 均有同步回退，先 drain 在途代数，重放仍使用原有 handle 顺序。[现场 replay 分支](../../../.research/offline_20261203/source/vllm-workspace/vllm-ascend/vllm_ascend/compilation/acl_graph.py) · [xLLM 双缓冲配置](https://docs.xllm-ai.com/en/cli_reference/) · [DeepInfer 异步处理](https://github.com/deepseek-ai/DeepInfer/blob/68f0edbe7f273b2465303b014a5b763b0d3643df/doc/inference_deployment_qa.md#asynchronous-scheduling-zero-overhead-batch-scheduler)

**何时值得继续。** 理想两级长流水线可用 `串行 P+D → 稳态间隔 max(P,D)` 做上限估算，P 为可独立准备时间，D 为上一轮设备执行时间。短输出要摊上填充和排空，另计快照、线程唤醒、双份缓冲、交接和残留依赖。用同一卡上相邻步之间的设备空档与 host→device 关联来验证等待是否被隐藏。xLLM 对输入/输出 1000/1000 的消融，1.5B 的吞吐提升 17.4%，7B 为 0.6%；在真机上优先比较短模型、小 batch 与长 prefill，首轮 TP1 分开测同步/异步调度、并发 1/8/32 和请求退出；TP2 另作为跨 rank 研究。[xLLM 表 6](https://arxiv.org/html/2510.14686v1#S5.T6) · [按步采集方案](../../../鲲鹏920_TP2双卡采集与验收方案.md)

## 鲲鹏特性与 x86 同源控制

1. **NUMA 放置。** 用 `lscpu -e`、sysfs、设备拓扑和 IRQ/线程亲和性区分同核、同 NUMA、同 socket 异节点、跨 socket。将 rank 主线程、准备线程、分配/首次写入线程分别落核；用 `/proc/PID/numa_maps`、`move_pages` 查询或 CANN 可查的分配句柄验证数据页。容器权限不足时将结果标为“仅验证 CPU 亲和性”。比较 A 默认布局、B 同域、C 同核数远域，在同一物理卡上交替，x86 原样做一次。编译器的工作集位置、有卡 DMA 的近端节点和单核最快位置可能不同。DeepInfer 已在 worker 根据设备 NUMA 绑定 host 分配并提供 first-touch 回退。[DeepInfer worker](https://github.com/deepseek-ai/DeepInfer/blob/68f0edbe7f273b2465303b014a5b763b0d3643df/deepinfer/worker/base.py#L374-L389) · [本地真实分配对照](../../../.research/round3_20261203/dispatch_numa.py)
2. **SIMD 只放在连续数据上。** 在标量 C 与相同算法/相同 ABI 的基础上，测连续行号、位置、掩码转换和边界检查。Arm 以现场 `AT_HWCAP/HWCAP2` 与实际反汇编确认 ASIMD、atomics；把实现放在单独编译单元，过程调用前 dispatch 到已支持的实现。x86 分别跑标量和运行时支持的向量路径，区分算法、编译器自动向量化和手写指令三项增量。鲲鹏已有 32 行、宽 256 的实验，安装路径/NumPy/C 标量/NEON 为 62.91/6.24/2.084/2.042 µs，NEON 相对标量仅省 0.042 µs。随机 token gather 的访存仍是逐行，先复用恒等索引并消除临时对象。batch 不足向量宽度、尾部、非法长度、地址别名、非连续输入和 dtype 错误走已核对的标量或原框架路径。[既有实现和实验](../../../.research/round2_20261203/metadata/README.md)
3. **LSE 优先检查竞争。** 只在 `perf` 及队列等待剖面确认共享计数器在热路径后，用相同内存序和相同布局对照 LL/SC 与 LSE，再独立对照紧邻与跨域、spin 与 futex。保留 acquire/release、请求序号、容量背压、退出唤醒；进程间原子须验证 lock-free 和对齐。现有 36 个独立进程组里，按固定放置的配置中位数，LSE 相对 LL/SC 的线程组 CPU 变动在 −0.71% 至 +0.11%。先消除已定位的长时间空转，再重新测 ISA 的增量。不得在所有 920 或其他 Arm 机器上无条件发出扩展指令。[队列、ELF 和按放置配对](../../../.research/round2_20261203/ipc/README.md) · [DeepInfer 自旋实现](https://github.com/deepseek-ai/DeepInfer/blob/68f0edbe7f273b2465303b014a5b763b0d3643df/csrc/shm_broadcast.cpp#L21-L53)

## 图编译、缓存命中及首个 forward

记录每个 rank 的冷/暖启动账本，空缓存独立进程构建 → 新进程从匹配缓存恢复 → 首次执行 → 捕获 → ready → 完成固定请求。为每组模型、软件、SoC、Python/torch ABI、rank 及编译选项使用独立命名空间。对硬件绑定的后端产物核对芯片、驱动、插件、kernel build、注册算子名、shape/dtype、并行配置与源码内容；失效时依赖原框架校验回退重建。图 handle、tensor 指针、运行时 event 依附 worker 进程上下文。允许在完全一致的键间复用可序列化产物，不广播这些地址。

- **冷编译。** 先用 `compile` 调用栈确认实际命中 npugraph_ex/后端编译、GE 或 TBE，再对独立子图/算子设置并行预算。CANN 9.1 分别提供 `MAX_COMPILE_CORE_NUMBER` 和 `TE_PARALLEL_COMPILER`，0.30.0 现场 CANN 9.2.1 要核查相应版本与生效日志。对每 rank 1/2/4 核扫描，保存编译子进程 CPU、峰值 RSS、缓存命中和服务 ready，比较总核数相同的 rank 间拆分与每 rank 开满。FX 状态变换、同一 graph pool 上的 warmup/capture 和 collective 顺序必须逐项证明独立。试验多个生产者写同一缓存时，临时目录构建、校验完整 manifest 后原子发布，失败保留上一个完整命中，避免读半份产物。[现场 `AscendCompiler.compile/load`](../../../.research/offline_20261203/source/vllm-workspace/vllm-ascend/vllm_ascend/compilation/compiler_interface.py) · [CANN 图编译并行度](https://www.hiascend.com/document/detail/zh/CANNCommunityEdition/910/maintenref/envvar/envref_07_0016.html) · [CANN 算子编译进程](https://www.hiascend.com/document/detail/zh/CANNCommunityEdition/910/maintenref/envvar/envref_07_0020.html)
- **暖恢复。** 已验证的 0.30.0 症结是保存的 Triton 编号在新进程失效。将限定的 Qwen3.5 门控归一化改用稳定版本化命名，实际 MP worker 的编译阶段由冷 30.11 s 到新暖进程 3.15/3.38 s。比较前后先区分正常命中与回退重编。可从 `VllmSerializableFunction.finalize_loading`、`AscendCompiler.load`、`monitor_profiling_run` 分别记录 FX/FakeTensor 恢复、规则构造、后端命中与第一次 forward。现有局部优化在两对进程把恢复 CPU 从约 3.4 s 减到 1.6 s，但 ready 墙钟分别增加 6.1%、16.3%；在解释首次 forward 增量前保留原恢复路径。若并行预读或后台准备 pass，先证明可独立读取、与 lazy 初始化锁相容且减少全程阻塞。[跨进程复用补丁](../../../.research/round2_20261203/startup/README.md) · [逐次启动账本](../../../.research/offline_20261203/startup.csv) · [vLLM 编译缓存说明](https://docs.vllm.ai/en/stable/design/torch_compile/)
- **版本落点。** 以实际 worker 打印的 `__file__`、函数签名、文件 SHA 选择 adapter。0.30.0 以所存 MRV1、`ACLGraphWrapper.__call__/_updatable_graph_replay` 分支和 `AscendCompiler.load` 为基线。main mock 针对已冻结的 `UpdatableGraph`、FIA/PA provider 和 `ContextSource/SharedSource`；其中抽取函数和计数替身仅服务于 Python 开销回放。若现场使用 MRV2、不同 attention backend、非 FULL 图、缺少相应符号或 guard 不满足，记录 `disabled_reason`，走现场原路径。先用一个正常步验证真实进入的分支，再报命中率。0.30.0 插件也可能存在 updatable 分支，以实际运行的 backend 和 mode 判定。[现场源码包](../../../.research/offline_20261203/source/vllm-workspace) · [main 抽取清单](../../../dispatch_ab_mock/source/SOURCES.json)

## 从样机对照到验收

先做强基线原版、串行原生、原生+本地准备核，再在同算法上做 NUMA/ISA 消融。各组注明总核预算，也补“基线相同总核数自由调度”一组，衡量新增核的机会成本。两端均使用同一工作量、同一算法和单项开关；使用 x86 原生同款 NPU 并匹配卡数、代际、HBM、拓扑、固件/CANN、模型和输入才能推断换主机后的整服务差异。如果只有一侧有同款卡，保留两端 count-only，加有卡侧独立 A/B。ARM 和 x86 分别计算 B/A，再报告同一改动的比值之比。化简 `gap_us = Arm_us – x86_us` 时注明是哪一段，防止吞吐差和耗时比混用。

以下是扩大复测的建议门槛，团队可按现有 SLO 在揭盲前调整。测量协议的最低可分析样本和进入扩大复测的标准分别登记。正确性须通过固定输出 token 序列、地址/缓冲代数、请求退出、变 batch、双方 TP collective 序列等全部对照。干跑 2 对确认流程，然后同机同卡按随机 AB/BA 至少 8 个独立进程对与 A/A 噪声，样本不足标记探索性。以独立块而非单步做配对 bootstrap。只有目标关键路径的改善 95% 区间与 A/A 噪声可区分，并且关探针的主指标（如 编译的 HTTP ready 或下发的 TPOT/固定工作量墙钟，预先选一项）改善至少 5%，且 95% 区间支持正向改善，才进入扩大复测。示例非劣预算为吞吐降低 ≤2%、p99 TTFT/ITL 增长 ≤3%、峰值 HBM 在预留容量内；用区间的有害侧判定，并保留原始请求数与分位定义。既有 SLO 优先。不得把热点 5% 或核心利用率改善当作通过服务门槛。成本按 `一次性启动额外 CPU 秒 / 每千输出 token 节省的 CPU 秒` 求摊平所需的千 token 数；吞吐受限、CPU 不计费或所有节省均已被设备遮蔽的部署，应另算每卡小时产出。

本目录的无卡回放可立即执行。上述 0.30.0 的卡上实验来自历史归档。本文提出的每 rank 准备流水线、代数事件、同卡跨架构试验和冷编译并行组合仍需在目标系统实现或测量。

### 交付前复核记录

2026-12-04 在本工作区用 `compare` 分别读取鲲鹏/EPYC、Arm 云实例/EPYC 归档。每次输出 210 条分阶段记录（21 个夹具，每个 10 项），进程退出码为 0。调换架构顺序、独立修改上游 SHA 的反例均退出 1，未输出 CSV。原始报告 SHA-256 分别为鲲鹏 `0e0bff0d73bd700ce2e93b8bcb8aef07ca9068a675ebb16a02b16875cff4f282`、EPYC `ddfe63d1a3997f6290f16914292f1cc09573cf7e7de54bc619e07c8f1dbf766d`、云 Arm `c8ecd00429fa9b32025c0c992829ec86dfa9385536d1bc1c15326b5188172be3`。

另在 macOS、CPython 3.12.16 通过 `run --matrix default --rounds 3 --loops 1` 冒烟，使用本目录引用的 `21cbba2b` 夹具，通过 70 组等价性、14 组 trace 和 7 组回退检查。该轮只验证工具入口与报告格式。新一轮鲲鹏/x86/Linux 同卡服务采样仍待实机。
