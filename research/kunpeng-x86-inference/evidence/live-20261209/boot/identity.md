# 模型身份核对（B0 闸门结果，2026-12-08）

结论：**两端 4B 为 A 级（全量权重哈希一致），可做双机对照；27B 两端都没有，记为缺失。**

## 1 定位

| 端 | 根目录 | 实际模型路径 | 布局 |
|---|---|---|---|
| [K] | `/mnt/moark-models` | `/mnt/moark-models/Qwen3.5-4B` | 子目录 |
| [X] | `/data/kp1207/model` | `/data/kp1207/model`（根目录本身就是模型目录） | 扁平 |

⚠️ 计划里假设"根目录下面是模型子目录"，x86 不成立 —— 已改脚本，两种布局都要试。

## 2 结构指纹

| 字段 | [K] | [X] |
|---|---|---|
| `model_type` | `qwen3_5` | `qwen3_5` |
| `architectures` | `Qwen3_5ForConditionalGeneration` | 同 |
| `text_config.hidden_size` | 2560 | 同 |
| `text_config.head_dim` | 256 | 同 |
| `text_config.dtype` | bfloat16 | 同 |
| `text_config.layer_types` | linear_attention ×3 + full_attention ×1 循环 | 同 |
| 分片数 | 2 | 2 |
| 权重总量 | 8.68 GB | 8.68 GB |

顶层没有 `num_hidden_layers` / `vocab_size` 等字段，全部嵌在 `text_config` 里 —— 计划里"读不到就回退 `text_config`"那条正好用上。

## 3 全量哈希（A 级证据）

两端 `sha256sum *.safetensors` 完全一致：

```
26a93f066e1916adb13453dae5a0c707c0fbc71299ed98779571a907b8e74c61  model.safetensors-00001-of-00002.safetensors
cb544bd9bfae93dc59b0f22b292f5933573854a7f9b97835c67060d7d910e188  model.safetensors-00002-of-00002.safetensors
```

元数据摘要也一致：

```
config.json           3161 B  ddc63e1c717afa86…
tokenizer.json       12807982 B  5f9e4d4901a92b99…
tokenizer_config.json   16710 B  316230d6a809701f…
```

→ 判定 **A 级**：同版、同量化（bf16）、同分片。可以进双机对照。

## 4 27B 缺项

| 项 | [K] | [X] |
|---|---|---|
| `/mnt/moark-models` 下 | 仅 `Qwen3.5-4B`、`TileLang` | 仅 `Qwen3-0.6B`、`TileLang` |
| 27B | 无 | 无 |

→ 本轮不做 27B 对照，也不做 27B 单卡算账（§3 直接跳过，不是"阻塞"，是"不存在"）。
报告里写"27B 缺失"，不写估算值。

## 5 模型选择的一个副作用

这版 4B 是 **hybrid linear attention**（每 4 层 1 层 full attention），正好命中 `fla_gdn_prefill` 那条候选路径 ——
也就是说，之前定位到的 GDN prefill transpose 拷贝，在这个模型上是**真实热点**，不是"模型没有 GDN 所以跑不到"。
这对后面的 C2 是个好消息：不用为了验证 C2 再换模型。
