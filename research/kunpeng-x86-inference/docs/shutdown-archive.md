# 双机关机归档 · 2026-12-04

两台服务器均可释放。每台归档 33 个试次目录，保留首次失败的 live01_host 以及随后完成的 live02_host。最后一次 npu-smi 快照中，两端均无运行中的 NPU 进程。

- [鲲鹏归档](../collected/shutdown-archive/arm/)含 1,817 个已逐文件验证的结果文件，其中 771 个为缓存文件。
- [x86 归档](../collected/shutdown-archive/x86/)含 1,778 个已逐文件验证的结果文件，其中 732 个为缓存文件。
- 每端 closure.tar.gz 包含服务器研究目录的代码副本、候选修改、启动脚本、试次日志、原始请求、已采集的 profiling、编译缓存和 environment 环境快照。另存服务框架源码、昇腾运行日志和关机前卡状态。
- 环境快照记录操作系统、内核、系统包、Python 包、CANN 版本、CPU 拓扑、NUMA 距离和亲和性。cgroup-effective.txt 另存实际控制器配置，两端每 100 ms 的 CPU 时间配额分别相当于 12 核和 8 核，内存上限均为 64 GiB。cpuset 范围描述可放置 CPU，配额限制可消耗的 CPU 时间。
- Qwen3.5-4B 的配置、分词器和分片索引已备份。两端重新校验了两个权重分片；权重本体可按[已有 SHA-256](../evidence/live-20261204/model.sha256)重新取得。归档用于复现研究，未制作系统或容器镜像。

在任一架构的归档目录执行 `shasum -a 256 -c closure.sha256` 和 `shasum -a 256 -c runtime.sha256` 可核对归档包。执行 [verify.py](../collected/shutdown-archive/verify.py) 会重新打开两个压缩包，按服务器生成的清单逐文件验证 results。
