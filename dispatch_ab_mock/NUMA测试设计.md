# NUMA 测试设计

> 这份文档回答三个问题：为什么这个测试要按 NUMA 来设计、具体怎么控制、结果怎么读。命令在最后一节。

## 1. 为什么按 NUMA 设计

**鲲鹏的拓扑**：鲲鹏 920 每路 CPU 内部是 4 个 DIE，每个 DIE 是一个 NUMA 节点（有自己的内存控制器），一路 4 个节点，两路 8 个。同路 DIE 之间走 SCCL，跨路走 HCL。节点距离在 `/sys/devices/system/node/nodeN/distance` 里，鲲鹏上是 `10 / 12 / 20 / 32` 这样的阶梯。950 的节点数以实测 `lscpu` 为准。

**CI 里的参照机器没有这个维度**：x86 EPYC runner 和 aarch64 Neoverse-N2 runner 都只有 1 个 NUMA 节点。所以"鲲鹏上主机 Python 比别的机器慢多少"里，有一部分可能不是 CPU 核慢，而是**内存/字节码不在本地节点**。这一部分只有在鲲鹏上、把放置方案分开测才能量出来，而它恰好是技术方案里 S1（绑核修正）的依据。

**只绑核 ≠ 内存本地**。之前的 harness 只用 `sched_setaffinity` 绑核。Linux 默认内存策略是 first-touch：一页内存在**第一次被写的时候**落在当时运行的那个核所在的节点。所以进程启动时分配的解释器堆、后来 import 进来的字节码，落在哪个节点取决于启动时调度器把它放哪——之后的"绑核"对它们无效。真实部署里 vllm-ascend 进程就是这么跑的：什么都不绑，工作集散在 8 个节点上。

## 2. 放置方案矩阵

每个方案 = （核在哪个节点）×（进程内存绑到哪个节点）。每个方案**单独起一个进程**，内存策略在任何大块分配之前生效。

| 类型 | 核 | 内存 | 回答什么 |
|---|---|---|---|
| `auto` | 不绑 | 不绑 | **现状**：什么都不做时的数字。它和最优本地的差就是 S1 在这段代码上的上限 |
| `local` | 节点 N 的第一个允许核 | 绑到 N | **本地基线**。每个节点跑一个，顺带暴露节点间不对称（某个节点上可能有别的负载） |
| `cpu_only` | 节点 N | 不绑 | 以前 harness 做到的程度。和 `local` 的差 = "启动时分配的工作集不在本地"的代价 |
| `same_socket` | 节点 N | 同路的节点 M | 同路跨节点的访存惩罚（SCCL） |
| `cross_socket` | 节点 N | 另一路的节点 K（两个方向） | 跨路惩罚（HCL） |

鲲鹏 920 两路 8 节点上是 1 + 8 + 1 + 2 + 2 = **14 个方案**。默认矩阵（8 个夹具、15 轮 × 200 步）每个方案 1–3 分钟，整轮 20–40 分钟。容器 cpuset 只给了部分核/内存节点时，`numa_plan.py` 只在允许范围内生成，能生成几个是几个，`numa_plan.txt` 里写明。

## 3. 控制了什么，没控制什么

**控制了**：
- 核：`sched_setaffinity` 到一个核。
- 内存：`set_mempolicy(MPOL_BIND, {N}, MPOL_F_STATIC_NODES)`，进程级、严格绑定。`MPOL_F_STATIC_NODES` 让节点号按物理编号解释，容器 cpuset 下也成立；绑到不允许的节点会直接报错，不会悄悄退化。
- 验证：`numa_policy.verify()` 在绑好之后分配 32 MB 大块 + 约 100 MB 小对象，逐页 touch，再用 `get_mempolicy(MPOL_F_NODE | MPOL_F_ADDR)` 查每一页实际所在节点。报告"NUMA"小节里的"新分配大块 xx% 在节点 N"就是这个结果。**不是 100% 就不要信那一行。**

**没控制**：
- 解释器启动（`python3` 到 `early_bind()` 之间）分配的十几 MB：编码表、site 等。它们不在目标节点。被测源码的字节码、夹具对象、计时循环的临时对象都在绑定之后分配，是受控的。
- 内核的自动 NUMA 平衡（`kernel.numa_balancing`）：只记录不改。显式 `MPOL_BIND` 的页内核不会自动迁移。
- 中断、其他进程、同一节点上的系统负载：靠 `local` 每节点一个来暴露，不靠控制。
- **真机才有的东西**：H2D 用的锁页内存落在哪（驱动分配，通常跟调用线程的节点）、NPU 挂在哪个 PCIe 节点。mock 里没有 H2D、没有 NPU，这两样不在此建模。真机的 S1 建议要加上"NPU 所在节点"这一维，`real/survey_npu_host.sh` 会采每张卡的 `numa_node`。

## 4. 结果怎么读

`numa_report.py` 出的"按类型汇总"表是主表。预判规则（先写下来，免得事后解释）：

| 看到 | 含义 |
|---|---|
| `same_socket` / `cross_socket` 比最优 `local` 贵 ≥ 5% | 这段代码对工作集位置敏感。S1 的"核 + 内存都绑到 NPU 节点"有实测支撑，且要给出具体数字 |
| 三者相差 < 2% | 工作集小、基本在 L1/L2 里，**NUMA 访存延迟不是这段代码的瓶颈**。S1 的收益（社区报告 TPOT 20.36 → 18.16 ms）就不该用"访存本地化"来解释，更可能来自避免线程在节点间迁移、避开负载重的核、靠近 NPU。这同样是有用的结论 |
| `auto` 明显慢于 `local`，但 `cpu_only` 接近 `local` | 收益主要来自"别让调度器乱跑"，内存绑不绑关系不大 |
| B 的节省比例在各方案间稳定（±3%） | B 的收益来自**少做事**（少解析、少建对象、少跨界），不是访存模式，和 NUMA 无关 |
| 某个节点的 `local` 明显偏慢 | 那个节点上有别的东西。看 `check_env.txt` 的 loadavg，在执行报告里注明 |

另外两条口径：
- 36 层 / 并发 8 和 16 在 CI 上差 < 1%，并发数不用多跑。
- `perf_ab.py --membind N` 可以补一条硬件计数器视角：跨节点主要体现为 `cache-misses` 上升，指令数不应变。perf 在容器里通常没权限，可选。

## 5. 和真机 S1 的衔接

mock 阶段量的是"主机 Python 这段代码在鲲鹏各节点上的本地 / 跨节点代价"。它给 S1 的输入是：

1. 如果跨节点代价可观：真机上必须同时绑核和绑内存，且绑到 **NPU 所在的节点**（`survey_npu_host.sh` 采到的 `numa_node`），不只是"绑一个空闲核"。
2. 如果跨节点代价可忽略：S1 的重点转向别处（避免迁移、避开中断所在的核、锁页内存本地化），绑到哪个节点不那么关键。

**真机上 S1 不用自己写绑核代码**：vLLM v0.34.0 自带 `--numa-bind-nodes N`（可选 `--numa-bind-cpus`），会给引擎进程和每个 worker 套 `numactl --cpunodebind=N --membind=N`（`vllm/utils/numa_utils.py`）。三个条件：

1. **Ascend 上自动探测不生效**——代码里写明只支持 CUDA/ROCm 平台，所以必须显式给 `--numa-bind-nodes <NPU 所在节点>`（节点号来自 `real/survey_npu_host.sh` 采的每张卡 `numa_node`）。
2. 容器里要有 `numactl`（没有就启动报错 `numactl is required for NUMA binding`），外网构建镜像时装上；Docker 里可能还要 `--cap-add SYS_NICE`。
3. 它会自动把多进程启动方式改成 spawn（扫描命令行里的 `--numa-bind*`）。

真机对照：`bash real/bench_serve.sh`（不绑，现状）对 `NUMA_NODE=N bash real/bench_serve.sh`，其余参数完全一样，重跑 `real/bench_client.sh`。这和 mock 里的 `auto` 对 `local` 是同一件事，只是真机上多了一维：NPU 挂在哪个节点、H2D 锁页内存落在哪。`run_container.sh` 的 `CPUS=`/`MEMS=` 把整个容器限到一个节点是更粗的替代，二选一，不要同时用。

## 6. 命令

```bash
# 一键（内网鲲鹏上）
bash intranet/run_numa.sh                      # 默认矩阵，14 个方案，20–40 分钟
ONLY="local cross_socket" bash intranet/run_numa.sh
MATRIX=full ROUNDS=10 bash intranet/run_numa.sh

# 分步
python3 intranet/numa_plan.py                  # 只看方案
cd dispatch_ab_mock
python3 run_ab.py --cpu 0   --membind 0  --placement-kind local          # 一个方案一个进程
python3 run_ab.py --cpu 0   --membind 1  --placement-kind same_socket
python3 run_ab.py --placement-kind auto                                   # 什么都不绑
python3 numa_report.py results/numa_runs --plan results/numa_plan.txt
python3 numa_policy.py --selftest                                        # 绑定与查页是否可用
```

产物：`results/numa_<主机>_<时间>.md`（对比报告）、`.json`（同内容的结构化版）、`numa_plan.txt`（方案与依据）、`numa_runs/`（每个方案的完整 `ab_*.json`，含逐轮原始值）。
