# vllm-ascend 社区“性能劣化”类 issue/PR 筛选与启发点子（2026-12-03）

> 范围：vllm-project/vllm-ascend 仓库中与 decode 性能劣化、图模式退化、重编译抖动、编译缓存相关的 issue/PR。
> 目标场景：鲲鹏 920（4 路 CPU、8 NUMA、无超线程、单核慢）+ vllm-ascend 0.23.0 + MRV1 + Qwen3-4B（36 层）+ TP=1 + 并发 8/16，指标为 decode TPOT。
> 本文只做补充：已在 `vLLM-Ascend_图下发与启动编译_CPU社区调研.md`、`.research/vllm-ascend_host侧PR证据表_20261130.md`、`验证与贡献记录.md` 中分析过的编号不重复展开。
> 标注约定：**已核实** = 本次读了正文或评论原文；**推测** = 未读到直接证据。所有数字均为报告者或评论者自测，不是我们的测试结果。
> 检索口径与未核实项见文末“检索口径”一节。

## 0. 结论

1. **筛出 31 条，归为 6 类模式。** 其中 4 条的报告环境就是鲲鹏 920（#16049、#17527、#5124、#10082），#16049 与 #17527 的机器是 192 核 8 NUMA，和现场硬件高度一致。
2. **没有一条直接命中我们的现场配置。** 最接近的 #16049（`max_num_seqs` 不在捕获阶梯上导致掉图）只在 `max_num_seqs` 不是 1/2/4 或 8 的倍数时触发；并发 8/16 恰好落在默认阶梯 `[1,2,4,8,16,…]` 上。Qwen3-4B 是纯 GQA dense 模型，不在 #17527（多 KV cache group）、#16637/#16638（投机解码）、#20127（0.30 默认配置）的受影响范围内。
3. **社区最一致的一条经验是：图模式是 decode 性能的分水岭，掉出图的代价远大于图内的优化空间。** #12113 评论里的受控实验（vllm-ascend 0.23.0、ARM64、TP=1）显示：eager 每步 119.82 ms，其中设备 kernel 只占 16.42 ms，其余 103.40 ms 是无 kernel 执行的空隙；开图后步间隔 16.84 ms，空隙 0.43 ms，kernel 时间不变。我们在图内做的 ⑤（图参数更新）优化，前提就是每一步都确实在图内。
4. **对鲲鹏 920 最相关的两类风险是“每步重复的主机侧工作”和“运行时 JIT”。** 前者在单核慢的机器上等比放大（与我们已知结论 D3 一致：内网鲲鹏机同段 Python 比 CI 机器慢 2 倍以上）；后者在同型号机器上有实测：每次 Triton JIT 约 5.5 s，期间所有在途请求冻结（#17527）。
5. **社区处理方式的共性是“先确认在图内，再谈其他”。** 维护者对“图模式没收益/更慢”的类问题（#7723）第一反应是让用户加 `--cudagraph-metrics` 看是否大部分步回退到了 eager。这条我们也应当照做，作为所有 A/B 的前置检查。

### 总表

| 模式 | 涉及条数 | 对我们的影响 | 建议点子 | 价值 |
|---|---|---|---|---|
| P1 批大小或每步 token 数不均匀，掉出图回退 eager | 6 | 现配置不受影响；任何改变 `max_num_seqs` 或 decode 均匀性的开关都会触发 | 点子 1：掉图自检与捕获阶梯核对 | 中 |
| P2 图模式本身是分水岭，eager 下主机空隙远大于 kernel 时间 | 9 | 我们已在图内；这类条目给出“图外损失”的量级，用来界定 ⑤（图参数更新）的可压缩空间 | 点子 2：eager 对照臂 | 中 |
| P3 每步重复或过量的主机侧工作与拷贝 | 5 | 与我们的方向相同；其中采样 kernel 一项现场可能命中 | 点子 3：每步 kernel 清单审计；点子 4：采样路径 A/B | 中 |
| P4 运行时 JIT、重编译、预热缺失 | 4 | 同硬件有 5.5 s/次的实测；会影响 p99 而非 p50，污染短压测 | 点子 5：Triton 缓存预热与持久化 | 中 |
| P5 编译缓存复用 | 2 | 只影响启动时间，不影响稳态 TPOT | 无（记录备查） | 低 |
| P6 版本升级回退与基线口径 | 5 | 提醒对照必须公平；#17160 给出顺序平衡的 ABBA 方法 | 点子 6：ABBA 顺序平衡 | 中（方法） |

---

## 1. 筛选清单（31 条）

“影响现场？”一栏针对 0.23 MRV1 + 鲲鹏 920 + Qwen3-4B + TP=1 + 并发 8/16 的 decode TPOT。

### P1 批大小或每步 token 数不均匀，掉出图回退 eager

| 编号 | 标题 | 环境 | 症状数字（谁测的） | 定位原因 | 状态 | 影响现场？ |
|---|---|---|---|---|---|---|
| [#16049](https://github.com/vllm-project/vllm-ascend/issues/16049) | max_num_seqs 不在捕获阶梯上时最大批次无图 | **鲲鹏 920 192 核 8 NUMA**、910B2×8、vLLM 0.23.0 / vllm-ascend 0.23.0rc1 | 最大批次 decode 慢约 7.5×（报告者）；评论者复测 Qwen3-30B-A3B TP=4：`max_num_seqs=12` 时 73.3 tok/s，改为 16 后 500.2 tok/s，精确捕获 12 则 557.2 tok/s | `vllm_ascend/platform.py` 的 `_get_default_max_cudagraph_capture_size()` 返回 `min(max_num_seqs×decode_query_len, 512)`，而捕获列表按 `[1,2,4]+8 的倍数` 生成，12 → 最大 8，20 → 最大 16 | 已关闭；两个修复 PR [#16623](https://github.com/vllm-project/vllm-ascend/pull/16623)、[#16692](https://github.com/vllm-project/vllm-ascend/pull/16692) 均已关闭且未合并；最终修复方式未核实 | 否。并发 8/16 在阶梯上。已核对 v0.23.0 的 `platform.py` 第 207–242 行，逻辑与 issue 描述一致 |
| [#7706](https://github.com/vllm-project/vllm-ascend/issues/7706) | 开启 prefix cache 后多并发劣化严重 | vllm-ascend 0.17.0rc1、Qwen3.5-9B、TP=1、`max_num_seqs=20`、显式捕获列表 `[1,2,4,8,10,…,20]`、FULL_DECODE_ONLY | 数字在正文截图中，未读取 | 未定位 | 已关闭 | 否。版本早于 0.23，且报告者已显式给出覆盖 20 的捕获列表，不属于 #16049 的掉图情形 |
| [#16637](https://github.com/vllm-project/vllm-ascend/issues/16637) | 投机 token 数按批大小动态调整后关闭了 decode padding，吞吐降约 3× | vLLM 0.26.0 / vllm-ascend 0.26.0rc1、4×910B4、DP2×TP2、Qwen3.5 27B w8a8、MTP×3、并发 16 | TPOT p50 24.7 → 112.1 ms，吞吐 333 → 107 tok/s，打补丁后 368 tok/s（报告者） | 调度器在 `dynamic_sd_lookup` 非空时跳过均匀 padding；Ascend 的 FULL decode 图要求每步 token 数均匀，不均匀的步掉出快路径（bs=8 时约 4.5 → 55 ms/步） | 未关闭 | 否。现场不用投机解码 |
| [#7301](https://github.com/vllm-project/vllm-ascend/issues/7301) | suffix 投机 + FULL_DECODE_ONLY 时 decode 退回 eager | Qwen3-8B（评论者测试） | 评论者：suffix+PIECEWISE 2334 tok/s，仅 suffix 1359 tok/s，FULL_DECODE_ONLY 无投机 2224 tok/s（并发 1000） | FULL 图要求 decode 阶段每请求 token 数一致，suffix 场景满足不了；维护者建议改用 PIECEWISE | 未关闭，标记 wontfix | 否。现场不用投机解码 |
| [#5551](https://github.com/vllm-project/vllm-ascend/issues/5551) | FlashComm1 使 batch 小于 TP 的图被删除 | vllm-ascend 0.11.0、Qwen3-235B、TP=8、x86 | 无数字，只有图 | bs=1 被填充到 8 | 已关闭 | 否。TP=1 且不启用 FlashComm1 |
| [#22015](https://github.com/vllm-project/vllm-ascend/issues/22015) | 图补齐行被当作真实 token 派发给 MoE 专家 | A3、TP16/EP16、Kimi-K3 W4A8、FULL_DECODE_ONLY | 无数字（回顾性记录） | MC2 MoE 路径没有跳过图补齐行，修复已合入 #20242 | 已关闭 | 否。Qwen3-4B 是 dense 模型。但它说明补齐行在图内是真实计算，不是零成本 |

### P2 图模式本身是分水岭，eager 下主机空隙远大于 kernel 时间

| 编号 | 标题 | 环境 | 症状数字（谁测的） | 定位原因 | 状态 | 影响现场？ |
|---|---|---|---|---|---|---|
| [#12113](https://github.com/vllm-project/vllm-ascend/issues/12113) | 910B 上跑 Qwen3.5-9B 只有 7 tok/s | vLLM / vllm-ascend **0.23.0**、910B4-1、ARM64、TP=1（评论者 Thymos2027 的受控实验） | 提问者：改 FULL_DECODE_ONLY 后约 30 tok/s。评论者：TPOT p50 eager 99.21 ms，图模式 16.58 ms；每步 kernel 执行时间 16.42 vs 16.41 ms；无 kernel 空隙 103.40 vs 0.43 ms；每步 669 个 kernel | 提问者开了 eager 模式；图捕获还曾因流资源分配失败而启动失败 | 未关闭 | 不直接影响（我们已在图内）。但这是与现场最接近的公开对照：同版本、ARM64、TP=1，给出了图外损失的量级 |
| [#5124](https://github.com/vllm-project/vllm-ascend/issues/5124) | Qwen 投机场景 ACLGraph 比 eager 慢约 20% | **鲲鹏 920 7280Z（640 核，带超线程）**、openEuler、vllm-ascend 0.11.0rc3 | 图模式比 eager 慢约 20%（报告者） | `attention_v1.py` 第 670–676 行截断了 padded query，导致部分算子未入图 | 已关闭；维护者称最新版已解决，具体修复 PR 未核实 | 否。版本相差 12 个大版本。模式有参考价值：部分算子未入图时图模式反而更慢 |
| [#9404](https://github.com/vllm-project/vllm-ascend/issues/9404) | qwen3-vl-30B decode 严重 host bound | 2×910B3、vllm-ascend 0.18.0rc1 | decode 每个 block 832 µs，其中 free 591 µs（报告者） | 未定位；评论者反馈改 FULL_DECODE_ONLY 后 decode 恢复正常 | 已关闭（过期） | 否。版本不同，模型多模态 |
| [#7723](https://github.com/vllm-project/vllm-ascend/issues/7723) | 图模式的 TPOT 收益随上下文长度递减 | Qwen-480B、TP16、DCP2、FULL_DECODE_ONLY | TPOT 开图/关图：256K 55.63/171 ms，768K 191/165 ms，1M 256/250 ms（报告者） | 未定位；维护者建议加 `--cudagraph-metrics` 确认是否多数步回退 eager | 未关闭，已标记 stale | 否。模型与并行方式不同。但维护者的排查方法适用于我们 |
| [#5739](https://github.com/vllm-project/vllm-ascend/issues/5739) | 默认 PIECEWISE 改 FULL_DECODE_ONLY 后性能大幅提升 | 910B1、Qwen2.5 | 无数字 | 未分析 | 未关闭 | 条件性。若现场运行在 PIECEWISE 而不是 FULL_DECODE_ONLY，这是收益最大的一项切换；现场实际模式需核实 |
| [#7108](https://github.com/vllm-project/vllm-ascend/issues/7108) | 0.13.0 相对 0.13.0rc1 TPOT 劣化 7% | Qwen3-32B、A3、TP=2、eager 模式、`taskset 24-47` | TPOT 劣化 7%；报告者称此场景下 eager 比图模式快（报告者） | 未定位；维护者建议升级 | 未关闭 | 否。版本不同，且报告结论与多数条目相反，未获维护者确认 |
| [#10082](https://github.com/vllm-project/vllm-ascend/issues/10082) | 310P 上 Qwen2.5-32B 吞吐很低 | **鲲鹏 920S** + 2×310P1、vllm-ascend 0.18.0-310p、TP=2、FULL_DECODE_ONLY、捕获列表 `[1,2]` | 约 4.9 tok/s；图与 eager 差别不大（报告者） | 维护者：0.18.0 的 310P 路径上 MoE 未用融合算子，无法支持图模式；评论者：设备足够慢时图模式没有收益 | 已关闭 | 否。硬件不同。可作反例：设备不是 host bound 时，图模式收益消失 |
| [#13021](https://github.com/vllm-project/vllm-ascend/issues/13021) | PIECEWISE 模式是否适用于 embedding 模型 | vllm-ascend 0.22.1、Qwen3-Embedding-4B（36 层）、910B4、pooling | 每层子图重放之间约 20 µs 间隙，36 层×2 轮共 72 处（报告者） | PIECEWISE 由 `ACLGraphWrapper` 按层捕获和重放，每个子图重放之间 CPU 要准备输入 | 未关闭 | 条件性。模型同为 36 层，结构上最接近现场；但它是 prefill 场景。若现场是 PIECEWISE，每步至少 36 次子图重放的主机准备；若已是 FULL_DECODE_ONLY 则不涉及 |
| [#10302](https://github.com/vllm-project/vllm-ascend/pull/10302) | FIA decode 阶段传了 mask 导致约 10% 端到端劣化 | vLLM 0.18.0 | 约 10% 端到端（PR 作者） | decode 阶段不应给 `npu_fused_infer_attention_score` 传 attn_mask 和 `sparse_mode=3` | 已合并到 releases/v0.18.0（2026-06-22） | 否。合并时间早于 v0.23.0 标签（2026-08-16），推测 0.23.0 已包含，未逐行核对 |

### P3 每步重复或过量的主机侧工作与拷贝

| 编号 | 标题 | 环境 | 症状数字（谁测的） | 定位原因 | 状态 | 影响现场？ |
|---|---|---|---|---|---|---|
| [#7670](https://github.com/vllm-project/vllm-ascend/issues/7670) | 30B 模型非图模式劣化 30% | 非图模式 | 劣化 30%；Host 侧 Free 9.6 → 47.7 ms（报告者） | 报告者关联到 PR #5482；维护者未确认 | 未关闭 | 否。现场为图模式。模式相同：每步的主机侧工作随版本变化 |
| [#14448](https://github.com/vllm-project/vllm-ascend/issues/14448) | v0.26 GLM5.2+MTP 的 D 节点性能劣化 | vllm-ascend 0.26、PD 分离、MTP、4 并发、输入 20–40K | 无数字（profiling 截图，未读取） | 报告者：host 侧较长的 copy 推迟了 MTP 相关算子下发，形成 host bound | 已关闭（过期） | 否。无 MTP、无 PD |
| [#16638](https://github.com/vllm-project/vllm-ascend/issues/16638) | 投机解码开启后步耗时大增 | MTP×3 | bs≥9 时 120–150 ms/token，关闭投机后 48–59 ms；c=32 吞吐 350 vs 180 tok/s；AICore 约 40%（报告者） | 未定位；AICore 利用率低说明卡在等主机 | 未关闭，已分诊 | 否。现场不用投机解码 |
| [#20127](https://github.com/vllm-project/vllm-ascend/issues/20127) | 未启用 PagedAttention 时 decode 每步拷贝整个 KV cache（23.35 GiB） | vLLM 0.30.0 + vllm-ascend 0.30.0rc1、单卡、bf16 GQA MoE、默认参数 | c=1 TPOT 49 ms，c=100 TPOT 75 ms；每步 56 个 Slice kernel，每个约 700 µs，合计约 39.4 ms/步（报告者） | `requires_contiguous_pa_kv_cache()` 依赖 `cudagraph_mode == FULL_DECODE_ONLY` 且 `pa_shape_list` 非空；默认都不满足，于是走了非连续布局，每步把整个 cache 切片 | 已关闭 | 否。该逻辑在 0.30 的默认配置下触发；0.23 的条件未核对。模式值得审计：是否存在与批大小无关的每步整块拷贝 |
| [#14705](https://github.com/vllm-project/vllm-ascend/issues/14705) | topk_topp kernel 性能劣化 | Qwen3-8B、MRV2、eager、TP=1、temperature 0.8 / top_p 0.9 / top_k 50 | `_topk_topp_kernel` 51 次共 757 ms，平均 14.85 ms，最大 40.81 ms（报告者，`op_statistic.csv`） | 采样 kernel 在 Ascend 上是设备侧热点 | 未关闭，已分诊 | 条件性。若现场压测脚本使用 temperature>0 加 top-k/top-p，采样在每步 decode 中都会执行；若用贪心解码则不涉及 |

### P4 运行时 JIT、重编译、预热缺失

| 编号 | 标题 | 环境 | 症状数字（谁测的） | 定位原因 | 状态 | 影响现场？ |
|---|---|---|---|---|---|---|
| [#17527](https://github.com/vllm-project/vllm-ascend/issues/17527) | MRV1 每次运行时重编译 fused slot-mapping Triton kernel 时冻结所有请求约 5.5 s | **鲲鹏 920 192 核**、910B2×8、vLLM 0.30.0、vllm-ascend main 与 releases/v0.26.0rc | 每次 JIT 约 5.5 s；c=64 吞吐 413 vs 762 tok/s，最差一轮 262 tok/s（报告者） | 自 #15289 起，kernel 把 `NUM_REQS` 和 tile size 作为 `tl.constexpr`，每出现一个新的 (请求数, tile) 组合就触发一次全量编译，且在热路径上同步阻塞 | 已关闭（2026-09-25） | 否。只影响有 2 个及以上非 Mamba KV cache group 的模型，Qwen3-4B 不在其中。但同硬件上 5.5 s/次这个数字值得记住 |
| [#23777](https://github.com/vllm-project/vllm-ascend/issues/23777) | Qwen4Exp Triton kernel 未注册 JIT warmup | 910B2×8、TP8/EP8、vllm-ascend 0.32.0rc1 | 首请求约 45 s，第二请求 0.4 s（报告者） | kernel 未注册到启动期 JIT warmup，首次真实请求时才编译 | 未关闭，已分诊 | 否。模型和版本不同。模式相同：未预热的 kernel 把编译留到首个请求 |
| [#17488](https://github.com/vllm-project/vllm-ascend/issues/17488) | 服务启动后前几次请求慢，之后恢复 | DeepSeek-V4.1-Flash、四机 | 无数字 | 评论者定位：缺 `warmup_kernels` 调用（PR #17556）、vLLM 上游 bug（vllm-project/vllm#54455）、DFlash kernel 的多余 constexpr（PR #17554）；是否有 `~/.triton/cache` 决定首请求快慢 | 未关闭，已分诊；#17556 与 #17554 均未合并 | 否。模型不同。但“有无 Triton 缓存决定前几个请求的快慢”对任何用 Triton kernel 的路径都成立 |
| [#14324](https://github.com/vllm-project/vllm-ascend/issues/14324) | 高并发下 TPOT 抖动 | vllm-ascend 0.20.0/0.20.2、DeepSeek-V4、A2/A3 | Triton 重编译 `MoeDistributeDispatchV2` 约 2.1 s（报告者） | 运行时 Triton 重编译 | 已关闭（过期） | 否。模型和版本不同 |

### P5 编译缓存复用

| 编号 | 标题 | 环境 | 症状数字（谁测的） | 定位原因 | 状态 | 影响现场？ |
|---|---|---|---|---|---|---|
| [#22725](https://github.com/vllm-project/vllm-ascend/issues/22725) | `enable_static_kernel` 每次重启都重新编译 5–6 分钟 | A3、GLM-5.3、vllm-ascend 0.33.0 | 5–6 分钟（报告者） | 报告者：`compiler_interface.py::_configure_backend` 未传 `static_kernel_compile.use_cache_compile` 等三个键。维护者：这 5–6 分钟是导出算子信息以判断缓存能否复用，不是编译本身，并认为实际开销已经降低（维护者的推测） | 已关闭，转到 torchair 仓库 issue 881 跟踪 | 否。功能与版本均不同，只影响启动时间 |
| [#23952](https://github.com/vllm-project/vllm-ascend/issues/23952) | dense DP 共用 torch.compile 缓存目录，第二次启动崩溃 | vllm-ascend 0.30.0rc2、TP2-DP2 | 无数字 | 多个进程共用同一个编译缓存目录 | 未关闭 | 否。现场 DP=1。只影响启动 |

### P6 版本升级回退与基线口径

| 编号 | 标题 | 环境 | 症状数字（谁测的） | 定位原因 | 状态 | 影响现场？ |
|---|---|---|---|---|---|---|
| [#20948](https://github.com/vllm-project/vllm-ascend/issues/20948) | 0.30.0 相对 0.23.0 TPOT 劣化 | GLM-5.3-w8a8c8、2P2D、MTP=5、64 卡 | TPOT +16.3% 到 +39.5%；c=1 时 34.9 → 47.2 ms（报告者） | 未定位 | 未关闭 | 否。这里的 0.23.0 是较好的基线版本 |
| [#18615](https://github.com/vllm-project/vllm-ascend/issues/18615) | v0.30.0rc1 性能比 v0.23.0 劣化严重 | Qwen3.8-27B-w8a8、TP=2、`max_num_seqs=64` | TPOT：0.23.0 为 51.8 ms，0.30.0rc1 为 87.1 ms，0.29.0rc1 为 49.8 ms（报告者） | 未定位；0.30.0rc1 上同样的脚本内存不够，显存占用比例从 0.90 降到 0.85 | 未关闭 | 否。注意三组数据的并发数不同（26、4、34），不是公平对照 |
| [#17160](https://github.com/vllm-project/vllm-ascend/issues/17160) | 310P3 上 MRv2 相对 MRv1 的 eager 回退 | 310P3、Qwen3.5-9B、TP=1、eager | 原报告：TPOT +5.30%（c=1）、+2.09%。评论者按 MRv1-A → MRv2-A → MRv2-B → MRv1-B 复测：+0.20%、+0.15%，两对符号相反 | 原报告的两个版本总是按同一先后顺序运行，顺序效应混入了结果 | 未关闭，已分诊 | 否（版本与硬件不同），但方法直接适用，见点子 6 |
| [#12702](https://github.com/vllm-project/vllm-ascend/issues/12702) | v0.23.0rc1 开启 PCP 后 TTFT 劣化严重 | minimax-m2.5、2 机 910B2、1P1D、前缀命中率 70% | TTFT 5.6 s（v0.22.1rc1）→ 110 s（v0.23.0rc1）；关闭 PCP 后 5.2 s（报告者） | 未定位 | 未关闭 | 否。只涉及 PD 分离下的 TTFT。现场没有 PD，指标是 TPOT |
| [#10467](https://github.com/vllm-project/vllm-ascend/issues/10467) | 按新文档部署的 decode 性能不如旧镜像 | A2 一机八卡、DeepSeek-V4-Flash-w8a8、vllm-ascend 0.20.2rc1 | decode 22 vs 38 t/s（报告者） | 未定位。评论者贴出的调优启动脚本包含 jemalloc、`OMP_NUM_THREADS=190`、`ACL_OP_INIT_MODE=1`、`numa_balancing=0`、`sched_migration_cost_ns=50000` 等；维护者推测是新旧默认配置不同 | 未关闭 | 否。模型和版本不同。脚本中的绑核与 NUMA 项已在证据表 S6 覆盖，本文不展开 |

---

## 2. 按根因归并的模式

### P1 批大小或每步 token 数不均匀，掉出图回退 eager

- **涉及条目：** #16049、#7706、#16637、#7301、#5551、#22015
- **共同根因：** FULL decode 图按固定的批大小列表捕获，并且要求每步每个请求的 token 数一致。实际批大小不在列表里、或每步 token 数不均匀时，这一步回退到 eager，主机侧逐算子下发的开销全部回来。#16049 里是 7.5×，#16637 里是约 12×（bs=8 时 4.5 → 55 ms/步）。
- **社区处理方式：**
  - #16049：两位贡献者各提了一个修复，思路不同。#16692 把上限向上补到 8 的倍数；#16623 把 `max_num_seqs×decode_query_len` 精确加入捕获列表。评论者的数据表明精确捕获比向上补齐快（557.2 vs 500.2 tok/s）。两个 PR 都已关闭未合并，issue 已关闭，最终怎么修的未核实。
  - #16637：报告者附了调度器补丁，按当前 decode 批大小取有效投机数后再 padding。
  - #7301：维护者明确这是 FULL 图的限制，建议用 PIECEWISE。
  - #22015：修复补齐行在 MoE 路径上的处理（#20242）。
- **对我们的含义：** 并发 8/16 正好是默认阶梯上的点，满批时没有补齐也没有掉图。但请求陆续到达和结束时，批大小会经过 1 到 7、9 到 15 这些中间值，这些步会补齐到 8 或 16。补齐行的设备开销在小模型上多大，没有社区数据，属推测。

### P2 图模式本身是分水岭，eager 下主机空隙远大于 kernel 时间

- **涉及条目：** #12113、#5124、#9404、#7723、#5739、#7108、#10082、#13021、#10302
- **共同根因：** eager 模式下每个算子由 CPU 逐个下发，设备在算子之间等待。#12113 评论者的测量最清楚：设备 kernel 执行时间两种模式完全相同（16.42 vs 16.41 ms），差别全在空隙（103.40 vs 0.43 ms）。
- **社区处理方式：** 基本都是建议改用 FULL_DECODE_ONLY（#9404、#12113、#5739），或先确认没有回退（#7723 的 `--cudagraph-metrics`）。两个反例值得注意：#5124 是部分算子没进图时图模式反而更慢；#10082 是设备本身足够慢时图模式没有收益。#7108 报告者称 eager 更快，没有获得维护者确认。
- **对我们的含义：** 这组条目界定了优化空间。我们在图内做 ⑤（图参数更新）的压缩，上限就是“图内每步的固定主机开销”；图外的 100 ms 级空隙我们已经避开了。鲲鹏 920 单核慢，同样的主机工作耗时更长（与 D3 一致），所以图模式在现场比在社区多数机器上更重要。

### P3 每步重复或过量的主机侧工作与拷贝

- **涉及条目：** #7670、#14448、#16638、#20127、#14705
- **共同根因：** 即使在图模式下，每步仍有图外的固定工作：元数据准备、内存释放、隐藏状态拷贝、采样。这些工作要么与批大小无关，要么按 prefill 的容量分配，在 decode 小批次时成为瓶颈。#20127 最典型：每步 56 个 Slice kernel 拷贝整个 23.35 GiB 的 cache，合计 39.4 ms，与批大小无关。
- **社区处理方式：** #20127 已关闭，修复细节未读到；相关的 PR #17917（把非连续 KV 布局限制在混合模型）已关闭未合并。#16638、#14705 仍在分诊中。#7670、#14448 没有维护者结论。
- **对我们的含义：** 这与我们的方向一致，都是在图内或图边压缩每步的固定成本。我们没有投机解码和 PD，#14448、#16638、#21942 这类不适用；需要审计的是 #20127 这种“与批大小无关的每步整块处理”和 #14705 这种采样热点在现场是否存在。

### P4 运行时 JIT、重编译、预热缺失

- **涉及条目：** #17527、#23777、#17488、#14324
- **共同根因：** Triton kernel 在首次遇到新的 specialization 组合时才编译，编译在执行路径上同步进行。触发原因有两类：一是 kernel 的 constexpr 参数取自每步变化的值（#17527 的 `NUM_REQS`、#17554 提到的 `BLOCK_SIZE`）；二是 kernel 没有注册到启动期的 warmup（#23777、#17488）。
- **社区处理方式：** #17527 报告者定位到具体 commit（#15289）并说明影响范围；#17556 给 V2 worker 补上 `warmup_kernels` 调用（未合并）；#17554 删掉无用的 constexpr（已关闭未合并）。#17488 评论者指出，是否已有 `~/.triton/cache` 决定了首请求是否卡顿。
- **对我们的含义：** Qwen3-4B 不在 #17527 的受影响范围内。但现场如果没有持久化 Triton 缓存，每次重启后前若干步都会慢，这部分会进入 8/16 并发短压测的 TPOT 分布里，表现为 p99 抖动。同型号机器上一次编译 5.5 s（社区报告）。

### P5 编译缓存复用

- **涉及条目：** #22725、#23952
- **共同根因：** 编译缓存的复用判断或目录隔离没做好，导致重启后重做工作或多进程冲突。
- **社区处理方式：** #22725 维护者澄清 5–6 分钟是导出算子信息而非编译，问题转到 torchair 仓库跟踪；#23952 未关闭。
- **对我们的含义：** 只影响启动时间，不影响稳态 TPOT。与已有调研中“启动编译”部分相关，此处不展开。

### P6 版本升级回退与基线口径

- **涉及条目：** #20948、#18615、#17160、#12702、#10467
- **共同根因：** 三种情况。一是新版本引入了默认行为变化（#20948、#18615，均未定位）；二是对照本身不公平，并发数、显存比例或运行顺序不同（#18615、#17160）；三是新旧部署脚本的调优参数不同（#10467）。
- **社区处理方式：** 多数仍在等待更多信息。#17160 评论者用顺序平衡的 ABBA 设计复测后，原先 +5.30% 的回退缩小到 +0.20%，且两对结果的符号相反，说明原报告测到的是运行顺序效应。
- **对我们的含义：** 我们已知结论 D3（内网鲲鹏机同段 Python 比 CI 机器慢 2 倍以上）意味着机器间和轮次间的漂移不可忽略，A/B 必须做顺序平衡。

---

## 3. 启发的点子

每个点子写明：社区做法与我们做法的差异、与鲲鹏 920 的关系、A/B 设计、能否不碰卡先测、收益依据、价值。涉及 ⑤（图参数更新）的地方均已标注。

### 点子 1：掉图自检与捕获阶梯核对

- **社区做法：** 维护者在 #7723 里让用户加 `--cudagraph-metrics` 看是否多数步回退 eager。#16049 指出唯一的提示是一条不说明后果的截断警告。
- **我们做法：** 现有 A/B 夹具（`acl/run_023_ab.py`、`real/s0_tracer.py`）默认每一步都在图内，没有单独记录每步是否命中图、补齐到了哪个尺寸。
- **建议：** 在 `real/s0_tracer.py` 的分环节打点里增加三个字段：每步的实际请求数、补齐后的批大小、是否命中图。压测报告里同时给出“掉图步数 / 总步数”。
- **与鲲鹏 920 的关系：** 通用。
- **A/B 设计：** 不是 A/B，是所有 A/B 的前置检查。通过标准是并发 8/16 稳态下掉图步数为 0，补齐只发生在请求到达和结束的过渡步。
- **能否不碰卡先测：** 能做一半。捕获列表是纯配置计算，可以在不碰卡的情况下，用仓库里已有的 v0.23.0 `platform.py` 对 `max_num_seqs` 取 8、12、16、20、32 各算一遍列表和可达的最大批，整理成配置核对表。`--cudagraph-metrics` 在 0.23.0 上是否可用未核实。
- **收益依据：** 没有直接提速。作用是防止我们在没有掉图的前提下误判，或反过来漏掉掉图。#16049 的 7.5× 是社区报告。
- **价值：** 中。成本很低，是其他点子的保障。

### 点子 2：eager 对照臂，量化图内残余的主机开销

- **社区做法：** #12113 评论者在 vllm-ascend 0.23.0、ARM64、TP=1 上做了 eager 与图模式的受控对照，用“设备 kernel 执行区间并集”和“无 kernel 空隙”两个指标拆开每步时间。
- **我们做法：** 已知 ⑤（图参数更新）真机约 9.8 ms/步，Python 层占比不到 1%。我们还没有在 Qwen3-4B 上测“图内每步的总主机开销”相对“设备 kernel 时间”的比例。
- **建议：** 在真机上增加一个 `--enforce-eager` 对照臂，和现有图模式臂使用相同的模型、并发和提示词，报告每步的 kernel 执行并集与步间隔。
- **与鲲鹏 920 的关系：** 与硬件强相关。eager 臂的空隙在单核慢的机器上会更长，这个差值就是鲲鹏 920 上图模式带来的收益，也是 ⑤（图参数更新）这类图内优化的参照上限。
- **A/B 设计：** 臂 A 为现有图模式配置，臂 B 为 `--enforce-eager`，其余不变；并发 8 和 16 各测一轮；按点子 6 的 ABBA 顺序运行。预期臂 B 的 kernel 执行并集与臂 A 接近，步间隔明显更长。
- **能否不碰卡先测：** 不能。`dispatch_ab_mock/run_ab.py` 只模拟主机侧 Python，不产生设备时间。
- **收益依据：** 没有直接提速，是度量。社区报告的量级是每步空隙 103.40 ms → 0.43 ms（#12113，Qwen3.5-9B，c=1，评论者测）。现场数字属推测。
- **价值：** 中。它回答“图内还剩多少可压缩的主机时间”，决定 ⑤（图参数更新）之后是否还值得继续在图边找空间。

### 点子 3：每步 kernel 清单审计

- **社区做法：** #20127 报告者用 profiler 发现每步固定有 56 个与批大小无关的 Slice kernel，合计 39.4 ms/步；#12113 评论者数出图模式每步 669 个 kernel。
- **我们做法：** 我们关注的是图下发和 ⑤（图参数更新）这段主机时间，没有逐项审计 Qwen3-4B 每步 decode 的设备 kernel 清单。
- **建议：** 在真机上抓一段 c=8 和 c=16 的 decode trace，按算子类型统计次数和总耗时，重点找两类：数量与批大小无关的大拷贝；每层都出现且耗时异常的算子（36 层会把单算子问题放大 36 倍）。
- **与鲲鹏 920 的关系：** 通用。这是设备侧审计。
- **A/B 设计：** 先做审计，不设 A/B。如果发现与 KV 布局有关的整块拷贝，再按 `cudagraph_mode` 或 KV 布局开关做两臂对照。
- **能否不碰卡先测：** 不能测耗时。可以不碰卡先读 v0.23.0 源码，确认 `requires_contiguous_pa_kv_cache()` 在 0.23.0 上的判定条件与 #20127 描述的是否一致。
- **收益依据：** 社区报告：#20127 中每步 39.4 ms，占 c=1 时 TPOT 49 ms 的大部分。这是 0.30.0 默认配置下的数字，0.23.0 上是否存在同类问题属推测。
- **价值：** 中。如果审计结果是干净的，可以排除一个方向；如果有发现，收益可能是毫秒级。

### 点子 4：采样路径 A/B

- **社区做法：** #14705 报告 `_topk_topp_kernel` 在 Qwen3-8B 上平均 14.85 ms、最大 40.81 ms（MRV2、eager、temperature 0.8、top_p 0.9、top_k 50）。
- **我们做法：** 现场压测脚本的采样参数未见记录。如果使用了 top-k/top-p 采样，这项开销计入每一步 decode。
- **建议：** 压测脚本固定为贪心解码，或者把采样参数作为显式记录项；评估时对比一次贪心与 top-k/top-p 的 TPOT。
- **与鲲鹏 920 的关系：** 通用。这是设备侧 kernel。
- **A/B 设计：** 臂 A 为 temperature=0；臂 B 为现场实际使用的采样参数；其余相同；并发 8 和 16 各一轮；ABBA 顺序。
- **能否不碰卡先测：** 不能。
- **收益依据：** 社区报告的 14.85 ms 是 MRV2、eager、不同模型上的数字，0.23.0 MRV1 上 Qwen3-4B 的采样开销属推测。
- **价值：** 中，前提是现场确实用了 top-k/top-p；如果已经是贪心解码，则没有收益。

### 点子 5：Triton 缓存预热与持久化

- **社区做法：** #17556 给 V2 worker 补 `warmup_kernels`（未合并）；#17554 删掉多余的 constexpr（已关闭未合并）；#17488 评论者确认有无 `~/.triton/cache` 决定首请求快慢。
- **我们做法：** 现场压测前的预热方式未见统一规定，Triton 缓存目录是否跨重启保留也未确认。
- **建议：** 两件事。一是把 `TRITON_CACHE_DIR` 指到持久化目录，避免每次重启重新编译。二是压测前的预热改为“步耗时滑动中位数收敛”后再开始计数，而不是固定跑若干个请求。
- **与鲲鹏 920 的关系：** 与硬件强相关。#17527 报告者的机器是鲲鹏 920 192 核 8 NUMA，一次 Triton 编译约 5.5 s；单核慢意味着编译更慢，冷启动的影响更大。
- **A/B 设计：** 臂 A 为清空 Triton 缓存后冷启动；臂 B 为缓存已存在。指标是前 200 个 decode 步的 TPOT p99 和最大值，而不是整体平均值。这组对照的目的是量化影响，不是比较优劣。
- **能否不碰卡先测：** 静态部分能。可以不碰卡读 v0.23.0 源码，查 Qwen3-4B 的 decode 路径上有哪些 Triton kernel，它们的 constexpr 参数是否来自请求数或 token 数。#17527 明确说 Qwen3-4B 这类单 KV cache group 的模型不走那条路径，所以预期不会命中，但其他 kernel 没有核对过。仓库里的 `dispatch_ab_mock/source_v0.23.0/` 只落盘了部分文件，`ops/triton` 目录需要另外读取。
- **收益依据：** 社区报告：#17527 中每次 5.5 s，c=64 吞吐平均损失 1.8×；#23777 中首请求约 45 s。这些都是受影响模型上的数字，现场是否受影响属推测。
- **价值：** 中。主要改善 p99 和短压测的可信度，不改变稳态 p50。回移说明：#17556 针对 V2 worker，不适用于 MRV1，这里不构成回移项；如果在 0.23.0 上发现具体的未预热 kernel，修法就是回移社区做法，不是新贡献。

### 点子 6：ABBA 顺序平衡

- **社区做法：** #17160 评论者把“MRv1 先、MRv2 后”的顺序测试改为 MRv1-A → MRv2-A → MRv2-B → MRv1-B，原先 +5.30% 的回退变为 +0.20%，两对结果符号相反。
- **我们做法：** `dispatch_ab_mock/run_ab.py` 和 `acl/run_023_ab.py` 支持 A/B 两臂，默认顺序未见平衡设计。
- **建议：** 真机 A/B 统一采用 ABBA 顺序，报告中同时给出每一对的差值和两对之间的漂移；两对符号相反时判定为“未检出差异”。
- **与鲲鹏 920 的关系：** 与硬件相关。D3 表明内网鲲鹏机的 Python 速度与 CI 机器相差 2 倍以上，轮次之间的漂移不能忽略。
- **A/B 设计：** 这是对所有 A/B 的流程要求。
- **能否不碰卡先测：** 能。可以在 `dispatch_ab_mock/run_ab.py` 里先把 ABBA 的轮次组织和报告格式跑通，mock 环境下的结果只用于验证流程。
- **收益依据：** 没有提速。作用是避免把漂移当成收益或回退。
- **价值：** 中（方法层面）。成本接近零。

### 未列为点子的观察

- **精确捕获尺寸**（#16623 的思路）：对现场没有收益，因为 8/16 本来就在阶梯上。如果以后要做通用化，这是回移已有 PR 的思路，不是新贡献。价值低。
- **PIECEWISE 切 FULL_DECODE_ONLY**（#5739、#9404、#12113）：社区多次报告收益很大，但前提是现场运行在 PIECEWISE。现场实际模式需要先确认；如果已经是 FULL_DECODE_ONLY，这条不适用。
- **绑核与 NUMA 参数**（#10467 评论中的脚本）：已在证据表 S6 覆盖，不重复。

---

## 4. 图编译相关的发现

1. **捕获上限的计算方式决定了最大批是否有图。** vllm-ascend 在 `platform.py` 里把默认捕获上限设为 `min(max_num_seqs×decode_query_len, 512)`，去掉了上游 CUDA 默认的末尾 `×2`，目的是省捕获内存（v0.23.0 源码注释原文如此）。代价是上限正好落在列表末尾，`max_num_seqs` 不在阶梯上时就够不到（#16049，已核实 v0.23.0 `platform.py` 第 207–242 行）。
2. **FULL decode 图要求每步 token 数均匀，补齐是常态。** 不满足时回退 eager（#16637、#7301）。补齐行在图内是真实计算，MoE 路径上曾经被当作真实 token 派发（#22015）。评论者测得精确捕获 12 比补齐到 16 快约 11%（#16049：557.2 vs 500.2 tok/s）。
3. **PIECEWISE 是按层捕获和重放。** Qwen3-Embedding-4B 36 层对应 36 个子图，每个子图重放之间有约 20 µs 的主机准备间隙（#13021）。这与现场模型的层数相同，但该 issue 是 prefill 场景，decode 下的数字未报告。
4. **图捕获需要流资源，可能失败。** #12113 提问者在 910B3 上图捕获启动失败，日志是流队列申请失败、`rtStreamBeginCapture` 返回驱动资源分配错误；#8585 提到运行时的流池总量是 2048。两者都没有给出与现场相关的结论。
5. **eager 与图模式的比较，实际上包含了编译方式的比较。** #12113 评论者指出，该镜像默认开启 NPUGraph Ex 编译优化，所以两臂的差别不能全部归到图模式这一个开关上。
6. **运行时 JIT 发生在执行路径上，并且没有日志。** #17527：vLLM、vllm-ascend、CANN 都不打印任何信息，唯一的痕迹是卡顿时刻新出现的 Triton 缓存目录。
7. **静态 kernel 的编译缓存：** #22725 维护者说明，重启时的 5–6 分钟是导出算子信息以判断缓存能否复用，不是编译本身；问题在 torchair 仓库跟踪。
8. **torch.compile 缓存目录的多进程隔离**在 DP 场景下有问题（#23952）。
9. **旧 torchair 图模式下，每步 decode 都有缓存编译开销**（#588，2025-04，维护者推测是把非静态 shape 放进了图）。该模式已经下线，仅作历史记录。

与已有调研的关系：第 1、2 条与已有调研中的“捕获规格与补齐”相关，本文补充的是 issue 层面的证据和评论者数据；第 5、6、7 条是新增观察。⑤（图参数更新）本身在这些社区条目里没有被单独讨论，社区条目里与之最接近的是 #9404（每个 block 内的 free 耗时）和 #13021（每个子图重放之间的主机准备）。

---

## 5. 检索口径

### 检索方式

- 时间：2026-12-03。工具：GitHub Search API（未认证）和 GitHub REST API（未认证），用 `curl` 调用；`gh` 命令行不可用。
- Search API 每条查询最多取 50 条结果，按默认排序。总命中数超过 50 的查询只覆盖了前 50 条。
- 查询一律限定 `repo:vllm-project/vllm-ascend`。issue 查询加 `is:issue`，PR 查询加 `is:pr`。
- 评论通过 REST API 的 `issues/{编号}/comments` 获取，共取了 30 个 issue 的评论和 6 个 PR 的详情。

### 查询与命中数（总数 / 实际读取）

| 编号 | 查询（仓库限定词已省略） | 总命中 | 实际读取 |
|---|---|---|---|
| i01 | is:issue "performance regression" | 148 | 50 |
| i02 | is:issue slower | 59 | 50 |
| i03 | is:issue degrade OR degradation OR degraded | 247 | 50 |
| i04 | is:issue TPOT | 277 | 50 |
| i05 | is:issue jitter OR fluctuation OR fluctuates OR unstable | 28 | 28 |
| i06 | is:issue padding OR padded | 394 | 50 |
| i07 | is:issue "host bound" OR "cpu bound" OR "CPU-bound" OR "host-bound" | 42 | 42 |
| i08 | is:issue kunpeng OR "Kunpeng 920" OR aarch64 OR arm | 1225 | 50 |
| i09 | is:issue "eager" faster | 26 | 26 |
| i10 | is:issue "torch.compile" OR "compile" slow OR compilation time | 1783 | 50 |
| i11 | is:issue "acl graph" OR aclgraph OR "cudagraph" OR "graph mode" slower | 59 | 50 |
| i12 | is:issue "capture" sizes OR "capture sizes" OR "batch size" graph decode slow | 39 | 39 |
| i13 | is:issue "piecewise" OR "FULL_AND_PIECEWISE" | 327 | 50 |
| i14 | is:issue warmup OR "first request" slow OR "first token" | 670 | 50 |
| i15 | is:issue overhead OR degrade OR slower label:performance | 20 | 20 |
| i16 | is:issue "task queue" OR "TASK_QUEUE" OR "task_queue" | 490 | 50 |
| i17 | is:issue "numa" OR "pin_memory" OR "cpu binding" OR "bind" | 1395 | 50 |
| i18 | is:issue "cache" miss recompile OR "recompile" OR "re-compile" | 84 | 50 |
| i19 | is:issue regression OR degrade OR slower created:<2026-09-01 | 363 | 50 |
| i20 | is:issue "host" overhead OR overhead "CPU" decode ms | 90 | 50 |
| p01 | is:pr "performance regression" OR perf regression in:title | 31 | 31 |
| p02 | is:pr padding OR padded in:title performance | 1306 | 50 |
| p03 | is:pr "capture sizes" OR "capture_size" OR max_num_seqs in:title | 19 | 19 |
| p04 | is:pr "cpu binding" OR "CPU binding" OR numa OR affinity in:title | 51 | 50 |
| p05 | is:pr warmup OR "jit" OR "recompile" in:title performance | 1306 | 50 |
| i21 | is:issue msboost | 3 | 3 |
| i22 | is:issue "Kunpeng" host slower OR slow OR degrade OR "host bound" | 453 | 50 |
| i23 | is:issue "numa_balancing" OR "sched_migration" OR jemalloc OR "sched_yield" | 43 | 43 |
| i24 | is:issue "FULL_DECODE_ONLY" slow OR slower OR degrade OR regression OR eager | 929 | 50 |
| i25 | is:issue "0.23" slow OR slower OR degrade OR regression OR 劣化 | 24 | 24 |
| i26 | is:issue "launch blocking" OR "synchronize" decode slow host | 45 | 45 |
| i27 | is:issue "first" request slow OR stall OR "cold" OR "warm" compile graph decode | 77 | 50 |

说明：GitHub 搜索的多词 OR 查询会按分词宽松匹配，i08、i10、i17、p02、p05 这类查询的命中数不代表相关 issue 数量。标题列表是人工逐条看的，正文只读了筛出的候选。

### 已读但未入表的条目

以下条目读过正文或标题，因与现场场景距离较远或已在已有材料中覆盖，没有列入清单：#588、#7661、#8585、#16739、#1728、#7703、#15268、#15295、#20622、#23249、#21942、#22432、#19003、#17917、#11260、#5991、#8126、#6485、#8973、#3875、#9114、#19272、#12918、#23496、#18673。

### 未打开或未核实的项

- **总命中数超过 50 的 18 条查询**，第 51 条之后没有看。鲲鹏相关的 i08 有 1225 条命中，只看了 50 条，可能漏掉其他鲲鹏 920 的性能报告。
- **未取评论的入表条目：** #16637、#5551、#22015、#23777、#23952、#20948、#18615、#12702、#10467、#13021、#14705、#20127、#10302。这些条目的“定位原因”和“状态”只依据正文和状态字段。
- **数字在图片中、未读取的条目：** #7706、#14448。
- **#16049 的最终修复方式：** issue 已关闭，但两个已知修复 PR 都未合并，没有找到关闭它的 PR。
- **#5124 的修复 PR：** 维护者说最新版已解决，没有定位到具体提交。
- **#10302 是否包含在 v0.23.0：** 它合并于 2026-06-22，早于 v0.23.0 标签日期，但没有在 0.23.0 源码中逐行核对。
- **#20127 在 0.23.0 上的触发条件：** 没有读 v0.23.0 对应的判定代码。
- **`--cudagraph-metrics` 在 0.23.0 上是否可用：** 未核对。
- **现场实际的 `cudagraph_mode`、`max_num_seqs` 和采样参数：** 本文按“已在图内、并发 8/16、`max_num_seqs` 不小于 16”假设分析，这三项需要对照现场启动配置确认。
- **没有做的查询：** 针对具体算子名的搜索、vllm-project/vllm 上游仓库的搜索、gitcode 上 torchair 仓库的 issue 881。
- **限流：** Search API 未认证约 10 次/分钟，REST API 60 次/小时，个别查询重试过；重试后全部成功。
