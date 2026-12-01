# vLLM-Ascend 图下发与服务启动的 CPU 优化

**社区调研日期：2026-11-24（北京时间）**　｜　**范围：[vllm-project/vllm-ascend](https://github.com/vllm-project/vllm-ascend) 上游公开仓库**

运行时已有量化证据的改动，是把原先**每个模型层、每个解码步都要做的主机操作**移出内循环。在 910B 的一个 28 层模型上，只复用同一步内相邻层的临时工作空间，就把图参数更新从 2.40–2.95 ms/步降到了 1.65–1.67 ms/步。服务启动方面，最有证据的做法是**让已有编译结果在新进程中真正命中**。一个已合入方案给出了编译阶段日志，另一个尚在评审的方案把进程启动到 HTTP 就绪从 101.29 s 降到了 86.10 s。前者测每步，后者测每次重启，两种收益适用的负载不同。[运行时实验](https://github.com/vllm-project/vllm-ascend/pull/15579) · [已合入的编译缓存](https://github.com/vllm-project/vllm-ascend/pull/9914) · [热重启实验](https://github.com/vllm-project/vllm-ascend/pull/22014)

**对鲲鹏＋昇腾项目的判断**：如果目标是降低长输入首 token 时延，优先检验 Prefill 匹配到了什么图、实际 token 数与图规格差了多少，以及走图和 eager 的端到端差异。如果目标是降低逐 token 时延，优先检验逐层参数更新和同步。若目标是缩短服务拉起，则先区分首次部署空缓存、保留缓存后的新进程重启、就绪后的第一条请求。这些材料没有提供相同软件与负载下鲲鹏对 x86 的 GIL 对照，报告不把 CPU 开销归因于指令集。

**证据范围**　32 个现存分支，4,478 条主题候选，62 条重点记录。正文末尾列出覆盖方法，附包可按分支、状态和研究点筛选。

## 一次请求究竟在哪里“下发图”

用户所指的 GPU 在本仓对应 **Ascend NPU**。工程上有两种都叫“图缓存”的东西，生命周期不同。TTFT 表示请求到首个 token 的时延，TPOT 表示随后每个输出 token 的平均耗时。图的 capture 是在当前进程记录一段设备工作；replay 是用新输入再次执行它。

| 对象 | 在哪里生成与使用 | 复用的实际含义 |
|---|---|---|
| 跨进程编译产物 | 启动或首次使用时，编译后端生成代码、融合结果或静态 kernel 包，符合条件的产物写入磁盘 | 重启可以跳过对应的追踪、融合或 kernel 编译；是否命中取决于后端、版本、硬件和缓存键 |
| 当前进程捕获的 ACLGraph | Worker 用准备好的输入、设备缓冲区、执行流捕获图，并登记可执行实例 | 请求到来后，主机按本步特征选择可用实例，更新输入或任务参数，向 NPU 提交 replay。命中后复用已捕获的工作，通常无需把整张图从磁盘读出再传给设备 |

```mermaid
flowchart TD
  A[Worker 启动] --> B{所用后端的编译缓存命中？}
  B -->|命中| C[加载兼容编译产物]
  B -->|缺失或失效| D[编译本次需要的规格]
  C --> E[为当前进程预热并捕获启用的图]
  D --> E
  E --> F[请求到达后按本步批次匹配]
  F -->|命中适用的图| G[准备输入与动态参数，提交 replay]
  F -->|无适用图| H[本步走 eager]
```

图示描述启用编译缓存和 ACLGraph 的常见部署路径；部分后端允许独立启用捕获，部分首次编译也可能延后到首个请求。

上游 vLLM 提供按批次描述和规格选图的通用逻辑。Ascend 插件负责平台约束、ACLGraph 包装和若干 attention 后端的动态图参数更新。**选中图、准备输入、更新图任务、调用 replay、NPU 完成执行**是五个不同的计时点。更新流与重放流可以借助事件重叠，具体先后随 runner 和后端而变。若只在 Python 侧包围一个函数计时，所得可能包括等待，也可能只覆盖异步提交。[ACLGraph 设计说明](https://github.com/vllm-project/vllm-ascend/blob/main/docs/source/developer_guide/Design_Documents/ACL_Graph.md) · [各图模式的适用条件](https://github.com/vllm-project/vllm-ascend/blob/main/docs/source/user_guide/feature_guide/graph_mode.md)

以一次长 Prefill 为例，Worker 拿到本步 token 数和请求数后，用批次描述匹配可用的图规格。上游设计中，一致长度的 decode 可以按请求数匹配，其他批次可以按 token 数向上匹配兼容规格；匹配不到时返回 `NONE`。若本步只有远大于实际输入的图可用，填充引入的设备计算可能抵消减少主机提交的好处。`FULL` 重放整图，`PIECEWISE` 只重放已捕获的片段，图外算子仍要逐次执行。Ascend 不同版本和 attention 后端支持的模式有差异。[上游批次描述与 dispatch 设计](https://docs.vllm.ai/en/stable/design/cuda_graphs/#cudagraphmanager) · [Ascend 读取有效图规格的实现](https://github.com/vllm-project/vllm-ascend/pull/8380/files)

**源码里的几个缩写**　MRV2 是第二版 Model Runner，也就是 Worker 中实际组织设备执行的组件。FIA 是昇腾的融合推理注意力算子，PA 是分页注意力。TP 把一份模型按张量拆给多个 rank；DP 指数据并行副本。AOT 指提前编译。后文用这些名称与 PR、类名对应。

## 方向一　请求运行时的选图和下发

### 1. 按实际负载决定是否走图，尤其是长 Prefill

**观察**　#20963 在 A3、vLLM 与插件均为 0.23.0、Qwen2.5-Coder-7B、TP1、并发 1、约 4,125 输入 token 下，将输出限为 1 个 token 来突出 Prefill。平均 TTFT 为 eager **42.56 ms**、默认 FULL_AND_PIECEWISE **47.54 ms**、FULL **47.69 ms**。另外一组长输出测试里，全局开启 eager 又让 TPOT 从约 12 ms 升至 29.2 ms。该 issue 仍开放。数据支持按阶段区分走图策略；4.98 ms 是配置切换后的端到端差值，未单独测得主机查表耗时。[#20963](https://github.com/vllm-project/vllm-ascend/issues/20963)

作者进一步检查了本次运行究竟命中了什么。开启 FULL 后日志中的捕获规格只有 `[1, 2, 4, 8]`，约 4,125 token 的 Prefill 仍经过编译包装路径。只配置 `[4125]` 又让小 Decode 步也填充到这个规格，该组 TTFT 达到 **171.1 ms**。同一 issue 的一份单步 trace 记录到约 **44 ms** 墙钟、约 **16.1 ms** NPU kernel 执行，以及 **763 次 aclnn 提交、682 个主机间隙**。作者据此将问题定位到主机下发路径；还需在匹配图、准备元数据、执行图外算子等位置分别计时，才能确定最值得改哪段代码。[#20963 的 profiler 与规格对照](https://github.com/vllm-project/vllm-ascend/issues/20963)

**社区提出了两个不同的改动**。#22825 处理“本步已被判定无图，但仍经过编译包装层”的情况，允许 MRV2 直接执行模型。#22826 处理“有图可用，但为了匹配该图需填充过多 token”的情况，限制 PIECEWISE 的填充量，超过阈值就用实际形状走 eager。两者都是 11 月 23 日提交、目标为 main 的草稿。前者列出 6 个、后者 7 个 CPU 测试；后者给出的整套改动 TTFT 无法归到这一项。它们与 #20963 处于相同问题域，尚无证据表明已经修复了 0.23 现场。[#22825](https://github.com/vllm-project/vllm-ascend/pull/22825) · [#22826](https://github.com/vllm-project/vllm-ascend/pull/22826)

**对 PD 分离的含义**　P 侧按真实请求长度与分块后的每步 token 数观察选图、填充和 TTFT；D 侧按实际并发、投机宽度和 TPOT 观察 FULL decode。要把分支内的实际图描述记录下来。例如 0.18 维护线已有从 dispatcher 读取取整后规格的修复；0.33 路径还有“配置为 8、实际描述可能为 9，元数据未走持久缓冲区更新”的跟踪项。错误匹配既会造成回退，也可能让已捕获图使用陈旧数据。[#8380](https://github.com/vllm-project/vllm-ascend/pull/8380) · [#22858](https://github.com/vllm-project/vllm-ascend/issues/22858)

### 2. 把常量留在 capture，动态量每步只算必要的次数

| 原来的工作 | 社区怎样改 | 落地情况和证据 |
|---|---|---|
| 每层 FIA 重放时都读模型配置中的滑窗参数 | capture 时保存 `sliding_window`，重放直接取已保存的值 | 维护线 `releases/v0.23.0` 的 #11954 与 main 的 #11955 都已合入，维护线先合。作者报告 Qwen3 30B 单 batch 改善约 0.5 ms，未标明独立 CPU 时间或 TTFT；两份 PR 是同一个案例。[#11954](https://github.com/vllm-project/vllm-ascend/pull/11954) · [#11955](https://github.com/vllm-project/vllm-ascend/pull/11955) |
| 分页注意力（PA）每层查询一次 workspace，产生主机 API 往返 | 在一次图参数更新内复用相邻层的 workspace；张量布局、类型、头数等关键条件变化时重新查询 | #15579 已合 main。910B、TP1、FULL_DECODE_ONLY、并发 32，更新耗时 **2.40–2.95→1.65–1.67 ms/步**，吞吐 **16.73→17.13 req/s**。5.1 s 窗口内 Host ACL API 累计 **1,335→1,040 ms**。优化限定在同一步，不能把窗口累计数当单请求收益。[issue #15575](https://github.com/vllm-project/vllm-ascend/issues/15575) · [合入实现](https://github.com/vllm-project/vllm-ascend/blob/827a11d3ee3fc40cce9926b125138f26a949ac19/vllm_ascend/attention/attention_v1.py#L567) |
| Runner 每步按层次顺序重建“哪个算子需要更新、对应哪个句柄和事件”，目标模型与草稿模型各有例外 | capture 时由算子把可更新任务登记到所属图。运行时图只更新自己捕获的任务；具体后端依次迁移 | RFC #13058；首批实现经历合入和撤回，后续 #16798 已合 main，MLA Decode #21329、MLA DCP #21019 也已合入。重构本身未给统一的端到端收益。[RFC](https://github.com/vllm-project/vllm-ascend/issues/13058) · [#16798](https://github.com/vllm-project/vllm-ascend/pull/16798) · [#21329](https://github.com/vllm-project/vllm-ascend/pull/21329) · [#21019](https://github.com/vllm-project/vllm-ascend/pull/21019) |

RFC 评论提供了另一个可研究方向：把某些“每层每步重绑”的长度参数改写成设备可消费的运行时输入。在 MiniCPM-o 4.5 的 20 层 Talker、910B3、batch 1、短上下文实验中，作者测得重绑 **3.68 ms/步**，replay **1.21 ms/步**；固定容量的原型在长上下文 Thinker 上反而有代价。它说明小批量 decode 时，逐层主机工作足以与图执行相当。这组数据来自评论者原型，与已合入的 UpdatableGraph 重构是两份证据。[原始实验评论](https://github.com/vllm-project/vllm-ascend/issues/13058#issuecomment-5493939377)

### 3. 让 CPU 少等待，并保留正确的跨步依赖

图回放可能还在读上一步的资源，而 CPU 已经开始准备下一步。MRV2 的 #12944 将更新流交给图管理器，由更新流等待此前已提交的回放流工作，再按约定提交后续操作。这样能表达先后关系，同时允许主机推进。该 PR 已合 main，但没有延迟对照。另一项直接移除每步主机同步的 #20820 已关闭、未合并；作者测得的 decode 步长变化在约 ±1% 内。**CPU 少等并不保证设备更早完成。** [#12944 固定版本代码](https://github.com/vllm-project/vllm-ascend/blob/804317471ca4406451b04f3eb2b3cec431117f79/vllm_ascend/worker/v2/aclgraph_utils.py#L93) · [#20820](https://github.com/vllm-project/vllm-ascend/pull/20820)

如果主机并不需要设备上的精确长度，可以直接消除一对操作，即本轮从设备复制长度和下一轮 CPU 等复制完成。#19038、#19115 已进 0.30.0 维护线，针对审核过的 FlashMLA 投机与 DCP 路径；#20444 将 Qwen MRV2 中符合条件的路径带入 0.32.0rc。只有确认所有消费者都允许使用已有上界或设备计数，才可以这样改。这是**图前元数据准备**的收益，应在准备阶段计时。[#19038](https://github.com/vllm-project/vllm-ascend/pull/19038) · [#19115](https://github.com/vllm-project/vllm-ascend/pull/19115) · [#20444](https://github.com/vllm-project/vllm-ascend/pull/20444)

另一项开放 PR #21172 把 decode 元数据转换工作捕获到同一张图的辅助流，到实际消费处再等待。8×910B、DeepSeek-V4.1-Flash W4A8、并发 6，TPOT 从 **32.65 降到 31.83 ms**，TTFT 却从 **2,501.39 升到 2,534.40 ms**。现场如果同时承诺首 token 和逐 token SLO，这两个指标都要保留。[#21172](https://github.com/vllm-project/vllm-ascend/pull/21172)

### 4. 给选图、参数更新和提交各设一个计时点

两个开放 PR 给出了可以照着接入的观测位置。#15471 把一次 FULL 图调用拆成前置同步等待、FIA 参数更新、提交 replay。在作者的 GLM-5.3-Flash 配置上分别约为 **0.1、2.4、0.1 ms**。其中前置等待很短，也可能是更早的一次 event 同步已经等完。#22058 建议给 MRV2 的 `ModelAclGraphManager.run_fullgraph` 加主机墙钟直方图；只在旧的 `ACLGraphWrapper` 埋点会漏掉它描述的 V2 路径。两个指标都还需要 NPU 时间线来判定设备何时开始、何时结束。本次检索未找到将“纯选图查表”单独定量、并在鲲鹏与 x86 同负载复现的证据。[#15471](https://github.com/vllm-project/vllm-ascend/pull/15471) · [#22058](https://github.com/vllm-project/vllm-ascend/pull/22058)

## 方向二　服务启动、图初始化与预编译

### 1. 磁盘已有产物时，避免重复编译

| 后端或问题 | 实现机制与边界 | 状态及测量口径 |
|---|---|---|
| `enable_npugraph_ex=true` 的编译器缺少持久缓存 | 为 AscendCompiler 接入 `initialize_cache / compile / load`。含进程局部 Triton 索引的产物跳过写盘，缺失时回退重编译 | 原 #9744 被 #9899 撤回，重做版 #9914 已合 main。PR 日志中 `torch.compile` **13.47→2.34 s**；这是编译阶段。[#9914](https://github.com/vllm-project/vllm-ascend/pull/9914) · [撤回记录](https://github.com/vllm-project/vllm-ascend/pull/9899) |
| 关闭 npugraph_ex 的 FX fusion 后端在新进程重复执行 AOT 和融合 | 用 PyTorch bundled AOT 持久化产物。融合配置、硬件能力、实现源码参与失效判定；含进程局部 HCCL 名称的 SP、Triton 特殊引用等路径绕过持久化 | #22014 是 main 草稿。**910B3、Qwen3-0.6B BF16、TP1、预先填充缓存、每组 3 次独立进程取中位**：融合编译 **16.02→1.70 s**，进程到 HTTP ready **101.29→86.10 s**。1K 输入并发 1 的稳态吞吐下降 4.25%。这与上一行是两条不同后端路径。[#22014](https://github.com/vllm-project/vllm-ascend/pull/22014) |
| 日志显示已加载图，静态 kernel 仍被重复编译 | 把节点内 worker 数量、算子黑名单等初始化移到 cache load 和 compile 都会经过的入口，保证两条路径选择一致 | issue #19176，修复 #19177 已合 main，#19178 已合 0.30.0。A3、GLM-5.3 W8A8、TP16 的重启验证确认 16 个 rank 命中图缓存并完成预期初始化。缺少端到端节省秒数。[issue](https://github.com/vllm-project/vllm-ascend/issues/19176) · [#19177](https://github.com/vllm-project/vllm-ascend/pull/19177) · [#19178](https://github.com/vllm-project/vllm-ascend/pull/19178) |

**缓存命中率要与执行正确性一起看。** #15188 报告 AOT 缓存可能复用使用另一组选定自定义算子的图。#18036（0.26.0rc）及 #20579（main）提出把逻辑 NPU 设备加入缓存隔离，两项均开放。#20503 已合 0.32.0rc，将实际取整的静态 kernel 规格纳入处理。工程上，每次判断“能复用”都要回答：计算、设备、静态规格和进程局部资源是否仍然兼容。[#15188](https://github.com/vllm-project/vllm-ascend/issues/15188) · [#18036](https://github.com/vllm-project/vllm-ascend/pull/18036) · [#20579](https://github.com/vllm-project/vllm-ascend/pull/20579) · [#20503](https://github.com/vllm-project/vllm-ascend/pull/20503)

### 2. 首次部署为空缓存时，减少或重叠启动工作

| 研究点 | 社区方案 | 如何解读 |
|---|---|---|
| 权重 I/O 期间主机还有可用资源 | #16548（DeepSeek V4 启动优化）、#19054（MRV2）在 `load_model` 中提前启动 Triton kernel 预热和首次 NZ 布局转换初始化，到使用前再等待完成 | 两项已合 main；预热选项需显式启用，模型和 runner 决定覆盖哪些 kernel。收益取决于与 I/O 实际重叠的时长，未给统一的 HTTP ready 差值。[#16548](https://github.com/vllm-project/vllm-ascend/pull/16548) · [#19054](https://github.com/vllm-project/vllm-ascend/pull/19054) |
| 多 rank 同时启动，重复编译挤占主机内存 | #18720 / #18725 根据 external DP 的拓扑推导节点内 worker 数，使同一节点共享 static compilation group | main、0.30.0 均已合。PR 验证 8 个 worker 完成捕获和就绪，报告完成时间与峰值主机内存；没有同配置前后差值。这是编译工作分组与可用性证据。[#18720](https://github.com/vllm-project/vllm-ascend/pull/18720) · [#18725](https://github.com/vllm-project/vllm-ascend/pull/18725) |
| 规格数量、逐规格耗时和最慢 rank 决定捕获墙钟 | #20219 报告 A3、TP16、MoE 加草稿模型、FULL decode、56 个规格，多次起服到可服务约 **113–127 分钟**；提出并行化及持久化请求。#21113 报告 910B2 在较多规格下耗尽 SQ/CQ 资源 | 是用户报告与提案，尚未证明 rank 间编译串行是根因。#20219 的进度行约 190 s/it，**直接乘 56 得约 177 分钟，与其整段时间不符**；不要用该乘积作为实测 capture 总时长。#9962 已合 main，移除旧栈的固定裁剪公式，说明合理规格还取决于 CANN/HDK。[#20219](https://github.com/vllm-project/vllm-ascend/issues/20219) · [#21113](https://github.com/vllm-project/vllm-ascend/issues/21113) · [#9962](https://github.com/vllm-project/vllm-ascend/pull/9962) |

**重启还有一种更轻的复用。** StartPlan 保存前次测得的 KV 内存预算等规划信息，命中后可以跳过相应的内存测量。#15528 已合 main，#15654 已合 0.27.1rc，0.26.0rc 的 #15491 仍开放。作者在 Qwen3-8B、A2、PD、TP2 的有效样本中报告**每个 worker 节省约 0.90–0.99 s profiling**。多个 rank 会并行，不能把这些秒数相加为服务就绪时间。源码虽在捕获后保存计划，保存内容与运行时 ACLGraph 实例仍是两类对象。[#15528](https://github.com/vllm-project/vllm-ascend/pull/15528) · [#15654](https://github.com/vllm-project/vllm-ascend/pull/15654) · [#15491](https://github.com/vllm-project/vllm-ascend/pull/15491) · [上游 StartPlan 数据结构](https://github.com/vllm-project/vllm/blob/ba07e4a48fc951300d97eb506217dd530583dea3/vllm/v1/worker/startup_plan.py)

### 3. 当前架构讨论：静态 kernel 是否必须依赖整模型编译

#21081 和 #21110 提议把模型级 `torch.compile`、静态 kernel 准备、SuperKernel 优化分开。#21373 尝试使用已为 warmup 准备好的输入收集算子、编译或安装 kernel，再捕获本实例需要的运行图。这样可以单独选择是否付出整模型追踪开销。上述 RFC 与 PR 均为开放状态，尚缺可推广的时间或精度结果。静态 kernel run package 的另一次尝试 #22754 已关闭且未合并。[#21081](https://github.com/vllm-project/vllm-ascend/issues/21081) · [#21110](https://github.com/vllm-project/vllm-ascend/issues/21110) · [#21373](https://github.com/vllm-project/vllm-ascend/pull/21373) · [#22754](https://github.com/vllm-project/vllm-ascend/pull/22754)

就绪探针也决定统计口径。#7193 记录服务启动后首条业务请求才触发编译器进程的现象。若只优化“启动到 ready”，将编译推迟到用户首请求可能使图表更好看，却增加真实用户等待。应同时记下 **进程启动→ready、ready→首个代表请求完成、预热后稳态 TTFT**。[#7193](https://github.com/vllm-project/vllm-ascend/issues/7193)

## 从哪个源文件开始改

| 想改的行为 | 在对应 PR 版本中从这里读起 |
|---|---|
| 0.23 的 FIA 每层读取配置，以及 PA 查临时空间 | 两项都在 `vllm_ascend/attention/attention_v1.py`。沿 capture 保存字段、replay 消费字段，再看 PA 更新循环的 workspace 生命周期。[0.23 的文件](https://github.com/vllm-project/vllm-ascend/blob/1914f485a084e88c933709301c9d713891ba6859/vllm_ascend/attention/attention_v1.py) · [PA 改动文件](https://github.com/vllm-project/vllm-ascend/blob/8fa1232d230e291dd2c3195c2043ee1cea2436c1/vllm_ascend/attention/attention_v1.py) |
| MRV2 过滤填充过多的图、已选 eager 时绕开编译包装层 | #22826 在 `worker/v2/aclgraph_utils.py` 处理前者；#22825 在 `patch/worker/patch_model_runner.py` 处理后者。[图规格判断](https://github.com/vllm-project/vllm-ascend/blob/d26ab49343231521f6ae946f36603c561422d508/vllm_ascend/worker/v2/aclgraph_utils.py) · [eager 分支](https://github.com/vllm-project/vllm-ascend/blob/1d871c26106decfea32a5a9ada484280fa9b9b0b/vllm_ascend/patch/worker/patch_model_runner.py) |
| 服务重启后仍重复编译 | 先读 `compilation/compiler_interface.py` 的初始化、编译与加载入口，再对照 #22014 新设的 `compilation/fusion_cache.py` 了解另一后端如何判定命中、失效。[已合入的缓存入口](https://github.com/vllm-project/vllm-ascend/blob/f6cee6fadb35efbb71b82003ed26371349bf67db/vllm_ascend/compilation/compiler_interface.py) · [草稿的融合缓存](https://github.com/vllm-project/vllm-ascend/blob/7c567cd52d070953fa098dace5bb0e00738b8416/vllm_ascend/compilation/fusion_cache.py) |
| 让 kernel 编译与权重加载重叠 | 从 MRV2 `NPUModelRunner.load_model` 找预热线程启动和等待的位置，再检查目标模型实际走过哪些 kernel。[Model Runner](https://github.com/vllm-project/vllm-ascend/blob/58ec431645916eaf5f3388129d170fad194f0c87/vllm_ascend/worker/v2/model_runner.py) · [kernel 预热](https://github.com/vllm-project/vllm-ascend/blob/58ec431645916eaf5f3388129d170fad194f0c87/vllm_ascend/model_executor/warmup/early_kernel_warmup.py) |

## 现场常用分支该看哪些记录

下表按 PR **实际目标分支**列出。测试环境使用的 vLLM 版本与插件 PR 的目标分支单独判断。分支合入也不能直接证明具体镜像或标签已包含相应提交。

| vLLM-Ascend 分支 | 经核对的结果 | 对现场排查的意义 |
|---|---|---|
| releases/v0.18.0 | [#8380](https://github.com/vllm-project/vllm-ascend/pull/8380) 已合，更新取整后的图捕获规格 | 优先用 dispatcher 的有效规格验证图能否命中 |
| releases/v0.20.2rc | [#9885](https://github.com/vllm-project/vllm-ascend/pull/9885) 已合，DSA context parallel 的部分长度在 CPU 重算，省去设备回读 | 给输入准备单独计时，评估多一点 CPU 算术能否换掉等待 |
| **releases/v0.23.0** | [#11954](https://github.com/vllm-project/vllm-ascend/pull/11954) 已合；[#20963](https://github.com/vllm-project/vllm-ascend/issues/20963) 是报告 0.23.0 行为的 issue | FIA 重放的小修复、Prefill/Eager 对照两条线可以分别验证 |
| **releases/v0.25.1rc** | [#14311](https://github.com/vllm-project/vllm-ascend/pull/14311) 已合，修复 D 侧混合图模式下 DP ranks 模式可能不一致；[#13827](https://github.com/vllm-project/vllm-ascend/pull/13827) 同属相关主题但未合并 | 多 rank 的选图要一致。这项是正确性修复，未报告查图加速 |
| **releases/v0.26.0rc** | [#15491](https://github.com/vllm-project/vllm-ascend/pull/15491)、[#18036](https://github.com/vllm-project/vllm-ascend/pull/18036) 均开放 | 接 StartPlan、按设备隔离缓存是待评估改动。不能由后续分支倒推当前现场已经生效 |
| releases/v0.27.1rc | [#15654](https://github.com/vllm-project/vllm-ascend/pull/15654) 已合 | 可核对热重启减少 memory profiling 的代码 |
| releases/v0.30.0 | [#18725](https://github.com/vllm-project/vllm-ascend/pull/18725)、[#19178](https://github.com/vllm-project/vllm-ascend/pull/19178)、[#19038](https://github.com/vllm-project/vllm-ascend/pull/19038)、[#19115](https://github.com/vllm-project/vllm-ascend/pull/19115) 已合 | 分别对应多 rank 编译分组、重启缓存初始化以及运行时减少读回 |
| releases/v0.32.0rc | [#20444](https://github.com/vllm-project/vllm-ascend/pull/20444)、[#20503](https://github.com/vllm-project/vllm-ascend/pull/20503) 已合 | 区分精确长度同步豁免、静态 kernel 规格和缓存正确性 |
| main | 含 [#15579](https://github.com/vllm-project/vllm-ascend/pull/15579)、[#16798](https://github.com/vllm-project/vllm-ascend/pull/16798)、[#21329](https://github.com/vllm-project/vllm-ascend/pull/21329)、[#21019](https://github.com/vllm-project/vllm-ascend/pull/21019)、[#9914](https://github.com/vllm-project/vllm-ascend/pull/9914) 等；[#22825](https://github.com/vllm-project/vllm-ascend/pull/22825)、[#22826](https://github.com/vllm-project/vllm-ascend/pull/22826)、[#22014](https://github.com/vllm-project/vllm-ascend/pull/22014) 仍是草稿 | 更适合作为技术路线与候选补丁来源；按 merge SHA 和设备栈逐项确认 |

完整分支及 PR 编号、状态和直达链接见随附数据包。issue 属于整个仓库，文中按报告环境描述复现线索，未给 issue 强行指定目标分支。

## 鲲鹏＋昇腾上的验证顺序（本报告建议）

| 优先验证的工程问题 | 一次实验怎么做 | 达到什么条件才可下结论 |
|---|---|---|
| P 侧哪一段拖高 TTFT？ | 同一现场镜像、相同 prompt IDs 和 chunk 预算、相同前缀缓存命中状态，先固定输出 1 token，再用真实输出长度。记录每步实际与匹配 token 数、图模式、分段数。分别测选图 CPU、元数据准备、提交墙钟、NPU 事件时长 | 能把差值定位到命中/填充、图外操作、CPU 提交或设备执行之一；再看端到端 P50/P95。对当前启用 `--enforce-eager` 的实例，先从日志确认实际运行路径 |
| D 侧每步能省多少 CPU？ | 优先检查 FIA 配置查找、PA workspace 查询次数、CPU 长度回读；按 TP/DP rank 对齐 Host/NPU trace，同时测目标图与草稿图 | 单步更新缩短、同一负载 TPOT/吞吐改善、输出一致。减少主机等待却没有缩短关键路径，应单列为 CPU 资源收益 |
| 启动时间能否改善扩缩容？ | 同模型依次做空缓存首启、保留磁盘缓存新进程、配置变化后的重启。记录每个 rank 的加载、profiling、编译/命中、逐规格捕获、等待其他 rank，以及全服务 ready | 按最慢 rank 和服务墙钟统计，至少重复 3 次报告分布；保留首条真实请求 TTFT、稳态 TPOT 和峰值主机/NPU 内存，避免把代价移到请求阶段 |

这三组实验分别回答 Prefill 首 token、Decode 每步和部署就绪三个问题。优先级来自社区证据与当前 PD 场景的匹配度，未在用户集群运行，表中社区数字均为原作者报告。

## 检索与证据口径

检索对象是上游公开 GitHub 仓库，仓库创建于 2025-01-29。统计截止北京时间 2026-11-24 当次采集。逐分支枚举 32 个现存分支，共 17,776 个全主题 PR（main 14,211 个，其他 31 个分支 3,565 个）。 另按标题与正文检索 `graph`、`aclgraph`、`warmup`，通过日期切片处理 GitHub 单次搜索 1,000 条上限，8 个分段、57 页，返回数与逐页实收数相符。三词分别命中 3,658、783、858 条，去重后 4,320 条。再补检 24 组标题关键词，并沿关联记录补入遗漏项，合计 **4,478 条候选（3,373 个 PR，1,105 个 issue）**。从中选出 **62 条**重点核对方案与证据（47 个 PR、15 个 issue），含已合入、开放草稿、关闭未合并和撤回记录。

数据包提供候选索引、分支清单、维护/开发分支的 PR 范围、重点记录及其来源链接。候选包含正确性、测试、文档、模型适配和误命中；数量只描述检索覆盖。正文按机制选取有代码、测试、量化或反例价值的案例，同一改动的主线与回移仅列为一次研究点。跨项目讨论只有在解释上游接口时引用，未计入 Ascend 仓库条目。
