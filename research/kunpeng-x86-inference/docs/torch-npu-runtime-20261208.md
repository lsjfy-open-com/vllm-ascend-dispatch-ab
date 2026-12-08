# torch_npu 队列和 CANN 主机下发的双机定位

本轮首先核对线上安装头文件，再以真实 NPU 算子进行队列消融，并独立检验主机数据结构假设。两台 torch_npu 均为 2.10.0.post7，源码标识 3363ea59d49f3e08cfd8d4a1f532b756ccda0682，NPUQueue.h 的 SHA-256 相同。两端数据缓存行均为 64 B。社区已有算子队列的配置及图捕获限制；开关仅用作诊断。此次没有替换 libtorch_npu.so，也没有改变 GE 的设备代码。[社区队列选项](https://gitcode.com/Ascend/pytorch/blob/master/docs/en/api/environment_variable/op_execution/TASK_QUEUE_ENABLE.md) · [Ascend 调优指南](https://docs.vllm.ai/projects/ascend/en/main/developer_guide/performance_and_debug/optimization_and_tuning.html)

## 真实 torch_npu 调用

预分配 64×64 FP32 的 NPU 源和目标，逐次将转置视图 copy_ 到连续目标，每个窗口开始前流已排空。每种队列模式三次独立 PGO 进程、顺序轮转，固定近端八核，每档 48 个计时窗；提交 1/16/64 次后同步。读取回 CPU 逐值核对。每次复制均为 16 KiB；报告每进程窗中位数的跨进程中位数。

深度 16 时，关闭 → 开启队列，每次主机提交鲲鹏 22.18 → 14.90 µs、Xeon 15.34 → 3.80 µs；包含设备同步的墙钟为 25.35 → 17.61 µs 和 16.34 → 12.38 µs。深度 1 时，Xeon 提交更快但含同步的墙钟反而从 44.79 上升到 53.40 µs。该值包含 PyTorch 调度、格式处理、设备和同步，不能视为队列内部的纯开销。[三档结果](../evidence/live-20261208/runtime/results.csv) · [探针源码](../evidence/live-20261208/runtime/queue_probe.py)

## 图内外真实任务

在已有各一条开启 profiler 的 64-token prefill 请求里，以 correlation_id 关联生产者和消费者。CausalConv1d 两端各出现 24 次，消费线程事件中位数为 119.95 / 57.88 µs，入队结束至出队开始为 3.54 / 4.92 µs。按同线程且完整落入该事件的 AscendCL 区间做归属，每次调用内部的 aclnnContiguous 累计时长中位数为 72.84 / 28.86 µs，Slice_Tiling 为 12.96 / 2.47 µs，而 aclrtLaunchKernelWithHostArgs 为 17.12 / 16.83 µs。父子区间有嵌套；数据是被探测的主机调用墙钟，不可相加或者直接推算端到端节省。下一个值得定位的对象是连续化路径的参数描述与 host tiling；需要区分可缓存的 shape/stride 信息和每次更新的指针、workspace、stream。在部署版本的两个已检查目录中未找到匹配文件名的 tiling CPP，尚未验证源码级改动。[逐任务统计](../evidence/live-20261208/runtime/trace-queue.csv) · [原始设备 trace](../collected/trace1796713701952/)

## 架构相关的布局实验

安装头文件中 Repository 包含相邻的 read_idx / write_idx，类型为含 working 与 volatile idx 的 sring_idx。用独立 C++ 有界环形队列，只改读写索引对齐，另用 acquire/release 原子操作确保夹具自身同步正确。生产者和消费者固定到两个本地物理核，深度 256，校验全部顺序号；舍弃预热对，八对交错，每窗二百万项。紧邻 → 分离到不同缓存行，鲲鹏每项 59.69 → 53.69 ns，Xeon 29.78 → 28.74 ns。二者都改善，鲲鹏绝对节省较多。此结果没有测出实际队列对象地址、锁竞争或跨核缓存失效，也未包含真实的任务封装、eventfd 及 ACL 回调；不能当成实际插件提速。仅按本夹具几纳秒的量级，优先级低于上面数十微秒的连续化路径。实际插件改布局涉及 ABI，不能只替换应用的头文件。[原生夹具](../evidence/live-20261208/runtime/ring_probe.cc) · [原始读数和安装版本](../collected/queue1796717527663/)

## 先通用，再测 AArch64 指令增量

通用候选在真实 torch_npu 上将同一转置视图先做一次 contiguous，再从连续副本复制。对照组每次直接从原视图复制。每组开始前改变源内容；计时包括组内首次连续化、全部复制和最后同步，校验输出。每端三次独立进程，每档每进程 24 个有效窗口。鲲鹏复用 1、4、16 次全部回退，16 次从 273.17 到 495.63 µs；Xeon 同档从 201.81 到 134.85 µs。停止将这项预打包作为鲲鹏默认策略。固定 64×64 FP32 探针没有证明模型中各层共享同一数据，也没有隔离 dtype、布局和设备复制后端的各自贡献。

鲲鹏专用候选在已分隔缓存行的通用 C++ 环形队列上，只在生产者或消费者等待时增加 AArch64 YIELD。两线程固定 144 / 145 核，未改变 acquire/release 语义；每次独立进程交错八对、校验顺序。三次分别从 53.03 / 53.17 / 53.15 降到 51.54 / 51.15 / 51.65 ns/项。仅证明该固定双核夹具上等待提示有效，真实 torch_npu 队列包含锁和 eventfd，尚未定位到与该自旋段相同的热点。进入真实插件的前提是确认稳态出现同类短自旋及其占比。

[第二阶段汇总](../evidence/live-20261208/runtime/runtime-second-stage.csv) · [真实复制探针](../evidence/live-20261208/runtime/contiguous_reuse.py) · [AArch64 等待提示对照](../evidence/live-20261208/runtime/arm_wait_probe.cc)
