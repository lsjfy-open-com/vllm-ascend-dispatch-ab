# vllm-ascend 图下发主机侧测试（鲲鹏 920 / NPU mock）

对 vllm-ascend **main**（`28e99314`，2026-12-02）图下发路径做的测试准备。核心是一套**不需要 NPU、不需要 torch、只依赖 Python 标准库**的 A/B 对比，可以在内网的鲲鹏服务器上用 openEuler 容器跑。

## 先看哪个

| 想知道 | 看 |
|---|---|
| **我是 coding agent，要在内网服务器上跑这个测试** | `AGENTS.md` → `intranet/AGENT_TASK.md` |
| **（暂停）有 NPU 的真机上跑完整的 vllm-ascend（main）测试** | `real/AGENT_TASK.md`；镜像怎么准备见 `real/IMAGE_PREP.md` |
| 怎么在内网跑 | `dispatch_ab_mock/README.md` |
| 测什么、A/B 怎么定义、mock 边界在哪、怎么读结果 | `dispatch_ab_mock/对比测试方案.md` |
| 为什么选这些优化项（总览） | `鲲鹏920_图下发_流程拆分与优化空间.md` |
| 每个环节具体改哪里、谁改、怎么验收 | `鲲鹏920_图下发_技术方案.md` |
| 逐环节代码行号与社区证据 | `鲲鹏920_图下发全环节拆解与优化方案.md`、`.research/vllm-ascend_host侧PR证据表_20261130.md` |
| 公开基线、官方 benchmark 套件、profiler | `公开测试资源与baseline对比方案.md` |
| GitHub Actions 在 openEuler 容器里跑出的 x86_64 / aarch64 结果 | `ci-results/` |

## 内网三步

```bash
git clone <本仓库> && cd <本仓库>
bash intranet/check_env.sh        # 自检
bash intranet/run_all.sh          # 一键：选核 → 全矩阵 → perf → 打包
bash intranet/run_numa.sh         # 一键 NUMA 版：14 个放置方案（核 × 内存节点），每个方案独立进程
bash intranet/report_text.sh      # 把结果压成 40 行文字；文件带不出内网时抄这块文字
python3 tools/compare_text_report.py 文字.txt   # 外网侧：解析文字并与 CI 数字对比
```

按最后打印的回传清单把 `bundle_*.tar.gz` 拷出来即可。手动方式（指定镜像、指定核）见 `dispatch_ab_mock/README.md`。

要求 Python ≥ 3.10（openEuler 24.03 自带 3.11；22.03 的 3.9 不行）。不联网、不装包。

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
  main_src.py          main 源码校验与加载
  variant_b.py         B / B+
  source/              vendored main 源码 + SOURCES.json
  Dockerfile / run_docker.sh / collect_env.sh
  samples/             报告样例（macOS 开发模式，数字不可引用）
intranet/              内网执行：AGENT_TASK.md 任务书、check_env.sh、pick_cpus.py、perf_ab.py、run_all.sh、numa_plan.py、run_numa.sh、pack.sh
ci/ci_run.sh           GitHub Actions 用：docker 拉镜像 → 跑 → 结果落 ci-results/
.github/workflows/     openEuler 容器内运行的工作流
.research/             研究过程档案（x86 探针、配对批测方法、PR 证据表等）
```
