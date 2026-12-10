# vllm-ascend 图下发主机侧测试（鲲鹏 920 / NPU mock）

对 vllm-ascend **main**（`28e99314`，2026-12-02）图下发路径做的测试准备。核心是一套**不需要 NPU、不需要 torch、只依赖 Python 标准库**的 A/B 对比，可以在内网的鲲鹏服务器上用 openEuler 容器跑。

## 先看哪个

| 想知道 | 看 |
|---|---|
| **我是 coding agent，要在内网服务器上跑这个测试** | `AGENTS.md` → `intranet/AGENT_TASK.md` |
| **内网拿到新版后只做增量、并输出一段可贴回聊天的总结** | `内网增量说明.md`、`内网agent_总结prompt.md` |
| **到目前为止验证了什么、哪些是我们的贡献、哪些只是回移** | `验证与贡献记录.md`（只记有结论的条目） |
| **在有卡、有 CANN、但不能跑模型的鲲鹏 920 上量驱动入口成本** | `acl/AGENT_TASK.md`（任务书）、`acl/测试方案.md`（设计） |
| **（暂停）有 NPU 的真机上跑完整的 vllm-ascend（main）测试** | `real/AGENT_TASK.md`；镜像怎么准备见 `real/IMAGE_PREP.md` |
| 怎么在内网跑 | `dispatch_ab_mock/README.md` |
| 测什么、A/B 怎么定义、mock 边界在哪、怎么读结果 | `dispatch_ab_mock/对比测试方案.md` |
| 为什么选这些优化项（总览） | `鲲鹏920_图下发_流程拆分与优化空间.md` |
| 每个环节具体改哪里、谁改、怎么验收 | `鲲鹏920_图下发_技术方案.md` |
| 逐环节代码行号与社区证据 | `鲲鹏920_图下发全环节拆解与优化方案.md`、`.research/vllm-ascend_host侧PR证据表_20261130.md` |
| 社区里报告过的性能劣化问题，以及由此启发的优化点子 | `.research/vllm-ascend_性能劣化issue筛选_20261203.md`（31 条，归成 6 类） |
| **暖启动：编译缓存为什么没命中、补丁怎么打、省了多少** | `warm-start/README.md`（v0.30.0，鲲鹏 45.76 s / x86 13.51 s） |
| **鲲鹏 920 与 Xeon 双机对照（v0.30.0，Qwen3.5-4B）** | `research/kunpeng-x86-inference/README.md`（入口）、`docs/report-20261208.html`（总报告）、`docs/interpreter-pgo.html`（重编解释器专题）、`docs/quant-precision.html`（8 位量化精度转换专题）、`docs/baselines.md`（基线索引）、`docs/live-prefill.md`、`docs/live-optimization.md`；根目录的 `鲲鹏920_主机开销研究与实机验证.md`、`鲲鹏920_图编译优化与全局验证.md` 等方案文档 |
| 公开基线、官方 benchmark 套件、profiler | `公开测试资源与baseline对比方案.md` |
| GitHub Actions 在 openEuler 容器里跑出的 x86_64 / aarch64 结果 | `ci-results/` |

## 内网三步（无卡、无驱动的鲲鹏 950）

```bash
git clone <本仓库> && cd <本仓库>
bash intranet/check_env.sh        # 自检
bash intranet/run_all.sh          # 一键：选核 → 全矩阵 → perf → 打包
bash intranet/run_numa.sh         # 一键 NUMA 版：14 个放置方案（核 × 内存节点），每个方案独立进程
bash intranet/report_text.sh      # 把结果压成 40 行文字（开头一行 ver|r4|… 标明仓库版本）；文件带不出内网时抄这块文字
python3 tools/compare_text_report.py 文字.txt   # 外网侧：解析文字并与 CI 数字对比（汇报来自别的版本时提醒）
python3 tools/repo_version.py       # 打印「仓库版本：r4（2026-12-03）」（读根目录 VERSION）；本版改了什么见 内网增量说明.md
```

按最后打印的回传清单把 `bundle_*.tar.gz` 拷出来即可。手动方式（指定镜像、指定核）见 `dispatch_ab_mock/README.md`。

要求 Python ≥ 3.10（openEuler 24.03 自带 3.11；22.03 的 3.9 不行）。不联网、不装包。

## 有卡、有 CANN、但不能跑模型的鲲鹏 920（另一台机器）

```bash
bash acl/check_acl_env.sh         # 只读自检：Python、驱动 / CANN 版本、设备节点、库文件；不初始化设备
python3 acl/acl_probe.py          # 探测 ACL 运行时能力 + KB 级 H2D / 事件单价（约 1 分钟），写 acl_capabilities.json；无卡退出码 2
bash acl/run_acl.sh               # 一键（默认不碰卡）：自检 → 探测（只读设备数）→ acl-fake 基线 → 文字汇报 → 打包
IMAGE=<镜像名:标签> bash acl/inspect_image.sh    # 只读查看 vllm-ascend 镜像里装了什么，存 A 基线的 sha256 清单
IMAGE=<镜像名:标签> bash acl/run_container_023.sh   # 用镜像起测试容器（不挂卡、不联网），仓库挂在 /ab
python3 acl/acl_probe.py --selftest   # 没有卡也能跑：用假库验证探测脚本自己的控制流与清理
python3 acl/e2e_probe.py --selftest   # E2E-H 可行性探测的自检：临时目录里放假的 torch / vllm_ascend 包，验证流程、json schema、退出码 2、子进程超时
python3 acl/patch_overlay.py --selftest   # B 补丁覆盖层的自检：假包上验证拷贝、打补丁、sha256 校验、diff（需要 diff 命令；有 patch 命令时还会把内置应用器和 patch 的结果逐字节比较）
（打补丁工具）                          # 没有 patch 命令时自动用 acl/patch_overlay.py 的内置应用器（纯标准库，和 patch 的结果逐字节相同）；AB_PATCH_TOOL=python|external|auto 可强制
python3 dispatch_ab_mock/src_v023.py --selftest   # vllm-ascend 0.23.0 源码副本的校验与加载（FIA 一步 36 × begin/end/算子）
python3 acl/run_023_ab.py --selftest        # 0.23 ⑤ 图参数更新老路径的 A/B 夹具：A / B / 空白对照等价核对、计数、计时、json（带 repo_release）、r023| 行
bash patches/v0.23.0/selftest.sh            # 0.23 的四个补丁：拷贝 → 按顺序 dry-run → 打上 → --source-dir 加载 → 与 A 等价核对 → 补丁 120、210 / 211 专项核对（需要 patch 命令）
DEV=1 bash acl/run_023.sh                   # 一键：打印仓库版本 → 自检 → 每个补丁集合（base / 210 / 211）：空白对照 → A / B 交替 → 文字汇报（本机 Python 3.9 要加 DEV=1；源码来源自动判断，不用设 AB_SOURCE）
SETS="base 210" DEV=1 bash acl/run_023.sh   # 只跑部分补丁集合（patches/v0.23.0/sets.txt）；结果文件名带 _set<集合名>，r023| 行带 set=
python3 acl/check_capture_ladder.py --selftest          # 掉图自检的自检：按 0.23.0 源码算捕获阶梯，核对 issue #16049 的表格
python3 acl/check_capture_ladder.py --max-num-seqs 32   # 用现场启动参数算：哪些批大小有计算图、哪些会掉图（退出码 1 = 有掉图）
python3 real/s0_tracer.py --selftest           # S0 打点脚本的自检（假类）：分环节计时 + 掉图记录（graph_* 列）
```

装了 vllm-ascend 的容器里还可以做一次 **E2E-H 可行性探测**（只读、不跑模型）：`python3 acl/e2e_probe.py`，试出"真 vllm-ascend + CPU 张量 + 假 torch_npu"的主机侧全流程能不能起来、该用哪种替身策略；没有 torch / vllm_ascend 的机器上退出码 2。它值不值得做、测出的数字怎么读，见 `acl/E2E主机侧全流程方案.md`。

它回答的问题是：把每次跨界调用真实的驱动入口成本（异步 H2D、record event、synchronize）加回去之后，B 的节省占比还剩多少（"真实占比"）。仍然不跑 kernel、不加载模型、不碰驱动版本。任务书见 `acl/AGENT_TASK.md`。

## A / B 是什么

- **A**：main 原版 + NPU 调用 mock。`source/` 里的 5 个源文件按字节 vendored，sha256 启动校验。
- **B**：主机侧优化版（可落地）+ 同一套 mock。
- **B+**：优化版进阶（任务间共享 kwargs，需真机验证）+ 同一套 mock。

每组每个 decode 步向设备发出的调用次数和顺序完全相同，脚本会逐步核对。量的是主机 Python 为图下发做的事（元数据构建、参数解析与绑定、提交循环），设备侧时间不在测量内，用真机单价折算。

## 目录

```
dispatch_ab_mock/      测试包（可整体拷进内网）
  run_ab.py            入口
  mock_npu.py          torch / torch_npu 替身
  acl_backend.py       可选的真实 ACL 后端（默认关闭；--acl-backend 启用）
  main_src.py          main 源码校验与加载
  src_v023.py          vllm-ascend 0.23.0 源码副本的校验与加载（vllm.* stub + 同一套 torch 替身；--selftest）
  variant_b.py         B / B+
  source/              vendored main 源码 + SOURCES.json
  source_v0.23.0/      vendored vllm-ascend v0.23.0 源码（⑤ 老路径：attention_v1 / utils / attention_mask / acl_graph）+ SOURCES.json，等同 A，不可手改
  Dockerfile / run_docker.sh / collect_env.sh
  samples/             报告样例（macOS 开发模式，数字不可引用）
intranet/              内网执行（无卡的鲲鹏 950）：AGENT_TASK.md 任务书、check_env.sh、pick_cpus.py、perf_ab.py、run_all.sh、numa_plan.py、run_numa.sh、pack.sh
acl/                   有卡但不能跑模型的鲲鹏 920：AGENT_TASK.md 任务书、测试方案.md、acl_probe.py 探测、check_acl_env.sh、run_acl.sh
  E2E主机侧全流程方案.md  E2E-H：三层口径各能回答什么、三种替身策略、探测 → mock → B 补丁
  e2e_probe.py          E2E-H 可行性探测（只读）：替身策略 / 算子扫描 / 模型配置 / ACL；写 e2e_probe.json；无 torch 退出码 2
  patch_overlay.py, patch_b.sh  B 补丁覆盖层：拷贝 vllm_ascend、打 patches/<版本>/*.patch、校验 sha256、存 diff；不改安装文件
  run_023_ab.py, run_023.sh      vllm-ascend 0.23.0 的 ⑤ 图参数更新老路径 A/B：--variant A|B、--source vendored|installed、--compare、--selftest；一键含空白对照与 A/B 交替
  check_capture_ladder.py  掉图自检：给启动参数，按 0.23.0 源码算哪些批大小会掉出计算图（vllm-ascend #16049）
patches/               按版本的 B 补丁（容器里的 vllm-ascend 0.23–0.28 没有 UpdatableGraph，B 要按版本重写）
  v0.23.0/              110 复用设备上的 query_start_loc、120 PA workspace 按键复用（回移 main #15579）、210 / 211 FIA 参数模板（优化原型，收益很小）（130 未生成）；sets.txt 补丁集合；README.md 说明与 selftest.sh
warm-start/            暖启动补丁（v0.30.0）：gated RMSNorm 具名自定义算子让图缓存命中；补丁、六次双机结果、guard 用例与脚本
real/                  真机完整测试（暂停）：AGENT_TASK.md、survey_npu_host.sh、bench_serve.sh 等
ci/ci_run.sh           GitHub Actions 用：docker 拉镜像 → 跑 → 结果落 ci-results/
ci/host_selftest.sh     GitHub Actions 的主机侧自检步骤（正文 ci/host_selftest_body.sh）；失败时把末尾日志写进步骤摘要
.github/workflows/     openEuler 容器内运行的工作流
research/kunpeng-x86-inference/  鲲鹏 920 / Xeon 双机对照研究的文档、脚本和文本摘要（2026-12-04 至 12-10）；不含 trace、db、pstats、原始采样文件和二进制，evidence 下只收小于 200 KB 的数据摘要，原始数据留在本地工作区
  docs/                基线、测量方法、prefill/暖启动/ISA 各专题文档与 html 报告
  evidence/            每轮实验的 README、脚本和小于 200 KB 的 csv/json/jsonl 摘要
  tools/ tests/        分析、试次、报告脚本与单元测试
tools/isa/             `kp_isa_audit.sh`：鲲鹏指令集审计
tools/npu_monitor/     NPU 监控采集器与面板
.research/             研究过程档案（x86 探针、配对批测方法、PR 证据表等）
```
