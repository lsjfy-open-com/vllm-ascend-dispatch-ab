# v0.23.0 的 B 补丁（⑤ 图参数更新老路径）

基于 vllm-ascend **tag v0.23.0**（commit `5cb98caa`）的原文生成，`patch -p1` 的 unified diff（`a/vllm_ascend/...` / `b/vllm_ascend/...`）。
打到 `acl/patch_b.sh` 拷出来的覆盖层上，或由 `acl/run_023_ab.py --variant B` 打到 `dispatch_ab_mock/source_v0.23.0/` 的临时副本上；
两处的 A 都是同一个 sha256（`dispatch_ab_mock/source_v0.23.0/SOURCES.json`），所以补丁在哪边都能打。

| 文件 | 一句话 | 等价核对 | 本机趋势（mock，Python 3.9 开发模式，不可汇报） |
|---|---|---|---|
| `110-s2-reuse-query-start-loc.patch` | ③ `AscendAttentionMetadataBuilder.build` 不再每步 `pin_memory().to(device)`，复用输入批已在设备上的 `query_start_loc` | 通过（③ 产物逐字段相同；⑤ 轨迹相同） | ③ build 少 1 次 `pin_memory` + 1 次 H2D；mock 里这两次几乎不耗时，整步差别在噪声内（+1% ~ +4%） |
| `120-s2-cache-pa-workspace.patch` | ⑤ PA 分支每层算一组键，键和上一次相同就复用 workspace，变了才重新查（各层键相同时每步只查 1 次）；回移 main #15579，做法与它一致 | 通过（36 次 `_npu_paged_attention` 的 kwargs 逐项相同；特殊层会重新查询） | 见下方"本机 mock 下的读数要注意"：替身里查询几乎不耗时，B 的 ⑤ update 不一定比 A 快 |
| `130-fia-save-sliding-window.patch` | **未生成**（问题在 tag v0.23.0 不存在，见下） | — | — |
| `210-fia-capture-plan.patch` | **贡献（本仓库提出的优化原型，不是回移）**：⑤ FIA v1 分支每层"每步不变"的参数第一次运行时整理成模板字典，之后每步 `copy()` 后只填 3 个变化的值再调用 | 通过（36 次调用的 kwargs 逐项相同；c8 分支、重新捕获图都有用例） | 纯 Python 口径下 ⑤ update **比 A 慢 2.6%**（+1.7 µs/步，36 层）：`copy()` 一份 17 项字典并不比直接构造便宜 |
| `211-fia-shared-kwargs.patch` | **贡献（优化原型）**：在 210 之上不再 `copy()`，每层的参数字典常驻、每步只原地改 3 个键 | 通过（同上） | 纯 Python 口径下 ⑤ update 比 A 快 3.3%（−2.1 µs/步，36 层）；收益很小，且带着"字典对象跨步复用"的风险（见下） |

补丁集合见 [sets.txt](sets.txt)：`base` = 110 + 120（回移）；`210` = base + 210；`211` = base + 210 + 211；`blank` = 空（空白对照）。
`acl/run_023.sh` 默认把三个集合各跑一遍（`SETS="base 210 211"`），结果文件名带 `_set<集合名>`，`r023|` 行带 `set=<集合名>`。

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

## 210：⑤ FIA v1 分支的参数模板（本仓库提出的优化原型，不是回移）

改哪里：`attention_v1.py` 文件开头新增模块级缓存 `_FIA_UPDATE_PLANS = {"owner": None, "plans": {}}`；`update_graph_params` 最后一个 `else`
分支（FIA v1）的层循环改成 `for layer_idx, (key, param, handle, event) in enumerate(zip(...))`，循环体里加一段快路径，原路径的末尾加"记模板"。

- 原版每步每层做：解包 22 项的 `param` → 按 `layer_name in attn_metadata` 选出 `metadata_key` → 取 3 个值 → 构造 17 个关键字的参数 → `begin` → 算子 → `end` → `record`。
- 210：每层第一次仍走原路径，走完把不变的部分（捕获进图的张量、全部标量、c8 分支的 `input_layout` 和 antiquant 参数、`workspace`、`out`）记成一个模板字典；
  之后每步每层只做 `kw = template.copy()` → 填入变化的值 → 调用。
- **每步变化的值有 3 个，不是 2 个**：`actual_seq_lengths`、`actual_seq_lengths_kv`，以及 `block_table`。后者的来源是原版这一行
  `if sliding_window is None: block_tables = attn_metadata[metadata_key].block_tables`（非 SWA 模型每步从元数据刷新 block_table；SWA 模型保留捕获时的张量）。
  模板里记下"这一层是否每步刷新 block_table"，刷新的层每步覆盖这个键。
- 模板怎么不过期：
  1. 缓存键 `(id(graph_params), num_tokens)`；`graph_params` 对象换了（`owner` 变了）就把全部模板清掉。
  2. 每层记下捕获参数**元组本身**，快路径先比身份 `entry[0] is param`：重新捕获图后捕获参数是新的元组对象，身份不同就走原路径重建模板。
     夹具用三种情形验证：同一个 `GraphParams` 对象换一套新参数、同一个对象且沿用旧的 workspace 张量（只能靠元组身份发现）、换成新的 `GraphParams` 对象。
  3. workspace 对象换了（`plans[0] is not workspace`）或捕获到的层数变了，这一步整体走原路径并重建。
  4. 元数据键不记在模板里，每步照原版的规则重新判断（`layer_name in attn_metadata`）；键查不到就走原路径（原版在那里抛 `KeyError`，行为相同）。
  5. 以下情况整体走原路径、不建模板：draft 模型（`_EXTRA_CTX.is_draft_model`）、`_EXTRA_CTX.sinks`（FIA v2）、PA 分支（不在改动范围内）。
- 等价：`patches/v0.23.0/selftest.sh` 第 6 步和 `acl/run_023_ab.py --selftest` 逐项比对 A 与 B 每次算子调用收到的全部关键字
  （张量比形状 + dtype + 设备，列表比内容，标量比取值）、调用数、`begin / end / record` 次数；另有 c8 量化分支（`input_layout=BNSD` + 5 个 antiquant 关键字）和
  "层名第一步不在元数据里、第二步在"两个用例。
- 风险：
  - `out=[attn_output, softmax_lse]` 这个列表在原版里每次调用新建，210 里由模板持有、跨步复用（`torch_npu` 只读取列表里的张量，但真机要确认）。
  - 多占用一份每层的参数字典（36 层 × 17 项），生命周期跟着 `graph_params`。
  - 模块级缓存以 `id()` 为键：`graph_params` 对象被回收后，新的对象可能拿到同一个 `id` —— 这种情况下 `owner` 相同、旧模板不会清掉，
    但第 2 条的元组身份比对仍会让每一层走原路径重建，所以不会用到旧值。
  - **本机读数：纯 Python 口径下 210 比 A 慢**（见下表）。`dict.copy()` 17 项加上快路径的几次身份比较，并不比 CPython 直接构造一个常量键字典便宜。

## 211：参数字典常驻、不再 copy（本仓库提出的优化原型；以 210 打上之后的文件为基准）

只改快路径的一行：`kw = entry[2].copy()` → `kw = entry[2]`。模板字典本身就是这一层的参数字典，每步原地改 3 个键再调用。

- **与最初设想的不同**：最初设想是"各层共用同一个参数字典对象"。这做不到：`query / key / value / attn_output / softmax_lse` 是每层各自的张量。
  所以 211 实际是"每层一个字典、跨步复用"，省掉的只是每步每层的一次字典复制。
- 等价：与 210 同一套核对，全部通过。
- 风险（比 210 多一条，只能在真机确认）：同一个字典对象会在连续两步之间被再次修改。这假设 `torch_npu.npu_fused_infer_attention_score.out(**kw)`
  在调用时就把参数取完、不会保留这个字典（展开 `**kw` 时 CPython 会新建一个字典传给被调方，所以被调方拿到的其实不是 `kw` 本身；但 Python 层的包装可能再传下去）。
  另外字典会一直持有本步的两个列表和 block_table（原版调用完就释放）。确认之前用 210，不用 211。

### 本机 mock 下的读数（Python 3.9 开发模式，只看趋势，不可汇报）

把算子换成一个空函数、只量 ⑤ 这段 Python（36 层，9 轮交替取中位数）：

| 变体 | ⑤ update 每步 | 每层 | 相对 A |
|---|---:|---:|---:|
| A（原样） | 65.2 µs | 1.81 µs | — |
| base（110 + 120） | 65.0 µs | 1.81 µs | −0.4% |
| 210 | 67.0 µs | 1.86 µs | **+2.6%** |
| 211 | 63.1 µs | 1.75 µs | −3.3% |

**结论：这个思路收益很小。** ⑤ 这段 Python 里构造参数只占每层不到 0.1 µs，就算完全免费，36 层一步也只省几 µs；而真实环境下一步要发 36 次算子调用，
每次至少几 µs 到十几 µs。210（每步 copy）是负收益；211 省约 2 µs/步（36 层），不到真实 ⑤ 耗时的 1%，还要承担字典跨步复用的风险。
两个补丁保留为"提出过、量过、不值得上"的原型；`alloc/step` 口径下各变体都是 0–1 个堆块（净增量，建了又释放的不计），也看不出差别。

## 130：FIA 保存 sliding_window —— 未生成

手册里的 130 假设 ⑤ FIA 分支在层循环内逐层读模型配置来判断 `sliding_window`。核对 tag v0.23.0 的 `update_graph_params`（第 715–738 行）：
非 draft、FIA v1 分支直接从**捕获期**存入 `graph_params.attn_params[num_tokens]` 的 22 项参数元组里解包 `sliding_window`，
循环内只读 `attn_metadata[metadata_key]` 的 `seq_lens_list / actual_seq_lengths_q / block_tables`，没有任何模型配置读取；
`releases/v0.23.0` 分支的 `attention_v1.py` 与 tag 逐字节相同。**问题不存在，不生成补丁。**

## 本机验证

```bash
DEV=1 bash patches/v0.23.0/selftest.sh       # 拷贝 → 按顺序 dry-run → 打上 → --source-dir 加载 → 与 A 等价核对 → 120 专项 → 210 / 211 专项
DEV=1 bash acl/run_023.sh                     # 一键：自检 → 每个补丁集合（base / 210 / 211）：空白对照 → A/B 交替 → 文字汇报（r023| 行，带 set=）
SETS="base 210" DEV=1 bash acl/run_023.sh     # 只跑部分集合
```
