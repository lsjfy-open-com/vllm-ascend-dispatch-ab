# 让 8 位量化线性层少走一遍参数解析（2026-12-09 上午，无卡）

目的：量出“主机把一次算子调用转出去”这段固定开销在鲲鹏上有多大，并做出一个绕过它的 vllm-ascend 原型。全部测量不需要 NPU 卡。

## 做法

| 文件 | 作用 |
|---|---|
| `fastcall.cpp` | vllm-ascend 原型扩展：提前取好 `npu_dynamic_quant`、`npu_quant_matmul` 两个算子的调用句柄，一个量化线性层的两次调用合并成一次 Python → C++ 进入。带 `-DKP_FAKE_OPS` 编译时指向两个空壳算子 |
| `verify_fastcall.py` | 空壳算子会记录收到的参数。逐项比较“现在的调用方式”和“原型”传给算子的参数，并给两种方式计时；再编译一次指向真实昇腾插件算子的版本，确认接口对得上 |
| `l3ext.cpp`、`l3/bench_l3.py`（上一级目录 `l3/`） | 更细的拆分：按参数包、按重载、pybind11 直调、C++ 快速调用等方式各量一遍 |
| `patch/w8a8_dynamic.diff`、`patch/after/` | 对 `vllm_ascend/quantization/methods/w8a8/w8a8_dynamic.py` 的改动，以及新增的 `fastcall.py`。用环境变量 `VLLM_ASCEND_W8A8_FASTCALL=1` 打开，默认关闭 |
| `test_patch.py`、`run_patch_test.sh` | 把改动放进 vllm-ascend 的一份拷贝里，用空壳算子跑改过的量化层，确认走的是原型、参数与原来相同、离开推理模式时退回原方式 |
| `count_layers.py` | 数模型代码里每层有多少个线性层 |
| `results-ARM.jsonl`、`l3/bench-ARM-modes.jsonl` | 鲲鹏上的原始结果 |

## 结果（鲲鹏 920，空壳算子，每次调用的主机时间）

| 一个量化线性层（两次算子调用） | 不进入推理模式 | 进入推理模式 |
|---|---|---|
| 现在的调用方式 | 23.8 µs | 24.0 µs |
| 原型 | 19.1 µs | 4.7 µs |

单个算子：输入量化 9.4 → 1.8 µs，8 位矩阵乘 13.1 → 2.8 µs（进入推理模式）。
不进入推理模式时省得少，是因为算子还要经过一遍与梯度有关的处理，这一步原型没有绕过。

## 已核对（都不依赖卡）

| 核对项 | 结果 |
|---|---|
| 两种方式传给算子的参数 | 逐项相同：输入张量、缩放系数、偏置、数据类型编号、所有可选项 |
| 指向真实昇腾插件算子的版本能否对上接口 | 能（torch_npu 2.10.0.post7）；接口对不上时 Python 侧会自动退回原方式 |
| 改动放进 vllm-ascend 后 | 推理模式下走原型；离开推理模式走原方式 |

## 还没有核对（需要卡）

| 项目 | 说明 |
|---|---|
| 端到端首字延迟 | 没有测。6 轮配对实测要等卡 |
| 数值是否一致 | 空壳算子不做计算，只能证明参数相同；输出校验值要等卡 |
| 默认配置下有没有用 | 27B 的启动日志显示处理输入的阶段用分段图、生成的阶段用整张图。分段图里的算子整段回放，不逐个走参数解析，所以默认配置下这项改动的作用可能很小 |

## 范围

27B 每次前向有 304 个量化线性层，是从机器上取回的编译后计算图（`evidence/live-20261209/compiled-27b/`）里数出来的：
`npu_dynamic_quant` 304 处、`npu_quant_matmul` 304 处、`npu_add_rms_norm_bias` 128 处、`npu_swiglu` 64 处、
`vllm.qwen_gdn_attention_core` 48 处、`vllm.unified_attention_with_output` 16 处。
如果这些量化调用都在图外逐个执行，一层省 19 µs，合计约 5.8 ms，约为鲲鹏 27B 首字延迟（118 ms）的 5%。这是推算。

## 怎么跑

```bash
# 鲲鹏机器，登录 shell
cd /data/kp1207/hostcall/fastcall
/data/kp1207/isa1208/py-pgo/bin/python3.12 verify_fastcall.py fake            # 空壳算子：核对参数 + 计时
KP_FAKE=0 /data/kp1207/isa1208/py-pgo/bin/python3.12 verify_fastcall.py real  # 指向真实算子：只核对接口
bash run_patch_test.sh                                                        # 把改动放进 vllm-ascend 拷贝里核对
```

本次对服务器的改动：只新增了 `/data/kp1207/hostcall/l3/` 和 `/data/kp1207/hostcall/fastcall/` 两个实验目录。`/vllm-workspace/vllm-ascend` 没有改动，也没有创建 `kp-exp` 分支。
