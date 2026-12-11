# sglang 昇腾后端：主机侧（CPU）开销代码路径分析

> 场景：鲲鹏 920（aarch64，192 核，单核较慢）+ 昇腾 910B（A2 系列）。
> 目的：弄清 sglang 在这条路径上主机侧做了哪些事、为什么在鲲鹏上比 x86 更贵，以及改 sglang 哪些代码能把它降下来。
> 代码版本：上游 sglang 主干，提交 `f0707d2d2e`。下文路径均相对于 `python/sglang/srt/`。

## 0. 阅读说明

**标注含义**

| 标注 | 含义 |
|---|---|
| 代码已核实 | 我在仓库里读到了这段代码，行号对应该提交 |
| 推断 | 由已核实代码推出，但没有在卡上测过，或依赖仓库外的代码 |
| 未核实 | 需要看仓库外的包或上卡才能确认 |

**两个前提数字（由任务给定，非本文测得）**

- 鲲鹏上一次 `torch` / `torch_npu` 算子调用的主机侧固定成本约 93 微秒，x86 约 24 微秒。
- vllm-ascend 的原型用 C++ 扩展把 8 位量化线性层的主机开销从 24 微秒降到 4.7 微秒。

**本文出现的缩写**

| 缩写 | 全称与含义 |
|---|---|
| NPU | 神经网络处理器，这里指昇腾加速卡 |
| 图模式 / 图回放 | 把一整段算子序列录制成一张“图”，之后每步只提交一次、由卡侧按序执行 |
| 首字延迟 | 从收到请求到吐出第一个 token 的时间 |
| 解码步 | 生成一个 token 所需的一次模型前向 |
| KV 缓存 | 注意力里缓存的历史键（K）和值（V）张量 |
| 8 位量化线性层 | 权重和输入都用 8 位整数存储和计算的全连接层 |
| MoE | 混合专家层：每个 token 只经过少数几个“专家”全连接层 |
| RMSNorm | 一种归一化层 |
| 旋转位置编码 | 给查询和键注入位置信息的运算 |
| 融合注意力算子 | 昇腾库里的 `fused_infer_attention_score`，代码里叫 FIA |
| 分页注意力算子 | 昇腾库里的 `paged_attention`，直接按页读取 KV 缓存 |
| TP | 张量并行：把一层切到多张卡上 |
| MLA | 多头潜在注意力，DeepSeek 系列模型用的注意力压缩方式 |
| 线性注意力 / GDN | 不用 KV 缓存、改为递推状态的注意力（Qwen3-Next 等模型使用） |
| 投机解码 | 用小模型先猜几个 token、再由大模型验证的加速方法 |

**一个重要限制**：`sgl_kernel_npu` 和 `torch_npu` 是外部发布的安装包，源码不在仓库里，本机也没有安装。凡是涉及它们内部行为的说法，本文都标为“推断”。

---

## 1. 一句话结论

- 解码（decode）：模型主体被整图录制，每步只剩十几次图外算子调用，但其中“等上一步结束 → 换线程更新图 → 回放”这一段在主机上串行执行，鲲鹏单核慢，这段空窗比 x86 长。（代码已核实 + 推断）
- 预填充（prefill，即处理输入提示词的那一次前向）：图模式默认关闭，每一层、每个算子都由主机逐条下发。以 32 层稠密模型为例，一次前向约 500～600 次算子调用，按 93 微秒一次约 48～56 毫秒的主机时间；x86 上同样的调用约 12～14 毫秒。（调用数推断，单价由任务给定）
- 所以鲲鹏上首字延迟的差距主要来自预填充，解码每步的差距来自图外那一小段串行工作。下文第 7 节给出 8 个可改点。

---

## 2. 问题 1：图模式怎么实现，图内图外怎么分

### 2.1 解码图：整图录制，每个批大小一张图

| 结论 | 位置 | 标注 |
|---|---|---|
| 解码固定使用 `NPUCudaGraphBackend`，不管配置选的是哪种后端 | `model_executor/runner_backend/utils.py:96-117` | 代码已核实 |
| 录制用的是 `torch.npu.NPUGraph`，录制时打开 `auto_dispatch_capture=True` | `hardware_backend/npu/graph_runner/npu_cudagraph_backend.py:436-472` | 代码已核实 |
| 录制的入口函数就是 `model.forward`，所以最后的输出投影（语言模型头）、取末 token 的 gather、采样都不在图里 | `npu_cudagraph_backend.py:361-374`、`model_executor/runner/decode_cuda_graph_runner.py:1491-1494` | 代码已核实 |
| 录制前每个批大小先空跑 2 次，再做一次跨卡同步 | `npu_cudagraph_backend.py:447-451` | 代码已核实 |
| 注意力需要的元数据（页表、序列长度）在录制时绑定到固定缓冲区，回放时只改缓冲区内容 | `hardware_backend/npu/attention/ascend_backend.py:1195-1306` | 代码已核实 |

### 2.2 每步回放时主机做什么

回放入口是 `DecodeCudaGraphRunner.execute`（`model_executor/runner/decode_cuda_graph_runner.py:2235-2267`），顺序如下：

1. `backend.prepare_replay(forward_batch)`：把 `input_ids`、`positions` 拷进固定缓冲区（`npu_cudagraph_backend.py:220-236`）。若这一步没有提前准备好元数据，则改走 `load_batch`，其中会调用注意力的 `init_forward_metadata_out_graph`（`model_executor/runner/decode_cuda_graph_runner.py:2019`）。
2. `backend.replay(...)`（`npu_cudagraph_backend.py:486-556`）：对非 DeepSeek 稀疏/第四代的模型，走 `replay_with_input_update`。
3. `replay_with_input_update`（`npu_cudagraph_backend.py:573-615`）依次做：
   - 等上一步回放结束的事件（`_rebind_fence.synchronize()`，第 603-604 行）。代码注释说明原因是：设备读完主机上的序列长度数组之前，不能改写它。
   - 把 `graph.update(...)` 提交给一个只有 1 个线程的线程池（第 606-608 行）。
   - 立刻调用 `graph.replay()`（第 609 行），再等线程池的结果（第 610 行）。
   - 新建一个事件并记录（第 612-614 行）。
4. 回放结束后对输出做切片（`model_executor/runner/decode_cuda_graph_runner.py:2272-2295`），然后回到通用流程做输出投影和采样。

**判断**（推断）：第 3 步里“等上一步 → 提交线程 → 更新 → 发起回放”这段，设备是空着的。x86 上这段短，鲲鹏上每一步都更长。线程池存在的必要性在代码里没有说明。

### 2.3 预填充图：默认关闭，开启后是分段图

| 结论 | 位置 | 标注 |
|---|---|---|
| 预填充只支持 `breakable`（可断开）一种后端 | `model_executor/runner_backend/utils.py:179-198` | 代码已核实 |
| 开启后不支持 `--enable-torch-compile`；MoE 的通信后端是 `ascend_ops` 时必须配置 `prefill=allgather` | `hardware_backend/npu/graph_runner/breakable_npu_graph_backend.py:56-73` | 代码已核实 |
| 断点位置由 `@eager_on_graph` 标记；注意力入口 `RadixAttention._eager_attention` 带这个标记 | `layers/radix_attention.py:260` | 代码已核实 |
| 预填充图默认关闭 | `docs/docs/hardware-platforms/ascend-npus/optimization/parameter_tuning.mdx`（调优文档） | 代码已核实（文档） |

也就是说，预填充图并没有把注意力录进去：每个注意力（以及线性注意力）调用仍在断点处逐条执行，只有注意力之外的部分（归一化、投影、激活函数）在图里。

### 2.4 有没有“分段”机制

有，但只用于预填充图（2.3）。解码图没有分段，是整图。另外上游有一个“元数据胶水图”机制（`model_executor/runner/metadata_glue_graph.py:1-20`），思路是把每步解码前的注意力元数据准备录成一张小图；但它的文件开头就写明用的是 `torch.cuda.CUDAGraph`，并且默认关闭（`environ.py:1959`）。昇腾路径没有对应实现。（代码已核实）

---

## 3. 问题 2：8 位量化线性层怎么实现

### 3.1 调用链（每次调用经过的 Python 函数）

| 层级 | 位置 | 做的事 |
|---|---|---|
| 1 | `layers/linear.py:609-637`（列并行）、`layers/linear.py:1739-1835`（行并行） | 取偏置，调用量化方法的 `apply`，处理并行通信 |
| 2 | `layers/quantization/modelslim/modelslim.py:1082-1098` | 取出 `layer.scheme`，调用它的 `apply_weights` |
| 3 | `layers/quantization/modelslim/schemes/modelslim_w8a8_int8.py:119-125` | 原样转给 `self.kernel.apply` |
| 4 | `hardware_backend/npu/quantization/linear_method_npu.py:94-135` | 真正下发算子 |

以上为代码已核实。第 2、3 层不做任何计算，只是转发。

### 3.2 静态缩放路径：每次调用的逐条工作（`linear_method_npu.py:94-135`）

| 步骤 | 行号 | 性质 |
|---|---|---|
| 执行一句函数内的 `from sglang.srt.layers.linear import RowParallelLinear` | 100 | 纯主机 |
| 判断 `isinstance(layer, RowParallelLinear)` 并读取并行组排名 | 118-126 | 纯主机 |
| 把输入整形成二维（超过二维时） | 107 | 张量视图 |
| 调用 `torch.ops.npu.npu_quantize` 把输入量化成 8 位整数 | 109-116 | 一次算子调用 |
| 调用 `quant_matmul` 做 8 位矩阵乘并反量化 | 127-132 | 一次算子调用（内部实现未核实） |
| 把输出整回原来的形状 | 133-134 | 张量视图 |

- 没有把“量化”和“矩阵乘”融合成一个算子调用：每次线性层至少 2 次算子下发。（代码已核实）
- 缩放系数不是每次调用现算的。加载权重后，`input_scale` 被展开成“每个输出通道一份”的 `aclnn_input_scale_reciprocal` 和 `aclnn_input_offset`（`linear_method_npu.py:77-92`），每次调用只是读取。（代码已核实）

### 3.3 动态缩放路径（`linear_method_npu.py:142-183`）

每次调用依次做：整形 → `dynamic_quant`（算子）→ `dynamic_scale.flatten()`（视图）→ `quant_matmul`（算子）→ 整形。同样是 2 次算子调用。（代码已核实）

### 3.4 配套的归一化补丁

启用 8 位量化时，会给 `RMSNorm.forward_npu` 打补丁（`modelslim.py:60-121`）。补丁后的前向（`modelslim.py:72-97`）：

- 带残差的分支：先判断输入是否连续，再执行一句函数内导入，调用 `add_rmsnorm_bias`（1 次算子），最后 `out.to(x.dtype)`（数据类型不同才是 1 次算子，否则是空操作）。
- 不带残差的分支：`rms_norm`（1 次）后 `out + self.bias`（1 次）。

对比未打补丁的原版（`layers/layernorm.py:691-705`），带残差分支只有 1 次算子调用。（代码已核实；`to` 是否真的触发算子取决于算子输出类型，未核实）

> **12-10 更正**：这个补丁只改 `RMSNorm` 这一个类。Qwen3.5 用的是另一个类 `GemmaRMSNorm`（`layers/layernorm.py:1438-1457`），不经过这个补丁。它在带残差时调用 `add_rms_norm(residual, x, gemma_weight.to(x.dtype), eps)` 1 次，随后由线性层做动态量化和矩阵乘。所以对 Qwen3.5 来说，每个归一化位置是 3 次调用，本节和候选 6 描述的“加偏置的归一化补丁”不适用。

---

## 4. 问题 3：图外逐条执行的算子清单

说明：以下次数是**读代码静态数出来的**（推断），没有上卡用性能分析器确认。数的是“主机向运行时发起的调用”，包括 `torch_npu.*`、`torch.ops.npu.*`、`torch.*` 以及经 `sgl_kernel_npu.*` 封装的调用；`sgl_kernel_npu` 内部一次封装是否恰好对应一次算子调用，未核实。

### 4.1 解码一步（批大小不超过 16，默认分页注意力路径）

| 环节 | 调用 | 次数 | 位置 |
|---|---|---|---|
| 拷入输入 | `copy_`（`input_ids`、`positions`） | 2 | `npu_cudagraph_backend.py:227-231` |
| 刷新注意力元数据 | CPU 张量运算 `[:bs].int()`、`.max()`、`.item()` | 2 次张量运算 | `ascend_backend.py:1337-1346` |
| 刷新页表 | 按请求取页表（索引）、整除页大小、`copy_`、`fill_`、`fill_` | 5 | `ascend_backend.py:1384-1391`、`1491` |
| 刷新序列长度 | `seq_lens[:bs].copy_` | 1 | `ascend_backend.py:1546` |
| 更新图 | 线程池提交 + `graph.update` + 等待结果 | 内部次数未知 | `npu_cudagraph_backend.py:606-610` |
| 记录事件 | 新建事件 + `record` | 1 | `npu_cudagraph_backend.py:612-614` |
| 输出投影与取末 token | 矩阵乘、gather | 约 2（未细读） | 图外，见 2.1 |
| 采样：贪心 | `argmax` | 1 | `layers/sampler.py:200-207` |
| 采样：仅温度 | `div_`、`softmax`、`multinomial`、转 `int32` | 4 | `layers/sampler.py:682-714`、`652-662` |
| 采样：带 top-k / top-p | 最多再增加 `max`、乘、比较、`masked_fill_` | 4～8 | `layers/sampler.py:920-943` |

合计：每步约 12～19 次图外算子调用，外加 2 次 CPU 张量运算、1 次 `tolist()`、1 次线程切换、1 个事件。按 93 微秒一次，是 1.1～1.8 毫秒的主机时间；x86 约 0.3～0.45 毫秒。其中有一部分能和上一步的设备计算重叠，真正串行的是 2.2 第 3 步。（推断）

### 4.2 预填充一次前向（图模式默认关闭，全部逐条执行）

以“32 层稠密模型、8 位量化、每头维度 128、TP=1、默认分页注意力路径”为例，每层如下：

| 步骤 | 调用 | 次数 | 位置 |
|---|---|---|---|
| 输入归一化 | `add_rmsnorm_bias`，可能加 1 次 `to` | 1～2 | `modelslim.py:72-88` |
| 查询键值投影 | `npu_quantize` + `quant_matmul` | 2 | `linear_method_npu.py:107-132` |
| 旋转位置编码 | `split_qkv_rmsnorm_rope` | 1 | `models/qwen3.py:442-454` |
| 写 KV 缓存 | `reshape_and_cache` | 1 | `hardware_backend/npu/memory_pool_npu.py:451-462` |
| 分配注意力输出 | `torch.empty` | 1 | `ascend_backend.py:2927-2933` |
| 注意力 | `flash_attention_qlens` | 1 | `ascend_backend.py:2927-2948` |
| 输出投影 | 量化 + 矩阵乘 | 2 | `linear_method_npu.py:107-132` |
| 后归一化 | `add_rmsnorm_bias`，可能加 1 次 `to` | 1～2 | `modelslim.py:72-88` |
| 升维投影 + 激活 + 降维投影 | 量化 + 矩阵乘、`swiglu`、量化 + 矩阵乘 | 5 | `layers/activation.py:170-171` 等 |

- 每层约 16～18 次算子调用，另有约 8 次不触发计算但同样经过主机的视图和空操作（例如 `loc.to(torch.int32)`，分配器本来给的已经是 `int32`，见 `allocator_npu.py:69`）。
- 32 层合计：约 512～576 次算子调用，加约 256 次视图/空操作。
- 按 93 微秒一次：约 48～53 毫秒，加视图后更多；x86 约 12～14 毫秒。
- 这些主机时间是否全部体现在首字延迟上，取决于卡侧是否跟得上：输入提示词越长，卡侧越忙，主机越容易藏在后面；提示词很短时，基本就是主机时间。（推断）

如果换成 MoE 模型，每层还会多出路由相关的小算子（第 6.3 节）。

---

## 5. 问题 4：有没有绕过 Python、直接用 ctypes / pybind11 / C++ 扩展调算子的地方

| 结论 | 位置 | 标注 |
|---|---|---|
| sglang 仓库里，昇腾推理主路径没有 ctypes、pybind11 或自定义 C++ 扩展直接调算子的代码。所有算子都经 `torch.ops.npu.*`（由 `torch_npu` 包注册）或 `sgl_kernel_npu.operators.*`（外部安装包） | 全目录检索 `ctypes`、`pybind11`、`cpp_extension`、`load_library`、`CDLL` | 代码已核实 |
| 昇腾目录下的 ctypes 只用于把一段主机内存包装成缓冲区，不是调算子 | `hardware_backend/npu/dvpp.py:129`（图像解码）、`hardware_backend/npu/sparsity_driven_kv_offload/host_pool.py:135`、`hardware_backend/npu/modules/engram_offload.py:48` | 代码已核实 |
| `sgl_kernel_npu` 的导入方式：按子模块导入，例如 `from sgl_kernel_npu.operators import matmul` | `hardware_backend/npu/quantization/linear_method_npu.py:29-30` | 代码已核实 |
| `sgl_kernel_npu` 内部用的是什么绑定方式（pybind11、`torch.library`，还是别的） | 源码不在仓库，本机未安装 | 未核实 |

**含义**：vllm-ascend 原型里“用 C++ 扩展和 `METH_FASTCALL` 直接调算子”的做法，在 sglang 里没有对应物。要在 sglang 里复现，需要新增这样的扩展，或者让 sglang 调用 `sgl_kernel_npu` 提供的同类入口。

---

## 6. 问题 5：注意力后端每次调用的纯主机侧工作

### 6.1 主注意力后端（`ascend_backend.py`）

**每次前向做一次（不是每层）**

| 工作 | 位置 | 说明 |
|---|---|---|
| 取页表：切片、按请求索引、按页抽样、整除页大小 | `ascend_backend.py:750-758` | 4 次左右的张量操作 |
| `extend_seq_lens.cpu().int()` | `ascend_backend.py:798-800` | 一次设备到主机拷贝 |
| `seq_lens_cpu.int()`、`np.cumsum` | `ascend_backend.py:810-818` | 主机运算 |
| 解码时用 Python 列表推导生成 `actual_seq_lengths_q` 并上传 | `ascend_backend.py:864-868` | 列表长度等于批大小，再一次上传 |
| MLA 模型带前缀缓存时，按请求循环拼前缀页表 | `ascend_backend.py:976-995` | 每个请求 3～4 次操作，循环次数等于请求数 |

以上为代码已核实。

**每层注意力调用**

| 路径 | 主机工作 | 位置 |
|---|---|---|
| 通用入口 | 判断前向模式，转给解码或预填充分支 | `layers/attention/base_attn_backend.py:416-446` |
| 写 KV 缓存 | 一次类型转换（已是目标类型时为空操作）、3 次视图、1 次算子；启用融合注意力算子布局时改为 2 次 `scatter_nd_update_` 外加 `contiguous` 和视图 | `memory_pool_npu.py:351-462` |
| 解码（图外） | 分配输出 1 次、分页注意力算子 1 次 | `ascend_backend.py:4647-4671` |
| 预填充 | 分配输出 1 次、`flash_attention_qlens` 1 次 | `ascend_backend.py:2927-2948` |
| 融合注意力算子的回退分支 | 每层执行 `forward_batch.seq_lens.cpu().tolist()`，这是一次设备到主机的同步拷贝；随后按请求循环，每个请求调用一次注意力算子 | `ascend_backend.py:2703-2733`、`2830-2860` |

最后一行是融合注意力算子在头维度不是 128/192/256 时才走的分支（条件见 `ascend_backend.py:612-616`），默认配置下不启用融合注意力算子（`ascend_backend.py:509`）。（代码已核实）

### 6.2 解码回放时的元数据刷新（`ascend_backend.py:1308-1550`）

见 4.1 前四行。其中 `attention_kv_lens_cpu.max().item()`（第 1346 行）每步在主机上算一遍最大序列长度。（代码已核实）

### 6.3 线性注意力后端

| 后端 | 每次前向的主机工作 | 位置 |
|---|---|---|
| GDN | 新建 2 个全 1 张量；验证模式下再做乘法和 `arange`；预填充时 `torch.diff` 后转类型 | `hardware_backend/npu/attention/ascend_gdn_backend.py:53-80` |
| GDN 每层 | `causal_conv1d` 1 次、`torch.split`、3 次视图、内核调用 1 次 | `ascend_gdn_backend.py:117-167` |
| 混合线性注意力回放 | `count_nonzero`、取状态索引、2 次切片赋值、1 次 `copy_`；有填充时再 2 次 | `ascend_hybrid_linear_attn_backend.py:155-206` |

以上为代码已核实。

### 6.4 稀疏注意力与 MLA

- 稀疏注意力入口 `forward_sparse`（`ascend_backend.py:2211` 起）和 MLA 预处理（`mla_preprocess.py`）本文没有逐行读，主机侧工作量未核实。
- MLA 预填充带前缀缓存时有按请求的 Python 循环（`ascend_backend.py:976-995`、`3030-3052`）。（代码已核实）

### 6.5 MoE 层的路由与分发（非注意力，但同样每层执行）

| 环节 | 调用 | 位置 |
|---|---|---|
| 选专家 | `npu_moe_gating_top_k_softmax` 1 次；可能加 `l1_norm` 1 次；`topk_weights.to(float32)` 1 次 | `hardware_backend/npu/moe/topk.py:67-83` |
| 重排 token | `npu_moe_init_routing_v2` 1 次，`expert_tokens.to(int64)` 1 次 | `hardware_backend/npu/moe/routing.py:92-145` |
| 专家矩阵乘 | `npu_grouped_matmul` 1～2 次 | `hardware_backend/npu/moe/matmul.py:41-84` |
| 汇总 | `contiguous` 最多 3 次、`to(int32)` 1 次、`npu_moe_finalize_routing` 1 次 | `hardware_backend/npu/moe/routing.py:148-178` |

除专家矩阵乘本身外，每层约 7 次额外调用。（代码已核实各函数体；每层合计为推断）

---

## 7. 问题 6：需要改 sglang 代码的优化候选

统一的估算方法：节省的主机时间 ≈ 减少的调用次数 × 93 微秒（鲲鹏）或 × 24 微秒（x86）。所有数字都是推算，没有上卡验证。

### 候选 1：把“量化 + 矩阵乘”合并成一次算子调用，并去掉线性层调用链上的纯转发

| 项目 | 内容 |
|---|---|
| 文件 | `hardware_backend/npu/quantization/linear_method_npu.py:94-135`、`layers/quantization/modelslim/modelslim.py:1082-1098`、`layers/quantization/modelslim/schemes/modelslim_w8a8_int8.py:119-125`、`layers/linear.py:609-637` |
| 改什么 | (a) 把第 100 行的函数内导入和第 118-126 行的类型判断挪到加载权重之后，结果存成层上的属性；(b) 加载权重后直接把最终的 `apply` 函数绑定到线性层上，跳过两层纯转发的 Python 函数；(c) 增加一个融合入口，一次调用完成量化、矩阵乘、反量化、整形 |
| 为何鲲鹏收益更大 | 每次调用节省的是“调用次数 × 单次固定成本”，鲲鹏的固定成本约为 x86 的 3.9 倍。原型在 x86 上把 24 微秒降到 4.7 微秒；按同样比例，鲲鹏上有望从 93 微秒降到 20 微秒左右 |
| 预期量级 | 仅 (a)(b)：每次调用少 2 层 Python 转发、1 次导入查找、1 次类型判断，估计每次省 10～30 微秒，32 层稠密模型一次预填充（128 次线性层调用）省 1.3～3.8 毫秒。加上 (c)：每次再少 1 次算子调用，128 次共省约 11.9 毫秒。只影响预填充和图外路径；解码在图里，不受益 |
| 无卡验证 | 用一个假的 `sgl_kernel_npu` 模块替身导入该文件，在 CPU 张量上跑 `apply`，用 `cProfile` 或 `timeit` 对比改动前后的每次调用耗时和函数调用次数；融合入口的参数解析可以用 CPU 张量单测 |
| 风险 | (a)(b) 风险低，但要确认加载权重后层的属性不会再被别处替换。(c) 需要昇腾库里确实有可用的融合算子（未核实），或者要改 `sgl_kernel_npu`（不在 sglang 仓库内）；原型提到“仅在 `inference_mode` 下有效”，需要确认 sglang 的前向是否处于该模式 |

### 候选 2：去掉解码回放里的线程池和每步新建的事件

| 项目 | 内容 |
|---|---|
| 文件 | `hardware_backend/npu/graph_runner/npu_cudagraph_backend.py:86-94`、`573-615` |
| 改什么 | 让 `graph.update` 在当前线程直接执行，不再提交给线程池；事件对象复用而不是每步新建；进一步可为序列长度的主机数组准备两份交替使用，这样就不必等上一步结束再更新 |
| 为何鲲鹏收益更大 | 这段是设备空窗：等上一步结束、唤醒另一个线程、再发起回放。线程唤醒和跨核通信在单核慢、核心多的机器上更贵（推断） |
| 预期量级 | 每步少 1 次线程提交与唤醒、1 次等待、1 次事件创建。节省量取决于 `graph.update` 本身的耗时（未知，需上卡测），估计每步几十到几百微秒 |
| 无卡验证 | 在 CPU 上用假的图对象和假的设备模块，单测 `replay_with_input_update` 的调用顺序和返回值不变；用 `cProfile` 统计改前改后每步的函数调用数 |
| 风险 | 中高。线程池存在的理由代码里没写；两份数组交替使用的方案依赖 `torch_npu` 的图更新与回放并发执行时是否安全（未核实）。必须先在卡上确认正确性 |

### 候选 3：把解码每步的注意力元数据刷新改成一次调用

| 项目 | 内容 |
|---|---|
| 文件 | `hardware_backend/npu/attention/ascend_backend.py:1308-1387`、`1476-1480`；参考 `model_executor/runner/metadata_glue_graph.py` |
| 改什么 | (a) 最大序列长度改用调度器已有的主机整数，不再每步执行 `.max().item()`；(b) 参照上游“元数据胶水图”的思路，把页表刷新的 5 次调用和序列长度的 1 次拷贝录成一张小的昇腾图，或改成一个融合算子 |
| 为何鲲鹏收益更大 | 上游已有同样的思路，但只实现了显卡版本且默认关闭；鲲鹏单次调用贵 3.9 倍，收益同比放大 |
| 预期量级 | (a) 每步少 2 次 CPU 张量运算。(b) 每步少约 5 次调用，约 0.47 毫秒；x86 约 0.12 毫秒。这些调用本来能和上一步的设备计算部分重叠，所以对解码速度的实际影响取决于主机是否是瓶颈 |
| 无卡验证 | 写脚本用 AST（语法树）或正则统计改前改后每步的算子调用数；在 CPU 上用张量替身验证“用调度器整数代替 `.max().item()`”得到的页数一致 |
| 风险 | (a) 低，前提是调度器给的长度不小于实际长度（镜像分支已有同类用法，`ascend_backend.py:1390-1410`）。(b) 中：录制小图要求每步的 Python 分支固定，上游文件里列出的前提条件需要逐条对照 |

### 候选 4：注意力路径里复用缓冲区和视图，减少每层的小调用

| 项目 | 内容 |
|---|---|
| 文件 | `hardware_backend/npu/attention/ascend_backend.py:2927-2933`、`4651-4655`；`hardware_backend/npu/memory_pool_npu.py:351-462` |
| 改什么 | (a) 注意力输出缓冲区按批大小预先分配并复用，不在每层 `torch.empty`；(b) KV 缓存按页的视图在初始化时算好并缓存；(c) 写 KV 缓存时省掉已无必要的类型转换；(d) 启用融合注意力算子布局时，默认使用已有的单算子写法 `npu_scatter_pa_kv_cache`（目前由环境变量 `SGLANG_NPU_USE_SCATTER_PA_KV_CACHE` 控制，默认关闭，`environ.py:1443`） |
| 为何鲲鹏收益更大 | 每层少 1 次分配、3～7 次视图、1 次空操作；32 层预填充一次前向合计减少上百次主机调用，单价在鲲鹏上更高 |
| 预期量级 | (a) 每层少 1 次调用，32 层省约 3 毫秒（仅预填充，解码在图里）。(b)(c) 每层少约 4 次轻量调用，估计 32 层省 3～10 毫秒。(d) 启用该布局时每层少 1 次算子 |
| 无卡验证 | 用张量分发拦截模式（`TorchDispatchMode`）在 CPU 上跑一个两层的小模型，数每层的调用数；视图缓存写单测确认形状与原来一致 |
| 风险 | (a) 中：预填充的 token 数每批不同，缓冲区要按最大值分配，会增加显存占用；输出的生命期要确认没有人跨层持有。(b)(c) 低。(d) 需确认该算子在当前昇腾库版本可用（代码里已有可用性检查，`memory_pool_npu.py:385-389`） |

### 候选 5：把输出投影和采样并进图里，或合并采样的小算子

| 项目 | 内容 |
|---|---|
| 文件 | `layers/sampler.py:682-714`、`893-983`；`hardware_backend/npu/graph_runner/npu_cudagraph_backend.py:364-374` |
| 改什么 | (a) 采样里的“除以温度、`softmax`、`multinomial`、转整数类型”合并成一次调用；(b) 把输出投影和取末 token 录进解码图（目前图的入口是 `model.forward`，这两步在图外） |
| 为何鲲鹏收益更大 | 每步少 3～5 次调用，鲲鹏约 0.28～0.47 毫秒，x86 约 0.07～0.12 毫秒 |
| 预期量级 | 每步减少 3～5 次调用。是否体现在解码速度上，取决于采样时设备是否已经空闲（推断：解码图回放结束后采样才开始在卡上执行，这段时间设备很可能在等主机） |
| 无卡验证 | 用假的采样算子在 CPU 上验证合并前后的采样结果分布一致（固定随机种子做统计检验）；统计每步调用数 |
| 风险 | (a) 需要昇腾库有对应的融合采样算子（现有的 `top_k_top_p` 只覆盖带截断的情况，`layers/sampler.py:920-922`）。(b) 中高：随机数生成放进图里，以及输出投影是否适配不同批大小，都需要在卡上验证 |

### 候选 6：8 位量化下的归一化补丁去掉多余调用

| 项目 | 内容 |
|---|---|
| 文件 | `layers/quantization/modelslim/modelslim.py:60-97` |
| 改什么 | 把函数内的导入挪到模块顶部；让 `add_rmsnorm_bias` 直接输出目标数据类型，省掉 `out.to(x.dtype)`；去掉每次调用的连续性检查（改为在录入图之前检查一次） |
| 为何鲲鹏收益更大 | 每层有 2 次归一化，每次可能多 1 次算子调用 |
| 预期量级 | 若 `to` 确实触发：每层少 2 次，32 层省约 6 毫秒（仅预填充） |
| 无卡验证 | 先确认 `add_rmsnorm_bias` 的输出类型（需要 `sgl_kernel_npu`，未核实）；在 CPU 上用替身验证 `to` 被调用的次数 |
| 风险 | 低。若算子只支持固定输出类型，这一条不成立 |

### 候选 7：MoE 路由与汇总路径去掉多余的类型转换和连续化

| 项目 | 内容 |
|---|---|
| 文件 | `hardware_backend/npu/moe/topk.py:67-83`、`hardware_backend/npu/moe/routing.py:92-178` |
| 改什么 | 选专家后不再来回转换数据类型；`expert_tokens` 直接以需要的类型输出；汇总前确认张量已经连续，不再每次调用 `contiguous`；函数内导入挪到模块顶部 |
| 为何鲲鹏收益更大 | 每个 MoE 层少 3～5 次调用 |
| 预期量级 | 以 32 个 MoE 层计，一次预填充前向省约 9～15 毫秒（主机时间） |
| 无卡验证 | 用分发拦截模式数每层调用数；在 CPU 上验证连续性判断的等价性 |
| 风险 | 低到中：部分转换可能由算子的类型要求决定，需逐个确认 |

### 候选 8：在鲲鹏主机上默认开启预填充分段图

| 项目 | 内容 |
|---|---|
| 文件 | `hardware_backend/npu/utils.py:163-344`（昇腾默认参数）、`hardware_backend/npu/graph_runner/breakable_npu_graph_backend.py:56-73` |
| 改什么 | 根据主机架构设置预填充图的默认值：aarch64 主机上默认开启，x86 保持现状 |
| 为何鲲鹏收益更大 | 分段图把每层注意力之外的部分合并为一次提交。每层剩下的图外调用约 3 次加若干视图（写 KV 缓存、分配输出、注意力），而逐条执行是 16～18 次。32 层每步少约 13×32＝416 次调用，鲲鹏约 38.7 毫秒，x86 约 10 毫秒 |
| 预期量级 | 预填充主机时间从约 48～53 毫秒降到约 10～15 毫秒（提示词较短、主机受限时）。这是 8 个候选里对首字延迟潜在影响最大的一个 |
| 无卡验证 | 确认默认值的设置逻辑和参数校验的单元测试；确认开启后不会与 `--enable-torch-compile`、MoE 的 `alltoallv` 配置同时出现（代码里会直接报错，`breakable_npu_graph_backend.py:58-73`） |
| 风险 | 高。分段图在昇腾上默认关闭，原因本文没有查到，可能是显存、兼容性或收益问题；它只支持 MoE 通信的 `allgather` 模式；不同长度的提示词需要补齐到固定形状。应当先在卡上做开关对比，再决定是否改默认值 |

### 候选优先级建议

| 优先级 | 候选 | 理由 |
|---|---|---|
| 先做 | 1(a)(b)、3(a)、4(b)(c)、6、7 | 只改 Python，风险低，不需要新算子 |
| 卡上先测再做 | 2、3(b)、5、8 | 潜在收益大，但依赖 `torch_npu` 或昇腾库的行为 |
| 需要新算子 | 1(c)、4(a)(d)、5(a) | 取决于昇腾库里有没有现成的融合算子 |

---

## 8. 问题 7：非 CUDA 后端也会走到的代码里的 x86 专用假设

| 结论 | 位置 | 标注 |
|---|---|---|
| 自动查询“加速卡属于哪个 NUMA 节点”只实现了显卡（通过 `pynvml`）和 Intel 显卡两种。昇腾上 `pynvml` 未安装，函数返回空列表并打印警告，结果是**不做 NUMA 绑定**。鲲鹏 920 是多路多节点机器，不绑定时调度线程可能和加速卡不在同一节点 | `utils/numa_utils.py:474-494`、`176-203` | 代码已核实（行为影响为推断） |
| 手动开启绑核（`SGLANG_SET_CPU_AFFINITY`）时，把物理核数按每节点的卡数均分，按连续的 CPU 编号绑定，不考虑 NUMA 节点边界。多路鲲鹏上，一段连续编号可能跨节点 | `utils/process.py:308-337` | 代码已核实（跨节点为推断） |
| 调度进程启动时执行上述绑核与 NUMA 绑定逻辑 | `managers/scheduler.py:8020-8028` | 代码已核实 |
| 模型加载时把 `torch` 的 CPU 线程数设为 1（CPU 后端除外），昇腾后端也执行。好处是避免 192 核线程争抢；代价是主机上的张量运算（如 `seq_lens_cpu` 的切片、求最大值）只能在较慢的单核上跑 | `model_executor/model_runner.py:1519-1520` | 代码已核实 |
| 昇腾镜像的 `LD_LIBRARY_PATH` 里写死了一段 `x86_64-linux` 路径；后面的架构分支（第 186-192 行）处理了 `arm64`，所以这段写死路径在鲲鹏上指向不存在的目录，应当无害，但未实测 | `docker/npu.Dockerfile:180`、`164-167`、`186-192` | 代码已核实（无害为推断） |
| 两个依赖包带平台条件：`decord2` 只在 aarch64 等平台上安装，`sgl-deepseek-recipe` 在 x86_64 和 aarch64 上都安装 | `python/pyproject_npu.toml:27`、`66` | 代码已核实 |
| MoE 的磁盘分层功能只允许在 x86-64 主机上运行，其他架构直接报错 | `layers/moe/paged_experts/disk_tier.py:190-194` | 代码已核实 |
| CPU 后端专用的线程绑定函数，注释和默认值都按“每个 NUMA 节点一个进程”的思路写；昇腾后端不走这条路 | `utils/numa_utils.py:530-586` | 代码已核实 |

另外两项不是 x86 假设、但与主机架构有关的默认值，供参考：

- 元数据胶水图默认关闭（`environ.py:1959`），且只有显卡实现。
- 昇腾 910B4 上解码图最大批大小默认 16（TP 小于 4 时），每页 128 个 token，预填充分块 4096（`hardware_backend/npu/utils.py:183-213`）。这些默认值是在什么主机上调出来的，代码里没有说明。

---

## 9. 没能核实的事，以及建议上卡测什么

| 未核实事项 | 为什么没核实 | 建议怎么测 |
|---|---|---|
| `sgl_kernel_npu` 的一次封装对应几次底层算子调用 | 源码不在仓库 | 用昇腾性能分析工具看一次线性层调用的卡侧算子数 |
| `graph.update` 每步耗时，以及它能否在当前线程执行 | 同上 | 在 `npu_cudagraph_backend.py:606-610` 前后加计时 |
| `add_rmsnorm_bias` 的输出数据类型，`out.to` 是否真的触发算子 | 同上 | 打印输出类型 |
| 预填充分段图在昇腾上默认关闭的原因 | 文档里没写 | 开关对比首字延迟和显存 |
| 解码一步、预填充一次前向里主机时间各占多少 | 需要上卡 | 用性能分析工具同时采集主机和卡侧时间线，看设备空窗 |
| 不做 NUMA 绑定对鲲鹏的实际影响 | 需要上机 | 对比手动指定 `--numa-node` 前后的每步耗时 |
