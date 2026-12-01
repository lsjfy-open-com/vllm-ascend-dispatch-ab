# 公开测试资源与 baseline 对比方案

**日期** 2026-12-01　｜　**基线** vllm-ascend v0.23.0-16（现场版本）　｜　**状态** 调研稿

目的：在 GitHub 和 GitCode 上找公开可用的测试套件、公开基线数据、profiling 工具和算力，用来在现场鲲鹏 920 上跑对比测试。文中**已核实**表示我在本地代码、GitHub API 或官方页面里看到的。

---

## 0. 一页结论

1. **公开的 baseline 数据有，但都是鲲鹏 920 上的，没有 x86 的。** 最有用的两组：vllm-ascend 的 CI 基线（Qwen3-8B、TP1、1514 tok/s，v0.23 和 main 是同一个值），和官方发布基准 #776（Qwen2.5-7B、TP1、A2）。详见第 1 节。
2. **"x86 主机 + 昇腾卡"的公开数据和公开机器都没找到。** vllm-ascend 的 CI 机器全是 aarch64；云上的 910B 规格也全是 ARM。x86 对照只能走不需要 NPU 的主机函数探针，见第 4 节。
3. **测试套件现场仓库里自带。** `benchmarks/` 目录是官方的基准套件，模型、数据集、QPS 档位都是定死的，跑出来就能和公开数字对。见第 2 节。
4. **GitCode 上没有官方的 vllm-ascend 仓库。** `gitcode.com/Ascend/vllm-ascend` 和 `gitcode.com/ascend/vllm-ascend` 都是 404（已核实）。只有一个 GitHub 的自动镜像 `gitcode.com/gh_mirrors/vl/vllm-ascend`。GitCode 上 Ascend 组织里和我们相关的是 profiling 工具 `Ascend/msserviceprofiler`。见第 5 节。
5. **有一份现成的 x86 对照探针，当天就能跑。** `.research/kunpeng920_pack/host_binding/probe.py` 只用 Python 标准库，不需要 NPU，旁边已有 x86_64 的结果文件。拷到现场跑一次就得到 920 对 x86 的第一个比值。见第 4 节。
6. **分环节计时不一定要自己打点。** MS Service Profiler 是昇腾出的无侵入采集工具，现场 v0.23 已经内置了它的点位配置，默认点位覆盖环节 ①②⑥，补 3 个点位就能覆盖 ③④⑤。见第 3 节。

---

## 1. 公开 baseline 数据

| 来源 | 版本 | 硬件 | 模型和配置 | 数字 | 能不能直接比 |
|---|---|---|---|---|---|
| CI 性能测试基线 `tests/e2e/pull_request/two_card/test_qwen3_performance.py` | v0.23 和 main 相同 | 自建 runner `linux-aarch64-a2b1b3-1-hk-001`，A2 单卡 | Qwen3-8B，TP1，随机数据集 500 条，输入 128、输出 100，请求率 20，最大并发 40 | 吞吐 **1514 tok/s**（原始基线 1600，作者注明"原因不明降到 1514"） | **最直接。** 现场就是 v0.23，测试参数全在文件里，照抄即可。测试本身在 CI 里被 skip（flaky） |
| 官方发布基准 [#776](https://github.com/vllm-project/vllm-ascend/issues/776) | v0.7.3（2025-05） | A2 280T，910B3 64G，TP1 | Qwen2.5-7B-Instruct，ShareGPT 200 条 | 在线 TPOT：QPS 1 为 36.5 ms，QPS 4 为 48.9，QPS 16 为 75.9，QPS inf 为 62.8。离线吞吐 2162 tok/s。延迟测试（批 8、输入 32、输出 128）平均 4275 ms | **只能看量级。** 版本差了一年多。同帖有人用 910B4 32G 复现，结果差很多 |
| 社区 PR 和 issue | 各版本 | 多为 A2、A3 | 各不相同 | 见 `.research/vllm-ascend_host侧PR证据表_20261130.md` | 逐条看。和现场最接近的是 #6966（Qwen3-8B、TP8、并发 1，TPOT 11.78 → 9.90 ms） |
| 回归报告 [#20948](https://github.com/vllm-project/vllm-ascend/issues/20948) | 0.23.0 对 0.30.0 | 64 卡，PD 分离 | GLM-5.3，MTP=5，90 万输入 | TPOT 34.9 → 47.2 ms（并发 1） | 不能比。但它说明 0.23.0 是有人当基线用的 |

CI 基线那个测试的服务端参数（来自本地文件）：

```
--tensor-parallel-size 1  --max-model-len 5500  --max-num-batched-tokens 40960
--compilation-config '{"cudagraph_mode": "FULL_DECODE_ONLY"}'
--additional-config '{"pa_shape_list":[48,64,72,80],"weight_prefetch_config":{"enabled":true}}'
--block-size 128  --trust-remote-code  --gpu-memory-utilization 0.9
环境变量 TASK_QUEUE_ENABLE=1  HCCL_OP_EXPANSION_MODE=AIV
```

注意它用的是 `--distributed-executor-backend mp`，实际只跑 1 张卡。现场 8 卡机器要指定 `ASCEND_RT_VISIBLE_DEVICES=0`。

---

## 2. 测试套件和数据集

### 2.1 vllm-ascend 官方基准套件（本地 `benchmarks/`，已核实）

| 文件 | 内容 |
|---|---|
| `benchmarks/README.md` | 方法说明：在 Atlas 800I A2 上测延迟、吞吐、固定 QPS 在线服务 |
| `benchmarks/scripts/run-performance-benchmarks.sh` | 一键跑全套，单个模型约 800 秒 |
| `benchmarks/tests/*.json` | 定死的测试用例 |
| `benchmarks/scripts/convert_json_to_markdown.py`、`perf_result_template.md` | 结果转 markdown 的模板 |
| `tools/vllm_bench.py` | CI 用的封装，`run_vllm_bench_case(model, port, cases, baseline)` 会和基线比 |
| `tools/aisbench.py` | AIS-Bench 的封装 |
| `docs/source/developer_guide/performance_and_debug/performance_benchmark.md` | 完整文档 |

三类测试的定义：

| 测试 | 数据 | 模型 | 指标 |
|---|---|---|---|
| 延迟 | 输入 32、输出 128，批 8 | Qwen3-8B、Qwen2.5-7B-Instruct，`load_format: dummy` | 端到端延迟 mean / median / p99 |
| 吞吐 | ShareGPT 随机 200 条（固定种子） | 同上加 Qwen2.5-VL-7B | tok/s |
| 在线服务 | ShareGPT 200 条，QPS 1 / 4 / 16 / inf（泊松到达） | 同上 | 吞吐、TTFT、ITL |

`dummy` 表示随机权重，不用下载模型，数字只反映性能不反映正确性。

跑法：

```bash
cd vllm-ascend
pip install -r benchmarks/requirements-bench.txt     # pandas datasets modelscope tabulate
bash benchmarks/scripts/run-performance-benchmarks.sh
# 结果在 benchmarks/results/*.json
```

一个要注意的地方：脚本里 ShareGPT 的路径写死为 CI 机器的 `/github/home/.cache/datasets/ShareGPT_V3_unfiltered_cleaned_split.json`，现场要么改路径，要么先把文件放到那里。下载地址是 hf-mirror。

### 2.2 数据集

| 数据集 | 用途 | 获取 |
|---|---|---|
| ShareGPT_V3_unfiltered_cleaned_split.json | 吞吐和在线服务 | `https://hf-mirror.com/datasets/anon8231489123/ShareGPT_Vicuna_unfiltered/resolve/main/ShareGPT_V3_unfiltered_cleaned_split.json` |
| `lmarena-ai/vision-arena-bench-v0.1` | 多模态 | HuggingFace |
| 随机数据集 | CI 基线测试用的是 `vllm bench serve --dataset-name random` | 不需要下载 |

### 2.3 AIS-Bench

GitHub `AISBench/benchmark`，昇腾的精度加性能评测工具，本地 `docs/.../evaluation/using_ais_bench.md` 有用法。偏精度评测，性能测试用上面的套件就够。

---

## 3. Profiling 工具（分环节计时用）

本地 `docs/source/developer_guide/performance_and_debug/service_profiling_guide.md` 里有对比表，两个工具都是现场版本可用的。

| 工具 | 粒度 | 安装 | 适合看什么 |
|---|---|---|---|
| Ascend PyTorch Profiler（`torch_npu.profiler`） | 算子级 | 内置，用 `--profiler-config` 开 | 每层算子调用、驱动下发的耗时，也就是技术方案 S3 要的每层 0.27 ms 的构成 |
| MS Service Profiler | 框架函数级 | 要从源码编译，GitCode `Ascend/msserviceprofiler` | 6 个环节各占多久，输出 chrome tracing 和 CSV |
| msprobe | 中间数据和调度级 | pip 装 | 排查正确性问题，性能对比用不上 |

MS Service Profiler 的点位配置是 yaml，写"Python 导入路径 + 函数名"即可，不用改代码。现场 v0.23 内置的默认点位（`vllm_ascend/profiling_config.py`）已经覆盖：

| 环节 | 内置点位 |
|---|---|
| ① 常驻 batch 更新 | `NPUModelRunner._update_states` |
| ② 输入准备 | `NPUModelRunner._prepare_inputs` |
| ⑥ 采样 | `vllm.v1.sample.sampler:Sampler.forward`、`vllm_ascend.sample.rejection_sampler:rejection_sample` |
| 整体 | `NPUModelRunner.execute_model`、`Executor.execute_model` |

要补的 3 个点位：③ 注意力元数据构建函数、④ `ACLGraphWrapper.__call__`（含重放）、⑤ `update_attn_params`。点位文件每项可以写 `min_version` / `max_version`，改完重启服务生效。

两点提醒：官方文档的配套表只列到 vllm-ascend v0.11.0，现场是 v0.23，工具要装最新的 26.2.0 再试；采集开着时不要同时开 Torch Profiler。

---

## 4. x86 对照怎么做

### 4.1 为什么没有"x86 + 昇腾卡"

- vllm-ascend 的 CI runner 标签是 `linux-aarch64-a2b1b3`、`linux-aarch64-a3-800i`、`linux-aarch64-a5-4`，NPU 机器全是 aarch64；唯一的 amd64 runner 是 `linux-amd64-cpu-8-hk`，没有卡（已核实，main 的 `test_config.yaml`）。
- ModelArts 的 910B 规格是 `modelarts.bm.npu.arm.1snt9b1`，ARM 主机；x86 的 Ascend 规格只有 300I Pro。
- A2、A3 整机按官方规格就是鲲鹏 920。

所以"同一张卡、同一个模型、换 x86 主机"的公开对比不存在，自己找机器也不好找。

### 4.2 能做的：不依赖 NPU 的主机函数探针

图下发路径上纯 CPU 的工作（参数重绑定、元数据组装、长度数组更新）可以在任何机器上跑，不需要卡。这类测试给出的是"同一段主机代码在 920 上比 x86 慢多少"，正好是第 5 节数字缺口里的那一项。

| 探针 | 在哪 | x86 基线 | 现场 920 怎么跑 |
|---|---|---|---|
| 图任务参数绑定探针 | `.research/kunpeng920_pack/host_binding/probe.py` | 同目录 `x86_results.json`：x86_64，CPython 3.12.14，20 个任务 16 个字段，A / B1 / B2 为 47.2 / 42.1 / 12.4 µs | 整个目录拷过去，`python3 probe.py --rounds 11 --loops 200 --output local_results.json`。只用标准库，不需要 torch、CANN、vLLM |
| KV 池元数据探针 | main 的 `benchmarks/benchmark_kv_pool_metadata.py` | 无公开结果，要在 x86 上先跑一遍 | README 写明"不启动模型、不碰 NPU"，设 `VLLM_TARGET_DEVICE=empty` 即可。v0.23 没有这个文件，要从 main 取 |
| #23492 的长度数组微基准 | PR 描述里有代码 | 作者只给了 aarch64 的数（13.72 µs/请求） | 照 PR 里的写法在两边各跑一次 |

探针一有意义的前提是 x86 机器和 920 机器的 Python 版本接近。`x86_results.json` 用的是 3.12.14，现场先看 `python3 --version`，差得多就在 x86 上重跑一遍基线。

### 4.3 x86 机器从哪来

任何一台 x86 Linux 即可，不需要卡：公司内部机器，或者 GitHub Actions 的 `ubuntu-latest`（公开仓库免费）。把探针放进去跑一步，把结果文件提交回来。

---

## 5. GitCode 的情况

| 项 | 结论 | 依据 |
|---|---|---|
| 官方 vllm-ascend 仓库 | 没有 | `gitcode.com/Ascend/vllm-ascend`、`gitcode.com/ascend/vllm-ascend` 均 404。有文章这么写，是错的 |
| GitHub 镜像 | `gitcode.com/gh_mirrors/vl/vllm-ascend`，32 个 tag，自动同步 | 现场拉代码慢的话可以用它 |
| Ascend 组织 | 114 个仓库 | 和我们相关的只有 `msserviceprofiler`（profiling 工具）和 `pytorch`（torch_npu 源码，看每层更新的 C++ 实现时用） |
| 性能基线数据 | 没有独立的 | GitCode 上的文章都是转述 GitHub 的 issue 或博客 |

---

## 6. 公开算力

| 平台 | 规格 | 费用 | 能干什么 |
|---|---|---|---|
| GitCode Notebook | 1 × 910B，32 vCPU（ARM），64 GB | 限时免费 | 镜像是 CANN 8.0、torch 2.1 的老环境，大概率装不上 vllm-ascend 0.23。适合跑第 4 节的 CPU 探针，不适合跑全套基准（待验证） |
| ModelArts Notebook | `Ascend-snt9b.2xlarge.8` 或 `modelarts.bm.npu.arm.1snt9b1`（1 卡，24 vCPU，ARM） | 按小时 | 同上。规格是 ARM，主机应是鲲鹏 920，但没有写型号 |
| 鲲鹏云服务器（ECS） | 鲲鹏 920 通用型 | 按小时 | 只需要 920 的 CPU 数字时用，不需要卡 |

现场已经有机器，这些只在需要"另一台 920 交叉验证"时有用。

---

## 7. 建议的对比测试步骤

**第一步，当天可做：x86 对 920 的第一个比值。** 把 `host_binding/` 目录拷到现场，跑 `probe.py`，和 `x86_results.json` 对。不需要卡，十分钟。

**第二步，和公开基线对齐：CI 基线测试。** 在现场用第 1 节的服务端参数和测试参数跑 `vllm bench serve`，Qwen3-8B、TP1、单卡，看吞吐和 1514 tok/s 差多少。差得多就是环境问题（驱动、CANN、绑核），先解决再谈优化。这一步同时给出 v0.23 在现场机器上的 baseline。

**第三步，官方套件三项。** `run-performance-benchmarks.sh` 跑 Qwen3-8B 的延迟、吞吐、在线服务，结果按 `perf_result_template.md` 记下来，作为优化前后的对比尺。和 #776 只对量级。

**第四步，分环节计时。** Ascend PyTorch Profiler 抓 20 步 decode，MS Service Profiler 加 3 个点位抓全程。产出技术方案 S0 要的那张表：6 个环节在 920 上、并发 1 / 32 / 256 下的中位数和 P99。

前三步的产出是 baseline，第四步是拆解。每做一项优化，重复第二、三步看端到端，重复第四步看环节。

---

## 8. 还没确认的

- 现场 NPU 型号。CI 基线用的 A2 单卡是 910B3 64G 还是 910B4 32G 没有写明，这影响可比性。
- 现场能不能联网下模型和 ShareGPT。不能的话 CI 基线测试用随机数据集不受影响，官方套件的 `dummy` 权重也不受影响，只有 ShareGPT 要手工带进去。
- MS Service Profiler 26.2.0 对 vllm-ascend 0.23 的支持没有验证，官方文档的配套表停在 0.11。
- `benchmark_kv_pool_metadata.py` 依赖的模块在 v0.23 里是否存在没有查，它在 main 上是和 KV 传输的改动一起加的。
