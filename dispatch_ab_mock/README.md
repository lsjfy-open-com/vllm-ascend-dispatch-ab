# dispatch_ab_mock — 图下发主机侧 A/B 对比（NPU 调用 mock）

方案与解读口径见 `对比测试方案.md`。本文件只讲怎么跑。

## 这是什么

- **A** = vllm-ascend main 原版（`source/` 里按字节 vendored，sha256 校验）+ NPU 调用 mock
- **B** = 主机侧优化版（可落地）+ 同一套 mock
- **B+** = 优化版进阶（任务间共享 kwargs，需真机验证）+ 同一套 mock

只用 Python 标准库。不需要 torch、CANN、NPU、网络。需要 **Python ≥ 3.10**。

## 跑

```bash
# 0. 整个目录拷到服务器后，先采一遍拓扑（只读），用来挑核
bash collect_env.sh

# 1. 用本地 openEuler 镜像跑（不 build）
IMAGE=<openEuler 镜像> CPUS=0-3 MEMS=0 ./run_docker.sh --cpu 0 --cpu 64 --matrix full

# 2. 或 build 后跑
docker build --build-arg BASE=<openEuler 镜像> -t dispatch-ab .
docker run --rm --cpuset-cpus=0-3 --cpuset-mems=0 -v "$PWD":/work dispatch-ab --cpu 0 --cpu 64

# 3. 或服务器自带 python3 >= 3.10，直接跑
python3 run_ab.py --cpu 0 --cpu 64 --matrix full
```

- `--cpu` 可重复；每个核跑一遍全部夹具，报告按核分段。建议同一路的两个 NUMA 节点各取一核，再取另一路一核。
- 默认 15 轮 × 200 步；`--quick` 冒烟（5 × 50）。
- 输出在 `results/`：`*.json`（含逐轮原始值 `raw_us`）+ `*.md`（中文报告）+ `*.paired.csv`（逐轮 A/B 配对值，喂给 `.research/kunpeng920_pack/analysis/paired_blocks.py`）。
- `--bench <阶段> --variant <A|B|B+>`：只跑循环、不出报告，给 `perf stat` 包在外面数硬件计数器；`intranet/perf_ab.py` 封装了这一步。`samples/` 里是报告样例，来自 macOS + Python 3.9 开发模式，数字不能引用。

## 文件

| 文件 | 作用 |
|---|---|
| `run_ab.py` | 入口：校验源码 → 回退用例 → 每核每夹具：正确性核对 → 交错计时 → 跨界计数 → 灵敏度 → 报告 |
| `mock_npu.py` | torch / torch_npu / vllm.logger 替身，跨界计数与轨迹 |
| `main_src.py` | 源码校验与加载；按名字抽取 `build()` 链路、provider、mask builder、重放段 |
| `variant_b.py` | B / B+ 实现 |
| `source/` | main `21cbba2b` 的 5 个文件 + `SOURCES.json`（git blob sha、sha256、用途） |
| `对比测试方案.md` | 测什么、A/B 定义、mock 边界、怎么读、验收口径、效度威胁 |

## 更新 main 源码

`source/SOURCES.json` 里的 sha256 不匹配时脚本拒绝运行。要跟进 main：替换 `source/` 下的文件，更新 `SOURCES.json`，跑 `python3 main_src.py` 确认能加载，再看 `run_ab.py` 启动时打印的字段清单是否变了。
