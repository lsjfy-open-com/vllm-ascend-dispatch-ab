# 现场竞争记录：Codex 已接管 ARM ISA 实验

- 快照时间：本地 `2026-12-08 01:16 (+08)` / 服务器 `2026-12-07T17:16Z`
- 机器：ARM `<鲲鹏主机>:32222`；x86 `<x86主机>:32222`
- 结论：**两台机器上的 ISA 实验已由 Codex 启动并在运行，我没有叠加任何构建、审计或压测。** 本目录只做只读快照。

---

## 1. 竞争证据

### 1.1 本地

| 项 | 值 | 证据 |
| --- | --- | --- |
| 进程 | `CodexCLI.app/Contents/MacOS/codex ... app-server` | 已核实（`ps`） |
| 本地落盘 | `research/.../evidence/live-20261208/isa/{build.sh,series.sh,serve.sh,measured.py,mapped.py,tiling.py}`，mtime 01:13–01:16 | 已核实 |
| 我的主文档 | `ARM指令层优化_筛选与现场执行方案.md`、`tools/isa/kp_isa_audit.sh` mtime 仍为 01:05–01:06，未被 Codex 改动 | 已核实 |

### 1.2 ARM（鲲鹏 920）

| 进程 | PID | 起始 | 状态（17:16:19） |
| --- | --- | --- | --- |
| `audit.sh` | — | 17:11:54 | **已完成**，输出 `audit/{summary.txt,verdict.txt,libs.csv,...}` |
| `build.sh` | 106835 | 17:14 | 正在编 `build-pgo` |
| `make -j10` + `lto1` | 114710 等 | 17:14 | LTO `-fprofile-generate` 阶段，多进程 ~99% CPU |
| `series.sh arm` | 114361 | 17:14 | 阻塞在 `while [ ! -s tuned.ready ]`，尚未开始测量 |
| `objdump libtorch_npu.so` | 132820 | 17:16 | Codex 的二次运行时 ELF 审计（`mapped.py`） |

- `base.ready` 存在：`Python 3.12.16 (main, Dec 7 2026, 17:14:19)`
- `results/` 为空；`build-pgo/` 正在跑；`tuned` 尚未开始
- NPU2 空闲：`AICore 0%`，`3461 / 65536 MB`
- 负载：`18.78 13.60 11.94`（主要是 LTO 编译）

### 1.3 x86

| 进程 | PID | 起始 | 状态（17:16:51） |
| --- | --- | --- | --- |
| `series.sh x86` | 101970 | 17:14 | 跑 `system` 对照 |
| `measured.py --rounds 8` | 107338 | 17:16 | 第 3 次 |
| `vllm serve` | 107339 | 17:16 | 端口 18881，TP=1，`FULL_DECODE_ONLY` |

- 17:18 复查：`system-1/2/3` 全部 `completed`，`measured.py` / `vllm` 已退出，**x86 序列结束**
- 原始结果已拷回：`competition-0116/x86_results/`（三组完整）
- 负载：`17.22 17.42 17.78`

---

## 2. P0 结果（Codex 已跑完，2026-12-07T17:11–17:14）

原始文件：`competition-0116/audit/`（`summary.txt`、`verdict.txt`、`libs.csv`、`openssl-sha256.txt`、`libs.scan.txt`）。

### 2.1 环境

| 项 | 值 | 证据 |
| --- | --- | --- |
| MIDR | `0x481fd010`（TaiShan v110） | 已核实 |
| 主机 CPU | `lscpu` 192 核，8 NUMA × 24；审计进程 `nproc=8`（亲和被限 8 核） | 已核实 |
| cgroup | `cfs_quota_us=1200000` → 12 核 | 已核实 |
| 页 / THP | 4 KB；`[always]` | 已核实 |
| `perf` | 不存在 | 已核实 |
| Python | 3.12.16，`--enable-shared`，`CFLAGS=-O3 -g -Wall` | 已核实 |
| HWCAP | `0x10917fff`：LSE(bit8)、SHA2(bit6) 均置位 | 已核实 |
| NPU | 910B2 物理卡 2，`npu-smi 26.1.1`，空闲 | 已核实 |

### 2.2 关键判读

| 观察 | 数值 | 结论 | 证据 |
| --- | --- | --- | --- |
| Python 是否 PGO | `CONFIG_ARGS` 只有 `--enable-shared` | **没有 PGO/LTO** → 建 `base/pgo/tuned` 三变体正确 | 已核实 |
| CPython 原子指令 | `python_atomics=none`；`libpython3.12.so` `lse=0 llsc=0` | **P1b（`-mno-outline-atomics` / `+lse`）在 CPython 上是空操作**，可直接判负 | 已核实 |
| SHA 硬件路径 | audit `1586.2 MiB/s`；`libcrypto` crypto 指令 8165/753 | **已走硬件**，SHA 项关闭 | 已核实 |
| SHA A/B | `OPENSSL_armcap=0` 时 101–115 MiB/s，正常 432–652 MiB/s；digest 全等 | 硬件路径约 4–6×，关闭 SHA 项 | 已核实（Codex `sha-ab.json`） |
| `libtorch_cpu.so` | `outline_calls=59135`（直接 `bl __aarch64_*` 调用点，不是符号提及）；`lse=24 llsc=66` | ATen 原子操作大量走运行时派发；**只有多实例竞争才可能值得重编** | 已核实 |
| `libtorch_npu.so` | `lse=12 llsc=24 outline=0` | 已内联，不动 | 已核实 |
| `libc.so.6` | `llsc=1972 lse=0` | glibc 纯 LL/SC；换 glibc 风险高，不做 | 已核实 |
| `-mtune=tsv110` 可用 | `mtune_tsv110=ok`、`march_v82a_lse=ok`、`lse_runtime=ok`、`mno_outline_atomics=ok` | 工具链支持；P1/P2 可做 | 已核实 |
| `-mtune` 是否改代码 | host tiling 单元 `stock.o` 与 `tuned.o` 反汇编 SHA 不同 | **代码确实变了**；是否更快未测 | 已核实（Codegen）/ 待验证（性能） |

### 2.3 对原方案的影响

1. **P1b 从“可选”改为“不做”**：CPython 的 `libpython3.12.so` 里没有原子指令，重编原子变体不会改变任何东西。outline atomics 的重心在 `libtorch_cpu.so`（59135 个调用点），不在解释器。
2. **SHA 项关闭**：OpenSSL 已在用 ARMv8 SHA 指令，掩码实验证明差 4–6×。
3. **P1 主落点不变**：现网 Python 无 PGO，`base/pgo/tuned` 是正确分支。
4. **torch 重编仍保持“条件做”**：59135 是第一个实测线索，但只在“多实例同 die 出现原子竞争”时才值得 2–4 小时构建。

---

## 3. 实验序列与进度

`series.sh` 的实际序列（已核实，来自服务器脚本）：

```
system 1
rep 1: base pgo tuned
rep 2: tuned pgo base
rep 3: base pgo tuned ; system 2
rep 4: tuned pgo base
rep 5: base pgo tuned
rep 6: tuned pgo base
system 3
```

- 每个 trial：`lock_cpu_budget 144 8`（绑 144–151，NUMA6 / NPU2 亲和区）+ `measured.py --rounds 8`（输入 64、输出 16、batch 1）
- 计 19 次 ARM + 3 次 x86
- 当前：ARM 卡在 `tuned.ready` 之前（`build-pgo` 的 LTO profile-generate）；x86 已完成 3/3（17:18）
- ETA（推算）：`pgo` 剩余 10–25 min，`tuned` 再 10–25 min，测量 19 × 1.5–2.5 min ≈ 30–50 min → **服务器 18:10–18:50 / 本地 02:10–02:50 左右结束**，共享机负载会拉长

---

## 4. x86 基线数字（已完成的两次 system）

来源：`x86_results/system-{1,2}/service-metrics.json`。固定负载：8 请求 × 64 in / 16 out，batch 1。

| run | ready_s | TTFT p50 (ms) | TPOT p50 (ms) | cpu_s / 128 tok | ms CPU / token |
| --- | --- | --- | --- | --- | --- |
| system-1 | 67.6 | 34.65（34.53–36.22） | 11.529 | 1.160 | 9.06 |
| system-2 | 56.8 | 34.67（34.44–35.43） | 11.531 | 1.150 | 8.98 |
| system-3 | 56.6 | 39.09（—） | 11.726 | 1.210 | 9.45 |

- 前两轮 TPOT 几乎一致（11.53 ms），TTFT 差 < 0.1 ms；**第三轮 TTFT 跳到 39.09 ms（+12.8%）、CPU/token +5%**。
- 这不是配置变化（同一个 `system` 解释器），更像是共享 x86 机上的邻居负载漂移；也说明**该基线的 run-to-run 噪声可达 10% 量级**，后续 A/B 必须按轮转 + 中位数比较，不能单轮下结论。
- 与 ARM 历史值（prefill 163/54 ms、decode 10.3–10.6 ms 每步）不是同一口径，不能直接横比；这里只作为 Codex 自己的 x86 对照。

---

## 5. 我没有做什么（防污染）

- 没有第二次运行 `kp_isa_audit.sh`（`objdump libtorch_cpu.so` 会抢 CPU，且 Codex 已在跑）。
- 没有启动 8123 端口服务；没有碰 18881。
- 没有编译 CPython、没有跑 A/B。
- 没有修改 `ARM指令层优化_筛选与现场执行方案.md`、`tools/isa/kp_isa_audit.sh`、查重版文档（mtime 保持 01:05–01:06）。
- 没有杀 Codex 的任何进程。

---

## 6. 接手条件（给下一轮）

满足任一条即可认为 Codex 的实验结束：

1. `results/*/completed` 出现 19 个（ARM）且 `series.sh arm` 进程退出；
2. 或 `tuned.ready` 存在但 `series.sh` 已不在 `ps` 中；
3. 或 Codex 主动停止。

接手后建议顺序：

1. 读 `results/<name>-<rep>/service-metrics.json`，按 6 次轮转算 TTFT p50、CPU/token、TPOT，检查 `correctness_digest`；
2. 先看 `base vs system` 是否 < 2%（确认复刻没跑偏），再看 `pgo/tuned vs base`；
3. P1b 已由 P0 判负，不再建原子变体；
4. 只补 Codex 没覆盖的：`tuned` 的独立 6 次若被共享负载污染，需要重跑；否则直接写报告。

---

## 7. 文件清单

```
competition-0116/
  COMPETITION.md                  # 本文件
  audit/                          # Codex 的 P0 原始输出（ARM）
  remote-scripts/                 # Codex 用的构建/测量脚本
  remote-tiling/                  # -mtune codegen 对比（stock.o/tuned.o/comparison.json）
  remote-state-arm.txt            # 17:16:19 进程/负载/目录快照
  remote-state-x86.txt            # 17:16:51 快照
  x86_results/                    # system-1/2/3 原始结果（3 进行中）
```
