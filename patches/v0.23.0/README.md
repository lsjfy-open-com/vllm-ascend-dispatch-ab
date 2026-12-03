# v0.23.0 的 B 补丁（⑤ 图参数更新老路径）

基于 vllm-ascend **tag v0.23.0**（commit `5cb98caa`）的原文生成，`patch -p1` 的 unified diff（`a/vllm_ascend/...` / `b/vllm_ascend/...`）。
打到 `acl/patch_b.sh` 拷出来的覆盖层上，或由 `acl/run_023_ab.py --variant B` 打到 `dispatch_ab_mock/source_v0.23.0/` 的临时副本上；
两处的 A 都是同一个 sha256（`dispatch_ab_mock/source_v0.23.0/SOURCES.json`），所以补丁在哪边都能打。

| 文件 | 一句话 | 等价核对 | 本机趋势（mock，Python 3.9 开发模式，不可汇报） |
|---|---|---|---|
| `110-s2-reuse-query-start-loc.patch` | ③ `AscendAttentionMetadataBuilder.build` 不再每步 `pin_memory().to(device)`，复用输入批已在设备上的 `query_start_loc` | 通过（③ 产物逐字段相同；⑤ 轨迹相同） | ③ build 少 1 次 `pin_memory` + 1 次 H2D；mock 里这两次几乎不耗时，整步差别在噪声内（+1% ~ +4%） |
| `120-s2-cache-pa-workspace.patch` | ⑤ PA 分支每层算一组键，键和上一次相同就复用 workspace，变了才重新查（各层键相同时每步只查 1 次）；回移 main #15579，做法与它一致 | 通过（36 次 `_npu_paged_attention` 的 kwargs 逐项相同；特殊层会重新查询） | 见下方"本机 mock 下的读数要注意"：替身里查询几乎不耗时，B 的 ⑤ update 不一定比 A 快 |
| `130-fia-save-sliding-window.patch` | **未生成**（问题在 tag v0.23.0 不存在，见下） | — | — |

## 110：复用设备上的 query_start_loc（对应 main #21191）

A 的 `build()` 第 315 行：

```python
query_start_loc_cpu = common_attn_metadata.query_start_loc_cpu[: num_reqs + 1]
...
# TODO: Yet another unnecessary H2D while we already have a query_start_loc on device
query_start_loc = query_start_loc_cpu.pin_memory().to(self.device, non_blocking=True)
```

B 改成 main 现在的做法（main `attention_v1.py` 第 371 行）：

```python
query_start_loc = common_attn_metadata.query_start_loc[: num_reqs + 1]
```

- 等价性：`query_start_loc_cpu` 和 `query_start_loc` 是同一份累加数组（`[0, 1, 2, …, batch]`）的 CPU / 设备两份拷贝（0.23
  `model_runner_v1._prepare_inputs` 第 1066 行起同时填两份），切前 `num_reqs + 1` 项后取值相同。⑤ FIA 分支实际传给算子的是
  `actual_seq_lengths_q`（由 **CPU** 侧 `query_start_loc_cpu[1:].tolist()` 算出，补丁不动它），`query_start_loc` 本身不进 ⑤。
- 收益：每步（每个 KV 缓存组）少一次锁页分配 + 一次异步 H2D。mock 里这两个替身只记数不耗时，所以本机看不出差别；
  真实 torch_npu 上锁页分配 + H2D 通常是几十 µs 量级，**要在容器里量**。
- 风险：`common_attn_metadata.query_start_loc` 在 0.23 里是按 `num_reqs_padded` 填的（`_pad_query_start_loc_for_fia`），切片后与原逻辑
  一致；但若某个模型路径传入的 `query_start_loc` 比 `query_start_loc_cpu` 短，切片会越界 —— 由 `run_023_ab.py --compare` 的 ③ 产物摘要兜底，
  容器里以 `--source installed` 再核一次。

## 120：PA workspace 按键复用（回移 main #15579，做法与它一致）

A 的 ⑤ PA 分支对**每一层**都调 `_npu_paged_attention_get_workspace(query, key_cache, value_cache, …, context_lens=seq_lens, out=output)`，
36 层就是 36 次；而同一注意力组里各层的 `num_heads / num_kv_heads / block_table / seq_lens` 通常完全相同，只有张量地址不同。

B 就是 main #15579 合入时的做法，逐步照搬：

1. 进入层循环前 `step_ws_key = None`、`workspace = None`；
2. 每层算一组键 `ws_key = (seq_lens.data_ptr(), tuple(seq_lens.shape), query.shape, query.dtype, key_cache.shape, key_cache.dtype,
   value_cache.shape, value_cache.dtype, block_table 的形状和类型或 None, output.shape, output.dtype, num_kv_heads, num_heads, scale)`；
3. 键和上一次的 `step_ws_key` 相同就复用 workspace；变了才重新调 `_npu_paged_attention_get_workspace`，并记下新的键。

- 和 main 的关系：**是回移，不是新贡献**。#15579 已合入 main；main 现在有了 UpdatableGraph，改成在**捕获期**用
  `get_capture_resource(_PA_WORKSPACE_KEY, …)` 按 key 缓存、update 时不再查，那一套依赖 0.23 没有的 UpdatableGraph，所以这里回移的是 #15579 合入时的版本。
- 等价性：`_npu_paged_attention` 的 36 次调用 kwargs（含 `workspace` 的形状 / dtype / 设备）与 A 逐项相同；
  唯一变化是 `pa_get_workspace` 计数：各层键相同时 36 → 1。
- 键判断的保护：某一层的 `num_heads` 等与其它层不同时，那一层会重新查询，不会复用大小不对的 workspace。注意 #15579 只记住**上一次**的键，
  所以特殊层在中间时它后面那一层也要再查回来（查询 3 次：第 0 层、特殊层、特殊层的下一层）；特殊层是最后一层时查询 2 次。
  `selftest.sh` 第 5 步和 `acl/run_023_ab.py --selftest` 各验这三种情形。
- 风险（只能在容器确认）：键里的 `seq_lens.data_ptr()` 假设同一地址的 `seq_lens` 内容在这一步内不变（#15579 的同一假设）；
  `_npu_paged_attention_get_workspace` 的返回值只取决于形状和 `context_lens`，不取决于 `query / key_cache / value_cache / out` 的地址。
  若真实算子按张量地址选 workspace，复用会出错 —— 用 `--acl-backend` 或真机跑一次 PA decode 对比输出。
- 本机 mock 下的读数要注意：替身里的一次 `_npu_paged_attention_get_workspace` 只记一次数、几乎不耗时，而每层多算的一组键是真实的 Python 开销，
  所以 mock 上 B 的 ⑤ update **可能比 A 慢**。真实 torch_npu 上每次查询对应一块几十 MB 的缓冲区（#15579 的注释），
  收益要在容器里用 `--acl-backend` 或真机确认，本机数字只用来看等价性和趋势。

## 130：FIA 保存 sliding_window —— 未生成

手册里的 130 假设 ⑤ FIA 分支在层循环内逐层读模型配置来判断 `sliding_window`。核对 tag v0.23.0 的 `update_graph_params`（第 715–738 行）：
非 draft、FIA v1 分支直接从**捕获期**存入 `graph_params.attn_params[num_tokens]` 的 22 项参数元组里解包 `sliding_window`，
循环内只读 `attn_metadata[metadata_key]` 的 `seq_lens_list / actual_seq_lengths_q / block_tables`，没有任何模型配置读取；
`releases/v0.23.0` 分支的 `attention_v1.py` 与 tag 逐字节相同。**问题不存在，不生成补丁。**

## 本机验证

```bash
DEV=1 bash patches/v0.23.0/selftest.sh       # 拷贝 → dry-run → 打上 → --source-dir 加载 → 与 A 等价核对 → 计时
DEV=1 bash acl/run_023.sh                     # 一键：自检 → 空白对照 → A/B 交替 → 文字汇报（r023| 行）
```
