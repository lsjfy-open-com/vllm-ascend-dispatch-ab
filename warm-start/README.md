# 暖启动：Qwen3.5 gated RMSNorm 具名算子（vllm-ascend v0.30.0）

让 `torch.compile` 的图缓存真正命中，把**同一份缓存下的第二次启动**从 130.29 s 降到 84.53 s（鲲鹏 920 + 910B2）。
改动只有 34 行，全部在 `vllm_ascend/ops/layernorm.py`；补丁见 [qwen35-gated-aot-v2.patch](qwen35-gated-aot-v2.patch)。

## 结论

同一台机器、同一份缓存、每格两个新进程，候选相对原版：

| 暖启动；每格两个新进程 | 鲲鹏 920 + 910B2 | Xeon + 910B2C |
|---|---:|---:|
| 原版 HTTP ready | 127.83、132.75 s | 51.04、50.80 s |
| 候选 HTTP ready | 83.37、85.69 s | 37.28、37.54 s |
| 原版 `torch.compile` 阶段 | 39.88、39.14 s | 13.12、13.00 s |
| 候选 `torch.compile` 阶段 | 3.19、3.18 s | 1.19、1.19 s |
| 就绪节省 | **45.76 s（35.1%）** | 13.51 s（26.5%） |

- 整机就绪耗时比（鲲鹏 / x86）从约 2.56 降到 2.26。
- 稳态 TPOT 原版 15.28、15.13 ms，候选 15.40、15.41 ms，属同量级，不作为收益。
- 首请求 TTFT 原版约 290–291 ms，候选 282–295 ms；省下的几十秒没有转移到首请求。
- 六次双机试次、12 份服务输出的输入与 token 摘要完全相同（`output_sha` 一致）。

**这 45.76 s 的口径（引用时必须一起给）：** 是"候选相对原版"的两次新进程就绪差，不是冷启动收益，也不是"换了一个更快的算子"；
两组缓存各自独立建立，比较的是同一份缓存下的第二次启动；ready 还包含模型加载与运行时初始化的固定成本，不能全记在这项改动上。
样本顺序是 A/B/A/B（首个 A 来自前一组基线），不是随机顺序。

## 机制

原版把带门控的 RMSNorm 连同内部的 Triton 调用一起编进外层图。后端记录的 kernel 索引只在当前进程的表里有意义，
于是受影响子图的产物被跳过保存，新进程只能重编。

候选只让外层图记录一个固定名称的自定义算子：

- `torch.library.custom_op("kp920research::qwen_rmsnorm_gated_v2", mutates_args=())`，内部仍调原来的 `LayerNormFn`；
- `register_fake` 用 `torch.empty_like(x)` 描述输出，让编译期能继续 trace；
- `AscendRMSNormGated.forward_oot` 在 guard 命中时走具名算子，否则回原路径。

后端因此能保存并在新进程恢复这段子图，编译阶段从约 39.5 s 降到约 3.2 s。

## Guard（只有这一种形状会走新路径）

全部满足才命中，否则原样回退：

- 不在 `torch.is_grad_enabled()` 下；
- `bias is None`、`z is not None`、`group_size is None`、`eps == 1e-6`、`norm_before_gate is True`；
- 设备是 `npu`，`x/weight/z` 都是 `torch.bfloat16` 且在同一设备；
- `x.shape[-1] == 128`、`weight.shape == (128,)`、`z.shape == x.shape`；
- `x/z/weight` 都连续。

9 个用例的守卫结果见 [guard-results.json](guard-results.json)：只有 `eligible` 命中具名算子（`named_calls=1`），
其余 8 种（float16、非连续 x/z、缺门、带 bias、其他宽度、其他 eps、相反门顺序）全部回原路径，且每种输出与原 `LayerNormFn` 逐元素相同。
复现脚本见 [check_guard.py](check_guard.py)，在容器里 `BENCH_TRIAL_DIR=<目录> python3 check_guard.py` 写 `guard.json`。

## 怎么打

补丁基于服务端 **vllm-ascend v0.30.0**（`c09d3e20b`）的 `vllm_ascend/ops/layernorm.py` 生成，`patch -p1` 的 unified diff：

```bash
cd <vllm-ascend 源码根目录>        # 需要是 0.30.0 的树
patch -p1 < warm-start/qwen35-gated-aot-v2.patch
```

注意：

- **不能直接打到 v0.23.0。** 本仓 `patches/v0.23.0/` 的源码副本上 `git apply --check` 会失败（行号与上下文不同）；
  要用在 0.23 需先按该版本的 `layernorm.py` 重做 guard 与插入点。
- 动态算子名或源码变动时必须换新的编译缓存命名空间；本次只手工隔离了两个缓存，不具备对历史全部缓存自动失效的验证。
- 这是 workaround，根因是编译后端没有持久化"进程内 kernel 索引"，补丁只是让外层图不再直接编 Triton 调用。

## 复现协议

1. 每端各建两份独立缓存目录：原版一份、候选一份；候选先用一份缓存把图建好。
2. 每端跑 4 个独立服务进程，顺序 A/B/A/B（首个 A 可复用前一组的基线），每进程完整冷建一次、暖启动两次。
3. 指标：HTTP ready、`torch.compile` 阶段耗时、首请求 TTFT、稳态 TTFT/TPOT、每千输出 token 的进程树 CPU。
4. 正确性：同一固定请求集逐 token 对比 `output_sha`；本次 12 份输出全部一致。
5. 看日志要同时看外层图 `load` 用时和 `npugraph_ex` 的 miss/重编记录，只看其中一个会把"外层记录加载"误判成命中。

逐次原始数据见 [gated-results.csv](gated-results.csv)（`trial,host,variant,cache,http_ready_s,compile_s,first_ttft_ms,steady_ttft_ms,steady_tpot_ms,tokens_s,backend_miss,output_sha`）。

## 边界与未验证

- 只有一台鲲鹏 920 和一台 x86，每格两个进程，没有统计检验；A/B/A/B 不是随机顺序。
- 只有两个缓存命名空间、冷建各一组；没有验证"源码改动后旧缓存自动失效"。
- 两端卡型不同（910B2 / 910B2C），绝对值只作整机对比，不拆设备与主机。
- 首 token 与稳态不受益；这项只影响启动时间。
- 已在 v0.30.0 上验证；0.23 / 0.25 / 0.28 未验证，也未做等价性回移。

## 文件

| 文件 | 内容 |
|---|---|
| `qwen35-gated-aot-v2.patch` | 34 行补丁：具名自定义算子 + `register_fake` + `forward_oot` guard |
| `gated-results.csv` | 六次双机试次的就绪、编译、TTFT、TPOT、摘要 |
| `guard-results.json` | 9 个 guard 用例的命中与逐元素相等结果 |
| `check_guard.py` | guard 复现脚本（需要 torch + torch_npu + 打了补丁的 vllm_ascend） |
