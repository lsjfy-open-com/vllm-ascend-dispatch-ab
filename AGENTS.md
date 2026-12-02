# AGENTS.md

给打开这个仓库的 coding agent 的说明。

## 当前阶段（2026-12-02 定）

| 阶段 | 内容 | 状态 |
|---|---|---|
| **1. 第一版（现在做）** | 在鲲鹏测试机（无 NPU，openEuler 24.03 容器）上跑 CPU 侧 mock A/B，外加 **NUMA 放置方案矩阵**（鲲鹏每路 4 节点、两路 8 节点，其他机器没有这个维度）：`intranet/AGENT_TASK.md` | **进行中，按它做** |
| 2. 真机完整测试 | 有 NPU 的鲲鹏宿主机上跑真实 vllm-ascend main + Qwen3-4B：`real/AGENT_TASK.md` | **暂停**：外网暂无机器构建镜像。可以先做它的第 0 步摸底（只读），其余不做 |

内网 agent 现在只做阶段 1。阶段 2 的文件留在仓库里备用，不要自行推进。

## 这是什么

对 vllm-ascend **main**（`28e99314`）图下发路径做的**主机侧 A/B 性能测试**，目标机器是鲲鹏 920。核心是一套只依赖 Python 标准库、不需要 NPU / torch / 网络的测试包，可以在纯 CPU 机器上用 openEuler 容器跑。

它量的是：一个 decode 步里主机 Python 为图下发做的事（元数据构建、参数解析与绑定、提交循环）。它**不**量 torch_npu/CANN 内部、设备时间，也**不是**功能或端到端测试。

## 从哪开始

| 你要做什么 | 看 |
|---|---|
| **在内网服务器上把测试跑完并回传结果** | `intranet/AGENT_TASK.md`（完整任务书：步骤、验收表、故障对照、禁止事项） |
| **（暂停）有 NPU 的真机上跑完整的 vllm-ascend 测试** | `real/AGENT_TASK.md`（现在只做第 0 步摸底；B 补丁与 S0 打点尚未入库） |
| 了解测试设计 | `dispatch_ab_mock/对比测试方案.md`；NUMA 部分看 `dispatch_ab_mock/NUMA测试设计.md` |
| 手动跑一次 | `dispatch_ab_mock/README.md` |
| 改测试本身 | 下面"改动规则" |

## 目录

```
AGENTS.md                  本文件
intranet/                  内网执行：任务书、环境自检、自动选核、perf 计数、一键脚本、打包
  AGENT_TASK.md            任务书（零上下文可读）
  check_env.sh             只读自检；Python < 3.10 退出码 1
  pick_cpus.py             从允许的 CPU 里挑 本地节点 / 同路跨节点 / 跨路 三个核
  perf_ab.py               perf stat 包住 run_ab.py --bench，折算每步 cycles / instructions
  run_all.sh               一键：自检 → 拓扑 → 选核（只绑核）→ 全矩阵 → perf → 打包
  numa_plan.py             按 NUMA 拓扑生成放置方案：auto / local / cpu_only / same_socket / cross_socket
  run_numa.sh              一键 NUMA 版：自检 → 拓扑 → 放置方案 → 每个方案一个独立进程 → 合成报告 → 打包
  report_text.sh/.py       把全部结果压成约 40 行纯文字汇报：内网文件带不出来时，这是交付物
tools/compare_text_report.py  外网侧：解析文字汇报，和 CI 的 N2 / EPYC 数字对比，按预判规则给结论草稿
  pack.sh                  打包 + sha256，打印回传清单
real/                     真机（有 NPU 的宿主机）阶段：硬件摸底、镜像准备指南、起容器、环境核对、基线 bench
  AGENT_TASK.md            真机任务书（分"外网操作员"和"内网 agent"两段）
  survey_npu_host.sh       宿主机只读摸底：NPU 型号、驱动/固件版本、docker、磁盘
  IMAGE_PREP.md            在外网构建 main 镜像并 docker save 的步骤（含版本栈）
  run_container.sh         按硬件类型起容器（官方 docker run 参数）
  verify_env.py            容器内核对：版本、源码与 harness 的 A 一致、UpdatableGraph 生效
  bench_serve.sh/.client   基线：vllm serve + vllm bench serve（并发 8 / 16）；S0=1 开打点，NUMA_NODE=N 用 vLLM 自带的 --numa-bind-nodes
  s0_tracer.py             S0 分环节打点：不改被测代码，进程内挂钩子逐步记 CSV；launch / summarize / --selftest
tools/update_source.py    跟进 main：整体替换 source/ 并重写 SOURCES.json（需联网）
dispatch_ab_mock/          测试包（可整体拷走）
  run_ab.py                入口；--bench 是只跑循环、给 perf 用的模式；--cpu 绑核、--membind 绑内存节点
  numa_policy.py           NUMA 内存策略（ctypes 调 set_mempolicy，不依赖 libnuma）+ 拓扑 + 逐页验证
  numa_report.py           把多个放置方案的 ab_*.json 合成一份 NUMA 对比报告
  NUMA测试设计.md           为什么按 NUMA 设计、怎么控制、结果怎么读
  mock_npu.py              torch / torch_npu 替身，跨界计数
  main_src.py              vendored 源码校验与加载
  variant_b.py             B / B+
  source/                  main 的 5 个源文件 + SOURCES.json（sha256）
  results/                 输出（git 忽略）
ci/  .github/workflows/    GitHub Actions：x86_64 / aarch64 runner 上用 docker 跑 openEuler 镜像
ci-results/                CI 跑出的报告，按 架构/镜像 分目录
.research/                 研究档案：环节拆分、PR 证据表、配对块分析脚本、trace 模板
*.md（根目录）              研究文档；总览是 `鲲鹏920_图下发_流程拆分与优化空间.md`
```

## 改动规则

- **`dispatch_ab_mock/source/` 不可手改。** 它是按字节 vendored 的 main 源码，`SOURCES.json` 记录 sha256，`run_ab.py` 启动时校验，不符即拒绝运行。要跟进 main 用 `python3 tools/update_source.py <commit>`（需联网）整体替换并重写 `SOURCES.json`，然后重跑 `run_ab.py --quick` 确认三项正确性核对通过。
- **只用标准库。** 不能引入 numpy、torch、yaml 等任何第三方依赖；内网机器不能 pip。
- **A 必须是 main 的代码。** `mock_npu.py` 只替换 torch / torch_npu / 驱动这一层，且替换函数要与真实接口同名同关键字签名。不要为了让数字好看去改 mock 的成本。
- **改了 `dispatch_ab_mock/**` 或 `intranet/**` 要过 CI**：push 到 main 或提 PR 会自动在 x86_64 上跑 openEuler 容器（见 `.github/workflows/openeuler-mock-ab.yml`），结果提交到 `ci-results/`。手动触发可加跑 aarch64 runner。
- 本机 Python 3.9 只能用 `python3 run_ab.py --dev-py39` 验证脚本；这种输出带"开发模式"标记，不能作为结果。
- 结果文件（`results/`）不进仓库；`ci-results/` 只由 CI 的发布任务写。
