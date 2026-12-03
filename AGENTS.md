# AGENTS.md

给打开这个仓库的 coding agent 的说明。

## 当前阶段（2026-12-02 定）

| 阶段 | 在哪台机器上跑 | 内容 | 状态 |
|---|---|---|---|
| **1. 第一版** | 鲲鹏 950，**无卡、无驱动**，openEuler 24.03 容器 | CPU 侧 mock A/B（NPU 调用只计数），外加 **NUMA 放置方案矩阵**（鲲鹏每路 4 节点、两路 8 节点）：`intranet/AGENT_TASK.md` | **进行中，按它做** |
| **1b. ACL 后端** | 鲲鹏 920 + HDK + CANN，**有卡但不能跑模型**（只允许极轻的 ctypes ACL 运行时调用） | 探测 ACL 运行时能力与单价，再让 mock 的跨界调用真的发到驱动入口（异步 H2D / record event / sync），得到驱动成本稀释后的"真实占比"：`acl/AGENT_TASK.md` | **脚本已备好，等真机验证**（本机 / CI 都没有卡，接口签名未经真机确认） |
| 2. 真机完整测试 | 有 NPU 的鲲鹏宿主机，能起 vllm-ascend 容器 | 跑真实 vllm-ascend：当前测试模型 **Qwen3-0.6B**（卡被占用时只能占用少量资源），Qwen3-4B 待卡空闲：`real/AGENT_TASK.md` | **暂停**：外网暂无机器构建镜像。可以先做它的第 0 步摸底（只读），其余不做 |

这是**三台不同的机器、三份互不依赖的任务书**：`intranet/` 假定没有卡；`acl/` 假定有卡和 CANN，但不装模型、不升级驱动、不跑 kernel；`real/` 才是完整真机测试。agent 打开哪份任务书就只按那一份的前提做，不要把某一份的前提套到另一台上。阶段 2 的文件留在仓库里备用，不要自行推进。

## 这是什么

对 vllm-ascend **main**（`28e99314`）图下发路径做的**主机侧 A/B 性能测试**，目标机器是鲲鹏 920。核心是一套只依赖 Python 标准库、不需要 NPU / torch / 网络的测试包，可以在纯 CPU 机器上用 openEuler 容器跑。

它量的是：一个 decode 步里主机 Python 为图下发做的事（元数据构建、参数解析与绑定、提交循环）。它**不**量 torch_npu/CANN 内部、设备时间，也**不是**功能或端到端测试。

## 从哪开始

| 你要做什么 | 看 |
|---|---|
| **内网 agent：这一版只做什么、怎么输出总结** | `内网增量说明.md`（每版的增量说明和交接文件写法）、`内网agent_总结prompt.md`（直接发给内网 agent 的 prompt，输出约 40 行总结） |
| **查某个结论是否已经验证过、是贡献还是回移** | `验证与贡献记录.md`（只记有结论的条目；有新结论时更新它，其他材料只放链接） |
| **在内网服务器上把测试跑完并回传结果** | `intranet/AGENT_TASK.md`（完整任务书：步骤、验收表、故障对照、禁止事项） |
| **在有卡、有 CANN、但不能跑模型的鲲鹏 920 上量驱动入口成本** | `acl/AGENT_TASK.md`（任务书）；设计看 `acl/测试方案.md` |
| **想知道"起整模型但不碰设备"的主机侧全流程（E2E-H）值不值得做** | `acl/E2E主机侧全流程方案.md`；先跑 `python3 acl/e2e_probe.py`（只读探测，无 torch / vllm_ascend 时退出码 2） |
| **在装了 vllm-ascend 0.23 的镜像里做"打补丁前后的 A/B"（卡被别人占用，全程不碰卡）** | `acl/0.23镜像_查看_起容器_补丁AB测试.md`：查看镜像、起不挂卡的容器、覆盖层打补丁、判读规则、第一批补丁清单 |
| **（暂停）有 NPU 的真机上跑完整的 vllm-ascend 测试** | `real/AGENT_TASK.md`（现在只做第 0 步摸底；B 补丁与 S0 打点尚未入库） |
| 了解测试设计 | `dispatch_ab_mock/对比测试方案.md`；NUMA 部分看 `dispatch_ab_mock/NUMA测试设计.md` |
| 手动跑一次 | `dispatch_ab_mock/README.md` |
| 改测试本身 | 下面"改动规则" |

## 目录

```
AGENTS.md                  本文件
内网增量说明.md             当前版本（r3）相对上一版新增了什么、内网要补跑什么（只读；版本号见 VERSION）
VERSION                     仓库版本（键=值：release / date / since / note）；各脚本开头打印的「仓库版本」、json 的 repo_release、文字汇报的 ver| 行都来自它；只读，升版时由维护者改
tools/repo_version.py        读 VERSION 的一行入口：line() 给脚本打印用，get() 给 json 用，--selftest
intranet/                  内网执行：任务书、环境自检、自动选核、perf 计数、一键脚本、打包
  AGENT_TASK.md            任务书（零上下文可读）
  check_env.sh             只读自检；Python < 3.10 退出码 1
  pick_cpus.py             从允许的 CPU 里挑 本地节点 / 同路跨节点 / 跨路 三个核
  perf_ab.py               perf stat 包住 run_ab.py --bench，折算每步 cycles / instructions
  run_all.sh               一键：自检 → 拓扑 → 选核（只绑核）→ 全矩阵 → perf → 打包
  numa_plan.py             按 NUMA 拓扑生成放置方案：auto / local / cpu_only / same_socket / cross_socket
  run_numa.sh              一键 NUMA 版：自检 → 拓扑 → 放置方案 → 每个方案一个独立进程 → 合成报告 → 打包
  report_text.sh/.py       把全部结果压成约 40 行纯文字汇报：内网文件带不出来时，这是交付物
tools/compare_text_report.py  外网侧：解析文字汇报，和 CI 的 N2 / EPYC 数字对比，按预判规则给结论草稿；有 aclp| 行时再算"真实占比"；r3 起解析 ver| 行，和仓库 VERSION 不同时提醒「这份汇报来自其他版本」
  pack.sh                  打包 + sha256，打印回传清单
acl/                      有卡（鲲鹏 920 + HDK + CANN）但不能跑模型的那台机器：探测 + 真实 ACL 后端
  AGENT_TASK.md            任务书（零上下文可读；和 intranet/ 、real/ 的前提互不依赖）
  测试方案.md               设计：量什么、三种口径怎么相减、接口签名出处、哪些点必须靠探测确认
  E2E主机侧全流程方案.md     三层口径（① 调用单价 / ② E2E-H 主机侧全流程 / ③ 真正端到端）各自能回答什么；三种替身策略预判；探测 → mock → B 补丁三步
  e2e_probe.py             E2E-H 可行性探测（只读）：环境 / 三种替身策略（各一个子进程，带超时）/ 算子静态扫描 / 模型配置与 CPU 加载权重 / ACL；写 e2e_probe.json + 文字汇报；无 torch 或无 vllm_ascend 退出码 2；--selftest 用假包
  patch_overlay.py         B 补丁覆盖层：拷贝 site-packages/vllm_ascend → /ab/patched/<版本>[-set-<集合名>]/，打 patches/<版本>/*.patch 或某个补丁集合（--patch-set / AB_PATCH_SET），写 A/B sha256 清单和 overlay.diff；build / verify；--selftest
  （打补丁工具）             没有 patch 命令时自动用 acl/patch_overlay.py 的内置应用器（纯标准库，和 patch 的结果逐字节相同）；`AB_PATCH_TOOL=python|external|auto` 可强制
  patch_b.sh               覆盖层的 bash 包装：build / verify / export / run（PYTHONPATH 前置运行一条命令）
  run_023_ab.py            vllm-ascend 0.23.0 的 ⑤ 图参数更新老路径 A/B 夹具：③ build + ⑤ update_graph_params（PA / FIA 分支）+ 重放段；--variant A|B、--source vendored|installed|dir、--patch-set、--compare、--selftest（含 210 / 211 的 kwargs 逐项核对、c8 分支、重新捕获图）；结果带每步堆块净增量和调用算子时 ⑤ 持有的字节数；--acl-backend 可选
  run_023.sh               一键：打印仓库版本 → 自检 → 每个补丁集合（SETS，默认 base 210 211）：空白对照（空集合）→ 每个夹具 A / B 交替 → --compare → 文字汇报；源码来源自动判断（能 import vllm_ascend → installed，B 走 patch_b.sh run；否则 vendored），AB_SOURCE 可强制；AB_RESULTS 换结果目录
  check_capture_ladder.py   掉图自检（不碰卡）：给 --max-num-seqs 等启动参数，按 vllm-ascend 0.23.0 的源码算出哪些批大小有计算图、哪些会掉图；--selftest
  0.23镜像_查看_起容器_补丁AB测试.md   在 vllm-ascend 0.23 镜像里：查看镜像、起不挂卡的容器、打补丁前后的 A/B 测试方案与判读规则
  inspect_image.sh         只读查看镜像里装了什么（一次性容器，不挂卡），并存下 vllm_ascend 全部 .py 的 sha256 清单（A 基线）
  run_container_023.sh     用镜像起测试容器：覆盖入口为 bash、挂仓库到 /ab、不联网、不挂卡；ASCEND=1 只读挂驱动库
  acl_probe.py             纯 ctypes 探测：加载库 → init → 建流/事件 → 锁页/设备内存 → KB 级 H2D → 事件 → 单价（中位数/P99）；写 acl_capabilities.json；无卡退出码 2；--selftest
  check_acl_env.sh         只读自检：Python、驱动 / CANN 版本、设备节点、库文件、脚本自检；不初始化设备
  run_acl.sh               一键：自检 → 探测 → acl-fake 基线 → acl-h2d 默认矩阵 → NUMA 放置（local / cross_socket）→ 文字汇报 → 打包
patches/                   按版本的 B 补丁（patch -p1 格式，打到容器里 vllm_ascend 的拷贝上，不改安装文件）；README.md 是命名规则与各版本现状
  v0.23.0/                 基于 tag v0.23.0：110-s2-reuse-query-start-loc（③ 复用设备上的 query_start_loc）、120-s2-cache-pa-workspace（⑤ PA workspace 按键复用，回移 main #15579）、210-fia-capture-plan / 211-fia-shared-kwargs（⑤ FIA 参数模板，本仓库提出的优化原型，收益很小）；130 未生成（问题不存在）；sets.txt（补丁集合 base / 210 / 211 / blank）；README.md + selftest.sh（第 5 步 120、第 6 步 210 / 211 的专项核对）
real/                     真机（有 NPU 的宿主机）阶段：硬件摸底、镜像准备指南、起容器、环境核对、基线 bench
  AGENT_TASK.md            真机任务书（分"外网操作员"和"内网 agent"两段）
  survey_npu_host.sh       宿主机只读摸底：NPU 型号、驱动/固件版本、docker、磁盘
  IMAGE_PREP.md            在外网构建 main 镜像并 docker save 的步骤（含版本栈）
  run_container.sh         按硬件类型起容器（官方 docker run 参数）
  verify_env.py            容器内核对：版本、源码与 harness 的 A 一致、UpdatableGraph 生效
  bench_serve.sh/.client   基线：vllm serve + vllm bench serve（并发 8 / 16）；S0=1 开打点，NUMA_NODE=N 用 vLLM 自带的 --numa-bind-nodes
  s0_tracer.py             S0 分环节打点：不改被测代码，进程内挂钩子逐步记 CSV；launch / summarize / --selftest；0.23–0.28 老路径 ⑤ 有按名字匹配的兜底钩子（update_v1 → update，update_full_graph_params → graph_call_update）；r3 起另有掉图记录（graph_* 列：挂在 vLLM CudagraphDispatcher.dispatch 和 ACLGraphWrapper.__call__，汇总给「掉图步数 / 总步数」）
tools/update_source.py    跟进 main：整体替换 source/ 并重写 SOURCES.json（需联网）
dispatch_ab_mock/          测试包（可整体拷走）
  run_ab.py                入口；--bench 是只跑循环、给 perf 用的模式；--cpu 绑核、--membind 绑内存节点；--acl-backend 可选启用真实 ACL 后端
  acl_backend.py           可选的真实 ACL 后端：ctypes 封装（AclLib / FakeAclLib）、库搜索、计数名→动作映射、能力门禁；--selftest 不需要卡
  numa_policy.py           NUMA 内存策略（ctypes 调 set_mempolicy，不依赖 libnuma）+ 拓扑 + 逐页验证
  numa_report.py           把多个放置方案的 ab_*.json 合成一份 NUMA 对比报告
  NUMA测试设计.md           为什么按 NUMA 设计、怎么控制、结果怎么读
  mock_npu.py              torch / torch_npu 替身，跨界计数
  main_src.py              vendored 源码校验与加载
  src_v023.py              vllm-ascend v0.23.0 源码副本的校验与加载：按 0.23 的 import 写 vllm.* stub，复用 mock_npu；Python 3.9 开发模式下编译期补 `from __future__ import annotations`
  variant_b.py             B / B+
  source/                  main 的 5 个源文件 + SOURCES.json（sha256）
  source_v0.23.0/          vllm-ascend v0.23.0 的 5 个源文件（含 platform.py）+ vLLM v0.23.0 的 config/vllm.py + 2 个空 __init__ + SOURCES.json（git blob sha + sha256）；等同 A，不可手改
  results/                 输出（git 忽略）
ci/  .github/workflows/    GitHub Actions：x86_64 / aarch64 runner 上用 docker 跑 openEuler 镜像
ci/host_selftest.sh（+ host_selftest_body.sh）   主机侧自检步骤的正文和包装：失败时把带执行轨迹的末尾日志写进 $GITHUB_STEP_SUMMARY（令牌没有下载日志的权限时靠它看原因）
ci-results/                CI 跑出的报告，按 架构/镜像 分目录
.research/                 研究档案：环节拆分、PR 证据表、配对块分析脚本、trace 模板
*.md（根目录）              研究文档；总览是 `鲲鹏920_图下发_流程拆分与优化空间.md`
```

## 改动规则

- **`dispatch_ab_mock/source_v0.23.0/` 同样不可手改。** 它是按字节 vendored 的 vllm-ascend v0.23.0 源码（`SOURCES.json` 记 git blob sha 与 sha256，`src_v023.py` 加载前校验），0.23 的 A/B 以它为 A；B 的改动只能以 `patches/v0.23.0/*.patch` 的形式存在（`patch -p1`），本机用 `bash patches/v0.23.0/selftest.sh` 和 `python3 acl/run_023_ab.py --selftest` 验证。
- **`dispatch_ab_mock/source/` 不可手改。** 它是按字节 vendored 的 main 源码，`SOURCES.json` 记录 sha256，`run_ab.py` 启动时校验，不符即拒绝运行。要跟进 main 用 `python3 tools/update_source.py <commit>`（需联网）整体替换并重写 `SOURCES.json`，然后重跑 `run_ab.py --quick` 确认三项正确性核对通过。
- **只用标准库。** 不能引入 numpy、torch、yaml 等任何第三方依赖；内网机器不能 pip。
- **A 必须是 main 的代码。** `mock_npu.py` 只替换 torch / torch_npu / 驱动这一层，且替换函数要与真实接口同名同关键字签名。不要为了让数字好看去改 mock 的成本。
- **ACL 后端是可选开关，默认必须不改变任何行为**：`run_ab.py` 不带 `--acl-backend` / `AB_ACL_BACKEND` 时仍是 count-only，`python3 run_ab.py --quick --dev-py39` 的三项正确性核对必须保持 80 / 16 / 7 组通过。`acl/` 和 `acl_backend.py` 里的接口签名来自公开头文件（见 `acl/测试方案.md`），**未经真机验证**，改之前先看 `acl/acl_probe.py` 在真机上的输出。
- **改了 `dispatch_ab_mock/**`、`intranet/**`、`acl/**` 要过 CI**：push 到 main 或提 PR 会自动在 x86_64 上跑 openEuler 容器（见 `.github/workflows/openeuler-mock-ab.yml`），结果提交到 `ci-results/`。手动触发可加跑 aarch64 runner。
- 本机 Python 3.9 只能用 `python3 run_ab.py --dev-py39` 验证脚本；这种输出带"开发模式"标记，不能作为结果。0.23 的脚本同理：`python3 acl/run_023_ab.py --selftest --dev-py39`、`DEV=1 bash acl/run_023.sh`。
- 结果文件（`results/`）不进仓库；`ci-results/` 只由 CI 的发布任务写。
