# 模型结构清点（只读 config.json）

本目录提供固定版本的官方模型配置摘要及复查工具。它支持在无加速器的 Linux 上使用 Python 3.10+ 标准库运行，无需安装 vLLM、torch 或 transformers，也不会拉取模型权重或导入模型自定义代码。

- `pinned_manifest.json` 保存官方仓库、完整 revision、原始配置 SHA-256、配置页、模型卡及模型卡列示的许可信息。
- `official_results.json` 保存读到的相关结构字段。每项保留原始字段名；不存在的字段省略，显式 null 则保留。数据不包含模型权重或整份配置。
- `model_inventory.py` 对本地目录也适用。默认复看固定的离线清点摘要，`--refresh` 联网重取 manifest 中每个固定版本并验证哈希。读取本地目录时支持无网络、无需模型名，校验点是本地文件哈希。

在本目录运行：

```bash
python3 model_inventory.py
python3 model_inventory.py --local /path/to/target /path/to/draft/config.json --output site_inventory.json
python3 model_inventory.py --refresh --output rechecked.json
```

## 结果解释

`text_root` 说明 decoder 字段来自根对象还是 `text_config`。多模态模型分别记录 text/vision 的层数与显式结构。视觉窗口和视觉全注意力层索引不能套给 decoder。也不能从存在 vision_config 推出文本 Decode 每步都会运行视觉编码器。

`text_layer_schedule.status=declared_list` 表示官方配置逐层列举类型，工具检查长度与 num_hidden_layers 并计数。`derived_from_interval` 只用于已核实规则的 Qwen3-Next：以 0 为起点，第 i 层在 (i+1) 可整除 interval 时使用 full attention，其余使用 linear attention。`no_explicit_per_layer_schedule` 表示此清点未取得逐层清单，不应推断为逐层相同或全部走 FIA；用户可以补采后端配置、实际 layer_name 和 graph task registry。[推导规则的固定实现](https://github.com/huggingface/transformers/blob/8cb5963cc22174954e7dca2c0a3320b7dc2f4edc/src/transformers/models/qwen3_next/configuration_qwen3_next.py#L244-L251)

量化、张量/流水/专家并行、runner、后端、图模式、投机方法和设备元数据开关都能改变执行路径。这里统计的是权重仓的结构声明，不能给出每步图更新次数、是否采用某算子、KV 是否共用、CPU 关键路径占比或鲲鹏收益。target/draft/BF16/量化变体应分别留 run ID、权重 revision 与现场清点结果。DeepSeek-V3 的许可证应参照其模型卡区分模型许可与代码许可。
