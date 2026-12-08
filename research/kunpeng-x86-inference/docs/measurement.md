# 从一次原始采集到一份配对报告

一份报告回答一个问题。例如，在相同型号单卡上用相同请求运行同一软件版本，比较 x86 与鲲鹏的正式生成耗时。另一份报告可以只比较鲲鹏上调整前后的耗时。跨机运行的设备型号、数量、固件或实际序列长度不同，只能建立整栈案例，不能套用本报告的主机对照。

## 登记实验

先固定同一个模型、权重与 tokenizer 修订、精度、TP/DP、请求大小、种子、到达方式、stream 和图模式、CANN/驱动及框架版本、核预算、CPU 计量范围。核对物理卡型号及容量、容器可用 CPU 和卡亲和节点，保存每台机的环境清单。记录预期一致的条件及唯一要改变的因素，用该清单的 SHA256 作 `config_id`，台型和候选名另记。相同字符串只能证明运行记录引用同一清单，架构包、负载和实际绑核仍要核对。

同机比较固定 A 为基线、B 为候选。先复跑 A/A 测定重复噪声，再以 AB、BA 交替运行；每格都是独立启动的进程。跨机若 A 为 x86、B 为鲲鹏，则 B/A 大于一代表鲲鹏的相应数值更大。两台机分别做 A/A、B/B。用 `run_pair.py` 同时在两台机器启动同一工况时，将该块标为 `parallel`，使用采集器产生的相同 `pair_token`；此时两个位置用于区分行，报告记为 PAR。跨机顺序执行与双机同时执行各出一份报告。仅探针版收集时间线；正式无探针的延迟数据单独分组。

## 导入一次实际服务测量

先用同目录的 `tools/run_trial.py` 执行 `tools/service_trial.py`。远程采集成功后也可使用本地回收的单边目录。`manifest.json` 必须有成功状态，`service-metrics.json` 提供计量窗口。服务导入器会重算 requests.jsonl 的输入、输出哈希并核对延迟数组。外部客户端可直接依下述规范化格式导入。每轮单独存一份设计 JSON。在项目目录下，运行以下命令导入单次结果并分析已汇总的独立块。

```sh
python3 tools/analyze.py import-service "$RUN_DIR" --design "$DESIGN_JSON" --append "$TRIALS_JSONL"
python3 tools/analyze.py report "$TRIALS_JSONL" --output "$REPORT_MD"
```

例如，某个双机配对的 x86 边设计文件采用以下结构。把配置指纹和设备换成实机已核实的值。另一侧用同一个 block、config_id，设置 variant 为 B，order_index 为 2。A/A 和 B/B 分别用同一台机器上两次独立的串行采集及单独的 block。也可省去 `--append`，让每个导入命令输出独立 JSONL，再把多个文件交给 `report`。使用同一 append 文件时顺序导入；重复导入的 trial_id 会在汇总时被拒绝。

```json
{
  "experiment": "decode-tp1", "workload": "fixed-prompts-streaming",
  "comparison": "cross_host", "config_id": "<共同清单的SHA256>",
  "accelerator_id": "<相同的实际NPU子型号、HBM容量和数量>",
  "block": 3, "order_index": 1, "variant": "A", "execution": "parallel"
}
```

默认从 manifest 读取 host_id、arch、profile、cache、trial 标识。容器临时 hostname 会变时，可在设计里填已核实的物理 host_id。导入器读取 workload_digest 以核对实际客户端配置及有序 prompt。端口、提交时间等运行状态不应写入共同指纹。两端必须使用相同的模型服务名或由已验证的适配器规范化。配对前检查原始 requests.jsonl 中的请求 ID、实际输出 token ID 与结束原因。若被测实现允许近似输出，单独建立质量评估实验；这里要求每块对应行的有序生成摘要精确相同。两边输出一致仍须结合参考输出或既有精度测试验收模型正确性。

## 无硬件依赖的规范化格式（版本 1）

每行对应一次原生运行。没有设备时，可以导入已有真实运行或执行 CPU 主机探针。保留来源文件、脚本和环境指纹。不要从图表估读原始请求或输出 token。

- 共用必填项为 `schema_version=1`、全局唯一的 `trial_id`、`experiment`、`workload`、`comparison`（same_host_ab 或 cross_host）、`config_id`、`block`（非负整数）、`order_index`（1/2）、`variant`（A/B）、`host_id`、`arch`（aarch64/x86_64）、`kind`、`accelerator_id`、`profile`、`cache`（off/cold/warm）、`elapsed_s` 和 64 个小写十六进制字符的 `correctness_digest`。这里的 elapsed_s 是正式测量窗墙钟。SHA256 用于完整有序输出；主机夹具需对照全部结果及回退语义后再导入。对于 A/A、B/B，两个位置写同一个 variant。默认 `execution=serial`。并行设计的每行须带采集器生成的 pair_token。
- 服务还须给出由运行输入计算的 `workload_digest`（SHA256），并填 `kind=service`、真实 `accelerator_id`、正整数 `output_tokens`、`request_count`、逐请求 `ttft_ms`，可写 `tpot_ms` 和逐 token `itl_ms`。request_count 只含成功完成的正式请求；发生请求失败就把本轮判为失败，不能删除慢请求后导入。TPOT 为一次请求从首到末 token 的时间除以输出 token 数减一。流式客户端的 ITL 只取相邻两个各含一个 token 的 chunk；标记 `itl_scope=adjacent_single_token_chunks`。使用服务端真实逐 token 时间戳则标为 `token_timestamps`。两侧无法得到原始间隔时填 `unavailable` 和空列表。不可将一个 chunk 均分为多个伪样本，也不能将 TPOT 当作 ITL。输出中如有多 token chunk，TTFT 和 TPOT 描述客户端可见的 chunk 到达时间；原始到达时间与每块 token 数均保留。TTFT 是客户端收到首个有效 token chunk 的时延，含传输和排队。
- CPU 探针填 `kind=host`、`accelerator_id=none`、`profile=none` 和逐操作 `call_ms`。每轮迭代若测的是多个操作的总耗时除以个数，该数仅是均值，应改用原始每操作计时，或直接用 `tools/host_replay.py compare` 的独立阶段对照。用 CPU 夹具报告下发开销时不生成设备执行时间。
- 可选 `cpu_s` 是同一正式窗口的 CPU 秒数。给出 `cpu_scope`，可选 `thread`、`process`、`server_process_tree`。服务适配器根据 Linux /proc 的窗口前后读数统计服务进程树，PID 集合不稳时填 null，不含负载发生器。秒/千输出 token = cpu_s × 1000 / output_tokens。不能用进程墙钟补缺。可选 `ready_s` 是启动到健康探测成功的墙钟；warm 缓存恢复与 cold 缓存启动各出一份报告，首次请求另看 startup-metrics.json。
- `profile=none` 的正式运行允许缺少时间线，报告只给观测差异。带 `torch-npu` 或 `msprof` 的采集在导入时检查 trace-inventory.json 引用的非空原始样本，以及至少一种有效导出。JSON 路径接受 trace_view.json 或 msprof_*.json 内的非空事件数组；仅有 DB 时，接受采集器识别的 msprof_<时间戳>.db、ascend_pytorch_profiler_<rank>.db 或 ASCEND_PROFILER_OUTPUT/analysis.db，重读归档文件并验证 SQLite 文件头。外部规范化导入需自行完成同样核验，再写 `trace_verified=true`。核实时间线覆盖目标窗口与 rank 后才能支持阶段归因。若需要跨 host 和 device 的时间连接，使用 profiler correlation id 或受支持的统一钟。

## 如何阅读结果

每次调用 report 只接受同一 experiment、workload、comparison、config_id、kind、accelerator_id、profile、cache 与度量口径。交叉架构必须出现不同的 ISA；同一变体需保持主机及架构稳定。同一 block 恰好两个独立 trial，检查输出摘要、工作量。缺少配对、重复、摘要不符或混入不同配置时，以非零退出。失败与剔除的轮次保留在原始证据中，另附原因。

每轮对真实样本取 nearest-rank 分位数，再在独立 block 间计算 B/A 和等权配对中位数。p95、p99 每轮至少分别有 20、100 个原始观察才展示；此门槛只保障分位数有对应秩。报告列出每臂总样本数、每轮范围与可观测 ITL 的比例。多 token chunk 导致的观测缺口可能有偏；即使门槛满足，局部可观测的 ITL 也不能代表全量尾延迟。

报告在至少 3 个 AB 加 3 个 BA 且数量相等，或 6 个跨机同时测量的配对，并具有至少 2 个 A/A（跨机还需 2 个 B/B）后，按顺序分层进行 2,000 次 block bootstrap，报告探索性 95% 区间。每项指标的重复噪声上界取 A/A、B/B 中最大的绝对对数比。重复不足或任一有效对缺失时仅描述结果。阈值是这套协议的报告规则；抖动大时仍须增加独立重复。单对包含数千 token 也只算一次运行配对。参数未经匹配，或同型卡缺失时，外部结果只能作上下文。

## 四格判断某项优化是否缩小鲲鹏与 x86 的差距

同一 block 做两次 `run_pair.py`。一次在两台机器上运行 A，另一次在两台机器上运行 B。为这个分析使用 `comparison=four_cell`、`execution=parallel`；这里 A、B 表示软件实现。config_id 仍覆盖共同模型与部署配置，另以 `code_id` 记录各自源码修订、补丁和开关清单的 SHA256。同一版本的两架构使用相同的源码清单，两边的原生二进制哈希另记在各自的证据里。

同一次启动回收的 arm、x86 两个目录使用完全相同的设计 JSON 导入，主机和架构由 manifest 读取。A 先运行的 block 中 A 填 order_index=1、B 填 2，反序 block 则互换。每次跨机启动的 pair_token 必须唯一，不同版本使用不同 token。这个标识证明两边由同一次双机任务派发，模型加载耗时不同仍可能使正式生成窗口错开。若要研究同时段外部负载，另加就绪屏障，并验证时钟同步和两边实测窗口的交集。普通干预用 `block_kind=effect`，A/B 的 code_id 必须不同；A/A 噪声轮写 `block_kind=aa`，两次运行分别占 A/B 位置，但两者 code_id 都填原版。在所有 block 中保持同一台鲲鹏与同一台 x86。对应四行的输出摘要或 token 数不一致会拒绝比较。

```sh
python3 tools/analyze.py import-service "$A_DIR/arm" --design "$DESIGN_A" --append "$FOUR_CELLS"
python3 tools/analyze.py import-service "$A_DIR/x86" --design "$DESIGN_A" --append "$FOUR_CELLS"
python3 tools/analyze.py import-service "$B_DIR/arm" --design "$DESIGN_B" --append "$FOUR_CELLS"
python3 tools/analyze.py import-service "$B_DIR/x86" --design "$DESIGN_B" --append "$FOUR_CELLS"
python3 tools/gap.py "$FOUR_CELLS" --output "$GAP_REPORT"
```

每块分别计算 R_old = 鲲鹏 A / x86 A、R_new = 鲲鹏 B / x86 B，以及双比 R_new / R_old。报告给出两平台绝对值、各自的 B/A、以上三个比值和样本数。用 |ln R_new| − |ln R_old| 衡量距平价的变化，可处理候选越过平价及吞吐指标分子分母的方向。该差值的顺序分层配对 95% 区间完全低于 A/A 噪声带时，报告“差距缩小”。两平台中更快的一端退化也可能缩小差距，判断投资价值时同时看鲲鹏 B/A、吞吐及 TPOT。时间线与无探针数据分别操作。


做多核、NUMA 或运行时开关的四格消融时，`code_id` 取该条件的**实现与生效参数清单**的 SHA-256，包括源码/补丁摘要、开关、总工作核数、线程角色和 NUMA 策略。这样同一二进制的两个不同配置也能区分。两架构共享该条件的逻辑定义（例如“提交核 + 一个同节点准备核”），各自实际 CPU 编号、拓扑和二进制摘要附在机器清单。跨条件不变的模型、工作量、卡与负载规则进入 `config_id`。若问题是“鲲鹏四核能否追平 x86 一核”，将对应的实测绝对值另列为不同核预算的容量对照，注明各自 CPU 秒；只有同一逻辑核预算的两端才能组成上面的四格。
