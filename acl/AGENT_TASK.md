# agent 任务书：有卡的鲲鹏 920 上量"驱动入口成本"（ACL 后端）

> 读者是没有上下文、不能联网的 coding agent。照本文做即可，不需要再去查资料。
> 所有脚本只依赖 Python 标准库和 bash。不装包、不联网、不升级驱动、不改系统配置。

## 0. 任务一句话

在这台服务器上做三件事，按顺序：**(1)** 用 ctypes 对 ACL 运行时做一次能力探测和单价测量（约 1 分钟，只有 KB 级拷贝）；**(2)** 探测通过的话，把仓库里的 CPU 侧 A/B 测试在"真实 ACL 后端"模式下再跑一遍（默认矩阵，A / B / B+）；**(3)** 生成文字汇报并回传。**不修改任何被测代码，不跑任何模型。**

### 这台机器的前提（和其他两份任务书互不依赖）

| 项 | 本任务的前提 |
|---|---|
| 硬件 | 鲲鹏 920，装有 NPU 卡（能看到 `/dev/davinci*`） |
| 软件 | HDK（驱动）+ CANN 工具包已安装；**`/usr/local/Ascend/` 下能找到 `libacl_rt.so` 或 `libascendcl.so`** |
| 运行环境 | openEuler 24.03（宿主机或 Docker 容器均可），Python **≥ 3.10** |
| 允许 | 只通过 ctypes 调 ACL 运行时最轻的一组接口：init、建流 / 事件、分配几 MB 内存、KB 级 H2D 拷贝、record / sync。占用设备只有几分钟 |
| 不允许 | 加载任何算子库（aclnn / opp）、跑 kernel、加载或运行模型、起 vllm-ascend **服务**（会占用卡；在装好的镜像里起**不挂卡**的容器做测试是允许的，见 `acl/0.23镜像_查看_起容器_补丁AB测试.md`）、升级或重装驱动 / 固件、`pip install`、改系统配置 |

仓库里另有两份任务书对应**另外两台机器**：`intranet/AGENT_TASK.md`（鲲鹏 950，无卡无驱动，纯 CPU mock）和 `real/AGENT_TASK.md`（能跑模型的完整真机测试，暂停）。
你只按本文做。本文的脚本在没有卡的机器上会以**退出码 2** 优雅结束——如果第 2 步是这样结束的，说明这台机器其实没有卡或没有 CANN，**不要**改去跑别的任务书，把探测输出回传即可。

---

## 1. 这个仓库在测什么（10 分钟，只为让你知道自己在跑什么）

vllm-ascend 在 FULL 图的 decode 步里，主机要逐层更新图参数（"图下发"）。仓库里有一套测试，在**没有 NPU** 的机器上量这段主机 Python 的工作量，比较三个组：

| 组 | 是什么 |
|---|---|
| **A** | vllm-ascend main（`28e99314`）的真实源码，原样 import。源码在 `dispatch_ab_mock/source/`，启动时校验 sha256 |
| **B** | 我们对 main 的主机侧优化版（捕获期建计划、同一元数据只解析一次、只覆盖变化的字段、内联提交循环） |
| **B+** | 优化版进阶，需真机验证，只作参考 |

NPU 侧（torch、torch_npu、驱动）被替换成"只计数、不耗时"的同签名函数，所以三个组向设备发出的调用次数和顺序完全一样。

那套测试**测不到**的是：每次向设备发调用都要经过的驱动入口成本。你这台机器有卡、有 CANN，所以可以把这部分加回去：让 mock 里对应"向设备发调用"的函数，在计数之外**真的发一次**极轻的驱动调用——一次异步 H2D 拷贝（默认几十字节到几 KB）、一次 record event、一次 synchronize。不加载算子库、不跑 kernel。

这样量出来的一步时间 = 主机 Python 工作量 + 真实的驱动入口成本。A 和 B 发出的调用次数相同，所以 **B 省掉的绝对值应基本不变、占比变小**。这个"占比"是优化在真机主机侧收益的上限。

**它不是**：功能测试、端到端测试、模型 benchmark。整个任务不加载模型、不跑 forward。

设计细节在 `acl/测试方案.md`，可读可不读。

---

## 2. 执行步骤

在仓库根目录执行。如果在容器里，先按 `dispatch_ab_mock/run_docker.sh` 的方式起一个 openEuler 24.03 容器并把仓库挂进去（`-v <仓库>:/work`），**同时**要把宿主机的 `/usr/local/Ascend` 和设备节点挂进来：`-v /usr/local/Ascend:/usr/local/Ascend:ro --device /dev/davinci0 --device /dev/davinci_manager --device /dev/devmm_svm --device /dev/hisi_hdc`。在宿主机上直接跑最省事。

### 第 0 步：E2E-H 可行性探测（只读，最先做，约 5–10 分钟）

目的：在"有卡、装了 vllm-ascend、但**不允许跑模型**"的容器里，把"主机侧全流程（E2E-H）"依赖的几个技术前提一次性试出来。设计和三种替身策略的说明见 `acl/E2E主机侧全流程方案.md`；这一步**不跑模型、不加载权重**（除非你加了 `--load-weights`）、不改任何安装文件。

```bash
python3 acl/e2e_probe.py 2>&1 | tee dispatch_ab_mock/results/e2e_probe.txt
echo "退出码 $?"
```

它做什么：读版本 → 在子进程里各试一次三种"替身 torch_npu"的策略（每种只建一个 4 元素张量、做一次加法、调一次替身函数）→ 静态扫描源码里的 `torch_npu.*` 调用点 → 用 ctypes 做 `aclInit` / `aclrtGetDeviceCount` / `aclFinalize` → 子进程跑一次 `acl/acl_probe.py --no-timing`。结果写到 `acl/e2e_probe.json`，屏幕末尾打印一段 `e2e|` 开头的文字汇报。

| 退出码 | 意思 | 你要做的 |
|---|---|---|
| **0** | 探测做完了（某项"不可行"是结论，不是故障） | 把 `e2e|` 开头的所有行和之后的"结论"几行**原样抄进执行报告**；继续第 1 步 |
| **2** | 这个环境没有 torch 或没有 vllm_ascend（例如宿主机上直接跑、容器里没装） | 正常现象：把屏幕输出抄进执行报告，继续第 1 步。**不要**为了这一步去拉镜像、装包或起 vllm-ascend 容器 |
| 1 | 脚本自身异常 | 抄下最后的 Traceback，继续第 1 步（这一步不影响后面的 ACL 后端测试） |

如果手边有模型目录，可以加 `--model /models/Qwen3-4B`（只读 `config.json`）；`--load-weights` 会把约 8 GB 权重读进内存，**只在明确允许时才加**。`import vllm_ascend` 可能会在导入期加载 torch_npu 的动态库并做设备枚举，比第 2 步的 ctypes 探测"重"一档，所以这一步只在允许加载 torch_npu 的容器里做；探测会把实际加载的库记在 `acl/e2e_probe.json` 的 `env.torch_npu.acl_dependency.loaded` 里，回传后由我们判断。

### 第 1 步：记录版本 + 环境自检（只读，不碰设备）

```bash
git log -1 --format='%H %cd' && git status --short | head
python3 --version
cat /usr/local/Ascend/ascend-toolkit/latest/version.cfg 2>/dev/null || cat /usr/local/Ascend/cann/latest/version.cfg 2>/dev/null
cat /usr/local/Ascend/driver/version.info 2>/dev/null
npu-smi info 2>/dev/null | head -20
```

把输出记下来，写进最后的执行报告。`git status` 应为空（或只有 `results/`、`acl/` 下的产物）；如果 `dispatch_ab_mock/source/` 下有改动，**停下来**，不要继续。

```bash
bash acl/check_acl_env.sh
```

它打印 Python 版本、CPU / NUMA、驱动和 CANN 版本、设备节点、环境变量、能否找到 ACL 运行时库，并跑脚本的 `--selftest`（都不碰设备）。最后一行应是 `== ACL 自检通过`。
有 `!!` 开头的行也不要停：继续做第 2 步，探测会给出最终结论；但把 `!!` 的内容记进执行报告。

### 第 2 步：ACL 能力探测 + 单价（约 1 分钟）

```bash
python3 acl/acl_probe.py 2>&1 | tee dispatch_ab_mock/results/acl_probe.txt
echo "退出码 $?"
```

> **卡被别人的推理服务占用时（默认按这个处理）**：探测**不碰卡**，只做"找库并加载 → `aclInit` → 数设备 → `aclFinalize`"，然后以退出码 0 结束、`ok=false`。这是预期行为，不是故障；照实抄回摘要，**不要加 `--touch-device`**。只有确认卡空闲、可以占用时才加 `ACL_TOUCH_DEVICE=1`。

完整探测（加了 `ACL_TOUCH_DEVICE=1`）依次做：找库并加载 → `aclInit` → 数设备 → `aclrtSetDevice` → 建一条流、两个事件 → 分配 1 MB 锁页主机内存和 1 MB 设备内存 → 4 KB 的 H2D 写过去、D2H 读回来比对（同步和异步各做一次，锁页和普通内存各做一次）→ record / wait / sync event → 对 4 B / 64 B / 1 KB / 64 KB 四档大小各计时 200 次 → 逆序释放全部资源 → `aclFinalize`。
结果写到 `acl/acl_capabilities.json`，屏幕上有中文摘要。

| 退出码 | 意思 | 你要做的 |
|---|---|---|
| **0**，`ok=true` | 通过 | 把屏幕摘要（"单价"那一段）抄进执行报告，继续第 3 步 |
| **0**，`ok=false`，`failed_at=set_device` | 没有碰卡（默认） | 抄回摘要里的设备数和库路径，继续第 3 步（它只出不碰卡的那部分结果）。不要为了拿到单价去加 `--touch-device`，除非明确允许占用卡 |
| **2** | 这台机器不能跑 ACL 后端：没有库、没有可见的卡、某个调用失败、或拷贝校验不过 | **停**。打开 `acl/acl_capabilities.json` 看 `failed_at` 和 `reason`，对照第 7 节故障表；对不上的就原样回传。**不要**改脚本、不要绕过 |
| 1 | 探测脚本自身异常 | 停，回传完整的 `acl_probe.txt` 和 `acl_capabilities.json` |

想缩短占卡时间可以加 `--no-timing`（只探测能力、不测单价）；但那样汇报里就没有单价，**汇报用的那一次不要加**。

### 第 3 步：一键跑（不碰卡的部分约 15 分钟；探测 `ok=true` 时再加上 ACL 后端，共 30–50 分钟）

```bash
bash acl/run_acl.sh                              # 默认：不碰卡，只出 count-only 与 acl-fake 的结果
ACL_TOUCH_DEVICE=1 bash acl/run_acl.sh           # 仅当卡空闲、允许占用时
```

它依次做：自检 → 探测（再做一次，保证结果文件和这次运行是同一台机器、同一时刻）→ **acl-fake 基线**（同机、同样的注入逻辑、但不碰驱动；用来扣除注入逻辑本身的 Python 开销）→ **acl-h2d 默认矩阵**（A / B / B+，15 轮 × 200 步）→ 两个 NUMA 放置（`local`、`cross_socket`，每个方案一个独立进程）→ 文字汇报 → 打包。

缩小规模：`MATRIX=default ROUNDS=10 bash acl/run_acl.sh`；不做 NUMA 放置：`NUMA=0 bash acl/run_acl.sh`。
如果知道 NPU 挂在哪个 NUMA 节点（`npu-smi info -t topo` 或 `cat /sys/bus/pci/devices/<BDF>/numa_node`，只读），加上 `ACL_NPU_NODE=<节点号>`，会多跑一个"核和内存都在 NPU 所在节点"的放置。

整个过程持有的设备资源：每条 `run_ab.py` 进程一块 4 MB 设备内存、一条流、三个事件；不跑 kernel。结束时进程通过 `atexit` 逆序释放并 `aclFinalize`。

### 第 4 步：核对

打开 `dispatch_ab_mock/results/acl_runs/ab_*.md`（标题带"跨界调用真实发到 ACL 运行时"的那份），逐项对照第 4 节的验收表。

### 第 5 步：写执行报告

把下面内容写成 `dispatch_ab_mock/results/agent_report.md`（纯文本即可）：

```markdown
# 执行报告
- 仓库 commit：<第 0 步的输出>
- 机器：<lscpu 的 Model name / BIOS Model name、Socket 数、NUMA 节点数>；NPU：<npu-smi info 里的型号、数量、所在 NUMA 节点>
- 环境：<宿主机 / 容器；openEuler 版本；Python 版本；CANN 版本；驱动版本>
- 执行时间：<起止>；当时负载：<loadavg>
- 命令：<实际执行的命令，按顺序>
- 探测单价（µs，中位数 / P99）：<acl_probe.txt 里"单价"一段，四档大小都抄>
- E2E-H 可行性探测（第 0 步）：<退出码；e2e| 开头的各行原样抄>
- 验收表：<第 4 节每一项的实际值>
- 异常：<没有就写"无"；有就写现象和你做了什么>
```

### 第 6 步：生成文字汇报并回传（**必做**）

`run_acl.sh` 最后一步已经生成了；如果之后又补跑了东西，重新执行 `bash intranet/report_text.sh`，再 `bash intranet/pack.sh`。

**如果文件带不出内网，这块文字就是全部交付物。** 把 `report_text.sh` 打印的从 `<<<鲲鹏图下发主机侧测试 文字汇报 v1>>>` 到 `<<<结束>>>` 的整段**原样抄出来**，注意：

- 一行一项，不要合并、不要删行；`NA` 表示没有这一项，照抄。
- 数字原样抄，不要四舍五入、不要换单位。
- `acl=` 那一行应是 `acl=acl-h2d`；`aclp|` 开头的行有探测摘要（`aclp|probe|…`）、`auto` 放置的整步数字（`mode=acl-h2d` 和 `mode=acl-fake` 各有 fia / pa 两行）、以及每个 NUMA 放置的行。
- 抄完在最后附上你自己的两三句话：机器当时是否空闲、有没有报错、你做了什么处置。

能带出文件时，把 `bundle_<主机名>_<时间>.tar.gz` 和它的 `.sha256` 也一并带上。

### 补充：B 补丁覆盖层怎么用（只在 E2E-H 第 3 步用到；本任务不要求做）

容器里的 vllm-ascend 是 v0.23.0 / v0.25.1rc1 / v0.28.0.rc1，不是 main，仓库里 `dispatch_ab_mock/variant_b.py` 的 B 用不上；B 要按版本写成 patch 文件放到 `patches/<版本>/`（命名规则见 `patches/README.md`）。打补丁不改安装文件，而是拷一份、打在拷贝上、用 `PYTHONPATH` 指过去：

```bash
python3 acl/patch_overlay.py --selftest              # 先确认机制没坏（需要 patch、diff 两个命令）
export AB_OVERLAY_ROOT=/tmp/patched                   # /ab 不可写时指到别处；能写就不用设
bash acl/patch_b.sh build  v0.23.0                    # 拷贝 → 打 patches/v0.23.0/*.patch → 写 A / B 的 sha256 清单和 overlay.diff；最后打印 export PYTHONPATH=…
bash acl/patch_b.sh verify v0.23.0                    # 每次启动测试前跑：清单和 build 时一致、diff 里的文件集合和现在的差异一致 → 退出码 0
bash acl/patch_b.sh run    v0.23.0 python3 -c "import vllm_ascend; print(vllm_ascend.__file__)"   # 没有 B 就先 build，再 verify，再以 PYTHONPATH 前置运行
```

| 退出码 | 意思 |
|---|---|
| 0 | 成功：补丁全部打上（或这个版本没有补丁，B 与 A 相同），校验一致 |
| 1 | 找不到原装的 `vllm_ascend`；有 patch 没打上（看屏幕上的 `.rej`，B 不可用，**不要**用它跑测试）；verify 发现 A 或 B 在 build 之后被改过 |
| 2 | 用法错误（没给版本号、未知子命令） |

要回传的东西：`acl/overlay_out/<版本>/` 下的 `patch_overlay.json`、`manifest_A.txt`、`manifest_B.txt`、`overlay.diff`（B 相对 A 的全部改动原文）。

---

## 3. 两个不要改的开关

- `--driver-cost-us` 在 ACL 后端模式下**保持 0**（默认就是 0）。它是在 count-only 模式下手工折算驱动成本用的；在 acl-h2d 模式下驱动成本已经真实发生，再加就重复计入。
- `--acl-map`（计数名到 ACL 动作的映射）用默认值。想试别的映射可以在执行报告里提，不要自己改着跑。

## 4. 验收表（第 4 步用）

| # | 看什么 | 在哪 | 通过标准 |
|---|---|---|---|
| 1 | 源码校验 | 报告"环境"节 | `5 个文件 sha256 校验通过`，commit `28e99314da8b` |
| 2 | 不是开发模式 | 整份报告 | **不应出现**"开发模式"或 `--dev-py39` 字样 |
| 3 | 模式标注 | 报告标题与"ACL 后端"小节 | 标题带"跨界调用真实发到 ACL 运行时"；小节第一行 `mock=acl-h2d` |
| 4 | 探测文件与库 | "ACL 后端"小节 | 探测文件路径是 `results/acl_capabilities.json`；库路径是 `/usr/local/Ascend/...` 下的 `libacl_rt.so` 或 `libascendcl.so`；设备数 ≥ 1 |
| 5 | memcpy 排列 | "ACL 后端"小节 | `memcpy_kind_layout=h2d=1,d2h=2` 或 `h2d=2,d2h=1` 之一；不是 NA |
| 6 | 正确性核对 | 报告末尾 | 三行都是 `N 组通过`（N > 0），没有 AssertionError。**和 count-only 模式下的组数相同**（默认矩阵下应是 80 / 16 / 7） |
| 7 | 跨界计数不变 | 报告"跨界计数"节 | FIA 夹具：`update_begin` = `update_end` = `op_fia` = `event_record` = 层数（36）；A、B、B+ 相同。**这是"注入后计数不变"的核对，必须过** |
| 8 | 真的发出去了 | "ACL 后端"小节"本次共发" | H2D 次数 ≈ 36 × 步数 × 变体数 × 轮数（量级对得上即可），record 次数 ≈ 3 × H2D 次数；"截断 0 次" |
| 9 | 参数 | 报告"参数"行 | `rounds=15 loops=200 矩阵=default 变体=A,B,B+`（默认） |
| 10 | 数字方向 | 对比同目录 acl-fake 那份（标题带"假 ACL 后端"） | acl-h2d 的 A step **大于** acl-fake 的 A step（驱动入口成本可见）；同夹具 B step < A step |
| 11 | 节省的绝对值 | 同上两份 | acl-h2d 和 acl-fake 下 (A − B) 的差在同一量级（允许差 30%）；差太多就写进执行报告 |
| 12 | 抖动 | JSON 的 `stats` | 任选一个夹具，`A/step` 的 p75 与 p25 之比 < 1.5；否则注明"机器可能不空闲" |
| 13 | NUMA 放置 | `results/acl_numa_runs/*.log` | 每个日志有三行 `N 组通过`；`run_acl.sh` 末尾"失败 0 个"（拓扑里没有某类方案而跳过属正常） |
| 14 | 文字汇报 | `results/report_text.txt` | 有 `<<<…v1>>>` 和 `<<<结束>>>`；`devmode=0`；`sha_ok=1`；`correct=` 三个数都不是 0；`acl=acl-h2d`；`aclp|probe|ok=1`；`aclp|auto|` 行有 4 行（fia / pa × h2d / fake） |

任一项不过：**不要修代码，不要重跑到好看为止**。把现象写进执行报告（文字汇报里 `anomaly=` 那一行也要写），连同产物一起回传。

## 5. 回传内容

**最低交付：第 6 步的文字汇报（整段抄出）+ 探测摘要。** 能带出文件时再加上：

| 文件 | 内容 |
|---|---|
| `report_text.txt` | 文字汇报的存档 |
| `acl_capabilities.json`、`acl_probe.txt` | 探测的完整结果（每步是否可用、单价、尝试过的库路径、清理时的错误）与屏幕输出 |
| `acl_env.txt` | 环境自检输出（版本、设备节点、环境变量） |
| `acl/e2e_probe.json`、`results/e2e_probe.txt` | 第 0 步 E2E-H 可行性探测的完整结果与屏幕输出（有就带；退出码 2 时 json 里只有 `env` 一项） |
| `acl/overlay_out/<版本>/` | 做了 B 补丁覆盖层时：A / B 的 sha256 清单、`overlay.diff`、`patch_overlay.json` |
| `acl_runs/ab_*.md` / `.json` | acl-h2d 与 acl-fake 两份完整报告与数据（JSON 里有 `mock` 字段：模式、库路径、映射、发出的次数、单价） |
| `acl_numa_runs/` | 各 NUMA 放置的 `ab_*.json` 与运行日志 |
| `acl_numa_plan.txt` | 生成了哪些放置方案 |
| `agent_report.md` | 你写的执行报告 |

## 6. 可选加测（主测试通过后，时间允许才做）

- **加 NPU 所在节点的放置**：`ACL_NPU_NODE=<节点号> bash acl/run_acl.sh`。
- **换 H2D 大小**：先看探测里 64 B 与 64 KB 的单价差。差别明显时，用 `--acl-bytes` 分别跑一次小（64）和大（65536）两档，看整步时间怎么变；差别不大就不必做。
- **重复三次**（间隔半小时以上）看漂移。每次的结果都回传，不要只回传一次。

## 7. 故障对照

| 现象 | 原因 | 怎么办 |
|---|---|---|
| 自检 `没有 /dev/davinci* 设备节点` | 没有卡、驱动没装，或在容器里没挂设备 | 宿主机上 `ls /dev/davinci*` 看有没有；容器里要 `--device`。没有就回传，停 |
| 自检 `一个都没找到（libacl_rt.so / libascendcl.so）` | 没装 CANN 工具包；或容器里没挂 `/usr/local/Ascend`；或装在非标准路径 | 容器里把 `/usr/local/Ascend` 挂进来；非标准路径用 `ACL_LIB_PATH=<目录或 .so> python3 acl/acl_probe.py` 再试。仍不行就回传，停 |
| 探测退出码 2，`failed_at=load_library` | 同上 | 同上 |
| 探测退出码 2，`failed_at=device_count`，`设备数 0` | 驱动没起来、卡被占满（`npu-smi info` 看状态）、容器里没挂 `/dev/davinci_manager` | 把 `npu-smi info` 的输出抄进执行报告，回传，停。**不要**重启驱动 |
| 探测退出码 2，`failed_at=init`，错误码 100002 | 本进程重复 `aclInit`（脚本 bug） | 回传 `acl_probe.txt`，停 |
| 探测退出码 2，错误码 207006（没有权限） | 当前用户不在 `HwHiAiUser` 组，或容器里 `--user` 不对 | 抄进执行报告；**不要**自己改用户组或 sudo；由管理员处理后再试一次 |
| 探测退出码 2，`failed_at=memcpy_kind_layout` | 两套 `aclrtMemcpyKind` 排列都对不上，或同步拷贝校验失败（可能是版本差异） | 试一次 `python3 acl/acl_probe.py --memcpy-kind-layout h2d=1,d2h=2`，再试 `h2d=2,d2h=1`；有一个通过就记下是哪个，继续；都不行就回传，停 |
| 探测退出码 2，`failed_at=memcpy_async_pageable` | 本机版本对普通内存的异步拷贝行为不同 | 这是可接受的：后端只用锁页内存。把 `failed_at` 抄进执行报告，回传；**不要**自己改脚本跳过 |
| `ACL 后端不可用，不出报告：探测没有通过` | `results/acl_capabilities.json` 是一份没通过的探测 | 回到第 2 步；探测不过就不要跑后端 |
| `ACL 后端不可用…不是 acl_capabilities/1 格式` | 文件被改过或传错 | 重新跑探测 |
| `aclInit 失败` / `aclrtSetDevice 失败` 在 run_ab 启动时 | 卡被别的进程占用、或驱动状态异常 | 抄下错误码和 `aclGetRecentErrMsg` 的文本，回传 |
| run_ab 中途 `Traceback` | 脚本或环境问题 | 停，回传完整日志（`results/acl_runs/*.log`） |
| 正确性核对出现 AssertionError | 注入改变了行为（不该发生） | 停，回传完整日志。**不要**改 `mock_npu.py` 或 `acl_backend.py` |
| p75/p25 抖动大 | 机器不空闲 | 注明 loadavg；不要自行结束别人的进程 |
| `acl=` 是 `count-only` 或 `aclp|NA` | 没跑 `run_acl.sh`，或跑了但结果目录被清 | 重新执行第 3 步 |
| 第 0 步 `e2e_probe.py` 退出码 2 | 这个环境没有 torch 或没有 vllm_ascend | 正常：抄下屏幕输出，继续。**不要**为此拉镜像、装包或起 vllm-ascend 容器 |
| 第 0 步 `e2e_probe.py` 退出码 1 | 探测脚本自身异常 | 抄下 Traceback，继续第 1 步；不影响后面的 ACL 后端测试 |
| 第 0 步某个策略显示"子进程超过 N 秒未结束" | 首次 `import vllm` 很慢或卡在设备初始化 | 可用 `--timeout 600` 再跑一次；仍超时就照抄，这是结论 |
| 文字汇报的 `acl=` 是 `acl-fake` | 只跑了假后端基线，真实那一步失败 | 看 `results/acl_runs/acl_h2d_auto.log` 末尾 |

## 8. 禁止事项

1. 不改 `dispatch_ab_mock/source/`、`mock_npu.py`、`variant_b.py`、`main_src.py`、`run_ab.py`、`acl_backend.py`、`acl/*.py`。有想法写进执行报告。
2. 不跑模型、不加载算子库（aclnn / opp）、不起 vllm-ascend 服务、不跑任何 kernel。只有 `acl_probe.py`、`e2e_probe.py`（第 0 步，只做 `aclInit` / `aclrtGetDeviceCount` / `aclFinalize` 和导入检查）和 `run_ab.py --acl-backend` 会碰设备，而且只是 KB 级拷贝和事件操作。`e2e_probe.py` 不算模型前向，但 `import vllm_ascend` 会加载 torch_npu 的动态库：这台机器上如果没有装 vllm-ascend，脚本会以退出码 2 结束，不要为此去装。
3. 不升级、不重装、不重启驱动 / 固件 / CANN；不改用户组、不 sudo；不改 CPU governor、irqbalance、`kernel.numa_balancing` 等系统配置。
4. 不 `pip install`、不联网。
5. 占用设备总时长控制在几十分钟内；结束后确认 `npu-smi info` 里没有残留的自己的进程。有就说明清理没做干净，抄进执行报告，**不要** kill 别人的进程。
6. 不用 `--dev-py39` / `DEV=1` 出汇报数字。
7. 不挑选、不修饰结果：跑几次就回传几次。
