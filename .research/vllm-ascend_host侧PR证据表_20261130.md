# vllm-ascend 社区：per-step graph-dispatch 路径 host 侧（CPU）开销 —— 已核实证据表

核实方式：Search API（38 条查询，`merged_index.json`）提供编号/类型/state/created_at/merged_at；目标分支与机制来自 github.com HTML 页面；28 个状态有歧义的 PR 用 core API `/pulls/N` 复核（`core_check.txt`）。日期均为**创建日期**（UTC）。所有数字均为作者/报告者在帖内自述，未经我方复测。

> **阶段映射是我的假设**（上游任务未给出 S1–S7 定义，如与实际划分不符请按"机制"列重新归档）：
> S1 输入准备 / CPU mirror / 批量 H2D·D2H 拷贝；S2 attention metadata 的 host 侧构建（重复构建、复用、缓存、in-graph 构建）；S3 seq-len CPU 同步与 host tiling 消除；S4 graph replay 参数更新与下发（UpdatableGraph / update_graph_params / GetWorkspaceSize·tiling / aclmdlRIExecuteAsync）；S5 多流 / 事件 / stream 资源；S6 CPU 绑核 / NUMA / GIL / 线程；S7 观测、JIT、调度配置等外围。

状态缩写：`open`=PR 开放；`draft`=PR 草稿；`closed-unmerged`=关闭未合入；`merged(日期)`；`ISS`。

---

## 1. 证据表

### S1 输入准备 / CPU mirror / 批量拷贝

| 编号 | 类型/状态/目标分支/日期 | 标题 | 机制 | 量化数字（环境） | 链接 |
|---|---|---|---|---|---|
| #23492 | PR open→main 2026-11-27 | [Performance][MRV2] Vectorize seq-lens CPU mirror updates in prepare_inputs | `_update_seq_lens_cpu` 逐请求 `torch` 标量读写（`t[idx]`、0 维 add、`t[i]=`）改为 NumPy fancy-index 向量化刷新 `num_computed_tokens_cpu` 与 `seq_lens_np` | 13.72 µs/req（微基准；trace 内 17–18 µs/req），512 req ≈ 7 ms 纯 CPU，位于 D2H 等待与 attention-state 构建之间 | https://github.com/vllm-project/vllm-ascend/pull/23492 |
| #16432 | PR open→main 2026-09-12 | [Performance][MRV2] Vectorize seq_lens_cpu host update | 同一想法的早期版本：Python 循环 → NumPy 向量化（无作者描述，仅 bot 摘要）；与 main 有冲突 | 无 | https://github.com/vllm-project/vllm-ascend/pull/16432 |
| #19588 | PR open→main 2026-10-23 | [Performance][MRV2] Merge MRV2 batch metadata H2D transfers with aligned buffers | `idx_mapping`、`cu_num_logits`、`query_start_loc` 打包进单个 32 字节对齐的定址设备缓冲，减少 H2D 次数 | input preparation 时间 −35%（PR 描述，经 bot 摘要转述） | https://github.com/vllm-project/vllm-ascend/pull/19588 |
| #14924 | PR open→main 2026-08-25 | [Performance] Optimize CPU to NPU copy for speculative decoding metadata | 投机解码元数据的多次 H2D 合并为一次 | 无 | https://github.com/vllm-project/vllm-ascend/pull/14924 |
| #16427 | PR draft→main 2026-09-12 | [BugFix][Worker] Snapshot query boundaries and computed-token counts before H2D | 在 H2D 之前把 query 边界 / computed-token counts 快照到 pinned 缓冲 | 无 | https://github.com/vllm-project/vllm-ascend/pull/16427 |
| #21754 | PR closed-unmerged→main 2026-11-12 | perf: reduce per-step metadata H2D/D2D copies in the decode path | 持久 pinned staging + dirty flag（`commit_block_table` 中只提交脏区），替代每步新分配 | GDN 单请求 decode host-bound（NPU busy ≈42%，910B4）；每次 H2D/D2D 35–72 µs | https://github.com/vllm-project/vllm-ascend/pull/21754 |
| #17371 | PR open→releases/v0.26.0rc 2026-09-23 | [Performance] Commit only dirty block table ranges to NPU | Triton scatter 只提交 block table 脏区，设备侧持久 block table | 无（描述提 DeepSeek V4 8 卡 W8A8 decode） | https://github.com/vllm-project/vllm-ascend/pull/17371 |
| #14045 | PR open→releases/v0.23.0 2026-08-11 | [BugFix][Worker] Replace copy_snapshot_to_gpu with synchronize_input_prep for query_start_loc | `query_start_loc` pinned 缓冲改为基于 event 的同步而非快照拷贝 | 无；有冲突 | https://github.com/vllm-project/vllm-ascend/pull/14045 |
| #21181 / #21191 / #11059 | ISS closed（经 #21191）/ PR merged(2026-11-12) / PR open→main 2026-06-27 | Redundant query_start_loc H2D adds ~598 us UB_DB_SEND … / Reuse device query boundaries to avoid redundant H2D / Reuse on-device query_start_loc | `AscendAttentionMetadataBuilder.build()` 对 `query_start_loc_cpu` 重复 pin+H2D，被捕获进 MTP draft graph 每次 replay；改为复用 `common_attn_metadata.query_start_loc[:n+1]` | 每次 replay 2 个 MEMCPY_ASYNC + task 105（UB_DB_SEND）≈598 µs（A5） | https://github.com/vllm-project/vllm-ascend/issues/21181 · /pull/21191 · /pull/11059 |
| #23211 | PR open→main 2026-11-25 | [Performance][310P] Async MTP step 0 and reduce post-MTP host preparation overhead | `postprocess_sampled()` 调 `RejectionSampler310V2.synchronize_cpu()` 阻塞 host；PR 使 MTP step 0 异步并减少 post-MTP host 准备 | main→draft graph 串行气泡 ≈3.8–4.2 ms/step（310P MRv2 MTP）；CI 失败、有冲突 | https://github.com/vllm-project/vllm-ascend/pull/23211 |
| #23784 | PR draft→main 2026-11-30 | [Performance][310P] Optimize multi-step MRv2 MTP and align decode state | 依赖 #23211；批量 slot/seq 元数据传输，去掉 greedy verify 中可避免的 host 工作 | 无（与 #23211 在两张 310P3 上对比） | https://github.com/vllm-project/vllm-ascend/pull/23784 |
| #22632 | PR open→main 2026-11-20 | [Performance] use async H2D copies for DeepSeek V4.1 decoder replay metadata | `DecoderReplayState._build_replay_pcp_context()` 的行索引 / query-start 拷贝改用 `async_tensor_h2d`，避免 host 等待已入队工作 | A5 950、DP1/PCP4、102,400 输入 token 的 TTFT 对比（具体数值未读取到） | https://github.com/vllm-project/vllm-ascend/pull/22632 |
| #20254 | PR open→main 2026-10-29 | [Performance] replay rejection sampling kernels from one ACL graph | 4 个 rejection-sample Triton kernel + `get_num_sampled_and_rejected` 捕获为一张 ACL graph，每步单次 dispatch；shape 标量改 `tl.constexpr`；缓存 `_get_vectorcore_num()` | host ≈1.98 ms/次 vs device 110–170 µs（910B）；1.66→0.35 ms/verify step，E2E −3.7% | https://github.com/vllm-project/vllm-ascend/pull/20254 |
| #23764 | PR open→main 2026-11-29 | [Performance][MoE] Eliminate AI_CPU PadV3 on 1D int64 input_ids and cache non-ALLGATHER router IDs | 1D int64 `F.pad` 落到 `PadV3AiCpu`；改 `torch.cat`/split-before-pad，并修复 Worker V2 下 `tp_size` 取到 None 的缓存键错误 | 40 次/step AI_CPU 回退，1.50 ms/step AI_CPU + 跨核同步，step 延迟 +6~+17 ms 锯齿（A3 SP / shared-expert DP，MRV2） | https://github.com/vllm-project/vllm-ascend/pull/23764 |

### S2 attention metadata 的 host 侧构建

| 编号 | 类型/状态/目标分支/日期 | 标题 | 机制 | 量化数字（环境） | 链接 |
|---|---|---|---|---|---|
| #20607 | ISS open 2026-11-02 | Decode GDN attention metadata is rebuilt for every GDN KV-cache group (~22% of a host-bound step) | `AscendGDNAttentionMetadataBuilder.build()` 对 3 个 GDN group 每步各建一次 | 单次 ≈1.56 ms → 4.67 ms/step ≈22%；device replay 13.7 ms vs host 25 ms（Qwen3.8-27B 48 GDN+16 full，TP8 910B4，MTP spec4，v0.30.0） | https://github.com/vllm-project/vllm-ascend/issues/20607 |
| #20613 | PR open→main 2026-11-02 | [Performance][Ops] Cache decode GDN attention metadata across steps | per-builder 跨步缓存 `GDNAttentionMetadata`，key 覆盖请求身份/批形状/query_start_loc/seq-len 事实，仅原地刷新 accepted-token counts；prefill 步丢弃缓存 | 25.62→21.20 ms/step，tps_total +22%（host-bound）；device-bound GSM8K 仅 +1.7%（910B4 TP8 MTP spec4） | https://github.com/vllm-project/vllm-ascend/pull/20613 |
| #20345 | PR merged(2026-11-27)→main | [Performance][Worker] Reuse V2 attention metadata across cache groups and batch GDN state writes | hybrid 模型多个兼容 GDN cache group 只构建一次 layout，其余 group 绑定自身 state 索引并批量写入 graph 缓冲 | 无（Qwen3.5-9B A3 TP1 DFlash7 给出 TPOT 表，数值未读取）；11-29 有人尝试 `/revert`，命令失败 | https://github.com/vllm-project/vllm-ascend/pull/20345 |
| #22251 | PR open→main 2026-11-18 | [Performance][SpecDecode] Reuse DSpark metadata during FULL graph replay | 同一 proposal 内 FULL graph replay 不再二次构建 GQA draft metadata，省掉重复 host 构建与 D2H seq-len readback | `build_draft_attn_metadatas` 3.8→1.0 ms（−73.7%）；ci-gate pre-commit 失败、有冲突 | https://github.com/vllm-project/vllm-ascend/pull/22251 |
| #23448 | PR draft→main 2026-11-26 | [Refactor] Reuse draft attention metadata for FIA graph replay in DFlash and DSpark | `FIADraftGraphMetadataMixin` 复用 propose 阶段已构建的 metadata 做 `UpdatableGraph` FIA 参数更新 | 无（slippersss 提交，有冲突） | https://github.com/vllm-project/vllm-ascend/pull/23448 |
| #21190 | PR open→main 2026-11-06 | [Performance][Worker] Reuse attention metadata and keep DFlash2 lengths on device | MRV2 跨 cache group 复用 attention metadata + DFlash2 长度留在 device（仅 bot 摘要）；reviewer 要求按 triton guideline 规范算子 | 无；多次冲突 | https://github.com/vllm-project/vllm-ascend/pull/21190 |
| #18567 | PR draft→main 2026-10-13 | [Performance][Worker] Reuse GDN speculative decode metadata on Model Runner V1 | 纯投机 decode batch 走 metadata 快路径（仅 bot 摘要） | 无 | https://github.com/vllm-project/vllm-ascend/pull/18567 |
| #20386 | PR open→main 2026-10-30 | [Performance][DSpark] Write SWA indices and lengths directly into persistent buffers | Triton kernel 直接写入调用方持久缓冲，去掉 2×`torch.empty`+2×`copy_` | 作者报 225.7 µs host 区间、吞吐 +0.52%→后修正为 +0.19%，设备仅 −1~2 µs；reviewer drslark 认为不足以接受 | https://github.com/vllm-project/vllm-ascend/pull/20386 |
| #21483 | PR open→main 2026-11-10 | [Performance] Write DSpark SWA draft indices straight into persistent buffers | 同上思路的另一实现 | ~40–60 µs/step（小 batch draft metadata builder host-bound）；多次冲突 | https://github.com/vllm-project/vllm-ascend/pull/21483 |
| #21259 | PR open→main 2026-11-07 | [Performance][Model] Capture DeepSeek V4 decode metadata in full graphs | `TargetDeviceMetadata(full_graph_only=True)` 把 SAS/QLI metadata producer 捕获进 FULL decode graph，replay 前只刷新持久输入 | host 开销中位数 1.22→0.21 ms（5×100 步微基准）；SAS/QLI GetWorkspaceSize 120/40→0/0（910B3，DeepSeek V4 Flash） | https://github.com/vllm-project/vllm-ascend/pull/21259 |
| #23860 | PR open→main 2026-11-30 | [Performance][DSA] Refresh draft SWA decode metadata in FULL ACLGraphs | `AscendDSAV41MetadataBuilder` 实现 in-graph decode metadata 刷新（配合 vllm#60692），去掉 replay 外的每步 host 重建与参数更新 | 无 | https://github.com/vllm-project/vllm-ascend/pull/23860 |
| #22648 | PR open→main 2026-11-20 | [Performance][FLA] Build varlen chunk indices on device to drop the per-launch D2H sync | `prepare_chunk_indices()` 内 `.tolist()` 是 D2H 同步；新增 `prepare_chunk_indices_dev()` 并切换 FLA/KDA 回退路径 | 影响 GDN prefill 每层 6 个 kernel；reviewer ShyRa1n 指出 `head_first=True` phantom 行越界，作者已改为该路径保留 host 计数 | https://github.com/vllm-project/vllm-ascend/pull/22648 |
| #23790 | PR open→main 2026-11-30 | [Performance][GDN] Skip prebuilt chunk metadata for GDN models with head dim != 128 | head dim≠128 的 GDN 走 Triton 路径却不消费 chunk 元数据，但 `_build_non_spec_chunked_prefill_metadata()` 仍执行多次 `.tolist()`；按配置一次性跳过 | 2.2 ms/step wall（910B4，vLLM 0.30.0，CANN 9.2.1，T=1024） | https://github.com/vllm-project/vllm-ascend/pull/23790 |
| #23555 | PR draft→main 2026-11-27 | [Performance] Pin GDN chunk prefill metadata before NPU upload | 6 个 CPU staging tensor 改 pinned，使非阻塞拷贝不再等待忙流 | 合成忙流 host 81.99→0.69 ms（A5）；E2E P90 TTFT 表未读取 | https://github.com/vllm-project/vllm-ascend/pull/23555 |
| #15280 | ISS open 2026-08-29 | [RFC]: Asynchronous Device Metadata Construction for vLLM Ascend | 元数据构建在专用 NPU stream 异步执行、仅在消费点同步；指出 device 标量读阻塞 host enqueue-ahead | 引用 #15042：13 次 QLI metadata build 导致每 rank 26 次 host-device 同步 | https://github.com/vllm-project/vllm-ascend/issues/15280 |
| #15042 | PR open→main 2026-08-26 | [Performance][Attention] Avoid QLI metadata host synchronization | DSA-CP QLI 元数据用 CPU mirror 的 seq-len 替代 device `max().item()` | 26 次同步/rank（RFC #15280 转述）；有冲突 | https://github.com/vllm-project/vllm-ascend/pull/15042 |
| #14313 | PR open→releases/v0.25.1rc 2026-08-14 | [Performance][Attention] Avoid DSA CP QLI metadata sync | 同上的分支版本 | 无 | https://github.com/vllm-project/vllm-ascend/pull/14313 |
| #19840 | PR open→main 2026-10-26 | [Feature] Prepare draft FlashAttn metadata on a dedicated stream | draft FlashAttn 元数据放专用 stream（PR 正文为模板，仅标题） | 无；有冲突 | https://github.com/vllm-project/vllm-ascend/pull/19840 |
| #22470 | PR open→main 2026-11-19 | [Performance] Add opt-in DeepSeek V4.1 target metadata overlap on A3 | opt-in 的 target metadata 重叠执行（正文为模板） | 无；多次冲突 | https://github.com/vllm-project/vllm-ascend/pull/22470 |
| #21659 | PR draft→main 2026-11-12 | [Feature][DeepSeek-V4.1] Enable A3 metadata multistream execution | A3 上 metadata 多流执行（仅 bot 摘要） | 无 | https://github.com/vllm-project/vllm-ascend/pull/21659 |
| #22972 | PR open→main 2026-11-23 | [Refactor][SpecDecode] Scope DFlash and DSpark ACL graph replay inputs | 限定 replay 输入作用域（正文为模板） | 无；有冲突 | https://github.com/vllm-project/vllm-ascend/pull/22972 |
| #22916 | ISS open 2026-11-23 | [Refactor]: Eliminate retained input_batch from MRV2 DFlash/DSpark host-tiling replay | 两个 speculator 在 `propose()` 保存整份 `InputBatch`，host-metadata replay 分支用其 `seq_lens_cpu_upper_bound` 做 host tiling；提议改为少量 proposal-local 值 | 无 | https://github.com/vllm-project/vllm-ascend/issues/22916 |
| #18219 | PR open→main 2026-10-10 | [Feature] Add RoPE flat gather and multistream MTP metadata overlap | `_cos_cache[positions]` strided 视图使 `aclnnIndex` 全表物化；注册连续 flat 表做行 gather（≈10 µs）；第二个开关把 draft 元数据准备与上一步采样窗口重叠 | 1M 行 cache ≈420 µs/次，K=5 时 12 次/step ≈4.2 ms ≈5.7% step（GLM-5.2 DP16×TP2） | https://github.com/vllm-project/vllm-ascend/pull/18219 |
| #21823 | PR draft closed-unmerged→main 2026-11-13（11-23 关闭） | [Performance] Prepare V4.1 hash routing IDs once per forward | hash MoE routing 的 ID 归一化/INT64 转换/图像 token 检测由每层一次改为每次 forward 一次 | 无 | https://github.com/vllm-project/vllm-ascend/pull/21823 |
| #21633 | PR closed-unmerged→releases/v0.32.0rc 2026-11-11 | [Performance] Prepare Qwen4Exp QSA inputs once in MRV2 | QSA 层间不变的输入准备移入 Qwen4Exp 专属 input adapter，定址缓冲 | 无 | https://github.com/vllm-project/vllm-ascend/pull/21633 |
| #15575 | ISS closed 2026-09-02 | _npu_paged_attention_get_workspace called once per layer in every graph-param update | PA graph 路径每层查一次 workspace（每次 36–54 MB 分配 + host Setup）；提议每次 update 只查一次 | get_workspace Setup/Execute 2.000→1.036（910B，28 层，FULL_DECODE_ONLY，c=32） | https://github.com/vllm-project/vllm-ascend/issues/15575 |

### S3 seq-len CPU 同步 / host tiling 消除

| 编号 | 类型/状态/目标分支/日期 | 标题 | 机制 | 量化数字（环境） | 链接 |
|---|---|---|---|---|---|
| #21740 | ISS open 2026-11-12 | [MRV2] Qwen3.6 long-context prefill is ~36% slower on Model Runner V2: the blocking seq-len sync removes stream overlap | `worker/v2/model_runner.py::_update_seq_lens_cpu()` 在配置 MTP 时调 `num_computed_tokens_event.synchronize()`，仅 Kimi 模型类可跳过 | 200k prefill +36% wall；compute stream idle 23.2 s vs 6.1 s；关 MTP 消除 ≈82% 回归（Atlas 800T A3，TP2，v0.30.0，enforce_eager） | https://github.com/vllm-project/vllm-ascend/issues/21740 |
| #22998 | PR open→main 2026-11-24 | [Performance] Defer V2 host sequence-length synchronization until attention metadata | 把 V2 host seq-len 同步推迟到 attention metadata 构建处；补充 capacity-limited 用例 | 无；ci-gate CODEOWNERS 未批 | https://github.com/vllm-project/vllm-ascend/pull/22998 |
| #17689 | PR open→main 2026-09-29 | [Performance][MRV2] Skip seq-lens D2H sync for device-native backends … via consumer-declared requirement | 新增 `HostSeqLensRequirement`（NONE/UPPER_BOUND/EXACT），消费者声明是否需要精确 host 长度，多消费者聚合取最严格 | 无；多次冲突 | https://github.com/vllm-project/vllm-ascend/pull/17689 |
| #23214 | PR open→main 2026-11-25 | [Performance][A3] Skip the paired K3.1 DSpark host length copy and wait | KV 初始化时判定 target builder 是否支持 device 长度，成立则跳过 `_copy_num_computed_tokens_to_cpu` 的 D2H 快照与下一步 `event.synchronize()` | A3 单 worker 探针：6 步内 `acl_memcpy_device_to_host` 6→0、`Event::synchronize` 6→0；有冲突 | https://github.com/vllm-project/vllm-ascend/pull/23214 |
| #21430 | PR open→main 2026-11-10 | [Performance][ModelRunner] Issue num_computed_tokens D2H before RecoverSSM commit in MRV2 postprocessing | 把 D2H 快照提前到 RecoverSSM commit 之前发出 | 无；reviewer drslark 指出长期方案应是 device 侧 tiling（#20167） | https://github.com/vllm-project/vllm-ascend/pull/21430 |
| #12915 | PR open→main 2026-07-27 | [Ascend][Performance]: remove redundant GPU→CPU D2H copy of valid_sampled_to… | 用 optimistic 上界替代 `valid_sampled_token_count` 的 D2H 精确值同步 | 无；reviewer HF-001 称 qwen3-8b+eagle3 跑不通、之前实验接受率下降；zhenwenqi2024 称该 copy 对 model_runner 必需 | https://github.com/vllm-project/vllm-ascend/pull/12915 |
| #14515 | PR open→main 2026-08-18 | [BugFix][Performance] Avoid dtype-converting valid token count copies | int32 count 在 device 上先 cast 到 host 缓冲 dtype，再发非阻塞 D2H，避免隐式转换导致 host 同步 | 无；有冲突 | https://github.com/vllm-project/vllm-ascend/pull/14515 |
| #18966 | PR open→main 2026-10-16 | [Performance][Model] Skip MRV1 CPU length correction for DeepSeek V4.1 | MRV1 对 V4.1 免除 CPU seq-len 修正（仅 bot 摘要） | 无；有冲突 | https://github.com/vllm-project/vllm-ascend/pull/18966 |
| #19037 | PR open→main 2026-10-16 | [Performance][SpecDecode] Skip FlashMLA CPU length synchronization with DCP | draft 与 target attention backend 都消费 device 长度时跳过 draft D2H 与 target copy/wait（Kimi K3/DSpark） | 无；RFC #19523 标注为 Open | https://github.com/vllm-project/vllm-ascend/pull/19037 |
| #19230 | PR draft closed-unmerged→main 2026-10-20（11-07 关闭） | [Performance][MRV2] Avoid redundant CPU length synchronization for GLM NoPE MTP | 由已加载 builder 一次性判定策略，GLM-5.3-Flash NoPE 的 TP/PP/PCP/DCP=1 路径跳过 D2H+等待 | 无 | https://github.com/vllm-project/vllm-ascend/pull/19230 |
| #19205 | PR draft closed-unmerged→releases/v0.30.0 2026-10-19（10-21 关闭） | [Performance][v0.30.0] Reduce MTP input and metadata synchronization | 同上 + GDN padding 归一化在 device 完成；作者关闭："no plans to merge it into 0.30.0" | 无 | https://github.com/vllm-project/vllm-ascend/pull/19205 |
| #19963 | PR draft→releases/v0.30.0 2026-10-27 | [v0.30.0][BugFix][MRV2] Defer computed-token D2H until draft proposal submission | v0.30.0 分支上推迟 count 快照提交 | 无 | https://github.com/vllm-project/vllm-ascend/pull/19963 |
| #21520 | PR draft→releases/v0.32.0rc 2026-11-11 | [BugFix] Defer accepted-token sync for async Mamba decode | accepted-token 快照与下一步输入准备解耦 | 无 | https://github.com/vllm-project/vllm-ascend/pull/21520 |
| #21589 | PR draft→releases/v0.32.0rc 2026-11-11 | [Performance] Skip QSA CPU length sync for Ascend builder | 允许 Ascend metadata builder 跳过 host 同步 | 无 | https://github.com/vllm-project/vllm-ascend/pull/21589 |
| #23335 | PR draft→main 2026-11-26 | [Performance] Optimize Qwen RecoverSSM scheduling and CPU synchronization | 把 #22866（draft，11-28 关闭并入本 PR）的 CPU-length 修复与 RecoverSSM 执行调度合并 | 无；有冲突 | https://github.com/vllm-project/vllm-ascend/pull/23335 |
| #16465 | PR closed-unmerged→main（2026-11-22 关闭） | [BugFix][Attention] Avoid DSpark length synchronization and padded FIA cache copies | FIA host 参数用 audited CPU mirror 或（opt-in）conservative CPU 上界，精确 device 长度用于 KV gather 与 tail mask | 456.93→585.47 tok/s，TPOT 15.62→11.88 ms（vLLM 0.30/CANN 9.1/TP4/c=8）；原始报告 #16271（ISS open 2026-09-10），tracking #18533（ISS open 2026-10-13） | https://github.com/vllm-project/vllm-ascend/pull/16465 |
| #17479 | ISS open 2026-09-24 | [RFC]: Consumer-driven host sequence-length materialization for asynchronous speculative decoding | 历史上 FIA 对精确 host KV 长度的依赖泄漏进通用 runner 控制流，影响不需要 host 副本的 backend | 无 | https://github.com/vllm-project/vllm-ascend/issues/17479 |
| #19523 | ISS open 2026-10-22 | [RFC]: Host Tiling Elimination for Speculative Decoding | tiling metadata 迁到 device，去除精确 host 长度依赖；进度表：#18717/#18742 merged，#19037 open | 无 | https://github.com/vllm-project/vllm-ascend/issues/19523 |
| #23679 | ISS open 2026-11-28 | [Refactor]: Remove speculative CPU-length gate and share host-tiling backend policy | 移除 `_can_skip_spec_cpu_length_sync()`，改为集中维护的 host-tiling denylist | 无 | https://github.com/vllm-project/vllm-ascend/issues/23679 |
| #17139 | ISS open 2026-09-21 | [RFC]: Align speculative-decoding attention metadata with vLLM graph-mode padding semantics | FULL 用 padded 形状、PIECEWISE/eager 用实际 token 数；Ascend 路径假设两者相等导致失败（#16799） | 无 | https://github.com/vllm-project/vllm-ascend/issues/17139 |
| #22507 | PR open→main 2026-11-19 | [Performance][SpecDecode] Enable device-tiling FA3 for Qwen DSpark drafts on A2/A3 | Qwen DSpark draft 启用 device-tiling FA3（正文为模板） | 无；有冲突 | https://github.com/vllm-project/vllm-ascend/pull/22507 |
| #22088 | PR draft→main 2026-11-16 | [Refactor][Attention] Prepare FlashAttn plans before draft attention | A5 GLM DFlash2 full-graph draft 在 capture 期记录 CANN tiling/attention metadata，去掉 replay 时的 host 长度传输与 FIA task 更新 | 无；有冲突 | https://github.com/vllm-project/vllm-ascend/pull/22088 |
| #15336 | PR open→main 2026-08-29 | [Feature][Attention] Sink attention tiling to device metadata | FIA v2 sink-attention 的 tiling 放入 device metadata | 无（评论区有 4 节点 A3 性能验证，数值未读取） | https://github.com/vllm-project/vllm-ascend/pull/15336 |
| #14139 | PR draft→main 2026-08-13 | [Refactor] fia tiling sink | 空正文的草稿 | 无 | https://github.com/vllm-project/vllm-ascend/pull/14139 |

### S4 graph replay 参数更新 / 下发 / tiling·workspace 缓存

| 编号 | 类型/状态/目标分支/日期 | 标题 | 机制 | 量化数字（环境） | 链接 |
|---|---|---|---|---|---|
| #22675 | PR open→main 2026-11-20 | [Performance] Prototype shared FIA KV lengths for ACL Graph decode | uniform 单 token FULL decode 下 FIA 的 KV 长度是 CPU list，capture 值被固化，`UpdatableGraph` 每步需更新每个 FIA task 并逐层 record event；原型把兼容 task 绑到每张图一个 device 侧 KV 长度缓冲，每步只更新一次 | TPOT 表（910B3，vLLM 0.33.0，6 个 dense Qwen3 模型，c=1/3/8，数值未读取）；需本地编译扩展；cpu-ut 曾失败、有冲突 | https://github.com/vllm-project/vllm-ascend/pull/22675 |
| #23671 | PR open→main 2026-11-28 | [Feature] Remove Host-Side Parameter Updates form the original path | 删除 legacy `update_full_graph_params` 分支，只保留 `UpdatableGraph` task 更新（正文为模板） | 无；ci-gate pre-commit 失败 | https://github.com/vllm-project/vllm-ascend/pull/23671 |
| #17646 | PR open→main 2026-09-28 | [Refactor] Optimize parameter binding for `UpdatableGraph` task updates | 去掉 provider-based 索引，简化 task→参数绑定（仅 bot 摘要） | 无；有冲突 | https://github.com/vllm-project/vllm-ascend/pull/17646 |
| #14101 | PR draft→main 2026-08-12 | [Feature][Attention] Add UpdatableGraph FIA demo | Qwen3-0.6B 上的 UpdatableGraph 实验（仅 bot 摘要） | 无 | https://github.com/vllm-project/vllm-ascend/pull/14101 |
| #10256 | PR open→main 2026-06-09 | [Attention][BugFix] Skip non-FIA attention layers in update_graph_params for GDN/Mamba models | GDN/Mamba 模型在 `update_graph_params` 中跳过非 FIA 层 | 无 | https://github.com/vllm-project/vllm-ascend/pull/10256 |
| #15421 / #15232 / #15125 / #14874 / #17137 / #20253 | PR closed-unmerged→main（08-25 ~ 10-29） | Refactor Host-Side Parameter Updates for ACL Graph Replay（系列）/ Revert / Graph recon | zhiyu-wa 对 host 侧参数更新的多轮重构，全部关闭；#17137 是对该重构的 revert | 无 | https://github.com/vllm-project/vllm-ascend/pull/15421 |
| #6334 | PR closed-unmerged→main 2026-01-28 | [Refactor] Extract update graph params context | 正文为模板 | 无 | https://github.com/vllm-project/vllm-ascend/pull/6334 |
| #19810 | ISS open 2026-10-26 | aclnnSparseAttnSharedkvMetadataGetWorkspaceSize takes abnormally long in vLLM-Ascend 0.26 | 升级 0.26 + CANN 9.1.0 后 GetWorkspaceSize 异常慢 | 69 次共 1,638,344 µs（avg 23.7 ms）vs 正常 221 次 3,632 µs（avg 16.4 µs），≈1444×（DeepSeek-V4 decode，910，aarch64） | https://github.com/vllm-project/vllm-ascend/issues/19810 |
| #21741 | ISS open 2026-11-12 | [MRV2] Qwen3.6 prefill: host-side ACLNN workspace/tiling overhead grows with the operator working set | `aclnn*GetWorkspaceSize`/`*_Tiling` 占据 host dispatch loop；ACLNN 描述符缓存 per-thread 上限 10000，Qwen3.6 worker 启动后 ≈9945 条 | 无（A3，TP2，MTP=3，FULL_AND_PIECEWISE） | https://github.com/vllm-project/vllm-ascend/issues/21741 |
| #21748 | PR open→main 2026-11-12 | [Misc][MRV2] Expose ACLNN_CACHE_LIMIT to diagnose Qwen3.6 prefill overhead | 暴露 `ACLNN_CACHE_LIMIT` 并给出诊断提示 | 无；有冲突 | https://github.com/vllm-project/vllm-ascend/pull/21748 |
| #23763 | PR open→main 2026-11-29 | [Performance][Platform] Auto-size ACLNN_CACHE_LIMIT from model depth and capture buckets | `platform.py` 按 `(num_capture_shapes+headroom)*num_layers*16` 设 `ACLNN_CACHE_LIMIT`（clamp 10k–500k）；称 Map 1 满后零淘汰 | 未捕获 eager step +42~+75 ms/step，56 个 GetWorkspaceSize/Tiling 每步 68.55 ms；Mean TPOT >30%、P99 >40%（A3） | https://github.com/vllm-project/vllm-ascend/pull/23763 |
| #23447 | ISS open 2026-11-26 | [Bug][Performance][A3] Qwen3-Omni TP2 sustained decode stalls with prolonged aclmdlRIExecuteAsync calls on v0.34 | 多余 forward 时间落在 host 侧 `aclmdlRIExecuteAsync`，集合通信等待增加 | 64 请求中 27 个 Thinker 超过 90 s，v0.33 为 0（A3，TP2，v0.34 栈） | https://github.com/vllm-project/vllm-ascend/issues/23447 |
| #23217 | PR open→main 2026-11-25 | [BugFix] Use actual graph sizes for FA3 tiling buffers | FA3 tiling 缓冲按实际 graph 尺寸分配（正文为模板） | 无；等待 CODEOWNERS | https://github.com/vllm-project/vllm-ascend/pull/23217 |
| #22758 | PR open→main 2026-11-21 | [BugFix][Attention] Update encoder-only FIA boundaries during FULL replay | encoder-only FULL graph 在文档边界变化时通过 updatable FIA task 刷新 Q/KV 累计长度 | 无 | https://github.com/vllm-project/vllm-ascend/pull/22758 |
| #23461 | PR open→main 2026-11-26 | feat: add opt-in PIECEWISE graph capture for the draft decode loop | draft decode loop 的 opt-in PIECEWISE 捕获（正文为模板） | 无 | https://github.com/vllm-project/vllm-ascend/pull/23461 |
| #19286 / #21461 | PR open→main 2026-10-20 / ISS open 2026-11-10 | Support DeepSeek V4.1 decoder replay PIECEWISE ACL graphs / bounded-replay tail ACL graph validation | P 侧 bounded-replay 的 tail decoder 走 PIECEWISE ACL graph；#21461 提供 host 提交间隙的 profiling 证据 | 无（950DT 两节点 8 卡，DP8/TP1/EP8） | https://github.com/vllm-project/vllm-ascend/pull/19286 · /issues/21461 |
| #23689 | PR draft→main 2026-11-28 | [Performance][HiSparse] Replay A5 cold-page Decode in FULL ACLGraph | 非驻留 batch 曾把 Target 挤出 FULL graph 改走 eager；为其再捕获一张 graph | 32K/1K 与 128K/1K 冷页 36.363 / 70.205 ms/token，≈10× TPOT（A5） | https://github.com/vllm-project/vllm-ascend/pull/23689 |
| #23405 | PR draft→main 2026-11-26 | [Performance][Model] Run DeepSeek-V4.1 decoder replay layers in ACL graphs and trim them in PIECEWISE graphs | 正文为模板 | 无 | https://github.com/vllm-project/vllm-ascend/pull/23405 |
| #21118 | ISS open 2026-11-05 | [RFC]: Expand Breakable ACLGraph coverage on Ascend | Breakable graph（显式 break 分段 capture/replay）扩大覆盖 | 无 | https://github.com/vllm-project/vllm-ascend/issues/21118 |
| #4715 | ISS open 2025-12-04 | [RFC]: npugraph_ex backend | 正文为模板 | 无 | https://github.com/vllm-project/vllm-ascend/issues/4715 |

### S5 多流 / 事件 / stream 资源

| 编号 | 类型/状态/目标分支/日期 | 标题 | 机制 | 量化数字（环境） | 链接 |
|---|---|---|---|---|---|
| #23086 / #21113 | ISS open 2026-11-24 / 2026-11-05 | PIECEWISE aclgraph capture exhausts NPU stream pool: EE1023 / Default cudagraph_capture_sizes exhausts NPU SQ/CQ streams | 每个 PIECEWISE capture 占一条专用 stream，默认 ~90 个 capture size 超过 ~52 条的 stream 池 | 第 9–52 张图处启动失败（910C die9，Qwen3-8B）；#21113：~35 项（MTP ~64 项）超 SQ/CQ 预算（910B2） | https://github.com/vllm-project/vllm-ascend/issues/23086 · /issues/21113 |
| #23087 | PR open→main 2026-11-24 | fix(compilation): cap PIECEWISE graph count below NPU stream budget, degrade on EE1023 | `platform.py` 把 capture size 子采样到 48 并写回；`ACLGraphWrapper.__call__` 捕获 EE1023/207005 后回退 eager | 无；有冲突 | https://github.com/vllm-project/vllm-ascend/pull/23087 |
| #23765 | PR open→main 2026-11-29 | [Performance][DSA] Gate DSA V4.1 aux-stream overlap during small-batch eager execution | `dsa_v41.py` 三处把轻量算子放 aux stream，每步 192 对跨流 event；`num_tokens ≤ 512` 且非 capture 时改为 inline | M=77 时 Computing 47.78 ms vs Free 139.84 ms（73.6%），eager step 慢 4.13–16.77 ms | https://github.com/vllm-project/vllm-ascend/pull/23765 |
| #23346 | PR open→main 2026-11-26 | [Performance][BugFix][Model] Disable multistream overlap during DeepSeek V4.1 decoder replay | replay forward context 注入 `allow_multistream_overlap=False`，小 token 尾层不再发跨流 record/wait | 无；有冲突 | https://github.com/vllm-project/vllm-ascend/pull/23346 |
| #21095 | PR draft→main 2026-11-05 | [Performance] Honor DSV4.1 multistream token threshold | 遵循 `VLLM_MULTI_STREAM_GEMM_TOKEN_THRESHOLD` | 无 | https://github.com/vllm-project/vllm-ascend/pull/21095 |
| #22566 | PR draft→main 2026-11-20 | [BugFix] Add opt-in stream events for A6 MXFP8 warmup and decode stalls | 诊断用 opt-in stream event | 无 | https://github.com/vllm-project/vllm-ascend/pull/22566 |
| #13219 | PR open→main 2026-07-30 | [Bugfix] Classify ACL stream synchronize timeout (107020/107027) during aclgraph replay | 把 replay 期 stream 同步超时从 OOM 误报中区分出来（126 commits，混入无关内容） | 无 | https://github.com/vllm-project/vllm-ascend/pull/13219 |
| #23586 | PR open→main 2026-11-28 | [BugFix][csrc] Sync stream resource limit in EXEC_NPU_CMD before tiling and launch | csrc 侧 EXEC_NPU_CMD 在 tiling/launch 前同步 stream 资源上限（正文为模板） | 无 | https://github.com/vllm-project/vllm-ascend/pull/23586 |
| #16496 / #13761 | PR open→main 2026-09-14 / ISS open 2026-08-07 | Keep ACLNN workspace alive through command submission / DSA-CP sync removal exposes ACLNN workspace lifetime race | 去同步后 `EXEC_NPU_CMD` 的 workspace tensor 在命令提交前被 caching allocator 回收；PR 延长其生命周期 | 正确性问题，非性能（DeepSeek-V4-Flash W8A8，DP4/TP4，async + TASK_QUEUE + Fused MC2） | https://github.com/vllm-project/vllm-ascend/pull/16496 · /issues/13761 |
| #23251 | PR open→main 2026-11-25 | [BugFix] Avoid AIV pipeline stalls with host feedback in v2 | PP2 + async + AIV 下 sampled-token 反馈改走专用 Gloo 子组与后台线程，仅做 pinned D2H 快照 | 无 | https://github.com/vllm-project/vllm-ascend/pull/23251 |
| #21018 | PR open→releases/v0.32.0rc 2026-11-05 | [Revert] Revert "[BugFix][v0.32.0rc] Preserve async build for V4.1 MLA metadata" | 分支上恢复 #20518 的 MLA metadata 异步构建 | 无；有冲突 | https://github.com/vllm-project/vllm-ascend/pull/21018 |

### S6 CPU 绑核 / NUMA / GIL

| 编号 | 类型/状态/目标分支/日期 | 标题 | 机制 | 量化数字（环境） | 链接 |
|---|---|---|---|---|---|
| #23266 | ISS open 2026-11-25 | [RFC]: Sunset Native A3/A5 CPU Binding in Favor of msboost | native 绑核受 worker 进程视角与容器限制（看不到 API server、不能设 IRQ 亲和），提议 A3/A5 交给 msboost，目标 2027 RP1 | 无 | https://github.com/vllm-project/vllm-ascend/issues/23266 |
| #19111 | PR draft→main 2026-10-18 | [Feature] Delegate A3/A5 CPU binding to msboost | A3/A5 委托 msboost，A2/310P 保留 native（仅 bot 摘要） | 无；有冲突 | https://github.com/vllm-project/vllm-ascend/pull/19111 |
| #23329 | PR open→main 2026-11-26 | [Feature] Add A3/A5 CPU binding deprecation notice | 加弃用提示（正文为模板） | 无 | https://github.com/vllm-project/vllm-ascend/pull/23329 |
| #20049 / #20081 | ISS open 2026-10-28 / PR open→main 2026-10-28 | CPU binding silently skipped on Ascend 910B3 / Resolve physical NPU id to chip logic id in topo affinity | `parse_topo_affinity()` 用物理 NPU id 做 key，查询用 logic id，匹配失败则静默跳过绑核；PR 在查找时做映射 | 无（issue 报告称 v0.30.0rc2 仍存在） | https://github.com/vllm-project/vllm-ascend/issues/20049 · /pull/20081 |
| #20505 / #20511 | ISS open 2026-10-31 / PR open→main 2026-10-31 | CPU binding shares one CPU/NUMA/IRQ pool across all internal-DP workers / Resolve CPU binding NPU ID from the runtime device | 设备重编号后各 DP worker 解析到同一 NPU id，共用一个 CPU/NUMA/IRQ 池；PR 改用 runtime device 序号 | 无（Kunpeng 920 320 核，openEuler）；PR 已获 weijinqian0 批准，等 ready-precise | https://github.com/vllm-project/vllm-ascend/issues/20505 · /pull/20511 |
| #20297 / #21066 | PR open→main 2026-10-30 / PR closed-unmerged→main 2026-11-05 | Keep topo-affinity CPU pool split on each NPU's local NUMA node / keep topo-affinity CPU binding on the NPU home NUMA | 同一 NUMA 的 NPU 被分到远端 NUMA 的 CPU；先切分亲和池再映射 | 无；#20297 有冲突 | https://github.com/vllm-project/vllm-ascend/pull/20297 · /pull/21066 |
| #16778 | PR open→main 2026-09-17 | [BugFix][Platform] Fix cpu_to_mask smp_affinity group order for CPUs >= 32 | ≥32 逻辑核时掩码分组顺序错误，亲和设置不正确 | 无 | https://github.com/vllm-project/vllm-ascend/pull/16778 |
| #22943 | PR open→main 2026-11-23 | [BugFix] Harden npu-smi output parsing in CPU binding | 加固 `npu-smi info -t topo` 解析（正文为模板） | 无 | https://github.com/vllm-project/vllm-ascend/pull/22943 |
| #9599 | PR open→main 2026-05-26 | [BugFix][CPU Binding] Resolve logical NPUs through physical card and chip IDs | 通过物理卡/芯片 id 解析逻辑 NPU（仅 bot 摘要） | 无 | https://github.com/vllm-project/vllm-ascend/pull/9599 |
| #15598 | PR open→main 2026-09-02 | [BugFix][Perf] Combine CPU binding mapping and KV cache fixes | 合并 #15444/#15517：亲和映射到物理 NPU 与 KV cache 写回退 | 无 | https://github.com/vllm-project/vllm-ascend/pull/15598 |
| #16944 | ISS open 2026-09-20 | enable_cpu_binding 开启时 binding 在 memcache 初始化之后，影响建链 | `bind_cpus()` 在 `compile_or_warm_up_model` 阶段执行，晚于 memcache `store.init()`，其他 rank 建链时本 rank 正在绑核导致超时 | 无（A2，4 节点 2P2D）；维护者称已知，考虑 memcache lazy_init | https://github.com/vllm-project/vllm-ascend/issues/16944 |
| #6966 | ISS closed 2026-03-03 | [RFC]: CPU Binding for vLLM Ascend | CPU binding RFC，随 v0.18.0 发布 | 开启后 TPOT 11.78→9.90 ms，吞吐 124.08→146.93 tok/s（Atlas 800I A2，Qwen3-8B，TP8，c=1） | https://github.com/vllm-project/vllm-ascend/issues/6966 |
| #8027 | PR merged(2026-04-10) | [BugFix][CPU Binding] Enhance UT coverage for cpu_binding & Migrate memory only once per process | 内存迁移由每线程改为每进程一次 | 无 | https://github.com/vllm-project/vllm-ascend/pull/8027 |
| #20603 | PR open→main 2026-11-02 | [BugFix] Port sched_yield patch to main branch | 把已合入的 #3648（2025-10-23）"patch sched_yield" 移植到 main：ARM host 上禁用 sched_yield | 无；有冲突 | https://github.com/vllm-project/vllm-ascend/pull/20603 |
| #15652 | PR draft→main 2026-09-03 | [Refactor][AscendStore] Run AscendStore KV cache services in an independent multiprocess | KV transfer 线程移到子进程，避免与 forward 的 Python 代码争 GIL | 无；reviewer Pz1116 要求简化；有冲突 | https://github.com/vllm-project/vllm-ascend/pull/15652 |
| #14143 / #15832 | ISS open 2026-08-13 / PR draft closed-unmerged 2026-09-05 | 传输路径改 IPC，消除 GIL 瓶颈 / Run AscendStore KV transfers in worker subprocesses | 同上任务池 issue 及其原型 PR；评论区有"从 GIL 假设到端到端验证"的调查报告 | 无 | https://github.com/vllm-project/vllm-ascend/issues/14143 · /pull/15832 |
| #14145 | ISS open 2026-08-13 | [Contribution] 任务 #4：[Perf] ZMQ lookup payload 裁剪 | `LookupKeyClient.lookup()` 传完整 `block_hashes`，放大 IPC payload 与 msgpack 编解码 | 无 | https://github.com/vllm-project/vllm-ascend/issues/14145 |
| #14178 / #14845 | ISS open 2026-08-13 / PR draft→main 2026-08-24 | Migrate Dynamic EPLB to the upstream lifecycle and sunset patch_multiproc_executor.py | `patch_multiproc_executor.py` 复制了上游 worker 启动/NUMA 绑定/健康监控逻辑（daemon=False） | 无 | https://github.com/vllm-project/vllm-ascend/issues/14178 · /pull/14845 |

### S7 观测 / JIT / 调度配置（优先级低）

| 编号 | 类型/状态/目标分支/日期 | 标题 | 机制 | 量化数字（环境） | 链接 |
|---|---|---|---|---|---|
| #22059 | PR open→main 2026-11-16 | [Feature][Observability] Add async scheduling seq lens update and D2H sync metrics | `async_scheduling:seq_lens_update_ms` / `d2h_sync_ms` 两个指标；`_update_seq_lens_cpu` 内 lazy import `time_d2h_sync` | 无；有冲突，等 ready-precise | https://github.com/vllm-project/vllm-ascend/pull/22059 |
| #20334 / #21512 | ISS open 2026-10-30 / PR open→main 2026-11-11 | Unwarmed BLOCK_SIZE specializations in prepare_dflash_inputs cause multi-second host stalls / Use a fixed context tile width in the DFlash input launcher | `prepare_dflash_inputs.py` 把每步动态算出的 `BLOCK_SIZE` 作为 `tl.constexpr`，触发多次 Triton JIT | 8 种取值各编译一次，首次 2.81–4.06 s；固定为 `_MAX_CONTEXT_BLOCK_SIZE` 后只编译一次（A3 48 vector cores；线上 A5 1P1D） | https://github.com/vllm-project/vllm-ascend/issues/20334 · /pull/21512 |
| #21287 | ISS closed 2026-11-09 | --async-scheduling has no effect on Ascend (silently ignored) | 报告者误判：vLLM 0.30.0 起 `async_scheduling=None` 对 MTP 自动为 True，基线已开启 | sched ≈0.85 ms、submit ≈0.12 ms、update ≈0.3 ms/step，≈84 ms/step 阻塞在 worker 响应（950DT，DP7） | https://github.com/vllm-project/vllm-ascend/issues/21287 |
| #22581 | ISS open 2026-11-20 | [Feature]: Validate configurable MRV2 async scheduling depth on Ascend | 跟踪上游 `--async-scheduling-depth`（vllm#64145）在 Ascend 的集成与验证 | 无 | https://github.com/vllm-project/vllm-ascend/issues/22581 |
| #10622 / #11967 | ISS open 2026-06-17 / 2026-07-14 | dflash spec-num=1 时 Host 下发间隙、NPU 空闲率暴涨 / 开 MTP 后 TPOT 差一倍，host bound 造成快慢卡 | 用户报告的 host-bound 现象；维护者回复 draft 已入图、问题在下一步 target prepare 阶段 | 无量化 profile（910B4 TP4 / Kunpeng 920 TP2） | https://github.com/vllm-project/vllm-ascend/issues/10622 · /issues/11967 |
| #14440 / #23202 / #10088 | ISS open 2026-08-17 / 2026-11-25 / 2026-06-05 | >256 seq 吞吐塌 3–4× / draft_model enforce-eager 慢 8× / 每次 execute_model 1 s hcom_allReduce | 与 host 下发相关但根因未定（MTP off / enforce-eager 均仍塌；TPOT 61.87 vs 7.60 ms；TPOT 1719 vs 105.9 ms） | 见左 | https://github.com/vllm-project/vllm-ascend/issues/14440 · /issues/23202 · /issues/10088 |

已知清单（不再展开）：#13058 #15579 #9914 #22014 #20963 #22825 #22826 #8380 #22858 #11954 #11955 #16798 #21329 #21019 #12944 #20820 #19038 #19115 #20444 #21172 #15471 #22058 #16548 #19054 #18720 #18725 #15528 #15654 #15491 #21840 #16425 #15908 #16737 #20268 #14311 #13827 #9885 #15188 #18036 #20579 #20503。

---

## 2. 重点 OPEN / UNMERGED 条目

1. **#23211（open→main，310P MRv2 MTP）+ #23784（draft 后续）**。`postprocess_sampled()` 里的 `RejectionSampler310V2.synchronize_cpu()` 让 host 阻塞，main→draft graph 之间出现 ≈3.8–4.2 ms/step 串行气泡。#23211 让 MTP step 0 异步并削减 post-MTP host 准备；CI 失败且有冲突。#23784 在其之上批量 slot/seq 元数据传输。仅适用 310P 路径。

2. **#23764（open→main）**。`ops/fused_moe/prepare_finalize.py` 5 处对 1D int64 `input_ids` 的 `F.pad` 落到 AI_CORE 无实现的 PadV3 → `PadV3AiCpu`，40 次/step；同时 `moe_utils.py` 在 Worker V2 内 `get_current_vllm_config_or_none()` 返回 None 使 `_PAD_ZERO_BLOCKS` 缓存键失效。A3 SP/shared-expert DP 下 +6~+17 ms 锯齿。仅等 CODEOWNERS 审批。属于"算子落 CPU"型 host 开销，对理解 eager/混合 prefill 步的延迟悬崖有直接价值。

3. **#20603（open→main）**。已合入的 #3648（2025-10-23）"patch sched_yield" 在 ARM host 上禁用 sched_yield 的 main 分支移植，有冲突。说明该优化长期只在分支上。

4. **#22675（open→main，原型）**。uniform 单 token FULL decode 下 FIA 的 KV 长度是 capture 时固化的 CPU list，`UpdatableGraph` 每步要更新每个 FIA task 并逐层 record event。原型把兼容 task 绑到每张图一个 device 侧 KV 长度缓冲。需本地编译扩展，cpu-ut 曾失败，有冲突；作者已请 wxsIcey/drslark 评审。这是"把 S4 的逐层 task 更新压成每步一次"的最直接证据，但 TPOT 表数值我未读取。

5. **seq-len 同步策略簇：#22998 / #17689 / #23214 / #19037 / #21430**。都在 `worker/v2/model_runner.py` 的 `_copy_num_computed_tokens_to_cpu` / `_update_seq_lens_cpu` 附近。#17689 给出 `HostSeqLensRequirement`（NONE/UPPER_BOUND/EXACT）契约并聚合多消费者，多次冲突未合；#22998 走更窄的"推迟到 attention metadata"路线并补了 capacity-limited 测试，等 CODEOWNERS；#23214（K3.1 DSpark，A3）在 KV 初始化时判定，探针显示 D2H 与 `Event::synchronize` 6→0；#19037（FlashMLA+DCP）被 RFC #19523 明确标注为 Open。drslark 在 #21430 下表态：长期方案是 device 侧 tiling（#20167），不是继续挪动 D2H 位置。issue #21740 给出该同步在 prefill 上造成 23.2 s vs 6.1 s 的 compute stream idle，是这簇最有力的量化证据。

6. **#20254（open→main）**。4 个 rejection-sample Triton kernel 捕成一张 ACL graph，host 1.66→0.35 ms/verify step。SOMEONEUNSEEN / frankie-ys 要求先在 vllm-project/vllm 提交（已开 vllm#68675），Ascend 侧只做适配；作者称缺少 NVIDIA GPU 验证。设计仍适用，但合入路径被导向上游。

7. **#19588（open→main）**。MRV2 批量 metadata H2D 合并成 32B 对齐定址缓冲，input prep −35%。评论中作者自己建议上游化，并有 PP 下 `idx_mapping` 复用的担忧；后续 #20346（已关闭）把同一思路扩到 pinned staging banks。

8. **#21754（closed-unmerged）**。GDN 单请求 decode host-bound（NPU busy ≈42%，910B4），每步 H2D/D2D 35–72 µs；方案是持久 pinned staging + `commit_block_table` dirty flag。被关闭，无 reviewer 结论可读；思路由 #17371（releases/v0.26.0rc，仍 open）和 #16427（draft）延续。

9. **#16465（closed-unmerged，2026-11-22 关闭）**。DSpark draft 的 FIA host 参数用 conservative CPU 上界，精确 device 长度用于 gather 与 tail mask；456.93→585.47 tok/s。未合原因明确：drslark 对 host tiling / TND query layout / 维护复杂度的架构顾虑未解；singzhou 建议改用 flash-attention-npu 的 AICPU tiling sink 算子。后续方向即 #19523 / #23679 / #22507 / #22088。原始报告 #16271 与 tracking #18533 仍 open。

10. **#23087（open→main）+ issues #23086 / #21113**。PIECEWISE 每张图一条专用 capture stream，默认 capture size 网格超过 ~52 条池上限，启动即失败。PR 把网格子采样到 48 并在 EE1023 时回退 eager；有冲突。影响的是 graph 数量上限而非每步耗时，但决定了 PIECEWISE 覆盖范围。

11. **#20613（open→main）**。GDN metadata 跨步缓存，25.62→21.20 ms/step（host-bound）。所有自动检查已绿，卡在 CODEOWNERS（`ascend_config.py` / `gdn_attn_builder.py` / `mamba_hybrid.py`）与 `ready-precise` 标签。issue 讨论中另有"跨 group 共享"方向，已被 #20345（merged 2026-11-27）覆盖一部分，但 11-29 有人尝试 `/revert`（命令失败），需关注。

12. **#20386（open）/ #21483（open）**。DSpark SWA indices 直接写持久缓冲。drslark 在 #20386 下逐条反驳：CPU 侧拷贝时长不代表设备时间、ITL 差异属运行间波动、设备仅省 1–2 µs、吞吐 +0.19%，且模型 owner 方向是 non-indices 接口（#19989）。这是"host 侧小优化不被接受"的典型审查标准，可作为筛选候选的参照。

13. **#21259（open→main）**。把 DeepSeek V4 的 SAS/QLI metadata producer 捕进 FULL graph，host 1.22→0.21 ms，GetWorkspaceSize 120/40→0/0（910B3）。多次冲突，作者 11-25 仍在 rebase 跑 E2E。

14. **#23763 / #21748（open→main）+ issue #21741**。ACLNN 描述符缓存（`ACLNN_CACHE_LIMIT` 默认 10000）在启动 capture 后接近满（≈9945），未捕获 eager 步 +42~+75 ms/step。#23763 的"Map 1 满后零淘汰"来自对 CANN 9.3.0 `libnnopbase.so` 的二进制分析，issue #21741 自己也注明"饱和是待 profile 证实的假设"，并且提出另一机制（MRV2 传 tensor list 导致每次 descriptor 不同、缓存不命中）。两个 PR 都只等 CODEOWNERS。

15. **S6 绑核簇：#23266（RFC）/ #19111（draft）/ #23329（open）**。官方方向是在 A3/A5 上弃用 native CPU binding 交给 msboost（目标 2027 RP1）；与此同时 #20081、#20511、#20297、#16778、#22943 在修 native 路径的 id 映射 / NUMA 切分 / 掩码顺序 / npu-smi 解析 bug，#20511 已获批准等标签。#16944 指出 `bind_cpus()` 晚于 memcache 初始化导致建链超时，维护者倾向 memcache lazy_init。

16. **UpdatableGraph 重构谱系：#23671 / #17646（open）、#14101（draft）、#15421 / #15232 / #15125 / #14874 / #20253 / #17137 / #6334（closed-unmerged）**。zhiyu-wa 自 2026-08 起多轮重构 host 侧参数更新，均关闭；#23671（11-28）是最新的"删除 legacy `update_full_graph_params` 分支"，正文为空，pre-commit 失败。#23860 的描述证实当前 `DFlashAclGraphManager.run_fullgraph()` 仍有 `build_draft_attn_metadatas()` + `UpdatableGraph` task 更新与 legacy 分支并存。

17. **#15652（draft）/ #14143（issue）/ #15832（closed draft）**。AscendStore KV transfer 线程与 forward 共享 GIL，方案是子进程 + IPC；reviewer 要求简化。#14143 评论区有端到端验证报告，结论未读取。

---

## 3. 查询清单、命中数与不可核实项

Search API 查询（repo:vllm-project/vllm-ascend，q01–q38，q39 被限流未重跑）：

q01 "CPU overhead aclgraph" 104 · q02 "update_graph_params" 65 · q03 "host-side" 1254 · q04 "aclnn call overhead" 92 · q05 is:pr is:open host 1078 · q06 is:pr is:open cpu 1638 · q07 is:issue cpu bound decode 105 · q08 GIL 24 · q09 numa 957 · q10 affinity 191 · q11 cpu_binding 5 · q12 Kunpeng 640 · q13 "TPOT small batch" 513 · q14 "overlap scheduler" 468 · q15 "D2H sync decode" 85 · q16 ".item() synchronize host" 198 · q17 "async scheduling" 1372 · q18 pins_memory 0 · q19 "H2D copy" 190 · q20 "input batch metadata" 1248 · q21 aclmdl 0 · q22 UpdatableGraph 47 · q23 is:draft aclgraph OR cpu OR host OR performance 1007 · q24 "pin_memory decode" 83 · q25 aclmdlRIExecuteAsync 6 · q26 "host bound" 624 · q27 is:issue host overhead 95 · q28 is:issue cpu overhead 87 · q29 ACLGraphAccessor 0 · q30 "workspace cache tiling" 916 · q31 "py-spy OR cProfile OR profiling host" 4628 · q32 "sched_yield OR multiproc executor OR TensorWrapper" 767 · q33 "aarch64 OR arm host OR 920" 1664 · q34 "task queue OR TaskQueue OR SQ-CQ stream" 2856 · q35 "device metadata OR device_metadata OR device-tiling OR host tiling" 1370 · q36 "graph replay overhead OR replay dispatch OR dispatch_cg" 1692 · q37 is:pr is:closed performance host OR cpu OR sync 446 · q38 "is:issue TPOT regression OR small batch performance OR decode performance host" 56。去重后 1134 条（`merged_index.json`），候选 168 条（`cand_index.txt`），本报告纳入 ≈130 条。

HTML 页面抓取：PR ≈150 页、issue ≈45 页。core API `/pulls/N` 复核 31 个 + `/issues/N` 2 个（剩余 14/h）。

不可核实 / 需注意：
- **HTML 状态解析有噪声**：页面内嵌 JSON 与被引用 PR 的 State 标签会混入，曾把 #11059、#19037、#22059、#9599、#10256、#18219 误判为 merged、把 #17646 误判为 closed。已用 core API 复核：以上均为 open；#17682、#20135、#20345 为 merged。未复核的条目以 Search API 的 state/merged_at 为准。
- #16271、#16465、#18533、#19286、#23461 不在 Search 结果索引中，仅由 core API 核实。
- 正文为 PR 模板（机制只能来自标题或 Gemini bot 摘要）的条目：#6334、#14139、#17646、#19840、#22470、#22972、#23671、#23329、#22943、#23586、#23461、#23405、#23217、#22758、#21659、#18567、#18966、#9599、#10256，以及 issue #4715。KeyanHu-git 的 #23763/#23764/#23765 正文完整，不在此列。
- 数值被截断未读取：#22675 TPOT 表、#22632 TTFT 表、#20345 TPOT 表、#23555 TTFT 表、#15336 A3 验证评论、#19588 原始数据、#14143 调查报告结论。
- issue #23086、#23202、#23447、#23679、#23266 的 HTML 页未解析出 state，按 Search API 为 open；#8967 仅 Search（closed）。
- #21754、#6334、#15125、#14874、#20253 的关闭原因在页面上没有 reviewer 结论。
- 阶段 S1–S7 的归属是按机制推断，非上游给定的分类。

工作文件：`/private/var/folders/r0/rm6m5hyd55bcng_ppl6066hh0000gn/T/opencode/va/`（`REPORT.md`、`verify.txt`、`core_check.txt`、`final_meta.txt`、`q*.json`、`details_*.json`、`issues_*.json`）。
