# 图任务参数绑定的 CPU 对照探针

本目录单独复制到鲲鹏服务器即可运行。环境为 Linux、Python 3.10 或以上。只用 Python 标准库，无需安装 torch、CANN 或 vLLM。固定源文件来自 vLLM-Ascend 的提交 94f44dbb923a64313a40710ef523dd1a234ba4cc。脚本先核对 SHA-256，再执行文件中 SharedSource、ContextSource、GraphUpdateTask 与 UpdatableGraph.resolve_tasks 的原始 Python 方法；设备基类和依赖不参与实验。[固定源码](https://github.com/vllm-project/vllm-ascend/blob/94f44dbb923a64313a40710ef523dd1a234ba4cc/vllm_ascend/compilation/updatable_graph.py#L59-L76) · [参数解析入口](https://github.com/vllm-project/vllm-ascend/blob/94f44dbb923a64313a40710ef523dd1a234ba4cc/vllm_ascend/compilation/updatable_graph.py#L147-L154)

在当前目录执行：

```bash
python3 probe.py --rounds 11 --loops 200 --output local_results.json
```

Linux 上脚本在进程原本允许的 CPU 集合中选择编号最小的一颗核，结束后恢复。需要比较指定核心时，可在外层用 taskset 限定 CPU 集合，并另行核对内存节点。每个调用轮换两个已经准备好的源数据对象。生成输入、构建方案和验证输出均位于计时窗外。每个规格跑 11 个配对块，块内随机排列三种实现，保留每块的每次调用均值；表中的中位数是对这 11 个均值取中位数。默认记录单进程、单核，本机不同架构上的一次运行并不能说明架构差异。如需重复试验，用新进程执行本脚本并保留每个 JSON 的原始文件。

| 组别 | 对源数据和输出的处理 |
|---|---|
| A_original | 原始 provider 字典和原始绑定函数，每个 graph task 使用 dataclasses.replace 生成新任务 |
| B1_slots_original_bind | 录制阶段保存 provider 的整数槽，重放时以列表组织每个 provider 的记录，仍调用原始 bind |
| B2_slots_schema_bind | 在 B1 上，对已登记且本轮实际字段符合合成 schema 的任务，复制捕获 kwargs 字典并覆盖收到的动态值，直接构造相同类型的 GraphUpdateTask。其余逐任务走原始 bind |

B1 与 A 同时改变容器、查询及循环实现，差值表示这些修改的组合效果。B2 继续生成一份独立的 kwargs 和一个任务对象；节约的是逐捕获字段的动态查找和通用 dataclasses.replace 路径。SharedSource 在三组中均使用同一个原实现，故这次数据排除了额外构造“层 → 记录”索引的效果。脚本把两个或三个字段设为动态输入，其余为捕获默认值，这个比例应由真实后端证实；操作、张量、句柄、事件均由普通 Python 对象代表。代码基于一次捕获后任务布局固定的前提，原型每次调用单独返回新绑定，可同时保留前一轮结果。

**等价性检查。** 36 组完整 payload 对照涵盖任务顺序、参数键顺序、显式 None 与缺省、同一 provider 多步、旧步快照和每任务独立 kwargs。未知操作、schema 之外的 override、原本不存在的额外键走通用回退。另验证原始与候选均拒绝 provider 记录数不符的输入。固定操作/handle/event 的身份也逐项比较。合成契约的检查范围仅限 CPU 准备好的任务对象。实际任务是否保住弱引用、工作区寿命、跨流次序和 NPU 输出，应另用真实后端验证。

**已有数据。** x86_results.json 使用 x86_64 CPython 3.12.14，保存了原始块均值、实际 dataclasses.replace 调用次数和输出对象数量。20 个 provider、每个 1 条记录、16 个捕获字段时，A／B1／B2 的中位分别为 47.205／42.061／12.401 µs。8 个 provider、每个 2 条记录、12 个捕获字段时分别为 39.184／35.353／15.453 µs。它们只给出本次参数绑定的 CPU 时间。设备提交次数与完整 replay 时延需在后续真实实验中测量。

**落到真实代码之前。** 从实际 PA 或 FIA 路径记录每种 provider 返回字段、可覆盖的捕获字段以及形状切换和重捕获日程。只有为当前操作类型明确定义过的 schema 才能进入专用绑定。保留未知操作、未识别的动态字段和不兼容布局的回退；按图捕获／销毁生命周期管理方案，避免额外延长张量、工作区或图句柄寿命。本探针用 Python 字典说明可删除的通用处理；是否要改成 AArch64 编译扩展、NUMA 放置或进一步使用 SIMD，需要单独消融。
