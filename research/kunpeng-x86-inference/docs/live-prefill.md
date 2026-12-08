# 双机首 token 研究

同一 Qwen3.5-4B、TP1、异步调度、具名 gated RMSNorm、卡近端 8 个物理核。两端分别为 910B2 与 910B2C。单并发、禁用 prefix cache，每请求生成 4 个 token。输入顺序为 64/1/16/256/256/16/1/64，各档每波先单独预热，再发 6 个正式请求。每个长度每机共 12 个请求、6 个不同的确定性输入；每次切换服务模式均启动新进程。

## 第一次模型前向

live20 对齐客户端和独立 worker 的本机单调钟。每个请求选从客户端发起到收到首个有效 token 之间第一个完整的 _model_forward，分别记录进入前、函数内、返回后到首个 SSE token 的墙钟。函数内另记调用线程 CPU。异步执行时返回后仍可能有设备计算；三段是客户端可见路径的边界。下列各栏独立取中位数。

| 输入 | 鲲鹏 TTFT / 首次 forward / 线程 CPU（ms） | x86 TTFT / 首次 forward / 线程 CPU（ms） |
|---|---|---|
| 1 | 115.41 / 95.43 / 95.23 | 31.02 / 24.62 / 24.62 |
| 16 | 120.26 / 100.89 / 100.69 | 32.58 / 26.18 / 26.17 |
| 64 | 119.32 / 99.82 / 99.58 | 32.30 / 25.82 / 25.82 |
| 256 | 123.55 / 103.43 / 103.22 | 35.58 / 26.21 / 26.20 |

64-token 的 TTFT 差约 87.0 ms，其中首次 forward 差约 74.0 ms，占约 85%。鲲鹏进入前/返回后分别为 8.52/11.18 ms，x86 为 2.79/3.73 ms。该诊断中 96 条请求的相同输入输出一致。带探针单进程结果仅用于定位。[逐请求证据](../evidence/live-20261204/prefill/diagnostic.csv) · [对齐与复算](../tools/ttft_report.py)

## 混合 prefill 分段图

live21 在前轮通过的具名算子 + 异步调度上做配置 A/B。原版使用 FULL_DECODE_ONLY，capture sizes 为 1/2/4。候选为 FULL_AND_PIECEWISE，capture sizes 为 1/2/4/16/64/256。两项配置共同构成候选；本试验不拆分它们的独立贡献。按输入长度、请求序号核对两台、两种配置的输出。该批 192 条正式请求全部匹配，均完成 4 个输出 token。下表为关探针客户端 TTFT 中位数（ms）。

| 输入 token | 鲲鹏原版 → 分段图 | x86 原版 → 分段图 |
|---|---:|---:|
| 1 | 111.28 → 67.65 | 30.84 → 21.25 |
| 16 | 115.56 → 73.86 | 32.49 → 24.28 |
| 64 | 115.30 → 72.57 | 32.30 → 27.02 |
| 256 | 116.57 → 72.96 | 35.31 → 36.10 |

64-token 输入的首次单机对照中，鲲鹏 TTFT 缩短 42.73 ms（37.1%），x86 缩短 5.28 ms（16.3%）。两台整机的 TTFT 比由 3.57 降到 2.69。该形状鲲鹏 TPOT 8.93 → 8.90 ms。两种栈都记录了预期配置或捕获日志。候选首次建缓存，原版复用了已构建缓存，所以这组只用于服务内预热后的请求比较；暖启动成本另测。[两份服务配置](../evidence/live-20261204/prefill/) · [逐请求数据](../evidence/live-20261204/prefill/shape-comparison.csv)

### 档位、padding 与子图

分段图不是一个"把长序列拆成若干 64"的机制。运行时按整批 token 数取**一个**档位：`CudagraphDispatcher._compute_bs_to_padded_graph_size`（`vllm/v1/cudagraph_dispatcher.py`）把每个区间映射到区间上界，257 个 token 落到"不小于 257 的最小档"。六档最大 256 时，257 超过 `max_cudagraph_capture_size`，`dispatch` 返回 `NONE`，整段回 eager，这就是 128.55 ms 那一格；八档加了 512，257 落到 512 档，得 77.04 ms。255 落到 256 档，72.80 ms。补齐位置是哑 token（有效 query 为 0、不进输出），但设备仍按补齐后的形状计算。一次 forward 只有一次 dispatch，每个子图各重放一次，**不是** 4×64+1 拼起来的。

"4×64+1"只可能来自另一个机制：`max_num_batched_tokens=64` 的分块预填充。那是调度器把 257 切成 5 次 forward，每次各自命中 64/1 档；本试验 `max_num_batched_tokens=512`，没有切块。两个机制不能混用同一个"分块"说法。

子图来自编译期切分：`vllm/compilation/backends.py:553 split_graph` 在 `splitting_ops` 和所有 `@eager_break_during_capture` 算子处把 FX 图切开。Qwen3.5-4B 的切点是 24 个 `qwen_gdn_attention_core` 加 8 个 `unified_attention_with_output`，32 个切点形成 **33 段**；每段由 `AscendCompiler` 交给 npugraph_ex/GE 生成产物，再各自被 `ACLGraphWrapper(runtime_mode=PIECEWISE)` 按档位 capture/replay。运行时顺序是"段重放 → GDN/attention 回 Python 执行 → 下一段重放"：attention 与 GDN 的元数据留在图外，所以幂等重放不需要每步更新图参数，代价是层间必须回一次 Python。64-token 候选实测每个 forward 33 次 replay，`torch_npu/npu/graphs.py:638` 的 self 合计 2.03 ms。[候选调用明细](../evidence/live-20261204/prefill/piecewise-calls.csv)

## 精确输出的边界

live23 反转服务启动顺序，两端先运行分段图，再运行原版；都用自己的暖缓存。正式输出延长到 16 token。单并发 64-token 输入鲲鹏从 119.10 降到 71.63 ms，x86 从 31.95 降到 27.67 ms。这一格逐 token 一致。鲲鹏分段图在 255 / 257 输入的 TTFT 分别为 72.80 / 128.55 ms，原版为 118.39 / 119.99 ms。阈值两侧必须单独验。

**六档候选没有通过全形状正确性验收。** 每台每种模式共 60 个请求。两台原版逐请求完全一致，两台候选也彼此一致；同机从原版换候选，有 3/60 个请求发生分歧。下表下标从 0 开始。不同请求的生成分歧不能直接解释为困惑度或任务准确率变化，当前协议要求 token 精确相等。

| 输入 / 并发 | 请求序号 | 首个不同输出位置 | 原版 / 候选 token ID |
|---|---:|---:|---|
| 63 / 1 | 4 | 5 | 15 / 13 |
| 65 / 1 | 1 | 1 | 220 / 198 |
| 64 / 4 | 3 | 0 | 220 / 279 |

这也解释了仅验 4 个输出 token 或仅验捕获形状的不足。并发 4 还可能受到请求组成差异影响；单并发的两例在双方同输入上复现。[逐请求对照](../evidence/live-20261204/prefill/edges.csv)

## 运行模式和 Python 调用

live22 与 live24 在同一固定的 64-token 单并发 prefill 上对照：服务就绪及预热后，每端各取 3 个真实 forward 的 cProfile 样本。实际 forward context 的模式由 NONE 变为 PIECEWISE；鲲鹏原版每次约 18,059–18,126 次调用，分段图 13,240 次。候选仍有 33 次 replay、416 次 Tensor.contiguous 调用。contiguous 的 cProfile self 时间在鲲鹏约 8.39 ms、x86 1.54 ms；计数含可能直接返回的调用，不能推为 416 次内存拷贝。带探针样本用于归因，端到端性能采用无探针对照。[原版调用明细](../evidence/live-20261204/prefill/control-calls.csv) · [候选调用明细](../evidence/live-20261204/prefill/piecewise-calls.csv)

采样口径需要写清楚。这里用的是 `cProfile`（`_lsprof` 的 C 实现，`pstats` 可读），不是纯 Python 的 `profile`，也不是 torch_npu/msprof 的 trace。前两者都只在 Python 调用点插桩计时，看不到设备；区别只是开销，纯 Python 版在热点上通常是数倍放大，`cProfile` 约 1.3–3 倍。trace 走采样与 correlation id，能看到 CPU op、enqueue/dequeue 和设备 kernel，也能算异步重叠，但改的是时间线本身。两种样本因此不能相加。cProfile 对"从 C 回调进 Python"（编译图入口、自定义算子 impl）的归属也不准，逐项数字只看比例。下面这张表是同一份 64-token forward 的**主机线程**构成，不是设备算完的时间：无探针的 live20 里同一形状 forward 墙钟与线程 CPU 中位分别是 99.82 / 99.58 ms（见首节表），两者几乎相等，说明这一段主机在等自己的下发。

| 一次 64-token prefill（cProfile，mode=NONE） | 鲲鹏 | x86 |
|---|---:|---:|
| forward 合计 | 98.5 ms | 31.8 ms |
| 24 层 GDN core（conv、gating、state 读写、chunk 主算子） | 约 60 ms | 约 20 ms |
| 24 层带门 RMSNorm 具名算子 | 15.0 ms | 5.3 ms |
| 8 层 FIA | 2.1 ms | 0.7 ms |
| 编译图其余（152 次 linear、440 次 contiguous、152 次 Triton launch） | 19.3 ms | 6.0 ms |

同一份 Python 在两台机上差 3.1 倍，落在每次调用的固定成本上，与函数行数无关。入口 `_model_forward` 只有几十行，展开后是 32 层、946 次 `torch.ops` 调用和 152 次 Triton launch；薄入口测到 ~100 ms 是这段下发的总时间。

同轮新进程暖缓存到 HTTP ready，原版/六档候选为鲲鹏 92.68/96.64 秒，x86 37.54/42.04 秒。该轮鲲鹏 64-token 单并发每个请求约省 47.5 ms 首 token，若同形状串行服务且输出全都符合验收，以本轮点估计，约 84 个请求的累计首 token 节省相当于约 4 秒启动增量。这个算式不适用于高并发排队，也不足以覆盖已观察到的输出分歧。

## 是否扩展捕获尺寸

live25 加入 128 和 512 两档，其他配置沿用六档候选，用 live23 的原版同输入比较。257-token 单请求鲲鹏 TTFT 从六档的 128.55 降到八档的 77.04 ms（原版 119.99 ms），但 x86 从 39.61 升到 45.03 ms（原版 39.36 ms）。65-token 单请求 x86 从六档 34.58 降至 30.53 ms。不同架构、不同请求长度需要分别选档。新增档位未修复输出：每端仍有 3/60 个请求偏离原版。此处比较预热后的请求，非全局延迟或启动时间排名。[完整对照](../evidence/live-20261204/prefill/buckets.csv)

## 限定 64-token 回放的双种子验收

在私有 runner 副本中，真实非 uniform-decode 步只有在单个调度请求、首次计算、恰好 64 个 token 时才允许分段图，其他 prefill 强制沿用 NONE，decode 和建图流程保留原配置。判断基于调度步内的批量，HTTP 并发 4 也可能出现符合条件的步。[实现](../evidence/live-20261204/prefill/limit_graph.py) · [双种子工作负载](../tools/guard_seeds.py)

live26 在两台主机分别重启原版和候选服务，种子 920、1917，各生成 16 个 token。每端 108 个候选请求与原版输出逐 token 一致，包括上一轮失败的三个请求。下列数值是合并两个种子的请求中位数，属于单次进程配对。[432 行逐请求记录](../evidence/live-20261204/prefill/guard-seeds.csv)

| 请求形状 | 鲲鹏 TTFT，原版 → 受限回放 | x86 TTFT，原版 → 受限回放 |
|---|---|---|
| 单并发，输入 64 | 123.51 → 75.10 ms | 32.73 → 27.39 ms |
| 单并发，输入 63 / 65 | 125.28 → 132.06 / 123.05 → 131.15 ms | 33.06 → 35.57 / 32.12 → 35.88 ms |
| 单并发，输入 255 / 257 | 124.54 → 130.86 / 124.18 → 134.38 ms | 35.04 → 36.02 / 39.39 → 39.56 ms |
| 并发 4，输入 64 | 261.85 → 219.67 ms | 67.14 → 60.03 ms |

单并发 64 的两机首 token 差值从 90.78 缩到 47.71 ms，鲲鹏 TPOT 从 9.77 变为 9.83 ms。其他单并发形状在鲲鹏出现 6.32–10.20 ms 的额外首 token 时延。原因尚未分离，当前只保留限定形状的实验选项。若要默认启用，应以实际请求长度、到达并发和输出长度做进程级交错复测，检查混合流量吞吐、p95 TTFT、TPOT 和输出一致性。原始文件均已回收，各端本轮最后两组各 86 份文件校验通过。[鲲鹏 SHA-256](../evidence/live-20261204/prefill/arm-guard.sha256) · [x86 SHA-256](../evidence/live-20261204/prefill/x86-guard.sha256)
