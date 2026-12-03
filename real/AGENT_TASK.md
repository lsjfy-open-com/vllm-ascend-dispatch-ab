# 真机任务书：在有 NPU 的宿主机上把 vllm-ascend main 跑起来，并做 A 基线

> 读者是不能联网的内网 coding agent。照本文做。分两段：**第 A 段是外网操作员做的**（你做不了，只列出来让你知道全貌），**第 B 段是你做的**。
> 所有脚本只依赖 bash / python3 标准库 / docker。不 pip、不联网、不改宿主机配置。

> **测试模型（2026-12-03）：当前用 Qwen3-0.6B。** 原因是现场只有它一个能装进被占用的卡（每卡剩余约 2 GB）；下文命令里的 `Qwen3-4B` 路径在当前阶段换成 Qwen3-0.6B 的目录，4B 等卡空闲后再测。

> **状态（2026-12-02）：本任务暂停。** 外网暂时没有机器构建镜像，A 段做不了。
> 内网 agent 现在只做 **B 段第 0 步（摸底，只读）** 并交回文件，其余步骤等明确指令。第一版的测试在 `intranet/AGENT_TASK.md`。

## 0. 任务一句话

在这台有 NPU 的宿主机上：① 摸底并交回；② 等镜像和模型拷进来后，起容器、核对环境；③ 用**未改动的 vllm-ascend main** 跑一遍基线 bench，把结果交回。**全程不修改 vllm-ascend 的任何代码。**

## 1. 为什么有两台机器

| 机器 | 有没有 NPU | 做什么 | 仓库里的入口 |
|---|---|---|---|
| 测试服务器（openEuler 24.03 容器，无卡） | 无 | CPU 侧代理测试（A/B/B+ 主机 Python 开销） | `intranet/AGENT_TASK.md` |
| **NPU 宿主机**（本文） | 有 | 完整测试：真实 vllm-ascend + 真实 NPU + 真实模型 | 本文 |

这两台可以是同一台机器（鲲鹏 + Atlas 卡），也可以不是。

---

## A 段：外网操作员做的事（你不用做，但要核对产物）

1. 看 `real/IMAGE_PREP.md`，在外网构建 `vllm-ascend-dev:main-28e99314` 镜像，`docker save` 成 tar.gz。
2. 下载 Qwen3-4B 模型目录并打包。
3. 把两样东西连同校验文件、本仓库一起拷进内网，放到 NPU 宿主机上，并告诉你路径。

**你需要核对的产物：**

| 产物 | 核对命令 | 通过标准 |
|---|---|---|
| 镜像包 `*.tar.gz` + `.sha256` | `sha256sum -c <名字>.sha256` | `OK` |
| 模型目录 | `python3 -c "import json;c=json.load(open('<目录>/config.json'));print(c['num_hidden_layers'])"` | `36` |
| 本仓库 | `git log -1 --format=%H`（若是 git）；否则 `cat dispatch_ab_mock/source/SOURCES.json \| grep head_commit` | 以 `28e99314da8b` 开头 |

产物没到齐之前，只做 B 段第 0 步。

---

## B 段：你做的

在仓库根目录执行。需要 docker 权限（root 或 docker 组）。

### 第 0 步：摸底（现在就可以做；只读）

```bash
mkdir -p real/out
bash real/survey_npu_host.sh > real/out/npu_host_survey_$(hostname -s).txt 2>&1
```

**先把这个文件交回，然后等待。** 外网要根据它决定镜像架构、Dockerfile 变体、驱动版本是否够。不要猜，不要自己找镜像来试。

### 第 1 步：确认在哪台卡上测、用哪个 `HW`

从摸底输出里读：

| `npu-smi info` 的型号里有 | `HW=` |
|---|---|
| 910B（Atlas 800T/900/200T/300T/800I A2、200I A2） | `a2` |
| 310P（Atlas 300I Duo、200I Pro） | `310p` |
| 910_93 / A3 | `a3` |
| 950DT | `a5` |

同一台机器上有多张卡时，用一张空闲的（Health = OK、显存占用接近 0），`DEVICE` 填它的编号。记下 `npu-smi info` 的完整表。

### 第 2 步：加载镜像

```bash
cd <镜像包所在目录>
sha256sum -c vllm-ascend-dev_main-28e99314.tar.gz.sha256
gunzip -c vllm-ascend-dev_main-28e99314.tar.gz | docker load
docker images | grep vllm-ascend-dev
```

`docker load` 很慢（十几分钟很正常），等它。加载完 `docker images` 要能看到 `vllm-ascend-dev   main-28e99314`。

### 第 3 步：起容器并核对环境

```bash
HW=a2 IMAGE=vllm-ascend-dev:main-28e99314 DEVICE=0 MODELS=/path/to/models \
  bash real/run_container.sh python3 /ab/real/verify_env.py
```

（`HW`、`DEVICE`、`MODELS` 按第 1、2 步的实际情况改；`MODELS` 是包含 `Qwen3-4B/` 的**上一级**目录。）

把输出整段交回，逐项看结论：

| # | 项 | 不通过时 |
|---|---|---|
| 1 | 在容器内运行 | `docker run` 本身失败 → 看报错全文 |
| 2 | 四个核心包都已安装 | 镜像问题 → 交回 |
| 3 | 容器内能看到 NPU | 十有八九是设备没挂对或宿主机驱动不配套 → 交回 `docker run` 完整命令 + 报错 + 摸底文件。**不要去升驱动** |
| 4 | NPU 上能算（matmul） | 同上 |
| 5 | 是可编辑安装 | 镜像问题 → 交回 |
| 6 | 5 个被测文件与 harness 的 A 逐字节一致 | 用自建 `main-28e99314` 镜像时不通过 → 交回，说明镜像不是这个 commit；用官方发布版镜像时不通过是**预期内的**，在报告里注明版本 |
| 7 | AscendAttentionBackend 走 UpdatableGraph | 交回 |

全部通过（或只有第 6 项按预期不通过）才继续。

### 第 4 步：基线 bench（A，未改动的 main）

起服务（前台占一个终端，或用 `nohup`/第二个 shell）：

```bash
HW=a2 IMAGE=vllm-ascend-dev:main-28e99314 DEVICE=0 MODELS=/path/to/models \
  bash real/run_container.sh bash /ab/real/bench_serve.sh
```

服务要几分钟。另开一个终端进**同一个容器**跑客户端：

```bash
docker exec -it vllm-ascend-ab bash
# 容器内：
MODEL=/models/Qwen3-4B VARIANT=A bash /ab/real/bench_client.sh
```

客户端会先等服务就绪、预热，再跑并发 8 和 16 各 3 轮。最后打印汇总表。

### 第 4b 步：S0 分环节打点（A，不改 vllm-ascend 任何文件）

把服务停掉，用 `S0=1` 再起一次，其余参数不变，客户端也照跑：

```bash
# 容器内（服务端）
HW=a2 … bash real/run_container.sh bash -c 'S0=1 bash /ab/real/bench_serve.sh'
# 另一个 shell，容器内
MODEL=/models/Qwen3-4B VARIANT=A bash /ab/real/bench_client.sh
```

它经 `real/s0_tracer.py` 启动 `vllm serve`：在进程里给 6 个环节套 `perf_counter_ns()`（①②输入准备 ③元数据 build ④sync+replay ⑤resolve+update ⑥sampler，外加 `model.forward` 和整步），**每一步一行**写到 `/ab/real/out/s0_A_<时间>/s0_*.csv`，服务日志里每 100 步有一行 `[s0-tracer] steps …`。停服务时自动写 `.summary.md`（中位数 / P90 / P99 + 互斥拆分 + 按 token 数）；如果服务被 `kill -9`，CSV 仍在（每 100 步落盘一次），用下面命令补汇总：

```bash
python3 /ab/real/s0_tracer.py summarize /ab/real/out/s0_A_*/s0_*.csv
```

几个必须知道的点：
- **`summary.md` 开头的"挂上的钩子"**要列全 `prep, build, sync, replay, resolve, update, graph_call, sampler, forward, step`。"没挂上的"不为空就照抄进执行报告——对应的列是空的，其他列照常有效。
- ④ 的 `sync` 是等**上一步**设备算完，反映设备时间；主机侧"图下发"看 `replay + resolve + update`。
- 前 50 步标 `warm=1`，汇总默认剔除。
- 看每列的"覆盖步数"：是 `N/N` 才算全程覆盖。

### 第 4c 步：S1 绑节点（A，不改 vllm-ascend 任何文件）

用 vLLM 自带的 `--numa-bind-nodes` 把引擎进程和 worker 绑到 **NPU 所在的 NUMA 节点**（节点号取自摸底文件里每张卡的 `numa_node`，比如 3）：

```bash
NUMA_NODE=3 bash /ab/real/bench_serve.sh          # 容器里没有 numactl 会直接提示退出：照实写进报告，不要装包
```

客户端照跑。可以和 4b 叠加：`S0=1 NUMA_NODE=3 bash /ab/real/bench_serve.sh`，这样 S0 的各环节就有了"绑 vs 不绑"的对照。serve 日志里找 `Launching EngineCore subprocess … with numactl` 和 `Launching worker … with numactl` 两行贴进报告；如果看到 `numactl args … rejected; falling back` 或 `starting without NUMA binding`，说明没绑上，照实写。

### 第 5 步：收集并回传

容器内：

```bash
ls -lh /ab/real/out/
```

宿主机上（`real/out/` 因为挂载已经在宿主机仓库目录下）把整个 `real/out/` 打包：

```bash
tar czf real_out_$(hostname -s)_$(date +%Y%m%d_%H%M%S).tar.gz real/out
sha256sum real_out_*.tar.gz
```

交回这个 tar.gz 和 sha256。里面应该有：

| 文件 | 内容 |
|---|---|
| `npu_host_survey_*.txt` | 摸底 |
| `serve_A_*.log` | 服务端日志全文（含启动参数、图捕获信息、可能的告警、`[s0-tracer]` 行、numactl 行） |
| `s0_A_*/s0_*.csv`、`.summary.md`、`.summary.json` | S0 逐步打点与汇总（做了 4b 才有） |
| `bench_A_c8_r*.json` / `bench_A_c16_r*.json` | 每轮原始结果（vllm bench serve 的 JSON） |
| `bench_A_c*_r*.log` | 每轮客户端日志 |
| `agent_report_real.md` | 你写的执行报告（模板见下） |

执行报告模板 `real/out/agent_report_real.md`：

```markdown
# 真机执行报告
- 仓库 commit：
- 宿主机：<型号 / 架构 uname -m / CPU / 核数 / NUMA 节点数 / 内存 / 内核>
- NPU：<型号、数量、用的哪一张、显存、驱动版本、固件版本>
- 镜像：<名字:标签、来源（自建 main-28e99314 / 官方发布版）、sha256 是否校验通过>
- 模型：<目录、层数核对结果>
- docker run 完整命令：
- verify_env 结论：<逐项>
- bench：<把汇总表原样贴进来>
- 异常：<没有写"无"；有就写现象、报错原文、你做了什么>
- 未做的事：<比如第 3 步第 N 项不通过所以停在这里>
```

---

## 验收表（第 4 步的数字）

| # | 看什么 | 通过标准 |
|---|---|---|
| 1 | serve 日志 | 出现 `Application startup complete`；没有 `ERROR` 级别的 Ascend / CANN 报错 |
| 2 | 图模式 | serve 日志里能看到图捕获相关信息（关键词 `graph` / `capture` / `UpdatableGraph`）。要确认走的是 FULL 图，把含这些关键词的行贴进报告 |
| 3 | 完成数 | 每轮 `completed` = 64 |
| 4 | 重复性 | 同一并发下 3 轮的 TPOT 均值最大/最小之比 < 1.10；否则在报告里注明"机器可能不空闲"并附 `npu-smi info` |
| 5 | 并发关系 | 并发 16 的 TPOT 高于并发 8（decode batch 更大）；如果反过来，照常报告，不用解释 |
| 6 | S0 钩子（做了 4b） | `summary.md` 的"没挂上的"为空；`build_ns`、`sync_ns`、`replay_ns`、`update_ns` 的覆盖步数 = 全部步数 |
| 7 | S0 合理性（做了 4b） | `summary.md` 互斥拆分表里没有明显为负的段（个别 −几 µs 是中位数相减的误差，正常）；`step` 中位数 × 每 token 数与 bench 的 TPOT 量级相符（decode 步 TPOT ≈ step ÷ 请求数，差 2 倍以内都算相符） |
| 8 | 绑节点生效（做了 4c） | serve 日志有 `with numactl` 行；宿主机上 `cat /proc/<引擎进程 pid>/status | grep -E 'Cpus_allowed_list|Mems_allowed_list'` 是那个节点的核和内存 |

任一项不过：**不要调参数重跑到好看为止**。记下现象，交回。

## 故障对照

| 现象 | 原因 | 怎么办 |
|---|---|---|
| `docker load` 很慢 | 包大 | 等；超过 1 小时再看磁盘是否满 |
| `docker: Error response from daemon: ... /dev/davinci0` | 设备节点名不对或卡编号不对 | `ls /dev/davinci*` 贴进报告，交回 |
| `torch.npu.is_available()` 为 False | 宿主机驱动与 CANN 不配套、设备没挂进容器、`ASCEND_OPP_PATH` 没设 | 交回：`docker run` 完整命令、`npu-smi info`、容器内 `ls /usr/local/Ascend`、`echo $LD_LIBRARY_PATH` |
| `No module named vllm_ascend` | 镜像没装好或 python 环境不对 | 交回 |
| 服务启动 OOM / 显存不足 | 卡上有别人 | `npu-smi info` 贴报告；换一张空闲卡（改 `DEVICE`）；不要杀别人的进程 |
| `vllm bench serve` 报不认识参数 | 镜像里的 vLLM 版本不同 | `vllm bench serve --help` 贴报告，交回 |
| 测试中机器有其他负载 | — | 在报告里注明 loadavg 和 `npu-smi info`；继续跑但标明 |

## 禁止事项

1. 不改容器里的 `/vllm-workspace/vllm-ascend` 任何文件；不打补丁。
2. 不升级宿主机驱动 / 固件，不改内核参数、governor。
3. 不 `pip install`、不联网。
4. 不调 `bench_serve.sh` 里的启动参数；想试别的参数写进报告，由外网决定。
5. 不挑选、不修饰结果。

## 这一阶段刻意没做的事

- **B 的真机补丁**（我们的优化）：还没做成能打进 main 的补丁，仓库里没有。等 A 基线、S0、S1 的数字出来后，下一阶段提供。
- **S0 分环节打点**：已可用（第 4b 步，`real/s0_tracer.py`），不改被测代码。
- **S1 绑节点**：用 vLLM 自带的 `--numa-bind-nodes`（第 4c 步），不改代码。它依赖容器里有 `numactl`；没有就不做，照实报告。`run_container.sh` 的 `CPUS=`/`MEMS=` 是把整个容器限到一个节点的粗粒度替代，不要和 `NUMA_NODE` 同时用。
- **更细的绑核**（下发线程独占一核、避开中断核）：技术方案 §3 第 2 条，等 4c 的数字说明"绑到 NPU 节点"本身有没有收益再说。

收到下一阶段指令之前，做到第 5 步为止。
