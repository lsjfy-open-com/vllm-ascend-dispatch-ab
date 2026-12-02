# 真机镜像准备指南（给**外网**操作员；内网做不了这一步）

目标：产出一个能拷进内网的 `docker save` 包，里面是 **vllm-ascend main `28e99314da8b`** 的完整运行环境（CANN 用户态 + torch/torch-npu + vLLM + vllm-ascend，可编辑安装）。再加一个 Qwen3-4B 的模型目录。

本文所有版本号都来自 main `28e99314` 仓库里的 `Dockerfile*.openEuler`、`requirements.txt`、`csrc/version.info`（2026-12-02 核对），不是凭记忆写的。

## 0. 先拿到摸底结果再动手

内网 agent 跑 `real/survey_npu_host.sh` 后，你看三样东西，它们决定下面每一步怎么选：

| 看什么 | 在哪 | 决定 |
|---|---|---|
| NPU 型号 | `npu-smi info` 的 Name 列 | 用哪个 Dockerfile（下表） |
| **宿主机架构** | `机器架构` 那行 | 在哪种机器上 build：x86_64 还是 aarch64 |
| **驱动 / 固件版本** | `version.info`、`npu-smi info` | 宿主机驱动能不能配 CANN 9.3.0 的镜像（见第 4 节，这是最大的风险点） |

## 1. 版本栈（main `28e99314`）

| 组件 | 版本 | 出处 |
|---|---|---|
| 基础镜像 | `swr.cn-north-12.myhuaweicloud.com/atlas_inference/cann:9.3.0_20261201230000-<硬件>-openeuler24.03-py3.12` | `Dockerfile*.openEuler` 的 `FROM` |
| Python | 3.12 | 基础镜像 |
| vLLM | `v0.34.0`（`ARG VLLM_TAG`） | Dockerfile |
| torch / torch-npu | `2.10.0` / `2.10.0.post7` | `requirements.txt` |
| triton-ascend | `3.6.0.post2` | `requirements.txt` |
| transformers | `5.19.0` | `requirements.txt` |
| CANN 最低要求 | ≥ 9.1.0（镜像里是 9.3.0） | `csrc/version.info` |
| flash-linear-attention-npu | `26.11.0.dev20261126`（A2 / A3 / 950DT 需要，300I Duo 的 Dockerfile 不装） | Dockerfile |

| NPU 型号 | Dockerfile | 基础镜像后缀 `<硬件>` | SOC_VERSION |
|---|---|---|---|
| Atlas A2 系列（910B：800T/900/200T/300T/800I A2 等） | `Dockerfile.openEuler` | `910b` | `ascend910b1` |
| Atlas 300I Duo / Atlas 200I Pro | `Dockerfile.310p.openEuler` | `310p` | `ascend310p1` |
| Atlas A3 系列 | `Dockerfile.a3.openEuler` | `a3` | `ascend910_9391` |
| 950DT 系列（Atlas 850E / 650E / 850 / 650） | `Dockerfile.a5.openEuler` | `950` | `ascend950dt_9582` |

型号对不上就停下，把 `npu-smi info` 原文发回来。

## 2. 构建（在有 Docker 的外网机器上）

```bash
git clone https://github.com/vllm-project/vllm-ascend.git
cd vllm-ascend
git checkout 28e99314da8b                      # 必须钉死：harness 的 A 就是这个 commit

# A2 为例；其他硬件换 -f 和标签
docker build -t vllm-ascend-dev:main-28e99314 -f Dockerfile.openEuler .
```

要点：

- **架构必须和 NPU 宿主机一致。** 宿主机是鲲鹏（aarch64）就要 build aarch64 镜像：在一台 arm64 Linux 机器上 build，或在 Apple Silicon Mac 的 Docker Desktop 里 `docker build --platform linux/arm64 …`。x86 机器上 build 出来的镜像在鲲鹏上 `docker load` 能成功但跑不起来。
- 基础镜像在华为云镜像仓库，国内直连快；国外慢的话可能需要代理。
- 构建会编译 vllm-ascend 的自定义算子，耗时长（按小时计），CPU 和内存给足；不需要 NPU 卡。
- 如果 `FROM` 那一步报找不到 aarch64 的 manifest，说明这个基础镜像没有 arm64 版本——**停下来把报错发回来**，这是方案层面的问题，不是你能修的。

## 3. 导出、校验、拷入

```bash
docker save vllm-ascend-dev:main-28e99314 | gzip > vllm-ascend-dev_main-28e99314.tar.gz
sha256sum vllm-ascend-dev_main-28e99314.tar.gz > vllm-ascend-dev_main-28e99314.tar.gz.sha256
```

文件很大（数 GB 到十几 GB），用内网允许的方式（堡垒机、U 盘、内网镜像仓库）拷到 NPU 宿主机。内网侧：

```bash
sha256sum -c vllm-ascend-dev_main-28e99314.tar.gz.sha256 && gunzip -c vllm-ascend-dev_main-28e99314.tar.gz | docker load
docker images | grep vllm-ascend-dev
```

## 4. 模型：Qwen3-4B

**Qwen3 没有 3B 这个规格**（官方阵容是 0.6B / 1.7B / 4B / 8B / 14B / 32B；Qwen3-3B 在 Hugging Face 和 ModelScope 上都不存在）。"3B 级别"取 **Qwen3-4B**：36 层、32 个 Q 头 / 8 个 KV 头，和 harness 默认夹具（36 层）以及社区大部分 ⑤ 的数据（Qwen3-8B 也是 36 层）同深度，正好对得上。

外网下载（ModelScope 国内直连快；HF 需代理）：

```bash
pip install modelscope
modelscope download --model Qwen/Qwen3-4B --local_dir Qwen3-4B
# 或 huggingface-cli download Qwen/Qwen3-4B --local-dir Qwen3-4B
```

下载完看一眼 `Qwen3-4B/config.json` 的 `num_hidden_layers` 应为 36，然后打包拷入内网，放到 NPU 宿主机某个目录，起容器时 `MODELS=<该目录的上一级>` 挂到 `/models`。

模型在 bf16 下权重约 8–9 GB，加 4096 上下文的 KV cache，显存 ≥ 16 GB 的一张卡就够。

## 5. 驱动版本：最可能卡住的地方

容器里带的是 CANN **用户态**；**内核态驱动和固件在宿主机上**，容器带不进来。宿主机驱动版本必须满足 CANN 9.3.0 的配套要求，否则容器里 `import torch_npu` 或 `torch.npu.is_available()` 会失败。

- 版本配套表在华为昇腾社区 CANN 9.3.0 的版本发布说明里，本文不抄（抄错比不抄更糟）。
- 如果摸底显示宿主机驱动是给旧 CANN（比如 v0.23 时代）配的，那有两条路：**升宿主机驱动/固件**（运维动作，要停机，需要你们决定）；或者**退一档**——用官方预构建的发布版镜像（见第 6 节），先在发布版上把基线和 S0 打点做起来，B 补丁回头再对 main。
- 这一步不要让内网 agent 自行升级驱动。

## 6. 备选：官方预构建镜像（最快，但不是 main）

```bash
docker pull quay.io/ascend/vllm-ascend:<tag>-openeuler            # A2
docker pull quay.io/ascend/vllm-ascend:<tag>-310p-openeuler       # Atlas 300I Duo / 200I Pro
docker pull m.daocloud.io/quay.io/ascend/vllm-ascend:<tag>-openeuler   # 国内镜像加速
```

`<tag>` 是发布版本号（2026-12-02 看到的最新 tag：`v0.32.0rc1`、`v0.30.0`）。里面已经是装好的 vLLM + vllm-ascend，省掉第 2 节。代价：**它是发布版，不是 main**；`real/verify_env.py` 的"源码与 harness 的 A 一致"那一项必然不通过，这是预期内的。用它出的数据要标明版本。

## 7. 清单

拷进内网的东西：

| 文件 | 大小量级 | 校验 |
|---|---|---|
| `vllm-ascend-dev_main-28e99314.tar.gz` + `.sha256` | 数 GB–十几 GB | `sha256sum -c` |
| `Qwen3-4B/` 目录打包 | ~9 GB | 打包后 `sha256sum` |
| 本仓库（`git bundle` 或压缩包） | 很小 | `git log -1` 对 commit |
