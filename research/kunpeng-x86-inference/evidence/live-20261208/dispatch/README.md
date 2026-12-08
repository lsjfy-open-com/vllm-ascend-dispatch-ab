# PyTorch 算子调用入口的稳态初筛

假设是纯位置参数调用可以省掉一次空关键字字典展开。本地生成的 positional.patch 覆盖三个调用入口，保留关键字路径和已有的 Python 特殊分派判断。probe.py 在首次 import torch 之前只替换 torch._ops 的模块来源，记录实际文件和 SHA-256。vendor 安装保持原状。未构建或替换 C++ 库。

两端单独启动原版、候选、候选、原版四个进程。从进程启动前固定鲲鹏 CPU 144–151 或 Xeon CPU 0–7，PGO Python 3.12，OMP_NUM_THREADS=1。设备沿用容器默认逻辑卡。第一次手工设置 ASCEND_RT_VISIBLE_DEVICES 后两端初始化失败，去除该覆盖后重新开始，失败进程未计入。使用现有运行环境，在每端将 torch/_ops.py 复制成 original.py 和 candidate.py，运行 patch candidate.py < positional.patch，分别以 taskset -c 对应核心列表启动 Python probe.py original.py 或 candidate.py。每个算子预热一窗，记录八窗，每窗 512 次，开窗前和提交后同步，验证输出。JSON 的 rows 每行是算子、主机 ns/调用、含最终同步的 ns/调用。

每进程取主机提交中位数。鲲鹏 add 原版 22.30、21.38 µs，候选 20.63、22.47 µs；Xeon 分别为 5.73、5.64 和 5.48、5.56 µs。鲲鹏 packet_alias 原版两次均为 3.61 µs，候选 3.66、3.76 µs。结果支持停止该候选。两次独立重复只能用于初筛。未测模型端到端，未对该补丁做 ISA 特化。下一处重点是既有真实请求中 CausalConv1d 内的 aclnnContiguous 与 Slice_Tiling。需先定位已加载的主机实现及具体输入布局。
