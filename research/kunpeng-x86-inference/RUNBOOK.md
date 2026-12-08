# 鲲鹏与 x86 双机采集

两台 Linux 主机分别启动同一工作负载，控制机同时通过 SSH 派发并收回两份记录。一次配对要保持模型文件、输入、采样、版本、TP、图模式、可用物理核数及负载一致。NPU 组还要匹配加速卡 SKU、数量、互连、驱动与 CANN。两台设备型号不同的结果写为整机比较。跨机比较时使用各机单调时钟算出的时长。pair_token 证明同次并发派发。若要判断两个生成窗是否在真实时间上重叠，另录两机时钟校准误差与 UTC 窗口，或在服务 ready 后设置同步屏障；模型启动时间可以不同。

## 本地检查配对与证据目录

从本目录执行 `python3 -B -m unittest discover -s tests -p test_runner.py -v`，可复验临时目录中的缓存冷暖、真实退出码、超时、回收、模拟 profiler 和原始证据门槛。

在本目录执行以下命令。用两个临时目录模拟双端退出与回收。两份 manifest 会标明 `loopback_test=true`，这些数据仅用于检查工具。

```bash
smoke=$(mktemp -d)
for side in arm x86; do
    mkdir -p "$smoke/$side/tools"
    cp tools/run_trial.py "$smoke/$side/tools/"
done
python3 tools/run_pair.py --arm local --x86 local \
    --arm-dir "$smoke/arm" --x86-dir "$smoke/x86" --output "$smoke/collected" \
    --loopback-test --lane cpu --cache off --trial smoke -- \
    python3 -c 'import os; print(os.environ["BENCH_TRIAL_DIR"])'
cat "$smoke/collected/smoke/pair.json"
```

## 准备两台已有权限的机器

以下命令在本目录执行。用 SSH 配置定义别名 `bench-arm`、`bench-x86` 及端口、登录用户、已核验的主机密钥。示例假定两台机器都有可写目录 `/work/llmbench`，本地模型在 `/models/testmodel`。按机器实况替换它们。若用容器，SSH 入口、Python、采集工具和权重应位于同一被测运行环境。

```bash
for host in bench-arm bench-x86; do
    ssh -o BatchMode=yes "$host" 'mkdir -p /work/llmbench && uname -m && df -h /work/llmbench'
    rsync -a --exclude 'results/' --exclude 'collected/' --exclude '__pycache__/' ./ "$host:/work/llmbench/"
done
```

在每台机器准备 `/work/bench-env.sh`，从已安装的同版运行栈加载 CANN 环境并激活当前架构的虚拟环境。将实际路径、允许的卡编号和 CPU 集合填入各机文件。示例中的 `ASCEND_RT_VISIBLE_DEVICES` 是该节点上分配给实验的卡。

```bash
. /usr/local/Ascend/ascend-toolkit/set_env.sh
. /work/venvs/llm/bin/activate
export ASCEND_RT_VISIBLE_DEVICES=0
export OMP_NUM_THREADS=1
```

```bash
for host in bench-arm bench-x86; do
    ssh "$host" "bash -c '. /work/bench-env.sh && command -v python3 vllm msprof && python3 -V && python3 -m pip show torch torch-npu vllm vllm-ascend && npu-smi info && npu-smi info -t topo && numactl --show && lscpu -e'"
done
```

在每台主机记录宿主 CPU 型号、物理核和 SMT、有效频率、容器 cpuset/配额、允许的内存节点、卡的物理编号与 PCI/NUMA 拓扑。固定双方可用核数及内存策略，日志中同时保留实际核号。使用自备启动器时，应将 `taskset` 或 `numactl` 放在有相应权限的前台进程外层，并从各 worker 的 `/proc/<pid>/status` 核实 `Cpus_allowed_list` 及 `Mems_allowed_list`。同名模型目录应校验权重、索引、config 与 tokenizer 的 SHA-256，记录 revision、模型摘要、软件构建 ID 与 CANN/驱动版本；下载和解压在正式计时前完成。CPU-only 组使用同一 CPU 工作负载，跳过设备和 CANN 准备。

## 成对启动与回收

示例使用 Bash 数组。第一个计时窗口从构造新服务到 ready，适配器还会在 ready 后完成固定请求并关闭服务。打开 profiler 的轮次单独跑。每个调用应使用新的 `--trial` 名称。两台机器支持不同的虚拟环境或不同的可信 setup 文件。

```bash
pair=(python3 tools/run_pair.py
      --arm bench-arm --arm-dir /work/llmbench --arm-setup /work/bench-env.sh
      --x86 bench-x86 --x86-dir /work/llmbench --x86-setup /work/bench-env.sh
      --output collected --lane npu --timeout 2400)
# 版本、模型摘要、capture 配置与每个独立实验块都要纳入 cache-key。
key=qwen-testmodel-revA-tp1-b1-stackA-block01
work=(python3 tools/service_trial.py --port 18881 --model-name research-model
      --batch 1 --input-len 128 --output-len 64 --rounds 6 --startup-timeout 1200 --
      vllm serve /models/testmodel --served-model-name research-model
      --host 127.0.0.1 --port 18881 --tensor-parallel-size 1)

"${pair[@]}" --trial b01_cold --cache cold --cache-key "$key" -- "${work[@]}"
"${pair[@]}" --trial b01_warm --cache warm --cache-key "$key" -- "${work[@]}"
```

核对服务打印的 effective graph config 和真实命中；同一个模型在某些栈上可能默认 eager，需给 `vllm serve` 追加该版本支持的图配置。两机若需不同 CPU 编号，可在同一路径放置分别审查过的启动脚本，由脚本绑定各自核并 `exec` 服务。把两份脚本和命令行随记录保存。不得把口令、token 或私钥放在命令行或 setup 输出中。

- `--cache cold` 独占创建 `results/caches/<key>`，将 `VLLM_CACHE_ROOT`、`XDG_CACHE_HOME`、`TRITON_CACHE_DIR`、`TORCHINDUCTOR_CACHE_DIR`、`ASCEND_CACHE_PATH` 指向独立子路径。若 workload 显式覆盖编译缓存目录，改成使用 `BENCH_CACHE_DIR` 下对应目录。只有命令成功且缓存非空才登记 seed。该范围是软件缓存，不包含操作系统页缓存、固件、远端自动调优服务或未使用这些变量的自定义磁盘缓存。离线加载本地权重避免模型缓存污染。
- `--cache warm` 在同一台机器复用冷运行的 key，仍启动新进程。用后端日志确认具体 AOT、kernel 或图产物命中。跨架构各自生产和读取产物；同一目录上的并发任务会被锁拒绝。对照不同实现时两侧先分别构建各自缓存；独立实验块使用独立 key。模型、版本、编译参数、图规格或自定义算子变化时换 key。
- `--cache off` 表示沿用命令自己的缓存策略，适合 CPU 主机回放或已有明确缓存管理的适配器，此时 `BENCH_CACHE_DIR` 为空。它不清空任何目录。候选与基线做 A/A 和顺反序 A/B，保持 CPU/设备占用、请求内容、模型输出一致。
- `--lane cpu` 可运行普通 token 化 argv，例如 `-- python3 path/to/replay.py ...`。适配器从 `BENCH_TRIAL_DIR` 取得工作负载证据目录，从 `BENCH_PROFILE` 取得采集模式。前台程序必须等工作负载和持有设备的子进程结束才退出，服务类适配器应在 `finally` 中清理自行启动的所有 worker。

## 双机 CPU 回放

如需先复测纯主机路径，将仓库已有夹具同步到两端，避免租机后用另一版回放对照。下面从本研究目录执行。每台的 `/work/bench-env.sh` 单独用 `export BENCH_CPU_ID=实际核号` 指定 `BENCH_CPU_ID` 为实际允许的本地物理核，使用相同的 CPython 小版本。工作区夹具为 21cbba2b；与旧 CI 的 28e99314 使用不同版本，详见[设计文档](docs/design.md)。

```bash
for host in bench-arm bench-x86; do
    rsync -a --exclude results/ --exclude __pycache__/ ../../dispatch_ab_mock/ "$host:/work/llmbench/dispatch_ab_mock/"
done
python3 tools/run_pair.py \
    --arm bench-arm --arm-dir /work/llmbench --arm-setup /work/bench-env.sh \
    --x86 bench-x86 --x86-dir /work/llmbench --x86-setup /work/bench-env.sh \
    --trial host_fia_01 --lane cpu --cache off -- \
    bash -c 'exec python3 tools/host_replay.py run --mock-dir dispatch_ab_mock --commit 21cbba2bbc8f4075195439fd8283ed7d9f7e72d6 --cpu "${BENCH_CPU_ID:?set an allowed physical CPU}" --output "$BENCH_TRIAL_DIR/host-replay.json"'
python3 tools/host_replay.py compare collected/host_fia_01/arm/host-replay.json \
    collected/host_fia_01/x86/host-replay.json > collected/host_fia_01/compare.csv
```

## 启动期 msprof 与稳态 torch_npu

**启动诊断**使用同一应用和新 key，在正式计时之外抓一次全过程。此命令的 trace 同时包含随后的请求；以服务启动、模型加载、编译、图 capture、ready 等主机日志与 trace 标记划分阶段，记录打点覆盖范围。CANN timeline 能显示 ACL 调用和设备工作，对纯 Python/编译子进程时段应另采 CPU profile 和每 PID 时间。

```bash
"${pair[@]}" --trial diag_start01 --cache cold --cache-key diag-start-b01 \
    --profile msprof -- "${work[@]}"
```

runner 在目标机调用 `msprof --application=... --output=<trial>/trace`，应用退出码和 profiler 退出码分别记录。检查 `msprof --help` 对应版本是否支持应用启动模式及其子 worker 覆盖。在卡上执行工作的 rank 都须在产物中出现。若版本仅采到启动父进程，应将 msprof 放进每个目标 worker 的入口，按 rank 分目录，或使用已验证的该版本多进程采集方式。原始数据的 `PROF_*/host`、`PROF_*/device_*` 与导出的 `mindstudio_profiler_output/msprof_*.json` 一同保存；部分版本需要稍后执行 `msprof --export=on --output=/absolute/path/to/PROF_...`。应从新的独立诊断试次验证采集完整性。[MindStudio 采集与结果目录](https://www.hiascend.com/en-sg/document/detail/en/mindstudio/2600/TITools/msProf/docs/en/getting_started/quick_start.md)

**稳态诊断**复用已完成构建的缓存，启用服务内 profiler。随附适配器在 ready 和 warmup 请求后调用本地服务的 `/start_profile`，在固定请求完成后调用 `/stop_profile`。随附适配器默认按 vLLM 0.30 的 `--profiler-config` 填入 torch profiler 和 `BENCH_TRACE_DIR` 输出目录；已有显式 profiler 配置时沿用该参数并校对目录。其他版本先核实 CLI 和 worker 后端。[vLLM 0.30 启动参数](https://docs.vllm.ai/en/v0.30.0/cli/serve/)确保 profiler backend 在模型 worker 上启用 CPU 和 NPU 采集。为诊断启动的新进程和正式无探针运行分别计时。

```bash
"${pair[@]}" --trial diag_decode01 --cache warm --cache-key "$key" \
    --profile torch-npu -- "${work[@]}"
```

若不用 vLLM HTTP 控制，在每个实际运行模型的 worker 内嵌入下列采集段，`run_one_fixed_measured_step` 替换为 runner 的真实单步；先在采集段外完成热身。TP 各 rank 使用不同子目录，保持同步调用顺序，结束时等待已提交的设备任务并 flush profiler。若只测提交延迟，记录提交边界和结束同步各自的时间。[Ascend PyTorch Profiler 指南](https://github.com/Ascend/pytorch/blob/master/docs/en/developer_notes/ascend_pytorch_profiler_user_guide.md)

```python
import os
from pathlib import Path
import torch_npu
from torch_npu import profiler as ap

rank = int(os.environ.get("RANK", "0"))
where = Path(os.environ["BENCH_TRACE_DIR"]) / f"rank_{rank}"
where.mkdir(parents=True, exist_ok=True)
with ap.profile(
    activities=[ap.ProfilerActivity.CPU, ap.ProfilerActivity.NPU],
    on_trace_ready=ap.tensorboard_trace_handler(str(where)),
) as prof:
    for _ in range(6):
        run_one_fixed_measured_step()
    torch_npu.npu.synchronize()
```

**采集验收**。wrapper 会检查原始采集文件和已导出 timeline 是否存在及非空，将文件名记录在 `trace-inventory.json`。使用 DB 格式时，runner 识别带 SQLite 文件头的 `msprof_<timestamp>.db`、`ascend_pytorch_profiler_<rank>.db` 或 `ASCEND_PROFILER_OUTPUT/analysis.db`。通过 MindStudio Insight 检查其中的实际事件；任意其他 SQLite 文件不作为导出依据。[CANN DB 导出](https://www.hiascend.com/doc_center/source/en/CANNCommunityEdition/910/devaids/Profiling/atlasprofiling_16_0021.html) · [torch_npu DB 格式](https://www.hiascend.com/doc_center/source/en/CANNCommunityEdition/910/devaids/Profiling/atlasprofiling_16_0033.html)

打开每个 rank 的 `trace_view.json`、`msprof_*.json` 或经 MindStudio 打开的厂商 SQLite 导出，逐 rank 核实 host ACL/API 和 device stream 两侧都有真实事件，检查 PID、物理卡、step/批次、使用的图模式、预期 capture/replay 以及采样开始结束标记。跟踪至少一组 H2D、event wait、图提交、设备起止的关联 ID；核对请求数、有效 token 数、输出摘要与关探针试次。导出只有 metadata、只录到 HTTP 父进程、漏任一 rank、窗口截断、无设备时间线、设备有其他业务占用时标记为证据不足，保存原件重采。导出的文件名本身不能证明 trace 覆盖了目标阶段。采集命令没有业务阶段或设备标记时，应将相关字段记为未观测。

## 补采 Linux 主机调用栈

启动 profile 若显示长时间没有设备事件，需区分编译子进程在工作、Python 单线程忙、阻塞等待。下例在两端提前安装并核实 `perf` 的采样权限，另开一个诊断试次，从服务进程启动前记录，默认继承子进程。不要和正式轮次混用；计时器启动、模拟客户端和 HTTP 前端也会被采到，分析时按 comm/PID/TID 找到真实 worker 与 compiler。PMU 事件因 CPU 型号而异，先从跨架构可用的 `cpu-clock` 开始；编译与符号化时保留 Python/native 栈可用程度。

```bash
"${pair[@]}" --trial diag_host01 --cache cold --cache-key diag-host-b01 \
    --profile perf-cpu -- "${work[@]}"
# 在产生该数据的目标机执行；将输出随原始 perf.data 一起归档。
perf report --stdio --sort comm,pid,symbol -i results/diag_host01/trace/perf.data
```

对各 PID 记录 wall、task-clock、context switches、允许的核；补做不同 CPU 核数时，按确认支持的计数器及其有效运行时间解释。若云实例屏蔽 PMU，保留失败记录并使用 worker 阶段墙钟/线程 CPU 和 NPU 时间线；在缺失的数据上不推断 cache miss 或 IPC。

`perf-cpu` 支持 CPU-only 与 NPU 两种工作负载，记录命令、事件、99 Hz 采样率、输出文件大小和退出状态。请在原机用 `perf report --header --stdio` 核对事件、采样数、目标 worker 及符号覆盖。保留 `profile=perf-cpu` 作为诊断证据，正式性能另跑 `--profile none`。

## 文件布局、核验与费用

每台目标机的 `results/<trial>/` 保留以下数据，控制机以 `collected/<trial>/{arm,x86}/` 分开收取。

- `manifest.json` 包含 argv、实际 profiler argv、架构、hostname、启动目录、缓存环境、起止 UTC、超时/退出状态、工作负载包装墙钟等。物理机器配对强制检查 `aarch64` 和 `x86_64`。wrapper 墙钟包含服务运行和退出，仅可作外层记录。
- `environment.json` 保存解释器和已装包版本、所选环境变量、可读的每核 MIDR、工具和命令中脚本 SHA-256、OS/cgroup 文件，以及每条 `lscpu`、`numactl`、`npu-smi` 等命令和输出/错误。若命令缺失，补采再判断对比资格。v1 cgroup 或容器子层路径若没有被默认采到，依据 `/proc/self/cgroup` 和挂载点补录实际限制。宿主 CANN/驱动、编译器、自建 wheel 或容器镜像 digest 也应归档。
- `stdout.log`、`stderr.log` 为运行日志；服务适配器另写 `service-metrics.json` 等应用证据。profile 模式附 `trace/`。先收两端完整证据，再用 `tools/analyze.py import-service` 从服务指标导入分析，详见 [测量口径](docs/measurement.md)。局部 API 时间、就绪和端到端延迟的分母分别保留。
- 控制机的 `pair.json`、每侧启动和传输日志用于定位 SSH、应用或收集失败。退出码为零仅说明采集程序成功完成；受控比较还需完成正确性和系统栈校验。公开分享前检查日志、路径、主机标识和 trace 中的请求数据。

每轮先查空间、独占卡及费用预算。预计费用为两台各自的计费时长乘小时单价再求和，计入预热、采集、导出和拷回。工作负载超时仅向本轮进程组发送终止信号，无法停止云平台计费。操作中断后检查目标机 `results/<trial>/manifest.json` 内 runner PID/child PGID、`ps` 和 `npu-smi info`，核对进程确属本轮及其启动时间，必要时仅终止已核准的该组和它另建会话的 worker。保留 `status=running` 的异常中断现场，另用新 trial 名和新的冷缓存 key 重试；正常结束但未传回的记录可执行原参数并增加 `--collect-only` 单独收取。

```bash
"${pair[@]}" --trial b01_cold --cache cold --cache-key "$key" --collect-only
```

归档时可逐端验证数据完整性。将 SHA 清单写在控制机，文件路径相对各试次根目录，校验命令与目标机均需 GNU 工具或兼容实现。示例假定本轮 arm 侧的最终目录已经封存。

```bash
ssh bench-arm 'cd /work/llmbench/results/b01_cold && find . -type f -print0 | sort -z | xargs -0 sha256sum' > collected/b01_cold/arm.sha256
(cd collected/b01_cold/arm && sha256sum -c ../arm.sha256)
ssh bench-x86 'cd /work/llmbench/results/b01_cold && find . -type f -print0 | sort -z | xargs -0 sha256sum' > collected/b01_cold/x86.sha256
(cd collected/b01_cold/x86 && sha256sum -c ../x86.sha256)
```

将源端与收回侧的校验输出都保留。对照每侧 `cpu.stat` 起止快照的 `nr_throttled` 和 `throttled_usec`，结合容器外的经授权监测识别混部影响；字段缺失时写明相应限制。原始 trace、每个 rank 的源日志和校验清单应放在一起。

配对命令不会购买、释放、重启或关停机器。结束时按平台操作停止计费实例，先确认两端结果已经回收，并分别核对计费面板与存储保留策略。
