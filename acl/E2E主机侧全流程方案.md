# E2E 主机侧全流程方案（E2E-H）

> 2026-12-02 定稿。回答三个问题：E2E-H 是什么、它能回答什么不能回答什么、怎么先花 10 分钟试出它可不可行再做。
> 配套脚本：`acl/e2e_probe.py`（可行性探测）、`acl/patch_overlay.py` + `acl/patch_b.sh`（B 补丁覆盖层）、`real/s0_tracer.py`（分环节打点，已加老路径 ⑤ 的钩子）。
> 名词提醒：本文里 **S1 / S2 / S3 单独出现时指"替身策略"**（见第 2.3 节）；**"技术方案 S2"** 指《鲲鹏920_图下发_技术方案》里"回移 main 已合入的 3 项"。两者不是一回事。

## 1. 三层口径：各自能回答什么

| 层 | 名字 | 在哪台机器 | 被测代码 | NPU 侧 | 一个 decode 步的时间里有什么 | 能回答 | 不能回答 |
|---|---|---|---|---|---|---|---|
| ① | **调用单价**（`acl/acl_probe.py`、`run_ab.py --acl-backend`） | 鲲鹏 920 + HDK + CANN，有卡，**不跑模型** | 仓库 vendored 的 main（`dispatch_ab_mock/source/`） | ctypes 直接调 ACL 运行时：一次异步 H2D、一次 record、一次 sync | 主机 Python（mock） + 真实驱动入口成本 | 每次跨界调用进驱动要多少 µs（按大小、锁页与否）；加回驱动成本后 B 的节省占比还剩多少 | 真实 vllm-ascend 版本的代码路径；模型其他环节；设备执行时间 |
| ② | **E2E-H**（主机侧全流程，本文） | 同上，但**装好 vllm-ascend 的容器** | 容器里**真实安装**的 vllm + vllm-ascend + torch（CPU 张量） | torch_npu 换成替身：只计数 / 返回同形状 CPU 张量，**不碰设备** | 主机侧全流程：调度、①② 输入准备、③ 元数据、⑤ 图参数更新的 Python 部分、⑥ 采样，外加 CPU 上真实算出的模型前向 | 真实版本（0.23–0.28）的代码在老路径上到底怎么走、每步调了哪些 torch_npu 算子、B 补丁打上去后**功能是否等价**（调用次数 / 顺序、张量形状）；给 `s0_tracer` 一个能逐步记 CSV 的活进程 | 任何真实设备时间；token 是假的；④ sync 等待时间；真实锁页 / H2D 成本 |
| ③ | **真正端到端**（`real/AGENT_TASK.md`，暂停） | 能起 vllm-ascend 容器、允许跑模型 | 真实安装栈 | 真卡 | 一切 | TPOT / 吞吐、B 在真机上的收益、④ 实际等多久 | ——（它就是终点，只是现在没有机器） |

一句话：**① 量"单价"，② 量"真实版本代码的主机侧流程 + 验证补丁等价"，③ 量"用户看到的时延"。** ② 不能替代 ③：它的输出 token 没有意义，设备时间为零。

## 2. E2E-H 是什么

### 2.1 架构（文字图）

```
┌──────────────────────── 容器：openEuler，python ≥ 3.10，已装 vllm / vllm-ascend / torch_npu ────────────────────────┐
│                                                                                                                   │
│   vllm entrypoint（真实）                                                                                          │
│     └─ Scheduler → NPUModelRunner（真实，vllm_ascend.worker.model_runner）                                          │
│          ├─ prepare_inputs ───────────── ①②   真实代码，CPU 张量                                                  │
│          ├─ AscendAttentionMetadataBuilder.build ── ③   真实代码；pin_memory().to(device) 落到替身                │
│          ├─ model.forward（真实 Qwen3 代码）                                                                       │
│          │     └─ ACLGraphWrapper.__call__ ───────────────── ④   torch.npu.current_stream().synchronize() → 替身，立即返回
│          │           ├─ aclgraph.replay() ─────────────── ④   替身：计数，不重放                                                  │
│          │           └─ update_full_graph_params ──────── ⑤   真实代码（acl_graph.py）                                             │
│          │                 └─ AscendAttentionBackendImpl.update_graph_params（真实，attention_v1.py，逐层）           │
│          │                       ├─ *_get_workspace ──→ 替身：返回 CPU int64 张量                                   │
│          │                       ├─ graph_task_update_begin / end ──→ 替身：计数                                   │
│          │                       └─ _npu_paged_attention 等算子 ──→ 替身：按 out= / 形状返回 CPU 张量                │
│          └─ Sampler ─────────────────────── ⑥   真实代码，CPU 张量                                                │
│                                                                                                                   │
│   替身层（本仓库提供）：sys.modules["torch_npu"] / ["torch.npu"] 指向替身；TORCH_DEVICE_BACKEND_AUTOLOAD=0             │
│                                                                                                                   │
│   观测：real/s0_tracer.py 在进程内给 ①–⑥ 套 perf_counter_ns()，逐步写 CSV；钩子 update_v1 / graph_call_update 覆盖 ⑤ 老路径   │
└───────────────────────────────────────────────────────────────────────────────────────────────────────────────────┘
                                                          │ 设备时间 = 0，token = 假
                                                          ▼
                              结果：每步各环节的 ns（主机侧参考上限）+ 跨界调用计数 + A/B 补丁的等价性核对
```

### 2.2 它测出来的数字怎么读

- **是"主机侧参考上限"**：设备时间为零、替身不耗时，所以每步时间 ≈ 纯主机 Python + CPU 上算模型前向的时间。真机上这些主机工作和设备执行是**重叠**的，真机 TPOT 不会因为去掉设备时间而等量减少。
- **④ sync 这一列不反映真实等待**：替身的 `synchronize()` 立即返回，所以 `sync_ns` 只剩调用开销。真机上这一列是"等上一步设备算完"，由设备时间决定，E2E-H 测不到。
- **⑤ 的读数才有比较意义**：`update_ns`（`update_graph_params` 全程）和 `graph_call_update_ns`（`update_full_graph_params` 全程）只含主机 Python 和替身调用，与 ① mock 里的 `update` 列同一口径，可以互相印证。
- **CPU 前向很慢，会淹没其他环节**：4B 模型在鲲鹏 920 上算一步是秒级，⑤ 只是毫秒级。所以 E2E-H 的价值不在整步时间，而在**分环节列**和**调用计数**。

### 2.3 三种替身策略

| 策略 | 做法 | 预判（依据见第 5 节） | 适合回答 |
|---|---|---|---|
| **S1** 整体替换 torch_npu + `rename_privateuse1_backend("npu")` | 让真 torch 把 `"npu"` 当合法设备名，张量却分配在 CPU | **不可行**：torch 没有给 PrivateUse1 注册 allocator 的 Python API（只有 C++ 的 `c10::SetAllocator`）；`torch.library.impl` 给 `aten::empty.memory_format` 挂一个返回 CPU 张量的 kernel 后能建出张量，但 `t.device.type == "cpu"`，vllm / vllm-ascend 里所有 `.device.type == "npu"` / `is_npu` 的判断都失效；即便用 `__torch_dispatch__` 子类硬撑，每个算子都会多一层 Python 分发，①②③ 的计时全被污染 | 确认"不写 C++ 就没有真 npu 张量"这个前提 |
| **S2** 真 torch_npu 导入 + 重定向到 CPU | 不替换 torch_npu；用 vLLM 的 platform 抽象 / `--device cpu` 让模型代码跑在 CPU 张量上 | **需要进一步验证**：vLLM v0.23.0 的 `--device` 已标记废弃，`DeviceConfig.device_type` 缺省取 `current_platform.device_type`；vllm-ascend 的插件 `register()` 无条件返回 `NPUPlatform`，所以 `current_platform` 仍是 NPU、`check_and_update_config` 照旧按 NPU 改配置；`vllm_ascend/` 里硬编码 `"npu"` 的地方要逐个看（探测会给出文件数 / 行数） | 如果走通，是"代码最真实"的做法：torch_npu 的 Python 层是真的，只有设备调用被拦 |
| **S3** 真 torch CPU 张量 + 未知算子兜底替身 | torch_npu 整体换成"任何 `torch_npu.<name>` 都返回同形状 CPU 张量并计数"的替身 | **最可能可行**：⑤ 老路径调用的 `torch_npu.*` 都是带 `out=` 或张量参数的；`torch.npu.*`（stream / event / graph_task_*）的做法和 `dispatch_ab_mock/mock_npu.py` 一样。不确定的是 `import vllm_ascend` 及其 `compilation.acl_graph`、`worker.model_runner` 在替身下能否导入（`acl_graph.py` 有 `dict[int, list[torch_npu._C._NPUTaskGroupHandle]]` 这样的注解，替身已为 `_C.*` 返回空类） | ③ 元数据 + ⑤ 图参数更新的真实代码路径、调用计数、B 补丁等价性 |

探测脚本会按 S1 → S2 → S3 各起一个子进程试，每个子进程都走同一条最小流程：`import vllm_ascend` → 建 4 元素张量 → 加法 → 一次 `torch.npu.graph_task_update_begin` 替身调用，报告"可行 / 不可行 / 需要进一步验证 + 卡在哪一步 + 原始异常"。

## 3. 三步：探测 → mock → B 补丁

### 第 1 步：探测（只读，约 5–10 分钟，不跑模型）

```bash
python3 acl/e2e_probe.py --model /models/Qwen3-4B          # 没有 --model 就跳过第 4 项
python3 acl/e2e_probe.py --model /models/Qwen3-4B --load-weights   # 可选：权重加载到 CPU，量加载耗时和 RSS（约 8 GB 内存）
```

它回答五个问题，结果写 `acl/e2e_probe.json`（schema `acl_e2e_probe/1`）并在屏幕上打印一段可直接抄走的文字汇报：

| # | 键 | 内容 | 判定 |
|---|---|---|---|
| 1 | `env` | torch / torch_npu / vllm / vllm_ascend 版本与路径；`torch_npu` 是否依赖 `libascendcl.so`（看 `/proc/self/maps` 和包内 `.so`）；`aclInit → aclrtGetDeviceCount → aclFinalize`（复用 `dispatch_ab_mock/acl_backend.py` 的 ctypes 封装，只这三个调用）；⑤ 老路径的符号在不在这 | 缺 torch 或 vllm_ascend → `false`，整个脚本退出码 2 |
| 2 | `stub_strategy` | S1 / S2 / S3 各一个子进程，带超时（默认 240 s，`import vllm` 首次很慢） | 任一可行 → `true`；有"需验证" → `unknown`；全不可行或超时 → `false` |
| 3 | `ops_scan` | 正则扫 `vllm/model_executor/models/qwen3.py`、`vllm/model_executor/layers/`、`vllm_ascend/` 里的 `torch_npu.*` / `torch.npu.*` 调用点，给出算子名清单和每个文件的调用；确认 Qwen3 层数来自 `config.num_hidden_layers` | —— |
| 4 | `model` | `config.json` 的层数 / 头数 / KV 头 / hidden / dtype；`--load-weights` 时 safetensors 加载到 CPU 的耗时、RSS 增量、参数量 | —— |
| 5 | `acl` | 子进程跑 `acl/acl_probe.py --no-timing` | 通过 → `true` |

退出码：**0** = 五项都探测完（某项"不可行"是结论，不是故障）；**2** = 环境不具备（没有 torch 或没有 vllm_ascend）；**1** = 脚本自身异常。
`python3 acl/e2e_probe.py --selftest` 在临时目录里放假的 torch / torch_npu / vllm / vllm_ascend / safetensors 包，验证整条流程、json schema、退出码 2、策略子进程超时；没有 torch 的机器（本机、CI runner）也能跑。

**探测结果怎么用**：`stub_strategy.best` 是 `S3` → 做第 2 步；只有 `unknown` → 先按第 4 节把 B 补丁的"等价性核对"做成不依赖整模型的形式；`false` → E2E-H 不可行，停在这里，① 和 ③ 之间不再有中间层。

### 第 2 步：mock（E2E-H 本体，待探测通过后再做）

用探测选出的策略起 vllm-ascend（eager 或图模式，见第 6 节风险 1），`S0=1` 开 `real/s0_tracer.py` 打点，跑几十个 decode 步，拿三样东西：每步各环节的 ns、跨界调用计数（层数 × 步数应能对上）、以及第 3 步 A/B 的等价性核对。
这一步的脚本**还没有写**：策略选哪一个、以什么模式起、哪些参数要改，都取决于探测结果，现在写会是盲写。

### 第 3 步：B 补丁（按版本，覆盖层方式）

容器里是 vllm-ascend v0.23.0 / v0.25.1rc1 / v0.28.0.rc1，**都不是 main**，所以 B 不能用 `dispatch_ab_mock/variant_b.py`，要按版本写成 patch 文件：

```bash
bash acl/patch_b.sh build  v0.23.0        # 拷 site-packages/vllm_ascend → /ab/patched/v0.23.0/，打 patches/v0.23.0/*.patch，写 sha256 清单和 diff
bash acl/patch_b.sh verify v0.23.0        # 启动测试前：A / B 清单和 build 时一致、diff 里的文件集合和现在的差异一致
bash acl/patch_b.sh run    v0.23.0 <命令…> # 以 PYTHONPATH=/ab/patched/v0.23.0 运行；import vllm_ascend 命中 B
```

原装的 `vllm_ascend` 一个字节不动（A），B 是打了补丁的拷贝，`diff -ru` 原文存档在 `acl/overlay_out/<版本>/overlay.diff`。补丁放 `patches/<版本>/`，命名规则见 `patches/README.md`。容器里没有可写的 `/ab` 时设 `AB_OVERLAY_ROOT=/tmp/patched`。

## 4. B 补丁在 0.23–0.28 上要改哪里

| 项 | main（仓库 vendored，① 的 A） | 0.23–0.28（容器，E2E-H 的 A） | 结论 |
|---|---|---|---|
| ⑤ 图参数更新的入口 | `UpdatableGraph.resolve_tasks` / `.update`（`compilation/updatable_graph.py`） | **没有 `updatable_graph.py`**。入口是 `compilation/acl_graph.py` 的 `ACLGraphWrapper.__call__` → `update_full_graph_params(attn_backend, …)` → `attn_backend.get_impl_cls()` 即 `attention_v1.AscendAttentionBackendImpl.update_graph_params(...)`（静态方法，逐层：查 workspace → `graph_task_update_begin` → 算子 → `graph_task_update_end` → `event.record`） | `variant_b.py` 的 B（捕获期建计划、只解析一次、只覆盖变化字段）**不适用**；要在 `update_graph_params` 上重写，补丁序号 `2xx` |
| ③ 每步 `pin_memory().to(device)` | 已去掉（#21191） | `attention_v1.py` build 里每步重传 `query_start_loc` | **技术方案 S2 的回移项，最确定的第一批 B**（`1xx`） |
| ⑤ 每层查 workspace | 已缓存 | 每层每步调 `*_get_workspace` | 同上，技术方案 S2 |
| ④ 锁页小缓冲 | 已有 | 逐个 `pin_memory().to(device)` | 同上，技术方案 S2 |

三项回移（技术方案 S2）改动小、社区已在 main 验证、在 E2E-H 里可以用调用计数直接核对"少了多少次 `pin_memory` / workspace 查询"，所以它们是**第一个确认的 B**；⑤ 的重写放在它们之后。

## 5. 写代码前查证过的事实（2026-12-02）

| 事实 | 出处 |
|---|---|
| `torch.utils.rename_privateuse1_backend(name)` 每个进程只能调一次；只改名字，让该名字成为合法设备字符串 | pytorch `torch/utils/backend_registration.py` |
| `torch._C` 里和 PrivateUse1 有关的只有 `_rename_privateuse1_backend` / `_get_privateuse1_backend_name`；没有注册 allocator 的 Python API | pytorch `torch/_C/__init__.pyi.in` |
| allocator 只能在 C++ 里 `c10::SetAllocator(key, alloc)` | pytorch `c10/core/Allocator.cpp` |
| `import torch` 在 torch ≥ 2.5 按 entry point 自动 `import torch_npu`，可用 `TORCH_DEVICE_BACKEND_AUTOLOAD=0` 关掉 | pytorch `torch/__init__.py`（`_load_global_deps` 一段，含 `TORCH_DEVICE_BACKEND_AUTOLOAD` 的说明） |
| vLLM v0.23.0：`--device` 已废弃；`DeviceConfig.device_type` 缺省取 `current_platform.device_type`；`vllm.platforms.current_platform` 可从外部赋值，OOT 插件优先 | vLLM v0.23.0 `vllm/config/device.py`、`vllm/platforms/__init__.py` |
| vllm-ascend v0.23.0：`NPUPlatform.device_type = "npu"`；插件 `register()` 无条件返回 `NPUPlatform`；`check_and_update_config` 在 `device_type != "npu"` 时跳过 | vllm-ascend v0.23.0 `platform.py` |
| vllm-ascend v0.23.0 / v0.25.1rc1 / v0.28.0.rc1 都没有 `updatable_graph.py`；⑤ 走 `attention_v1.AscendAttentionBackendImpl.update_graph_params`（静态方法，含 `torch.npu.graph_task_update_begin/end`），由 `acl_graph.update_full_graph_params` 调用 | 三个 tag 的 `attention/attention_v1.py`、`compilation/acl_graph.py` |
| `ACLGraphWrapper.__call__`：`torch.npu.current_stream().synchronize()` → `aclgraph.replay()` → `update_full_graph_params(...)`；`GraphParams.handles` 的注解是 `dict[int, list[torch_npu._C._NPUTaskGroupHandle]]` | vllm-ascend v0.23.0 `compilation/acl_graph.py` L138、L270 |
| torch_npu 的设备初始化是惰性的（首次用到设备才 `_npu_init`）；`is_available()` 会查设备数 | torch_npu `torch_npu/npu/__init__.py` |
| Qwen3-4B：36 层、32 头、8 KV 头、hidden 2560、intermediate 9728、bf16、tie_word_embeddings；vLLM `qwen3.py` 的 `Qwen3Model` 继承 `Qwen2Model`，层数来自 `config.num_hidden_layers` | HF `Qwen/Qwen3-4B/config.json`；vLLM v0.23.0 `vllm/model_executor/models/qwen3.py`、`qwen2.py` |

以上都是**读源码得出的**，没有一项在容器里跑过；第 1 步的探测就是把这些逐条变成实测。

## 6. 风险与已知局限

1. **⑤ 只在图模式下被调用（最大风险）。** `ACLGraphWrapper` 按 vLLM 编译层的设计只在 cudagraph FULL / PIECEWISE 模式包住 forward，eager 模式下根本不会走 `update_full_graph_params`。E2E-H 若只能以 eager 起来，测到的是 ①②③ 和 eager 算子调用的主机开销，**完全测不到 ⑤**。而 FULL 图需要 `torch.npu.NPUGraph` 捕获，替身只能把"捕获"退化成"eager 跑一遍、重放为空"——能否让 vllm-ascend 在 CPU 张量上走进图模式，只有容器里试了才知道。探测的 `import_vllm_ascend` 只能说明子模块可导入，说明不了这一点。
2. **CPU 前向太慢。** 4B 模型一步是秒级，⑤ 是毫秒级，整步时间没有参考价值；只能看分环节列。要缩短一步，可以换层数很少的小模型（`--model` 指向任意 Qwen3 配置都行），但 ⑤ 的工作量也随之变小。
3. **`import vllm_ascend` 会加载 torch_npu 的动态库。** 它可能连带 `libascendcl.so`，也可能在导入期做设备枚举——这比 `acl_probe.py` 的 ctypes 探测"重"，所以第 0 步只能在允许加载 torch_npu 的容器里做；探测会把 `/proc/self/maps` 里加载的库记下来，回传后据此判断是否越界。
4. **替身算子返回的是未初始化的张量。** 输出 token 没有意义，模型里若有依赖数值的分支（如 `.item()` 驱动的控制流、MoE 路由），在 E2E-H 里走的是"垃圾输入决定的分支"，不代表真实负载的路径。
5. **S2 的三个不确定点**（`current_platform` 仍是 NPU、`check_and_update_config` 照旧、硬编码 `"npu"`）每一个都可能让启动失败；探测只给出代理指标（硬编码的文件数 / 行数），不是结论。

如果第 1 步的结论是三种策略都不可行，或者第 2 步发现只能 eager，那么 **E2E-H 对 ⑤ 没有价值**，应当明确放弃：⑤ 的主机侧工作量继续由 ① 的 mock（已能按真实 ACL 单价折算驱动成本）回答，B 在 0.23–0.28 上的等价性改用"直接调用 `update_full_graph_params` + 假 `forward_context`"的小夹具核对——那正是 `dispatch_ab_mock/run_ab.py` 对 main 做的事，按版本换一份 vendored 源码即可，不需要起整模型。
