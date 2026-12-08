# 开机预检（2026-12-08 14:26–14:32 +08）

两端都通了，无残留进程，NPU 显存基本空。以下为开机 10 分钟内的只读观测。

## 1 硬件与负载

| 项 | [K] 鲲鹏 920 | [X] x86 |
|---|---|---|
| CPU | 192 逻辑核，64 GiB RAM | 128 逻辑核 |
| NUMA | 8 节点 × 24 核；测量用 144–151 同属一个节点 | 未查 |
| 拓扑 | `physical_package_id` 全为 36；`core_id` 与 cpu 号一致（VM，无簇信息可用） | 未查 |
| THP | `[always] madvise never` | 未查 |
| cgroup | **v1**（无 `/sys/fs/cgroup/cpu.stat`，节流要看 `/sys/fs/cgroup/cpu/cpu.stat`） | 未查 |
| NPU | 910B2，65 536 MiB，已用 3 425 MiB，无进程 | 910B2C，65 536 MiB，已用 3 430 MiB，无进程 |
| `loadavg` | 11.1 / 10.8 / 11.0（192 核，≈6%） | 16.0 / 16.1 / 16.1（128 核，≈13%） |

判读：

- **P8「cgroup 限流」在 v1 上必须换路径**，原计划写的 `cpu.stat` 是 v2 路径，已改。
- **P7「簇/LLC」在本机拿不到有效信号**：`core_id == cpu 号`，说明是虚拟化后的拓扑，鲲鹏的 DSU 簇边界不可见。→ 绑核实验只剩「跨 NUMA 节点」这一个变量，价值下调。
- `loadavg` 11 看着高，但分母是 192 核；我们的预算仍是 144–151 这 8 核，邻居用别的核。

## 2 软件栈（两端完全相同）

| 组件 | 版本 |
|---|---|
| vLLM | 0.30.0 |
| vllm-ascend | 0.30.0（源码目录 `/vllm-workspace/vllm-ascend`） |
| torch | 2.10.0+cpu |
| torch_npu | 2.10.0.post7 |
| 系统解释器 [K] | 3.12.16，GCC 12.3.1，`CONFIG_ARGS=--enable-shared`（**stock，无 PGO**） |
| 系统解释器 [X] | 3.12.16，`CONFIG_ARGS='--enable-shared' LDFLAGS=-Wl,-rpath ...`（**stock，无 PGO**） |

**这条推翻了此前的一个悬而未决项**：x86 的 stock 解释器确实没带 PGO/LTO。
所以「两端都按部署态」的对比里，x86 那一侧本来就不含 PGO —— 之前 17.7% 的差距降幅是按"x86 不重编"算的，
现在有了直接证据（`CONFIG_ARGS` 只有 `--enable-shared`），这个口径可以定稿，不再是"待核实"。

## 3 竞争与残留

- 两端 `pgrep -af 'measured|series|chain-train'`：只有本轮自己的 `chain-train.sh`（[K]）。
- 自动起跑任务 `aut_2536cb06…` 已暂停（它每 10 分钟探一次登录，开机后会和手动启动撞车）。

## 4 本轮开机后的实际动作

| 时间 (+08) | 动作 | 状态 |
|---|---|---|
| 14:26 | 连通性 + NPU + 拓扑 + cgroup + 模型目录 | 完成 |
| 14:28 | 上传 E1 四脚本（`train-workload.py` / `build-train.sh` / `series-train.sh` / `chain-train.sh`） | 完成 |
| 14:29 | 启动 `chain-train.sh 6`（PID 1029），先编 `py-t-import` | **运行中** |
| 14:30 | B0 模型身份核对（两端 4B，A 级一致） | 完成，见 `identity.md` |
