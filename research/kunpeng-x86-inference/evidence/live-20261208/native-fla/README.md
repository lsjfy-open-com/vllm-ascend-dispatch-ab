# FLA 原生主机适配层实验

固定上游 flashserve/flash-linear-attention-npu 的 5cc699069c7f91a35aabd583032c8720a0b626fa。上游 build_stable.py 对 C++ 源码和头文件生成的指纹为 2475f6a7321ee164f3c211bbe101c3e5，与部署 wheel 一致。解包上游 torch_custom/fla_npu/csrc 到 /data/kp1207/native-fla01/csrc。build.sh 在私有目录编译同源原版和通用候选；鲲鹏另编译通用候选的 -mtune=tsv110 变体。optional-meta.patch 去掉三个可选张量辅助函数中的条件表达式，直接让 AclTensorView 读取原有 metadata 对象。未定义句柄仍由构造函数提前返回，不复用可变张量地址。

arm_build_extra.sh 在同一通用补丁和调优标志上比较两个额外候选。rank2.patch 对二维布局展开现有连续性判断，neon.patch 用两个 64 位 NEON lane 做相同判断。条件覆盖任意二维形状；两者均保留其他维度的通用路径。native_series.sh 独立进程轮换，八核从启动前锁定，native_trial.py 在读取映射和 hash 前真实执行卷积，分别记录输出和写回状态的 SHA-256。先比较 vendor 与同源重编译，以区别源码与工具链变化，再比较同工具链的不同补丁。只在各条件得到对照后判断架构增量。

## 核验顺序

1. 将 csrc、补丁和脚本放入独立实验目录。bash build.sh 构建两端通用变体，鲲鹏会构建 TSV110 变体。bash native_series.sh FIRST_CPU 以部署 wheel 和同源构建为对照，鲲鹏会先执行 arm_build_extra.sh。
2. 每个测量进程检查 /proc/self/maps 的原生库路径，在相同随机种子下记录 64/1、192/3、17/1 三种 token 数与请求数的输出和状态。运行 python3 summarize_trials.py trials，检查全部哈希并汇总每个进程的稳态提交和含同步墙钟。鲲鹏额外使用 python3 verify_rank2.py 在真实 CPU 上检查两种二维谓词对零长度、单元素、连续与跨行距等组合是否等价。
3. 端到端命令为 bash service_native.sh FIRST_CPU LOCAL_MODEL 1-original 2-generic 3-generic 4-original。脚本使用 conv-inputs 实验中相同的 serve.sh，固定输入、并发、CPU 和现有本地权重。每次都持久化工作进程的库映射。archive_services.sh 输出含逐 token 请求、服务指标和映射的 tar，可交给 conv-inputs/analyze.py 汇总。
4. 回退通过结束私有服务并以原版包路径启动。所有构建和加载覆盖仅在独立进程及 /data/kp1207/native-fla01 内生效。

## 已完成的核验

Xeon 单请求吞吐两次原版为 90.11、89.63 token/s，通用补丁为 89.81、89.85。并发四原版为 276.37、272.94 token/s，补丁为 275.25、274.15。每个工作进程实际映射到预定二进制，两种并发的输入与逐 token 输出在四次进程间相同。双端架构结论需与鲲鹏试次一起判定。真实鲲鹏上，1050 种尺寸和 stride 组合的原版、二维标量及 NEON 谓词逐项一致，独立谓词反汇编显示 EXT、CMEQ、UMINV。这是语义及生成指令检查，不能据此推断耗时。

## 鲲鹏真实 NPU 算子结果

12 个独立进程完成。三组输入的 36 对输出与状态哈希均匹配部署 wheel。五种私有变体的进程加载哈希分别匹配本地归档的共享库。真实 neon/libfla_npu_stable.so 中 fill_meta 的反汇编包含 EXT、两条 CMEQ 和 UMINV。

64-token 主机提交中位数（µs/调用）：同源原版 160.3、150.7，去复制 157.7、152.8，增加 TSV110 调优 161.1、161.5，二维标量 161.4、164.1，NEON 159.3、168.9。部署 wheel 首末两次为 149.3、161.9。192-token 三请求合批时，标量为 151.8、154.6，NEON 为 151.0、154.0；17-token 单请求时标量为 152.6、154.3，NEON 为 151.3、154.3。两次重复和跨进程波动限制了判别力，小差异不能认定为架构收益。第 5 至 7 次试次附近有归档读取，进程时钟和频率也未锁定。独立服务对照使用完全相同的编译选项比较 rank2 与 neon，排除通用去复制和编译选项差异。二进制与对应 Python stamp 保存于每端的 private-libs.tar.gz，sha256 列于 binary-sha256.json。

社区查重以 2026-12-08 main 提交 1358c20accd3abf6104938bb1e40c4fa0ddc7a61 为准，检查了三个条件表达式和 fill_meta 的连续性循环。该提交仍保留三个表达式和标量倒序循环。实验补丁在部署版的源码指纹上独立编写；这次查重范围限于这两个目标文件。[主线参数构造代码](https://github.com/flashserve/flash-linear-attention-npu/blob/1358c20accd3abf6104938bb1e40c4fa0ddc7a61/torch_custom/fla_npu/csrc/include/stable/exec.h) · [主线元数据代码](https://github.com/flashserve/flash-linear-attention-npu/blob/1358c20accd3abf6104938bb1e40c4fa0ddc7a61/torch_custom/fla_npu/csrc/include/stable/acl_meta.h)

鲲鹏通用补丁服务单请求原版两次 72.75、72.38 token/s，通用版 72.64、72.00；并发四原版 193.74、196.10，通用版 197.90、195.53。单请求逐 token 全部相同。并发四时，首末原版在 32 个请求中有 1 个输出不同，通用版分别相对首个原版有 2、0 个输出不同，相对末个原版均有 1 个。服务数据单独保留这些差异，同时使用 frozen_native.sh 和 compare_frozen.py 核对预入队后的调度轨迹和 token。

## 鲲鹏定制的服务结果

在相同的通用去复制、TSV110 编译参数和私有 FLA 构建上，按标量、NEON、NEON、标量交错运行四次，并核验每个 worker 的实际映射。并发一的标量 TTFT 为 72.54、76.19 ms，NEON 为 72.12、71.36 ms；标量吞吐 72.45、71.35 token/s，NEON 为 72.33、72.73。并发四的标量吞吐 198.18、195.22，NEON 为 195.92、193.99。两次独立进程约束了可判别幅度。单请求的首 token 延迟有改善迹象，算子和多请求吞吐未共同支持，结论为保留实验补丁、停止作为部署候选。并发一逐 token 全部匹配。并发四的两个标量对照逐 token 相同，首个 NEON 进程有 1/32 个请求输出不同，第二个进程全部匹配。[逐次稳态结果](kunpeng/arm-service-summary.jsonl)。

## 固定批次复核与最终决定

鲲鹏在独立原版、通用版、NEON 版三个进程分别预入队相同 11 组请求，包括等长与混合长度、单请求及多请求，共 41 个序列。每个实际工作进程的映射均指向对应私有库。对照同源原版，通用和 NEON 两者均为 11/11 组逐步调度记录相同，41/41 个生成序列逐 token 一致。动态在线并发时的输出分歧保留在逐请求数据中。固定批次结果适用于这些已测输入。[回放汇总](kunpeng/frozen-summary.jsonl)

实验结束，维持部署版；不默认打开 QKV 显式连续化，不合入通用描述符去复制或鲲鹏二维 NEON 专用分支。真实库的指令生成、输出等价性已证实，但跨进程算子时延和并发服务吞吐没有形成一致改善。本轮测试边界为 Qwen3.5-4B、单卡、两个各自锁定八个本地核的主机环境，卡型分别为 910B2 和 910B2C。未来若再次投入机器，优先量化图间 GDN 主提交线程在真实请求中尚未归因的耗时；分离主线程运行、阻塞与 profiler 开销后再决定是否值得多核拆分。[预填充间隙归属](../conv-inputs/services/gap-cpu-ops.jsonl)
