# ARM 指令层优化：筛选、落点与现场执行方案

> 交接对象：在本机/鲲鹏测试机上执行实验的 Codex
> 关联文档：[鲲鹏 920 微架构特性与图编译/图下发新优化点（查重版）](鲲鹏920_微架构特性与图编译图下发新优化点_查重版.md) · [鲲鹏 920 主机侧占用与空等分析](鲲鹏920_主机侧占用与空等分析.md) · [暖启动与异步调度定稿](research/kunpeng-x86-inference/docs/live-optimization.md)
> 日期：2026-12-08
> 配套脚本：[tools/isa/kp_isa_audit.sh](tools/isa/kp_isa_audit.sh)

**一句话结论：** 鲲鹏 920 没有私有指令集，能用的是 ARMv8.2-A 的可选扩展和 `tsv110` 调度模型；这份负载的主机热点在 Python 解释器和 ACL 下发胶水，不在标量循环。因此“ARM 指令级优化”的落点不是 vllm-ascend 源码，而是 **CPython 重编（P1）**、**csrc 的 `-mtune=tsv110` 开关（P2）**、**依赖库 LSE/SHA 硬件路径审计（P0）**。预期收益集中在 prefill 首 token 和多实例密度，不在 decode TPOT。

> **给 Codex 的起始指令（可直接粘贴）：**
> 你负责在一台 4 路 × 48 核鲲鹏 920 + 2 张 910B2 的 openEuler 24.03 容器里执行这份方案。先读 §0、§5，跑 P0（§4.1）并填 §5.3 基线表；确认没有 §5.4 的阻塞项后，再做 P1（§4.2）的 CPython 构建和 A/B。P2/P3 等 P1 有结果再决定。每一步把命令、输出目录、异常写进 `/data/kp_isa_exp/report.md`。不要覆盖系统 Python，不要重编 CANN/驱动，不要杀别人的进程，不要做 §3.1 明确不做的事。遇到阻塞就停下并报告，不要猜。

---

## 0. 先看这里

### 0.1 筛选结果

| 优先级 | 动作 | 落点 | 预期收益 | 证据等级 | 做不做 |
| --- | --- | --- | --- | --- | --- |
| P0 | 审计 Python 构建参数、LSE/outline atomics、SHA 硬件路径、工具链 | 只读；`kp_isa_audit.sh` | 决定 P1/P2 是否值得做 | 已核实（本机微基准）/ 待验证（现场） | **先做，0.5 天** |
| P1 | 重编 CPython：PGO+LTO，再叠加 `-mtune=tsv110` | CPython 3.12.16，装到独立前缀 | 主机 Python 段快 3%–8%（推算） | 推算 | **做，1–2 天** |
| P1b | CPython 原子变体：`-mno-outline-atomics` 或 `-march=armv8.2-a+lse` | CPython 3.12.16 | 去掉原子 helper 调用；收益取决于 Python 原子操作占比 | 待验证 | 可选，P1 有信号再做 |
| P2 | csrc 增加 `-mtune=tsv110` 开关 | `csrc/cmake/dependencies.cmake` | 主机胶水 <1%（推算） | 推算 | **顺手做，0.5 天** |
| P3 | jemalloc / glibc 调优例程 | `LD_PRELOAD`，不改系统 | 待测 | 待验证 | 可选，0.5 天 |
| — | NEON 加速元数据 | vllm-ascend csrc | 实测仅 5.1%，绝对值 ns 级 | 已核实（本机） | **不做** |
| — | SVE / SME / BF16 / dotprod | — | SVE/SME 没有；BF16/dotprod 待逐项确认 | 已核实 / 待验证 | **不做**（CPU 侧不影响 NPU 采样） |
| — | CRC32 替换 SHA256 做缓存键 | vLLM core | 32 位碰撞风险 | 推算 | **不做** |
| — | 64 KB 页内核 | Linux 内核 | 潜力大但共享机不可验证 | 待验证 | **不做，只记录** |
| — | 全量重编 PyTorch / torch_npu | PyTorch / torch_npu | ATen 元数据段受益很小，成本 2–4 h + ABI 风险 | 推算 | **不做**，除非 P0 发现纯 LL/SC 且多实例有同步热点 |
| — | 进程内按 4 核簇绑核 | `cpu_binding.py` | 真实负载未测出收益 | 已核实（本机） | **不做**，别再包装成指令/微架构优化 |

### 0.2 执行顺序

1. **P0**：拿到现场数据，填 §5.3 基线表；用 §4.1 的判读表决定 P1 做几个变体。
2. **P1**：按 §4.2 建 `base` / `pgo` / `pgomtune` 三个解释器（现网已是 PGO 时只建 `base` 和 `pgomtune`），按 §6.5 的 A/B 协议测 TTFT、CPU/token、输出一致性。
3. **P2**：P1 有正信号再做；否则只记录编译选项生效，不投入。
4. **P3**：只在 P1/P2 收尾后有余量时做；无 ≥3% 信号就写负结果。

### 0.3 三条纪律

- **不要覆盖系统 Python。** 只用独立前缀 + `make altinstall`，不改 `/usr/bin/python3`，不卸载现网包。
- **不要用 TPOT 验收这批改动。** decode 设备时间已吃满，主机藏在设备后面；这批优化只对 prefill 首 token 和多实例密度有意义。TPOT 只检查“不退化”。
- **共享机必须交错。** 每配置至少 6 次独立进程，A/B/A/B 或轮转顺序；记录 `uptime`、cgroup 限流、邻居 PID。差异小于 3% 不下结论。

---

## 1. 边界：为什么改 CPython，而不是 vllm-ascend

用户的理解是对的：靠近指令和硬件架构的改动，应该落在 CPython、PyTorch/torch_npu 的 C++ 扩展构建、vllm-ascend 的 csrc 这些“下层”。但边界要再收紧一格：**真正闭源、改不了的是驱动和 CANN 运行时；能改的开源下层只有 CPython、PyTorch/torch_npu 的构建、vllm-ascend 的 csrc。** 这三处里 90% 的工作是构建配置，不是写汇编。

| 层 | 是否开源可改 | 本次是否动 | 理由 |
| --- | --- | --- | --- |
| CPython 解释器 | 能，重编 5–40 分钟，3.12.x ABI 兼容 | **动（P1）** | 主机热点是解释器本身：prefill 主机 Python self-time 约 70 ms，decode 每 token 21.3 ms CPU |
| vllm-ascend csrc | 能，但只影响 host tiling 和 pybind 胶水 | **动（P2）** | 设备 kernel 是 AscendC，编到 NPU；csrc 没有 host 热循环 |
| torch_npu | 开源可编，但要匹配 torch 2.10.0 + CANN 9.2.1 | 条件动 | 成本高；只有 P0 发现纯 LL/SC 且多实例同步热点才考虑 |
| PyTorch | 开源可编，2–4 小时 + ABI 风险 | 不动 | 热点是 Python 对象/调度，不是 ATen 标量循环 |
| glibc / 分配器 | 只能 `LD_PRELOAD` / 环境变量 | 可选（P3） | 和 4 KB 页、大堆、dTLB 同源，但收益待测 |
| CANN / 驱动 | 闭源 | 不动 | 只能审计版本和二进制，不能改 |
| Linux 内核 | 共享机不可动 | 不动 | 64 KB 页要重装内核，CANN/驱动兼容未知 |

**为什么“给 vllm-ascend 写 NEON/LSE 内核”没有热点可打：**

| 热点（64-token prefill，已核实） | 耗时 | 指令优化能否碰到 |
| --- | --- | --- |
| Python 自身（GDN core 65 ms、Triton 启动 21 ms、contiguous 8.4 ms 等） | 约 70 ms | 不能，是解释器和 Python 调用 |
| ACL/CANN 调用（1076 次下发 + 1488 次 copy） | 约 28 ms | 不能，在 CANN 二进制里 |
| 设备计算 | 约 33 ms | 不能，AscendC 编到 NPU，不是 ARM |

decode 更极端：每步只有 28 次图重放、下发约 0.2 ms，主机完全藏在设备后面。**所以指令层的工作只能是“让跑在上面的 Python 和 C++ 胶水编得更适合 tsv110”，以及“确认依赖库已经用上 LSE/SHA 硬件路径”。**

---

## 2. 鲲鹏 920 的指令/微架构牌

只列会影响决策的项；完整特性见查重版 §1。

| 能力 | 现场状态 | 对方案的影响 | 证据 |
| --- | --- | --- | --- |
| 架构基线 | ARMv8.2-A，TaiShan v110，MIDR `0x481fd010` | `-march=armv8.2-a` 可用；更高版本要逐项确认 | 已核实 |
| SVE / SVE2 | **不支持** | 所有 SVE 优化路径直接排除；不要编 `+sve` | 已核实 |
| LSE 原子（ARMv8.1） | 支持 | 只在有竞争时有用；本地 0.23 快照 csrc 0 处 `std::atomic`（0.30 现场复核） | 已核实（HWCAP/微基准） |
| GCC outline atomics | 基线 `-march=armv8-a` 下 GCC 10+ 一般默认用 outline atomics，运行时按 HWCAP 派发；实际要看二进制 | 依赖库可能已经在用 LSE，不能只看编译选项 | 已核实（编译器行为）/ 待审计（依赖库） |
| NEON / ASIMD | 支持 | 32 行元数据循环实测 581→552 ns（5.1%），绝对值 ns 级 | 已核实（本机微基准） |
| SHA1/SHA2/AES/PMULL | 硬件支持 | 是否走硬件要看 OpenSSL/hashlib；prefix cache 长 prompt 才可能值 1–2 ms | 已核实（HWCAP）/ 待验证（运行时） |
| CRC32 | 支持 | 不能拿来替换 SHA256 做缓存键，32 位碰撞不可接受 | 已核实（指令）/ 推算（风险） |
| BF16 / dotprod | 待逐项确认（可选扩展，以 HWCAP 为准） | CPU 侧 bf16 是软件模拟；采样在 NPU，不受影响 | 待验证 |
| 页大小 / TLB | 4 KB 页；L1 iTLB 32 项、BTB 64 项、L1i 64 KB | 4 KB 页只覆盖 128 KB 代码；这是约束，不是可改项 | 已核实 |
| THP | `always` | 大堆可用；P3 的 jemalloc 测试要记录 THP 状态 | 已核实 |
| 调频 / 空闲态 | 容器内无 cpufreq sysfs；DEMT 需 BIOS 核对 | 不做进程内调频；沿用查重版 §3.3 的部署核查 | 已核实 / 待验证 |

**一个容易误判的点：** `-mcpu=tsv110` 可能隐含 FP16 等可选扩展，而 `-mtune=tsv110` 只改调度、不改指令集。第一次一律用 `-mtune`；只有 `gcc -mcpu=tsv110 -Q --help=target` 和 HWCAP 都确认后，才考虑 `-mcpu`。也不要依赖 `-march=native`/`-mcpu=native`：GCC 12 不一定识别 `0x481fd010` 这个 MIDR，可能退回 generic；显式写 `tsv110` 更可控。

---

## 3. 筛选矩阵（为什么是这几个）

| 候选 | 落点层 | 预期 | 证据 | 决定 |
| --- | --- | --- | --- | --- |
| CPython PGO+LTO+`-mtune=tsv110` | CPython | Python 段快 3%–8% | 推算；PGO 对解释器有普遍收益，鲲鹏无本地复测 | **P1** |
| CPython 内联 LSE / 去 outline atomics | CPython | 去掉 helper 调用；收益待测 | 待验证；GIL 构建下 refcount 多为非原子 | **P1b 可选** |
| csrc `-mtune=tsv110` | vllm-ascend csrc | 主机胶水 <1% | 推算；只影响 host tiling/pybind | **P2** |
| LSE 审计 / 重编 | libgcc / torch / CANN | 单实例 0；多实例待验证 | 已核实：无竞争时 LSE 与 LL/SC 同为 85/203 ns | **P0 审计**，不盲编 |
| SHA2 硬件路径 | OpenSSL / hashlib | 已生效则 0；未生效长 prompt 省 1–2 ms | 待验证 | **P0 审计** |
| NEON 加速元数据 | vllm-ascend csrc / PyTorch | 5.1%，ns 级 | 已核实（本机 32 行循环 581.31→551.80 ns） | **不做** |
| SVE / SME / BF16 / dotprod | — | SVE/SME 无；BF16/dotprod 不影响 NPU 采样 | 已核实 / 待验证 | **不做** |
| CRC32 换缓存哈希 | vLLM core | 有碰撞风险 | 推算 | **不做** |
| glibc memcpy / jemalloc | glibc / jemalloc | 待测 | 待验证 | **P3 可选** |
| 64 KB 页内核 | Linux 内核 | 潜力大但不可验证 | 待验证 | **不做，记录** |
| PyTorch 全量重编 | PyTorch | ATen 元数据段受益很小 | 推算 | **不做** |
| torch_npu 重编 | torch_npu | 取决于 P0 结果 | 待验证 | **条件做** |
| 进程内按簇绑核 | `cpu_binding.py` | 真实负载无收益 | 已核实（本机，10.3–10.6 ms 无差异） | **不做** |

### 3.1 明确不做的理由

- **SVE/SME/AMX**：硬件没有；编了就是 SIGILL。
- **NEON 元数据**：实测 32 行 strided metadata 循环只快 5.1%（581→552 ns），相对毫秒级 metadata 可忽略；而且主机大头是 Python 调用，不是这个循环。
- **`-mcpu=tsv110` 全量重编**：可能引入硬件不支持的指令，收益却只在胶水层；先用 `-mtune`。
- **CRC32 替换 SHA256**：32 位哈希在万级 block 就有不可接受的碰撞概率，属于正确性风险。
- **进程内按簇绑核**：已实测无收益；真正有信号的是“别的进程在同 die 读内存会让本核延迟 +30%”，那是部署隔离问题，不是指令问题。

### 3.2 查重与新颖性

查重范围同查重版：GitHub 搜索 + 本地已有文档，不是穷举；“没找到”只代表本次查重没有命中，不代表不存在。

| 项 | 社区/已有文档是否做过 | 本文新增的是什么 |
| --- | --- | --- |
| CPython PGO+LTO | 提过概念（#815 的 “Compiler Optimization: python/pytorch”、旧版调优文档），没有鲲鹏 920 + vLLM 的完整 A/B | 精确构建配方、固定负载、输出摘要校验、6 次轮转、TTFT/CPU/token/密度四个口径 |
| CPython `-mtune=tsv110` | 没找到 | 显式 tsv110 调度 + 与 PGO 解耦的变体 |
| CPython `-mno-outline-atomics` / `+lse` | 没找到 | 把“原子指令选择”落到解释器构建上，并给出 SIGILL 边界 |
| csrc `-mtune=tsv110` | 没找到 | 一个带开关的 CMake 补丁，只影响 host tiling/pybind |
| LSE/SHA 二进制审计 | 已有文档只提“要看 CANN 内部实现”，没有审计脚本 | 可复现的 `objdump` 计数 + 判读表 + 现场脚本 |
| NEON 元数据 | 已有文档未量化 | 本机实测 5.1%，作为负结果收口 |
| SVE/SME/BF16/dotprod | 无人做（SVE/SME 硬件没有；BF16/dotprod 待确认） | 明确排除，避免无效尝试 |

结论：**真正“别人没做过”且可落地的是 `-mtune=tsv110` 的 CPython/csrc 构建，以及 CPython 的 outline atomics/LSE 变体；PGO 本身不是新概念，新的是把它在鲲鹏 920 + vLLM 上按可复现口径验收。**

---

## 4. 落点与改动

### 4.0 落点清单

| 落点 | 具体位置 | 产物 |
| --- | --- | --- |
| CPython | `/data/kp_isa_exp/src/Python-3.12.16-{base,pgo,pgomtune}`；安装到 `/data/kp_isa_exp/py/*` | 三个独立解释器；`logs/*-{configure,build,install}.log` |
| vllm-ascend csrc | `csrc/cmake/dependencies.cmake`（`-mtune` 开关）；`setup.py`（把 `VLLM_ASCEND_TUNE_KUNPENG` 传给 CMake） | 一个实验补丁；`compile_commands.json` 里能看到 `-mtune=tsv110` |
| 依赖库审计 | 不改代码；`tools/isa/kp_isa_audit.sh` | `summary.txt`、`libs.csv`、`verdict.txt` |
| 实验证据 | `/data/kp_isa_exp/results/<run>/` | `service-metrics.json`、`requests.jsonl`、`server.log`、`env.txt` |
| 私仓 | `vllm-ascend-dispatch-ab` 的 `isa/`（新目录） | 脚本、补丁、脱敏后的 CSV/JSON、报告 |

### 4.1 P0：只读审计（0.5 天）

配套脚本 `tools/isa/kp_isa_audit.sh` 是独立的 bash 脚本，只读，默认把结果写到 `/data/kp_isa_exp/audit/<timestamp>/`。它做这些事：

1. 主机/CPU/页大小/THP/cgroup 配额/负载。
2. HWCAP、MIDR、`lscpu`。
3. Python 的 `CONFIG_ARGS`/`CFLAGS`/`LDLIBRARY`、`hashlib.sha256` 实现。
4. `hashlib` SHA256 吞吐 + `openssl speed -evp sha256`。
5. glibc/hwcaps、`libgcc_s` 的 outline atomics 符号。
6. GCC/objdump/cmake/make 版本，`-mtune=tsv110` 是否可用。
7. NPU、端口、正在跑的 vLLM/EngineCore 进程。
8. 对 `libtorch_npu`、`libascendcl`、`libhccl`、`libascend_hal`、`libcrypto`、`libgcc_s`、`libpython` 做 `objdump` 静态指令计数：LSE、LL/SC、crypto、outline helper。
9. 生成 `summary.txt`、`libs.csv`、`verdict.txt`。

**在服务器上跑：**

```bash
mkdir -p /data/kp_isa_exp/{tools,audit,logs,results,tmp}
# 把本仓库的 tools/isa/kp_isa_audit.sh 放到 /data/kp_isa_exp/tools/
bash /data/kp_isa_exp/tools/kp_isa_audit.sh /data/kp_isa_exp/audit/$(date +%Y%m%d_%H%M%S)
```

大库默认跳过（>600 MB）。确认磁盘和时间后，可以只对大库补扫：

```bash
FULL=1 MAX_LIBS=6 bash /data/kp_isa_exp/tools/kp_isa_audit.sh /data/kp_isa_exp/audit/full
```

**判读表：**

| 观测 | 含义 | 下一步 |
| --- | --- | --- |
| `CONFIG_ARGS` 含 `--enable-optimizations` | 现网 Python 已是 PGO | P1 只测 `-mtune`/LTO 增量，门槛降到 2%；不要重复造 PGO |
| `CONFIG_ARGS` 不含 | 有 PGO 空间 | 按 §4.2 建 3 个变体 |
| `libtorch_npu` 的 `outline_calls > 0` | 运行时按 HWCAP 派发 LSE | 关闭“重编 LSE”项，只记录 |
| `lse_insn > 0` 且 `outline_calls = 0` | 静态 LSE | 关闭该项 |
| `llsc_insn` 占优且 `outline_calls = 0` | 纯 LL/SC | 只有多实例同步热点才考虑重编 |
| Python 二进制 `outline_calls > 0` | CPython 的原子操作走 outline helper | 可加 P1b：`-mno-outline-atomics` 或 `-march=armv8.2-a+lse` |
| Python 二进制 `lse_insn > 0` | CPython 已内联 LSE | 不加 P1b |
| `sha256_MiBps` > 500 | 硬件路径大概率生效 | 关闭 SHA 项 |
| `sha256_MiBps` < 300 | 可能是软件路径 | 查 `_hashlib`/OpenSSL；只在长 prompt + prefix cache 下继续 |
| `objdump=absent` | 静态审计不可做 | 装 binutils；装不上就只做端到端，记录限制 |
| `perf=absent` | 前端计数器不可做 | 跳过查重版 §3.5 的 `perf stat` 步骤，直接做 P1 端到端 A/B |

> SHA 的 500 MiB/s 阈值是经验值（推算），不是硬判据；以 `_hashlib` 是否走 OpenSSL、以及长 prompt 实测为准。若 `python_shared=yes`，`python_atomics` 可能只统计到瘦可执行文件；原子指令看 `libs.csv` 里 `libpython3.12.so` 那一行。

**手工兜底（脚本跑不动时）：**

```bash
python3 -c "import sysconfig;print(sysconfig.get_config_var('CONFIG_ARGS'))"
LD_SHOW_AUXV=1 /bin/true | grep -E 'AT_HWCAP|AT_PLATFORM'
objdump -d --no-show-raw-insn /path/libtorch_npu.so | \
  grep -cE '\b(ldadd|ldset|swp|cas|ldaxr|stlxr)\b'
objdump -T "$(gcc -print-file-name=libgcc_s.so.1)" | grep -c __aarch64_ldadd
```

### 4.2 P1：重编 CPython（1–2 天）

#### 4.2.1 先分支

```bash
python3 - <<'PY'
import sysconfig
print(sysconfig.get_config_var("CONFIG_ARGS"))
print(sysconfig.get_config_var("LDLIBRARY"))
print(sysconfig.get_config_var("LIBDIR"))
PY
```

- 如果已有 `--enable-optimizations`：建 **2 个**变体，`base`（现网复刻）和 `base+mtune`；如果还没有 `--with-lto`，再加一个 `base+lto`。
- 如果没有：建 **3 个**变体，`base`（现网复刻）、`pgo`（`--enable-optimizations --with-lto`）、`pgomtune`（再加 `-mtune=tsv110`）。

`base` 的作用是控制构建差异，不是“现网绝对基线”。如果现网 Python 来自发行版包或 conda，发行版补丁/构建脚本可能复刻不全；这时结论看 `pgo`/`pgomtune` 相对 `base` 的差值，同时用现网解释器另跑一组 `system` 作外部对照。如果 `base` 与 `system` 的 TTFT 差超过 2%，先查 flags/补丁，不要急着解释 PGO 收益。

#### 4.2.2 准备

```bash
export BASE=/data/kp_isa_exp
export TMPDIR=$BASE/tmp
mkdir -p $BASE/{src,py,logs,results,tmp,cache}
df -h $BASE          # 至少 20 GB 空闲
gcc --version | head -1
make --version | head -1
```

下面命令里用到的变量，先按现场值填好（不要留着尖括号占位符直接跑）：

```bash
export MODEL=/path/to/Qwen3.5-4B       # 现网模型路径
export NAME=Qwen3.5-4B                 # /v1/models 里的 id
export ARGS=""                         # 从 CONFIG_ARGS 复制，删掉 --prefix
export BASE_CFLAGS=""                  # 审计输出的 CFLAGS；非空时 base 也带上
export SERVE_ARGS=""                   # 从 serve.sh 复制，去掉 --model/--served-model-name/--port
```

源码版本必须与现网一致（现场是 Python 3.12.16）。有网：

```bash
cd $BASE/src
curl -LO https://www.python.org/ftp/python/3.12.16/Python-3.12.16.tgz
tar -xzf Python-3.12.16.tgz
```

无网：先在 `/data`、`/root`、`/opt` 找现成 tarball 或源码树；找不到就停 P1，只交 P0 结果，不要用别的 3.12.x 版本硬替。

编译依赖（openEuler，有网时）：

```bash
dnf install -y gcc gcc-c++ make binutils \
  openssl-devel zlib-devel libffi-devel bzip2-devel xz-devel \
  sqlite-devel readline-devel uuid-devel
```

没有 root/无网时，至少确认这些头文件存在：

```bash
for h in /usr/include/openssl/ssl.h /usr/include/zlib.h /usr/include/ffi.h \
         /usr/include/bzlib.h /usr/include/lzma.h /usr/include/sqlite3.h; do
  [ -f "$h" ] && echo "ok $h" || echo "missing $h"
done
```

`hashlib`/`ssl` 是硬需求；缺了就不要继续，否则测出来的 Python 不可用。

#### 4.2.3 三个变体的构建

每个变体用独立源码副本，避免 `make distclean` 污染：

```bash
cd $BASE/src
for v in base pgo pgomtune; do
  cp -a Python-3.12.16 Python-3.12.16-$v
done
```

> 如果按 §4.2.1 只建两个变体（现网已是 PGO），跳过 `pgo`，只建 `base` 和 `pgomtune`；`pgomtune` 的 `CFLAGS` 仍然加 `-mtune=tsv110`。

> `$ARGS` 是从 `CONFIG_ARGS` 复制来的现网参数：保留 `--enable-shared`、`--with-openssl`、`--enable-ipv6` 等；**删掉 `--prefix`**，换成下面的独立前缀；**不要重复** `--enable-optimizations`/`--with-lto`（如果现网已有，按 4.2.1 的分支只建两个变体）。
>
> 如果审计输出的 `CFLAGS` 非空（发行版/conda 常见），`base` 也要带上同样的 `CFLAGS`，否则“现网复刻”不成立；`pgo`/`pgomtune` 再用 `-O3` 和 `-mtune=tsv110` 覆盖。

**base（现网复刻）：**

```bash
cd $BASE/src/Python-3.12.16-base
CFLAGS="$BASE_CFLAGS" ./configure --prefix=$BASE/py/base --with-ensurepip=install $ARGS \
  > $BASE/logs/base-configure.log 2>&1
make -j8 > $BASE/logs/base-build.log 2>&1
make altinstall > $BASE/logs/base-install.log 2>&1
```

**pgo（PGO+LTO）：**

```bash
cd $BASE/src/Python-3.12.16-pgo
CFLAGS="-O3" ./configure --prefix=$BASE/py/pgo --enable-optimizations --with-lto \
  --with-ensurepip=install $ARGS > $BASE/logs/pgo-configure.log 2>&1
make -j8 > $BASE/logs/pgo-build.log 2>&1
make altinstall > $BASE/logs/pgo-install.log 2>&1
```

**pgomtune（PGO+LTO+tsv110）：**

```bash
cd $BASE/src/Python-3.12.16-pgomtune
CFLAGS="-O3 -mtune=tsv110" ./configure --prefix=$BASE/py/pgomtune \
  --enable-optimizations --with-lto --with-ensurepip=install $ARGS \
  > $BASE/logs/pgomtune-configure.log 2>&1
make -j8 > $BASE/logs/pgomtune-build.log 2>&1
make altinstall > $BASE/logs/pgomtune-install.log 2>&1
```

构建时间：PGO 训练 + LTO 链接，每个变体约 15–40 分钟（8 核，共享机邻居多时更久）。三个变体串行做，记录每次构建前后的 `uptime` 和 `cpu.stat`；不要在邻居高峰时开 `-j24`。如果 LTO 链接阶段内存不足，先降到 `-j4`；仍然 OOM 就只对链接步骤用 `-j1`，不要关掉 `--with-lto` 来做“假 LTO”对比。

#### 4.2.4 验证

```bash
for v in base pgo pgomtune; do
  echo "== $v"
  $BASE/py/$v/bin/python3.12 - <<'PY'
import sys, sysconfig
print(sys.version.replace("\n", " "))
print("CONFIG_ARGS:", sysconfig.get_config_var("CONFIG_ARGS"))
print("CFLAGS:", sysconfig.get_config_var("CFLAGS"))
PY
done
```

必须确认：

- `pgomtune` 的 `CFLAGS` 里有 `-mtune=tsv110`。
- `pgo`/`pgomtune` 的 `CONFIG_ARGS` 里有 `--enable-optimizations` 和 `--with-lto`。
- 三个解释器都能导入现网包（torch / torch_npu / vllm）：

```bash
for v in base pgo pgomtune; do
  $BASE/py/$v/bin/python3.12 -c \
    "import torch, torch_npu, vllm; print('$v', torch.__version__, torch_npu.__version__, vllm.__version__)"
done
```

如果导入失败：

- 现网是 `--enable-shared`：设置 `LD_LIBRARY_PATH=$BASE/py/$v/lib` 再试。
- 现网是 conda/venv：不要重装 torch；用 `PYTHONPATH` 指向现网 site-packages：

```bash
SITE=$(python3 -c "import site; print(site.getsitepackages()[0])")
PYTHONPATH=$SITE $BASE/py/pgomtune/bin/python3.12 -c "import torch, torch_npu; print('ok')"
```

#### 4.2.4b 可选：outline atomics / LSE 变体（P1b）

如果 P0 显示 Python 二进制里有 `__aarch64_ldadd` 的 outline 调用，说明每次原子操作可能先走 helper（运行时按 HWCAP 派发）。这是最直接的 ARM 指令集实验，但 GIL 构建下 refcount 多数是非原子自增，收益可能很小（推算）。只在前面的 P1 有余量时做，二选一或都做：

| 变体 | CFLAGS | 含义 | 注意 |
| --- | --- | --- | --- |
| `pgomtune-nooutline` | `-O3 -mtune=tsv110 -mno-outline-atomics` | 内联 LL/SC，去掉 helper 调用 | 可移植，不要求 LSE |
| `pgomtune-lse` | `-O3 -march=armv8.2-a+lse -mtune=tsv110` | 内联 LSE | 只在本机用，不要分发到非 LSE 机器 |

构建方式同 §4.2.3，只改 `CFLAGS`，前缀改成 `/data/kp_isa_exp/py/pgomtune-nooutline` 或 `.../pgomtune-lse`。先确认编译器接受：

```bash
gcc -march=armv8.2-a+lse -c -x c /dev/null -o /dev/null && echo lse_ok
gcc -mno-outline-atomics -c -x c /dev/null -o /dev/null && echo nooutline_ok
```

验收门槛：相对 `pgomtune` 的 TTFT 或 CPU/token 改善 ≥2%，输出全等；否则写负结果，不推广。**不要把 `pgomtune-lse` 当成通用构建**：没有 LSE 的 ARM 机器会 SIGILL。

#### 4.2.5 启动方式（关键）

**不要用 `vllm` 这个 console script**：它的 shebang 指向系统 Python。必须用新解释器跑模块：

```bash
export ASCEND_RT_VISIBLE_DEVICES=0
export VLLM_CACHE_ROOT=$BASE/cache/warm
$BASE/py/pgomtune/bin/python3.12 -m vllm.entrypoints.openai.api_server \
  --model "$MODEL" --served-model-name "$NAME" --port 8123 $SERVE_ARGS
```

从 `/root/kbench/serve.sh` 复制完整参数（`--tensor-parallel-size`、`--max-model-len`、`--gpu-memory-utilization`、`--compilation-config` 等），只替换入口。启动后先确认 `/v1/models` 里的 `id` 就是 `$NAME`。

缓存：三个变体共用同一份暖缓存，避免把图编译时间混进 TTFT。每个变体先跑一次 warmup（服务启动 + 一次请求），确认日志里没有 recompile/backend miss，再进入测量。若缓存键包含 Python 路径导致 miss，记录并统一“先 warm 一次再测”的口径。

#### 4.2.6 测量

优先复用现有工具 `research/kunpeng-x86-inference/tools/service_trial.py`：它已经实现固定 token-id 负载、TTFT/TPOT、进程树 CPU、输出摘要。在本地仓库把文件传到服务器（或手动上传）：

```bash
scp research/kunpeng-x86-inference/tools/service_trial.py \
  <user>@<host>:/data/kp_isa_exp/tools/
```

单实例、batch 1、8 请求（与 live05 口径一致）：

```bash
export BENCH_TRIAL_DIR=$BASE/results/$(date +%Y%m%d_%H%M%S)_pgomtune
mkdir -p "$BENCH_TRIAL_DIR"
python3 $BASE/tools/service_trial.py \
  --port 8123 --model-name "$NAME" \
  --batch 1 --rounds 8 --input-len 64 --output-len 16 \
  -- $BASE/py/pgomtune/bin/python3.12 -m vllm.entrypoints.openai.api_server \
     --model "$MODEL" --served-model-name "$NAME" --port 8123 $SERVE_ARGS
```

`service_trial.py` 会拒绝已占用端口，并在结束时清理自己启动的进程组；不要手动 `pkill -f vllm`。

每次跑完保存：

```bash
{ date -Is; uptime; cat /proc/loadavg; cat /sys/fs/cgroup/cpu.stat; \
  pgrep -af 'vllm|EngineCor' || true; npu-smi info | head -20; } \
  > "$BENCH_TRIAL_DIR/env.txt"
```

#### 4.2.7 P1 验收

| 指标 | 门槛 | 说明 |
| --- | --- | --- |
| TTFT p50 | 比 `base` 改善 ≥3% | 6 次独立进程的中位数；至少 5 次方向一致 |
| CPU/token | 比 `base` 改善 ≥3% | `service-metrics.json` 的 `cpu_s / output_tokens` |
| TPOT p50 | 退化 ≤2% | 主机优化不应影响 TPOT；退化就拒绝 |
| 输出 | token id 摘要完全一致 | `correctness_digest` 必须相同 |
| 1%–3% | 不下结论 | 再补 6 次；仍在这个区间就写“未测出” |

预期（推算）：prefill 主机 Python 段 70 ms 里省 2–5.6 ms；decode 每 token 省 0.6–1.7 ms CPU，多实例密度 +3%–8%。**不承诺 TPOT 变化。**

注意口径：CPython 的 `--enable-optimizations` 跑的是它自己的 PGO 训练集，不是 vLLM 负载；3%–8% 是解释器的通用收益，不是“为 Qwen3.5 定制”。要把 PGO 做到 vLLM 负载上，需要手工 `-fprofile-generate` → 跑一次真实请求 → `-fprofile-use` 重编，本轮不做，避免把构建复杂度和收益混在一起。

### 4.3 P2：csrc `-mtune=tsv110`（0.5 天）

#### 4.3.1 补丁

在 `csrc/cmake/dependencies.cmake` 里，`set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} ${OPS_TRANSFORMER_CXX_FLAGS}")` 之前插入：

```cmake
if(CMAKE_SYSTEM_PROCESSOR MATCHES "aarch64|arm64")
  option(VLLM_ASCEND_TUNE_KUNPENG "Tune host-side C++ for Kunpeng 920 (tsv110)" OFF)
  if(VLLM_ASCEND_TUNE_KUNPENG)
    include(CheckCXXCompilerFlag)
    check_cxx_compiler_flag("-mtune=tsv110" VLLM_ASCEND_CC_HAS_TSV110)
    if(VLLM_ASCEND_CC_HAS_TSV110)
      string(APPEND OPS_TRANSFORMER_CXX_FLAGS " -mtune=tsv110")
      message(STATUS "Kunpeng: host C++ tuned for tsv110")
    endif()
  endif()
endif()
```

#### 4.3.2 让 setup.py 传开关

`setup.py` 目前不透传 `CMAKE_ARGS`。实验分支在 `cmake_args += [source_dir]` 之前加：

```python
if os.getenv("VLLM_ASCEND_TUNE_KUNPENG") == "1":
    cmake_args += ["-DVLLM_ASCEND_TUNE_KUNPENG=ON"]
```

然后重编：

```bash
cd /path/to/vllm-ascend
VLLM_ASCEND_TUNE_KUNPENG=1 pip install -e . --no-build-isolation --no-deps
```

#### 4.3.3 验证与验收

```bash
python3 - <<'PY'
import glob, json
for f in glob.glob("build/**/compile_commands.json", recursive=True):
    rows = json.load(open(f))
    hit = sum("-mtune=tsv110" in r.get("command", "") for r in rows)
    print(f, hit, "/", len(rows))
PY
```

`hit` 必须大于 0。P2 的影响面只有 host tiling 和 pybind 胶水，预期 <1%；**不作为独立收益项**。要求：TTFT 不退化、输出一致；如果 prefill host self-time（pstats）没有 ≥2% 改善，就记录“已生效、无显著收益”，不要为它继续投入。

### 4.4 P3：jemalloc / glibc（可选，0.5 天）

只做实验，不改系统：

```bash
ldconfig -p | grep jemalloc || echo "jemalloc absent"
# 有的话：
LD_PRELOAD=/usr/lib64/libjemalloc.so.2 \
MALLOC_CONF="background_thread:true,metadata_thp:auto" \
  <启动命令>
```

对比 RSS、CPU/token、TTFT。门槛 ≥3%；没有就写负结果。不要自己写 memcpy，也不要把 `MALLOC_CONF` 写进生产脚本。

### 4.5 条件项：torch_npu / PyTorch 重编（默认不做）

只有 P0 的静态审计 + 多实例实验同时满足下面两条，才考虑：

1. `libtorch_npu.so` 或 `libtorch_cpu.so` 里 `llsc_insn` 占优、`outline_calls = 0`，且没有 LSE；
2. 两个实例同 die/同卡并发时，CPU 曲线出现与原子/同步相关的明显尖峰，端到端有 ≥3% 的密度损失。

落点：`torch_npu` 的 `CMakeLists.txt` / `setup.py` 的 host 编译 flags，加 `-mtune=tsv110`（保守）或 `-mno-outline-atomics`（实验）。必须匹配 torch 2.10.0 + CANN 9.2.1，构建 2–4 小时；ABI 不一致会让整个容器不可用。**默认不做**：这份负载的瓶颈是 Python 调用和 ACL 下发，不是 ATen 标量循环；重编的收益大概率覆盖不了风险。

PyTorch 全量重编同理：ATen 元数据段能受益的指令级空间很小，2–4 小时构建 + ABI 风险不划算。除非 P2 已经证明 host tiling 有明显收益，否则不启动。

---

## 5. 现场环境检查

### 5.1 访问与硬约束

- **先拿到当前可用的 SSH 凭据。** 测试机上轮的密码已被改掉；Codex 不要猜、不要复用旧密码，拿不到就停并报告，只交本地可做的静态分析。
- 测试机是共享的 4 路 × 48 核鲲鹏 920、192 个逻辑 CPU、8 个 NUMA 节点（每节点 24 核），两张 910B2；容器内逻辑卡 0/1 对应物理卡 2/6。NPU2 亲和 144–167，NPU6 亲和 96–119。
- 容器配额 24 核；`openEuler 24.03 LTS-SP4`、内核 5.10；vllm-ascend v0.30.0（`c09d3e20b`）、CANN 9.2.1、torch_npu 2.10.0.post7、Python 3.12.16、GCC 12.3.1；**没有 `perf`**。
- 工作目录 `/data`；`ASCEND_RT_VISIBLE_DEVICES` 只能取 0 或 1；vLLM 端口 8123；启动脚本 `/root/kbench/serve.sh`。
- **SSH 命令行里不要出现 `vllm serve` 字面量**：远端 shell 的父命令行会包含它，`pkill -f` 可能把当前会话杀掉。用 `python -m vllm.entrypoints.openai.api_server`，结束进程用明确的 PID。
- 清理孤儿进程：

```bash
pgrep -af 'VLLM::EngineCor[e]'    # 只匹配 EngineCore，不会匹配这条命令本身
ps -o pid,ppid,lstart,args -p "$PID"
kill "$PID"                        # 先 TERM，确认后再 KILL
```

不要批量 `pkill -f vllm`，也不要在别人的服务上动手。

### 5.2 一次性采集

```bash
mkdir -p /data/kp_isa_exp/{tools,audit,logs,results,tmp}
bash /data/kp_isa_exp/tools/kp_isa_audit.sh /data/kp_isa_exp/audit/$(date +%Y%m%d_%H%M%S)
```

再补几条脚本没覆盖的：

```bash
systemd-detect-virt 2>/dev/null || true          # 是否虚拟机
lscpu | grep -i hypervisor || true
numactl -H 2>/dev/null | head -30 || true
npu-smi info -t topo 2>/dev/null | head -40 || true
command -v numactl taskset pidstat ss
```

### 5.3 基线表（现场填写）

| 项 | 值 | 来源 | 是否阻塞 |
| --- | --- | --- | --- |
| 主机名 / 虚拟化 |  | `hostname`、`systemd-detect-virt` | 否 |
| 内核 / OS |  | `uname -r`、`cat /etc/os-release` | 否 |
| MIDR / 型号 |  | `/sys/.../regs/identification` | 否 |
| 路数 / 核数 / NUMA |  | `lscpu`、`numactl -H` | 否 |
| cgroup 配额 |  | `/sys/fs/cgroup/cpu.max` | 是（<8 核会拖慢构建） |
| 页大小 / THP |  | `getconf PAGE_SIZE`、sysfs | 否 |
| Python 版本 / `CONFIG_ARGS` |  | 审计脚本 | 是（决定 P1 变体数） |
| 是否 `--enable-shared` |  | `CONFIG_ARGS` | 是（决定 `LD_LIBRARY_PATH`） |
| torch / torch_npu / vllm-ascend / CANN |  | `pip show` / import | 否 |
| GCC / objdump / cmake / make |  | 审计脚本 | 是（缺 objdump 只影响静态审计） |
| `-mtune=tsv110` 可用 |  | 审计脚本 | 是（不可用则 P1 只做 PGO） |
| SHA256 吞吐 |  | 审计脚本 | 否（决定是否追 SHA） |
| NPU 卡号 / 健康 |  | `npu-smi info` | 是（没卡不能测） |
| 端口 8123 |  | `ss -ltnp` | 是（被占就换端口或等） |
| 磁盘 `/data` |  | `df -h` | 是（<10 GB 停 P1） |
| 当前负载 / 邻居 |  | `uptime`、`pgrep` | 否（记录并交错） |

### 5.4 阻塞判据

| 条件 | 处理 |
| --- | --- |
| SSH 不通 / 没有账号 | 停，向用户要访问方式；不要猜密码 |
| 磁盘 <10 GB | 停 P1；只交 P0 |
| 没有 gcc/make | 停 P1；只交 P0 |
| 没有 Python 源码且无网 | 停 P1；只交 P0，不要换版本硬替 |
| `hashlib`/`ssl` 编不出来 | 停 P1；这个解释器不能用于 vLLM |
| NPU 不可用 / 端口被占 | 不要杀别人；换卡/换端口或等 |
| 邻居负载长期 >50% | 构建用 `-j4`；测量改到低峰，记录并延长重复次数 |

---

## 6. 执行计划（按天）

### Day 0（约 2 小时）：P0 + 基线

1. 跑 §5.2 审计，填 §5.3 基线表。
2. 用现网 Python 启动一次服务，确认 `/root/kbench/serve.sh` 的参数、`/v1/models` 名称、端口、缓存目录。
3. 跑一次 `service_trial.py`（base，8 请求）确认测量链路可用，保存 `env.txt`。
4. 按 §4.1 判读表决定 P1 建 2 个还是 3 个变体。

**产物：** `audit/<ts>/summary.txt`、`libs.csv`、`verdict.txt`、`results/day0_base/`。

### Day 1（约 4 小时）：P1 构建

1. 准备源码和依赖（§4.2.2）。
2. 建 `base`，验证导入；再建 `pgo`，验证 `CONFIG_ARGS`。
3. 建 `pgomtune`，验证 `CFLAGS` 含 `-mtune=tsv110`。
4. 每个变体做一次服务冒烟（启动 + 一次请求 + 关闭），确认不是“能 import 但不能跑”。

**产物：** `logs/*-configure.log`、`*-build.log`、`py/*/bin/python3.12`。

### Day 2（约 4 小时）：P1 A/B

按 §6.5 的协议跑 3 个变体（或 2 个），每个 6 次独立进程，轮转顺序：

```
base, pgo, pgomtune, pgomtune, pgo, base, ...（重复 3 轮）
```

每轮开始前记录 `uptime`、`cpu.stat`、邻居 PID；每次跑完保存 `env.txt`。

**产物：** `results/<run>/service-metrics.json`、`requests.jsonl`、`server.log`、`env.txt`。

### Day 3（约 3 小时）：P2 + P3 + 报告

1. P2 编译 + 验证 `compile_commands.json` + 一次 A/B（P2 对 base 或对 pgomtune）。
2. P3 有 jemalloc 就做一次，没有就记录跳过。
3. 汇总 §7 的表格，写 `report.md`；把原始 CSV/JSON 留在 `/data/kp_isa_exp/results/`，不要把大文件塞进 git。

### 6.5 A/B 协议

**固定负载：**

- 模型：`Qwen3.5-4B`（现场现网模型）。
- 单张 910B2；`ASCEND_RT_VISIBLE_DEVICES=0`。
- 输入 64 token、输出 16 token、batch 1、8 请求（TTFT 用 8；如果 p90 抖动大，加到 32）。
- 图模式：`enforce_eager=False`、`cudagraph_mode=FULL_DECODE_ONLY`、`async_scheduling=False`（主机在关键路径上，TTFT 才能看到差异）。
- `enable_cpu_binding=False`（避开 #20049 的静默跳过；绑核不是本轮变量）。
- 每个变体先 warm 一次，确认缓存命中；测量窗口内不重启服务。

**重复与顺序：**

- 每配置 6 次独立进程（3 个变体 18 次；按 §4.2.1 只建 2 个变体时 12 次）。
- 顺序轮转：奇数轮 `base → pgo → pgomtune`，偶数轮 `pgomtune → pgo → base`。
- 另跑 3 次现网解释器 `system` 作外部对照（不参与轮转，放在开头和结尾各一次、中间一次）；用来确认 `base` 没有明显偏离现网。推广决策看 `pgomtune vs system`，机制归因看 `pgomtune vs base`。
- 记录每次的 `uptime`、`cpu.stat`（`nr_throttled`）、邻居 PID、NPU 占用；被限流或发现外部大负载的那次标注，不直接丢，分析时单列。

**指标：**

| 指标 | 取法 | 用途 |
| --- | --- | --- |
| TTFT p50 / p90 | `service-metrics.json` 的 `ttft_ms` | P1 主指标 |
| TPOT p50 | `tpot_ms` | 只检查不退化 |
| CPU/token | `cpu_s / output_tokens` | P1 次指标 / 密度 |
| 输出摘要 | `correctness_digest` | 正确性 |
| 启动时间 | `ready_s` | 只记录，不作收益 |
| 限流/负载 | `env.txt`、`cpu.stat` | 解释异常 |

**分析：**

```bash
python3 - <<'PY'
import glob, json, statistics as st
for f in sorted(glob.glob('/data/kp_isa_exp/results/*/service-metrics.json')):
    m = json.load(open(f))
    run = f.split('/')[-2]
    print(f"{run:32s} ttft_p50={st.median(m['ttft_ms']):7.2f} "
          f"tpot={st.median(m['tpot_ms']):6.2f} "
          f"cpu_ms/tok={1000*m['cpu_s']/m['output_tokens']:6.2f} "
          f"digest={m['correctness_digest'][:10]}")
PY
```

### 6.6 每次运行的记录格式

```
/data/kp_isa_exp/results/<timestamp>_<variant>_<order>/
  service-metrics.json
  requests.jsonl
  server.log
  env.txt
```

`env.txt` 模板见 §4.2.6。不要覆盖旧目录；`service_trial.py` 也要求空目录。

---

## 7. 验收与判读

| 级别 | 条件 | 动作 |
| --- | --- | --- |
| 通过 | TTFT p50 改善 ≥3%，或 CPU/token 改善 ≥3%；输出全等；TPOT 退化 ≤2% | 保留，写进报告；P1 的 `pgomtune` 可以作为推荐构建 |
| 弱信号 | 1%–3% | 再补 6 次；仍在这个区间写“未测出”，不推广 |
| 负结果 | <1% 或方向不一致 | 写负结果；不要为了“指令集优化”继续加变体 |
| 拒绝 | 输出不一致、TPOT 退化 >2%、服务不稳定 | 立即回退，记录失败原因 |
| P2 | 编译选项生效；TTFT 不退化；prefill host self-time 无 ≥2% 改善 | 记录“已生效、无显著收益”，不投入 |
| P3 | ≥3% | 保留实验记录；不写生产默认 |
| 密度（可选） | 2 实例聚合 tok/s 提升 ≥5% | 作为 P1 的真实收益证据；否则只报单实例 |

**密度测试（有余量再做）：** 两张卡各起一个实例，每个实例 12 核配额（容器总共 24 核），`enable_cpu_binding=False`；同样 32 个并发请求分到两个实例，比较 `base` 与 `pgomtune` 的聚合输出 tok/s。注意两个实例会互相抢 LLC/内存带宽，必须 A/B/A/B 交错，且记录 `numa`/`die` 位置。如果时间不够，优先保证单实例 6 次重复。

---

## 8. 风险与纪律

| 风险 | 规避 |
| --- | --- |
| 覆盖系统 Python，弄坏现网 | 只用 `--prefix` + `make altinstall`；不改 `/usr/bin/python3` |
| `pip install` 把 torch 升级/降级 | 不装新 torch；用 `PYTHONPATH`/`--system-site-packages` 复用现网包 |
| 编出 `-mcpu` 不支持的指令 | 第一轮只用 `-mtune=tsv110`；`-mcpu` 必须先用 `-Q --help=target` + HWCAP 确认 |
| PGO 构建把共享机打满 | `-j8`，记录 load；邻居高时降到 `-j4` 或等 |
| SSH 会话被自己杀掉 | 命令行不出现 `vllm serve` 字面量；用 PID `kill`，不用 `pkill -f vllm` |
| 孤儿 EngineCore 占卡 | `pgrep -af 'VLLM::EngineCor[e]'` 确认 PID 后单独 kill；只清自己启动的 |
| 缓存把 TTFT 污染 | 每个变体先 warm 一次；确认日志无 recompile；记录缓存目录 |
| 共享机邻居干扰 | 6 次重复、轮转顺序、记录 `cpu.stat`/邻居；差异 <3% 不下结论 |
| 把实验补丁推到社区 fork | 只放本地 `kp-exp` 或私仓 `vllm-ascend-dispatch-ab`；不推研究补丁到 vllm-ascend |

---

## 9. 交付物

```
/data/kp_isa_exp/
  tools/kp_isa_audit.sh
  tools/service_trial.py
  audit/<ts>/{summary.txt,libs.csv,verdict.txt,openssl-sha256.txt,libs.scan.txt}
  src/Python-3.12.16-{base,pgo,pgomtune}/
  py/{base,pgo,pgomtune}/
  logs/*-{configure,build,install}.log
  results/<run>/{service-metrics.json,requests.jsonl,server.log,env.txt}
  report.md
```

`report.md` 模板：

```markdown
# ARM 指令层现场实验报告

## 结论
- P0：
- P1：
- P2：
- P3：

## 环境
（贴 §5.3 基线表）

## 原始数据
（每次运行的 ttft/tpot/cpu 表 + digest）

## 异常与负结果
（限流、邻居、构建失败、输出不一致）

## 下一步
（是否值得把这个 CPython 构建作为默认；是否继续 torch_npu）
```

**提交口径：** 实验脚本和证据放私仓 `vllm-ascend-dispatch-ab` 的新目录（例如 `isa/`）；不要往 vllm-ascend fork 推研究补丁。暖启动补丁只适用于 v0.30.0，别打到 v0.23。

---

## 附录 A：审计脚本输出说明

| 文件 | 内容 |
| --- | --- |
| `summary.txt` | 人读报告：主机、HWCAP、cgroup、Python、SHA、glibc、工具链、NPU、进程、库扫描 |
| `libs.csv` | `lib,path,size_mb,lse_insn,llsc_insn,crypto_insn,outline_calls,note` |
| `verdict.txt` | 一行结论：`python_pgo`、`python_shared`、`sha256_hw`、每个库的 LSE/LLSC 状态、跳过的库 |
| `openssl-sha256.txt` | `openssl speed` 原始输出 |
| `libs.scan.txt` | 实际扫描的库列表（默认最多 10 个） |

`libs.csv` 的计数是静态指令/符号线索，不是运行时热点：

- `lse_insn`：`ldadd/ldclr/ldeor/ldset/swp/cas` 系列。
- `llsc_insn`：`ldxr/ldaxr/ldxp/ldaxp/stxr/stlxr/stxp/stlxp`。
- `crypto_insn`：`sha1*`、`sha256*`、`sha512*`、`aes*`、`pmull`、`eor3/rax1/xar`。
- `outline_calls`：`__aarch64_ldadd/...` 等 outline helper 的符号引用。

**判读原则：** `outline_calls > 0` 说明二进制在运行时按 HWCAP 派发，不能因为“没看到 `ldadd`”就断定没用 LSE；反过来，`llsc` 多也不代表有竞争。最终要不要重编，看多实例同步热点，不看静态计数。

## 附录 B：命令速查

```bash
# P0
bash /data/kp_isa_exp/tools/kp_isa_audit.sh /data/kp_isa_exp/audit/$(date +%Y%m%d_%H%M%S)
python3 -c "import sysconfig;print(sysconfig.get_config_var('CONFIG_ARGS'))"
LD_SHOW_AUXV=1 /bin/true | grep -E 'AT_HWCAP|AT_PLATFORM'
objdump -T "$(gcc -print-file-name=libgcc_s.so.1)" | grep -c __aarch64_ldadd

# P1 构建（示例：pgomtune）
cd /data/kp_isa_exp/src/Python-3.12.16-pgomtune
CFLAGS="-O3 -mtune=tsv110" ./configure --prefix=/data/kp_isa_exp/py/pgomtune \
  --enable-optimizations --with-lto --with-ensurepip=install $ARGS
make -j8 && make altinstall

# P1 验证
/data/kp_isa_exp/py/pgomtune/bin/python3.12 -c \
  "import sysconfig;print(sysconfig.get_config_var('CFLAGS'))"
/data/kp_isa_exp/py/pgomtune/bin/python3.12 -c "import torch, torch_npu;print('ok')"

# P1 测量（单实例，8 请求）
export BENCH_TRIAL_DIR=/data/kp_isa_exp/results/$(date +%Y%m%d_%H%M%S)_pgomtune
mkdir -p "$BENCH_TRIAL_DIR"
python3 /data/kp_isa_exp/tools/service_trial.py --port 8123 --model-name "$NAME" \
  --batch 1 --rounds 8 --input-len 64 --output-len 16 \
  -- /data/kp_isa_exp/py/pgomtune/bin/python3.12 -m vllm.entrypoints.openai.api_server \
     --model "$MODEL" --served-model-name "$NAME" --port 8123 $SERVE_ARGS

# P2 编译选项验证
python3 - <<'PY'
import glob, json
for f in glob.glob("build/**/compile_commands.json", recursive=True):
    rows = json.load(open(f))
    print(f, sum("-mtune=tsv110" in r.get("command","") for r in rows), "/", len(rows))
PY

# 清理自己的孤儿（先确认 PID）
pgrep -af 'VLLM::EngineCor[e]'
```

## 附录 C：已知事实与证据边界

| 事实 | 数值 | 等级 | 用途 |
| --- | --- | --- | --- |
| 测试机 CPU | 4 路 × 48 核，192 逻辑 CPU，8 NUMA × 24 核，MIDR `0x481fd010` | 已核实 | 环境基线 |
| 测试机软件 | openEuler 24.03 LTS-SP4、CANN 9.2.1、torch_npu 2.10.0.post7、Python 3.12.16、GCC 12.3.1 | 已核实 | 构建版本 |
| 容器配额 | 24 核 | 已核实 | 构建/密度 |
| 页大小 / THP | 4 KB / `always` | 已核实 | P3、TLB 约束 |
| 无 `perf` | — | 已核实 | 不做前端计数器 |
| 4 核簇延迟 | 簇内 85 ns、跨簇约 203 ns、跨 die 约 400 ns、跨路 656–816 ns | 已核实（本机微基准） | 绑核结论 |
| LSE vs LL/SC 无竞争 | 同为 85/203 ns | 已核实（本机微基准） | 不盲编 LSE |
| NEON 32 行 metadata | 581.31→551.80 ns（+5.1%） | 已核实（本机微基准） | 不做 NEON |
| 解码主机 CPU | 21.3 ms/token（arm）、8.1 ms/token（x86）；1.4/0.7 核 | 已核实（现场/日志） | P1 目标 |
| prefill 主机 Python | 约 70 ms self-time；ACL 28 ms；设备 33 ms | 已核实（pstats/trace） | P1 上限 |
| 异步调度 CPU | 18.7/9.73 ms/token ≈ 1.9 核 | 已核实（现场） | 密度 |
| 1→2 核 / 2→8 核 | +42.5% / +1.4% | 已核实（现场） | 单线程瓶颈 |
| PGO+LTO 收益 | Python 段 3%–8% | 推算 | P1 预期 |
| `-mtune` 收益 | 胶水 <1% | 推算 | P2 预期 |
| SHA 硬件阈值 | >500 MiB/s 视为已走硬件 | 推算（经验值） | P0 判读 |

**证据口径：** 已核实 = 本次在本机/测试机抓到原始数据或原始文档；社区报告 = 别人给的数字，本地未复测；推算 = 由数据/代码推出，未实测；待验证 = 现场确认。本文没有新的鲲鹏 920 实测，所有现场数字以 P0 脚本和 Day 2 的 A/B 为准。
