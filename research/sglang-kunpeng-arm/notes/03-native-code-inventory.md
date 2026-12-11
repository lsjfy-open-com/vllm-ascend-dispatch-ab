# 03 · sglang 自带非 Python 代码与构建配置盘点（鲲鹏 920 + 昇腾 NPU 视角）

- 仓库：`research/sglang-kunpeng-arm/repos/sglang`，上游 main，提交 `f0707d2d2e98678a14206ce34abf7193644cd272`
- 方式：只读。未修改仓库任何文件（`git status` 干净），未连接任何远程机器。
- 下文路径均相对仓库根目录。所有"耗时/收益"数字都是**估计**，没有在鲲鹏上实测。
- 标记说明：「代码已核实」= 直接从源码读到；「推断」= 根据代码和常识推理，需要上机确认。

---

## 0. 一句话结论

在昇腾安装路径（`python/pyproject_npu.toml` + `docker/npu.Dockerfile`）上，sglang 仓库里 **真正会在主机上编译并运行的 sglang 自带原生代码只有两小块**：HiCache 用的 SHA256 哈希扩展（1 个 C++ 文件）和 NGRAM 投机解码用的主机端 C++（5 个文件）。CUDA 内核包、CPU 内核包、Rust 扩展在这条路径上都不编译、不加载。设备侧内核全部来自外部预编译的 `sgl-kernel-npu` 系列 wheel。因此"把 sglang 自带原生代码移植到 aarch64"的工作量很小，主要风险在第三方 wheel 和首次启动时的即时编译。

---

## 1. 问题一：所有 C/C++/Cython/Rust 源码清单

### 1.1 规模

| 位置 | 类型 | 行数（约） | 说明 | 标记 |
|---|---|---|---|---|
| `python/sglang/kernels/` | `.cuh` 146,310 / `.cu` 30,049 / `.h` 23,170 | 约 20 万 | CUDA 设备内核（JIT + 预编译两种形式） | 代码已核实 |
| `python/sglang/kernels/aot/csrc/cpu/` | `.cpp`/`.h` | 约 2.6 万 | CPU 后端内核 | 代码已核实 |
| `python/sglang/kernels/jit/csrc/ngram_corpus/` | `.cpp`/`.h` | 1,543 | 主机端 C++，与设备无关 | 代码已核实 |
| `rust/` + `sgl-router/` + `tools/sglang-simulator/` | `.rs` 约 445 个文件 | 约 30 万 | Rust 扩展、路由器、模拟器 | 代码已核实 |
| `python/sglang/srt/mem_cache/` 下 | `.cpp` | 2 个文件 | HiCache 哈希、3FS 共享内存拷贝 | 代码已核实 |
| `proto/sglang/**` | `.proto` | 15 个文件 | gRPC 接口定义 | 代码已核实 |
| 另有 `.hip` 1,709 行（AMD）、`.metal` 815 行（Apple） | — | — | 与本任务无关 | 代码已核实 |

仓库里没有 Cython（`.pyx`）文件；`sgl-kernel-npu`、`torch-npu` 等外部包不在本仓库内。

### 1.2 逐项清单

| # | 路径 | 用途 | 昇腾安装路径是否编译/使用 | Python 如何调用 | 标记 |
|---|---|---|---|---|---|
| 1 | `python/sglang/kernels/aot/`（`CMakeLists.txt`、`csrc/common_extension.cc:22`） | 预编译 CUDA 内核包 `sgl-kernel` | **否**。`pyproject_npu.toml` 不依赖它，镜像里装的是外部的 `sgl_kernel_npu` wheel（`docker/npu.Dockerfile:207-212`） | `torch.ops.sgl_kernel.xxx`（Torch 算子注册，不是 pybind11） | 代码已核实 |
| 2 | `python/sglang/kernels/aot/csrc/cpu/`（`CMakeLists.txt:162`） | CPU 后端内核包 `sglang-kernel-cpu` | **否**。只有 `kernels/aot/pyproject_cpu.toml` 才会构建 | `torch.ops.sgl_kernel.xxx`（例如 `srt/distributed/bootstrap.py:312`） | 代码已核实 |
| 3 | `python/sglang/kernels/jit/`（入口 `kernels/jit/utils/compile/loader.py:63` 的 `load_jit`） | 运行时即时编译的 CUDA 内核 | **否**。需要 `tvm_ffi` 包和 CUDA 编译器，NPU 环境两者都没有 | 通过 `tvm-ffi` 库加载 `.so`（`loader.py:286-287`） | 代码已核实 |
| 4 | `python/sglang/kernels/jit/csrc/ngram_corpus/`（5 个文件） | NGRAM 投机解码的树/后缀自动机 | **看情况**。代码本身与设备无关，但加载它的模块顶部无条件 `import tvm_ffi`（`kernels/ops/speculative/ngram_corpus.py:8`），NPU 镜像没装该包 → 开启 NGRAM 投机解码时会导入失败 | `load_jit` + `tvm-ffi`（`ngram_corpus.py:28-39`） | 代码已核实（依赖缺失）；推断（NPU 上是否允许开启 NGRAM 未逐行确认） |
| 5 | `python/sglang/kernels/jit/include/sgl_kernel/{ffi.h,logging.h,once.h,source_location.h,tensor.h,utils.h}` | JIT 内核共用的主机端头文件 | 否（随 #3） | — | 代码已核实 |
| 6 | `python/sglang/srt/mem_cache/cpp_utils/hash_binding.cpp`（`PYBIND11_MODULE` 在第 478 行） | HiCache（分层缓存）计算 token 序列哈希 | **是**（启用 HiCache 时首次使用即编译） | pybind11，经 `torch.utils.cpp_extension`（`srt/utils/cpp_extension_loader.py:116`，调用点 `cpp_utils/native_hash.py:35`） | 代码已核实 |
| 7 | `python/sglang/srt/mem_cache/storage/hf3fs/hf3fs_utils.cpp` | 3FS 存储后端的共享内存拷贝 | 仅在选用 hf3fs 后端时 | pybind11，同上（`hf3fs_usrbio_client.py:16`） | 代码已核实 |
| 8 | `python/sglang/srt/distributed/device_communicators/pynccl_allocator.py:287`、`srt/utils/cuda_vmm_utils.py:454` | 运行时 `load_inline` 生成的小扩展 | 否（仅 CUDA） | `torch.utils.cpp_extension.load_inline` | 代码已核实 |
| 9 | `rust/sglang-mm` → 模块 `sglang.srt.rust_extensions._multimodal` | 多模态图像预处理 | **否**。`pyproject_npu.toml:2` 的构建依赖里没有 `setuptools-rust`（默认 `pyproject.toml` 有） | PyO3（`srt/multimodal/inkling/image_processing_rust.py:16`） | 代码已核实 |
| 10 | `rust/sglang-bench` → `_bench` | 基准测试 | 否 | PyO3 | 代码已核实 |
| 11 | `rust/sglang-server` → `_server` | Rust 实现的调度器服务端 | 否 | PyO3（`srt/managers/scheduler.py:426`） | 代码已核实 |
| 12 | `rust/sglang-radix-tree` → `sglang.srt.mem_cache.rust_tree_core.mem_cache` | 基数缓存树的 Rust 核心，依赖 `tch`（libtorch 的 Rust 绑定） | **否**。即使手动装上，NPU 设备也会回退到纯 Python 实现（`srt/mem_cache/unified_cache/tree_core_registry.py:104-105`，只接受 `cpu`/`cuda`） | PyO3 | 代码已核实 |
| 13 | `rust/sglang-processor`、`sglang-api-codegen`、`sglang-api-types` | 库代码，不直接被 Python 调用 | 否 | — | 代码已核实 |
| 14 | `sgl-router/`（含 `sgl-kv-indexer`） | 独立的路由器可执行程序 | **镜像构建时在 aarch64 上编译**（`docker/npu.Dockerfile:38`），安装二进制到 `/usr/local/bin/sgl-router`（第 64 行） | 不经 Python 绑定；是单独启动的 HTTP 服务 | 代码已核实 |
| 15 | `tools/sglang-simulator/bindings/python/src/lib.rs` | 离线模拟器 | 否（不在 srt 运行路径上） | PyO3 | 代码已核实 |
| 16 | `proto/sglang/**/*.proto` | gRPC 接口 | 生成代码随包分发，不本地编译 | `grpcio` | 代码已核实 |

**没有用 ctypes/cffi 加载 sglang 自带 C/C++ 的地方**。`srt` 里的 `ctypes.CDLL` 只用来调系统库（`libc`、`libnuma`、CANN 驱动等），不是 sglang 自己编译的代码（代码已核实）。

---

## 2. 问题二：各源码的 aarch64 问题

### 2.1 昇腾路径上会碰到的代码

| 源码 | x86 专属内容 | 编译参数 | 原子操作/对齐/页大小/计时 | 结论 | 标记 |
|---|---|---|---|---|---|
| `srt/mem_cache/cpp_utils/hash_binding.cpp` | `#if defined(__AVX2__)` 包住 `immintrin.h`（第 2-3 行）和一段 4 路并行"uint64 转 uint32 并检查溢出"的循环（第 137-155 行）；非 AVX2 走逐个元素循环（第 156-159 行） | `-O3 -std=c++17 -DNDEBUG`，并链接 `-lcrypto`（`native_hash.py:32,40`）；`-mavx2` 只在 `/proc/cpuinfo` 里有 `avx2` 时才加（`native_hash.py:9-16,33-34`） | 无原子操作、无页大小假设；SHA256 交给 OpenSSL | **能编译**。鲲鹏上走标量分支；哈希性能取决于系统 OpenSSL 是否有 NEON 优化 | 代码已核实（代码分支）；推断（性能） |
| `kernels/jit/csrc/ngram_corpus/*` | 全目录检索 `immintrin.h`、`_mm_*`、`__builtin_ia32`、cpuid、rdtsc、`__x86_64__`：**零命中** | `-std=c++20 -O3 -fPIC`，没有 `-march`（`kernels/jit/utils/compile/paths.py:31`） | 未发现 x86 计时器 | **能编译**，但需要支持 C++20 的编译器（GCC 11 或更新） | 代码已核实（无 x86 代码）；推断（编译器版本要求） |
| `srt/mem_cache/storage/hf3fs/hf3fs_utils.cpp` | 无 | torch 默认参数 | 无 | 能编译 | 代码已核实 |

### 2.2 昇腾路径上不会编译、但属于 sglang 自带的原生代码

| 源码 | x86 专属内容 | 编译参数 | 结论 | 标记 |
|---|---|---|---|---|
| `kernels/aot/csrc/cpu/`（CPU 内核包） | 大量 `_mm*` 指令：`decode.cpp` 81 处、`mamba/fla.cpp` 88 处、`gemm_fp8.cpp` 76 处、`moe_int8.cpp` 55 处等；`vec.h` 309 处条件编译；`x86_64/shm.h` 整个文件基于 `immintrin.h` | aarch64 分支：`-O3 -march=native -fopenmp`（`csrc/cpu/CMakeLists.txt:154-159`）；x86 分支：`-march=x86-64-v4 -mavx512bf16 -mavx512vnni -mamx-*`（第 122-132 行） | aarch64 上**已做了隔离**：定义 `SGLANG_CPU_ARM64_SKIP_X86_ONLY_OPS` 并移除 x86 专属源文件（`CMakeLists.txt:107-110`；`torch_extension_cpu.cpp:387,439,932,963,998`）。aarch64 分支用 `-march=native`，在哪种机器上编译就只能在那类机器上运行 | 代码已核实 |
| `kernels/aot/csrc/cpu/aarch64/shm.h` | 反过来的问题：用了 ARM 的 BF16 指令（`__attribute__((target("+bf16"))`，第 6-44 行） | 同上 | BF16 是 ARMv8.6 才有的可选扩展，鲲鹏 920 不支持。`shm.cpp` 里没找到运行时能力检测 → 一旦调用到 BF16 归约函数会触发非法指令。**只在构建 CPU 后端时才有影响** | 代码已核实（代码与无检测）；推断（鲲鹏 920 不支持 BF16，请用 `lscpu` 或 `grep -i bf16 /proc/cpuinfo` 确认） |
| `kernels/aot/`（CUDA 内核包） | `common_extension.cc`、`include/sgl_kernel_ops.h` 里命中的 `__AVX__` 等字符串其实是算子名的一部分（如 `get_cutlass_w4a8_moe_mm_data`），不是指令 | `-O3`（`CMakeLists.txt:26`） | 与 NPU 无关 | 代码已核实 |
| `kernels/jit/`（CUDA JIT） | 头文件以 CUDA 为主 | `-std=c++20 -O3` | 与 NPU 无关 | 代码已核实 |
| `rust/`、`sgl-router/` | 在 `rust/sglang-radix-tree/src`、`sgl-router/src`、`rust/sglang-processor/src` 中检索 `target_arch`、`is_x86_feature_detected`、`core::arch::x86`：零命中 | 见下表 | 无 x86 专属问题 | 代码已核实 |

### 2.3 Rust 构建参数

| 位置 | 参数 | 对鲲鹏的影响 | 标记 |
|---|---|---|---|
| `rust/Cargo.toml:54-58` | `[profile.release]`：`lto = true`、`codegen-units = 1`、`opt-level = 3`、`strip = true` | 运行性能最好，但首次编译很慢（全程序优化在链接阶段只能单线程） | 代码已核实 |
| `rust/Cargo.toml:62-65` | `[profile.ci]`：`lto = "thin"`、`codegen-units = 16` | 说明项目自己已有"编译更快"的配置档，但运行时扩展构建用的是 `--release`（`srt/rust_extensions/loader.py:448`） | 代码已核实 |
| `rust/sglang-radix-tree/Cargo.toml:28-29` | 在 aarch64 上给 `sha2` 开 `asm` 特性 | 会用到 ARM 的 SHA 指令；产物在构建时按目标平台选择 | 代码已核实 |
| 全仓库 | **没有任何地方设置 `-C target-cpu`**（`srt/rust_extensions/torch_build.py:106-110` 只往 `RUSTFLAGS` 里追加库搜索路径） | 生成的代码按最基础的 ARMv8-A 生成，用不上鲲鹏 920 的大原子指令（LSE）等特性 | 代码已核实（未设置）；推断（性能影响） |
| `sgl-router/Cargo.toml` | 没有 `[profile]` 段 | 使用 cargo 默认 release 配置：不做链接时优化，16 个代码生成单元 | 代码已核实 |

### 2.4 编译参数汇总（针对问题清单里的每一项）

| 检查项 | 结果 | 标记 |
|---|---|---|
| `-march=native` | 只在 CPU 内核包的 aarch64 分支（`csrc/cpu/CMakeLists.txt:157`） | 代码已核实 |
| `-msse/-mavx/-mavx2` | 只有 `native_hash.py:34`，且有 x86 判断保护 | 代码已核实 |
| `-fno-semantic-interposition` | 全仓库构建配置中**没有** | 代码已核实 |
| 链接时优化（LTO） | 只有 Rust 的 `lto = true`；C/C++ 构建中**没有** | 代码已核实 |
| 基于性能剖析的优化（PGO） | **没有** | 代码已核实 |
| `-O3` | 普遍使用 | 代码已核实 |
| x86 计时器（rdtsc） | sglang 自带主机端 C/C++ 中**没有** | 代码已核实 |
| Python 计时 | `srt` 非测试代码有 627 处 `time.perf_counter`/`time.monotonic_ns`/`time.time` 调用；`scheduler.py` 16 处、`tokenizer_manager.py` 9 处。底层是操作系统的时钟系统调用，与架构无关 | 代码已核实 |
| 内存顺序假设 | `srt/layers/moe/paged_experts/disk_tier.py:190-196` 明确拒绝非 x86 主机，注释写明"先写数据再写标志位"的顺序在 x86 上成立、在 Arm 上不成立。这是 CPU 后端的功能，NPU 路径不受影响，但说明项目里存在依赖 x86 强内存顺序的设计 | 代码已核实 |
| 页大小假设 | 主机端 Python 用 `mmap.PAGESIZE` 动态读取（`srt/layers/engram.py:719,861`），没有写死 4096。其他名为 `PAGE_SIZE` 的变量指的是 KV 缓存页大小，不是操作系统页 | 代码已核实 |
| CPU 亲和性 | `srt/utils/process.py:308-342` 把物理核数量按张量并行 rank 平均切分，假设 CPU 编号是连续且与缓存/ NUMA 拓扑对齐的。鲲鹏 920 多路服务器上编号不一定连续 | 代码已核实（实现）；推断（编号是否连续，需上机看 `lscpu`） |
| 自动 NUMA 绑定 | `srt/utils/numa_utils.py:474-490` 通过 NVIDIA 管理库查询显卡所属 NUMA 节点；NPU 环境没有该库，直接返回空，**自动绑定在 NPU 上不生效**，除非启动时手动给 `--numa-node` | 代码已核实 |

---

## 3. 问题三：`pyproject_npu.toml` 与 `docker/npu.Dockerfile`

### 3.1 构建配置对比

| 项目 | `python/pyproject_npu.toml` | 默认 `python/pyproject.toml` | 影响 | 标记 |
|---|---|---|---|---|
| 构建依赖 | `setuptools>=61.0`、`setuptools-scm>=8.0`、`wheel`（第 2 行） | 额外有 `setuptools-rust>=1.11`、`torch==2.14.1`（第 1-6 行） | NPU 安装时**不构建任何 sglang 自带原生代码** | 代码已核实 |
| Python 版本 | `>=3.11`（第 10 行）；镜像用 3.12（`npu.Dockerfile:4`） | `>=3.11` | — | 代码已核实 |
| NPU 专用依赖 | `srt_npu = []`（第 122 行） | — | torch-npu、triton-ascend、sgl-kernel-npu 都**不在依赖声明里**，靠 Dockerfile 手工安装 | 代码已核实 |

### 3.2 含原生代码的第三方包

| 包 | 来源 | 装在哪 | 在鲲鹏上能否避开 | 标记 |
|---|---|---|---|---|
| torch 2.13.0（CPU 版）+ torch-npu 2.13.0 | PyTorch 官方 / 华为 | `npu.Dockerfile:156-160` | 不能 | 代码已核实 |
| triton-ascend 3.6.0（aarch64 预编译包） | 华为 | `npu.Dockerfile:53,164-170` | 不能 | 代码已核实 |
| `sgl_kernel_npu`、`deep_ep`、`attentions`、`torch_memory_saver` | sgl-kernel-npu `2026.12.0.post3` 发布包 | `npu.Dockerfile:207-215` | `sgl_kernel_npu` 不能；`deep_ep` 仅专家并行用；`torch_memory_saver` 可选 | 代码已核实 |
| CANN 9.2.0（含 `libmmpa.so`） | 基础镜像 + 手工安装（第 193-201 行） | 系统 | 不能 | 代码已核实 |
| memfabric-hybrid 1.5.0、mooncake 传输引擎 0.3.14 | 华为 / 月饼项目 | `npu.Dockerfile:137,152` | 不用跨机 KV 传输时可避开 | 代码已核实（安装位置）；推断（可否避开） |
| blake3、orjson、tiktoken、regex、llguidance、mistral_common、sgl-deepseek-recipe | Rust 扩展 | `pyproject_npu.toml:22,39,47,61,66,75` | 都是 pip 预编译包，不本地编译 | 代码已核实 |
| msgspec、orjson、pybase64、pyzmq、xgrammar、numpy、scipy、av、grpcio | C/C++ 扩展 | `pyproject_npu.toml:32,42,44,47,53,57,60,63,76` | 同上 | 代码已核实 |

这些都是别人编译好的 aarch64 二进制，**我们改不了，也不需要改**。其中 torch-npu、CANN、sgl-kernel-npu 必须用；`deep_ep`、memfabric、mooncake 取决于是否用对应功能。

### 3.3 Dockerfile 里的两个小问题

| 位置 | 现象 | 标记 |
|---|---|---|
| `npu.Dockerfile:181` | `LD_LIBRARY_PATH` 里写死了 `x86_64-linux/devlib/device`。aarch64 上这个路径不存在，靠前面的通用 `lib64` 路径兜底才没出事 | 代码已核实 |
| `npu.Dockerfile:182` | 用 `sed` 修改 torch-npu 的 `trace_rule.py`，路径写死为 `/usr/local/python3.12.15/...`；换 Python 小版本会失效 | 代码已核实 |

---

## 4. 问题四：运行时编译入口、首次编译成本、缓存

| # | 入口 | 触发条件 | NPU 路径是否触发 | 缓存位置 | 首次成本（估计） | 标记 |
|---|---|---|---|---|---|---|
| 1 | `srt/utils/cpp_extension_loader.py:116`（`load_extension_with_recovery`）→ torch 的 `cpp_extension` | 启用 HiCache 并首次计算哈希 | 是 | `TORCH_EXTENSIONS_DIR`，未设置时用 torch 默认目录（`~/.cache/torch_extensions/...`，`cpp_extension_loader.py:25-35`） | 单文件约 480 行，要包含 torch 头文件：约 30–90 秒 | 代码已核实（入口/缓存）；推断（耗时） |
| 2 | 同上 | 选用 hf3fs 后端 | 一般否 | 同上 | 类似 | 推断 |
| 3 | `kernels/jit/utils/compile/loader.py:63`（`load_jit`）+ `ninja` | 开启 NGRAM 投机解码 | 取决于是否开启；缺 `tvm_ffi` 包会直接报错 | `SGLANG_JIT_CACHE_DIR`（`srt/environ.py:1723`） | 5 个文件约 1,500 行：约 1–3 分钟 | 代码已核实（入口）；推断（耗时） |
| 4 | `srt/rust_extensions/loader.py:69`（`load_rust_extension`）→ cargo | 源码目录存在且功能用到 Rust 扩展 | 默认否；`sgl-kernel-npu` 环境里没有 cargo 时报"工具链不可用"并回退 Python 实现 | `SGLANG_CACHE_DIR/rust_extensions`（`loader.py:388-392`） | 开启全程序优化，估计 10–30 分钟 | 代码已核实（入口/回退）；推断（耗时） |
| 5 | `docker/npu.Dockerfile:38` 的 cargo 构建 | 构建镜像时 | 镜像构建阶段，一次性 | 随镜像分发 | 构建镜像时付出 | 代码已核实 |

补充要点：

- 构建并发度：ninja 未设置 `MAX_JOBS` 时用全部 CPU 核心（`kernels/jit/utils/compile/ninja.py:157`）；ninja 超时 1800 秒（`ninja.py:36`）。「代码已核实」
- 多进程同时首次编译时用文件锁排队，只编一次（`cpp_extension_loader.py:95-113`）。「代码已核实」
- **容器重启后的缓存**：torch 默认缓存目录在用户主目录下。如果容器的主目录不是持久卷，每次新容器都要重编（估计每次多等 1–5 分钟）。建议把 `TORCH_EXTENSIONS_DIR` 和 `SGLANG_CACHE_DIR` 指到持久卷。「推断」
- CUDA 的 JIT 入口在 `srt` 中有 16 个调用文件，逐个看过的都是 CUDA/AMD 专属后端（例如 `srt/layers/moe/moe_runner/triton_utils/fused_moe.py:65-98`、`srt/models/gpt_oss.py:154`）。NPU 上应不会触发，但没有逐一核实全部 16 个文件。「推断」
- torch.compile（昇腾后端 `srt/compilation/npu_piecewise_backend.py`）首次启动也要编译，不属于 C/C++，本笔记不展开。「推断」

---

## 5. 问题五：依赖 CPython 内部接口的地方、`sys.getsizeof`/`gc` 用法、关闭开关

| 位置 | 用到的接口 | 说明 | 标记 |
|---|---|---|---|
| `srt/managers/scheduler_components/gc_controller.py:26,41,46,120`、`srt/utils/gc_utils.py:18-20` | `gc.get_objects(代数)` | 按代统计对象数。该参数在 Python 3.13 文档才正式写入，但本机 Python 3.9.6 实测已可用；镜像的 3.12 应无问题 | 代码已核实（调用点；本机 3.9.6 实测）；推断（3.12 未实测） |
| `gc_controller.py:59-62` | 对 Python 3.14.0–3.14.4 的特殊处理 | 这几个小版本改用增量回收，不理会第三个回收阈值，代码会关闭"同步完整回收" | 代码已核实 |
| `gc_controller.py:18-46` | 通过 `gc.callbacks` 回调追踪回收次数，复刻 CPython 决定"何时做完整回收"的规则 | 依赖 CPython 回收器的内部行为，属于灰色地带 | 代码已核实 |
| `srt/sampling/sampling_mask.py:91` | `sys.getrefcount(对象) == 2` | 用引用计数做微优化；在无全局解释器锁的 Python 版本下会失效 | 代码已核实 |
| `srt/layers/layer_boundary/factories.py:1528`、`srt/distributed/parallel_state.py:3760`、`srt/compilation/compile.py:178` | `sys._getframe` | 私有接口，取调用方信息 | 代码已核实 |
| `srt/multimodal/cache/preprocess_cache.py:79,116` | `sys.getsizeof` | 只用于估算缓存条目大小，不涉及解释器内部布局 | 代码已核实 |
| 34 个文件 | `__slots__` | 减少对象内存，公开特性 | 代码已核实 |
| `srt/utils/process.py:345` 附近 | ctypes 调 `prctl` | 父进程退出时杀掉子进程；是 Linux 系统接口，不是 CPython 接口 | 代码已核实 |

**没有发现**直接调用 `pythonapi`、`Py_IncRef`、`_PyObject_*` 等解释器内部 C 接口的 Python 代码（检索零命中）。「代码已核实」

### 关闭垃圾回收/日志的开关

| 开关 | 位置 | 作用 | 默认 | 标记 |
|---|---|---|---|---|
| `--gc-freeze-on-idle-secs` | `srt/managers/scheduler.py:3191-3193` | 空闲若干秒后把堆里现有对象"冻结"，之后每次回收不再扫描它们 | 未确认 | 代码已核实（使用点）；推断（默认值，定义处未找到） |
| HTTP 接口 `/freeze_gc` | `srt/entrypoints/http_server.py:1322`、`srt/managers/scheduler.py:7870` | 手动触发冻结，可同时设置回收阈值 | — | 代码已核实 |
| 张量并行各 rank 同步做完整回收 | `gc_controller.py:92-101` | 避免各 rank 各自停顿 | 默认开启（单数据并行 rank 时） | 代码已核实 |
| `SGLANG_LOG_GC` | `srt/environ.py:425`，使用点 `srt/utils/gc_utils.py:24-61` | 打印每次垃圾回收的耗时 | 关 | 代码已核实 |
| `--gc-warning-threshold-secs` | `srt/utils/gc_utils.py:28` | 单次回收超过阈值就告警 | 未确认 | 代码已核实（使用点）；推断（默认值） |
| 日志级别 | `configure_logger(server_args, ...)`，`srt/managers/scheduler.py:8017` | 由启动参数的日志级别控制 | — | 代码已核实 |
| `SGLANG_JIT_LOG_LEVEL` | `srt/environ.py:434` | 即时编译日志级别 | `WARNING` | 代码已核实 |

---

## 6. 问题六：候选优化（针对 sglang 自带原生代码/构建配置）

按"对鲲鹏 + 昇腾的实际价值"排序。**收益幅度全部是估计**，需上机验证。

| # | 文件 | 改动 | 为什么对 aarch64 有帮助 | 预期幅度（估计） | 如何验证 | 风险 |
|---|---|---|---|---|---|---|
| 1 | `python/pyproject_npu.toml`、`python/setup.py`、`docker/npu.Dockerfile` | 在 NPU 安装路径上把 `hash_binding.cpp` 预编译进 wheel（或加进 `sgl-kernel-npu` 的发布包） | 消除首次启动时在鲲鹏上现编（估计 30–90 秒），也去掉运行镜像对系统编译器和 OpenSSL 头文件的依赖 | 每次新环境省 1–2 分钟启动时间；运行性能不变 | 新容器启动计时；检查 `~/.cache/torch_extensions` 是否不再生成目录 | 低。预编译产物要和 torch 2.13.0 匹配，升级 torch 需重编 |
| 2 | `kernels/ops/speculative/ngram_corpus.py:8`、`python/pyproject_npu.toml` | 把顶部的 `import tvm_ffi` 改成用到时再导入；NPU 依赖里加上 `apache-tvm-ffi` 并预编译 `ngram_corpus` | 目前 NPU 环境一开 NGRAM 投机解码就因缺包失败。修好后 NPU 用户可以用上这个与设备无关的加速 | 不涉及性能，属于功能可用性；NGRAM 本身的加速比取决于模型 | 在 NPU 上用 NGRAM 参数启动，确认不报 `ModuleNotFoundError` | 低。需确认 NPU 后端允许 NGRAM |
| 3 | `rust/Cargo.toml:54-58`、`python/sglang/srt/rust_extensions/loader.py` | 为运行时构建的 Python 扩展单独设一个构建档：`lto = "thin"`、`codegen-units = 16`（与现有 `ci` 档一致）；并加 `-C target-cpu=native` | 鲲鹏单核较慢，全程序优化让首次编译很长。`target-cpu` 让编译器用上鲲鹏 920 的 LSE 原子指令等 | 首次编译快 2–3 倍；运行性能可能降 0–5%，加上 `target-cpu` 后可能回升 0–10% | 在鲲鹏上计时一次完整构建；跑 `rust/sglang-radix-tree/bench` 里的基准 | 中。`target-cpu=native` 的产物不能跨机型复制；`RUSTFLAGS` 已参与缓存指纹（`loader.py:42-43`），不会误用旧缓存 |
| 4 | `python/sglang/srt/mem_cache/cpp_utils/native_hash.py:32`、`kernels/jit/utils/compile/paths.py:31`、`kernels/aot/csrc/cpu/CMakeLists.txt:154-159` | 给 aarch64 加 `-fno-semantic-interposition -fvisibility=hidden`；评估 `-flto` | 这两个参数让编译器在共享库内部直接跳转，不必经过对外的跳板。aarch64 的默认跳转开销比 x86 更明显 | 调用密集的主机端代码快 3–10%；很多情况下接近 0 | 用 `objdump -d` 统计跨函数跳板数量；对 `get_native_hash` 做微基准 | 中。隐藏符号后，需要被外部调用的函数必须显式标注导出（pybind11 模块已自带；torch 算子注册需检查） |
| 5 | `python/sglang/srt/mem_cache/cpp_utils/hash_binding.cpp:137-159` | 为"uint64 转 uint32 并检查溢出"补一条 NEON 分支（与现有 AVX2 分支同样的 4 路循环） | 鲲鹏上现在走逐元素循环 | 哈希函数快 0–10%（取决于输入类型；哈希主要耗时在 SHA256） | 对 4096 个 token 的一页做微基准 | 低。可用运行时检测决定是否启用 |
| 6 | `python/sglang/srt/utils/numa_utils.py:474-490`、`python/sglang/srt/utils/process.py:308-342` | 自动 NUMA 绑定增加一条非 NVIDIA 路径：读取昇腾设备在 `/sys` 下的 NUMA 信息；亲和性切分改为按 NUMA 节点而不是按 CPU 编号平均切 | 现在 NPU 上自动绑定不生效。鲲鹏多路机器跨节点访问内存延迟明显更高 | 跨 NUMA 的主机端内存拷贝快 10–30%；整体吞吐视主机占比而定 | `numastat -p` 看跨节点访问次数；对比开/关时的首 token 延迟 | 中。属于 Python 代码改动，超出"原生代码"范围；需确认昇腾设备在 `/sys` 下的位置 |

另外两个只影响 CPU 后端、与昇腾部署无关但确实存在的问题，记录备查：

- `kernels/aot/csrc/cpu/aarch64/shm.h:6-44`：BF16 函数缺少运行时能力检测，在鲲鹏 920 上会被非法指令终止。「代码已核实（代码）；推断（鲲鹏 920 不支持 BF16）」
- `kernels/aot/csrc/cpu/CMakeLists.txt:157`：`-march=native` 让产物只能在同型号机器上运行，发布预编译包时需要改成明确的目标处理器参数。「代码已核实」

---

## 7. 上机后建议先确认的几件事

1. `lscpu` 和 `grep -i bf16 /proc/cpuinfo`：确认鲲鹏 920 的扩展指令支持情况和 CPU 编号是否按 NUMA 节点连续。
2. `python -c "import gc; gc.get_objects(2)"`：确认镜像里的 Python 3.12 支持带代数参数的调用。
3. `openssl speed sha256`：看系统 OpenSSL 在鲲鹏上的 SHA256 速度，决定候选 5 是否值得做。
4. 新容器启动计时，并查看 `~/.cache/torch_extensions`：确认是否发生了运行时编译，以及缓存是否持久。
