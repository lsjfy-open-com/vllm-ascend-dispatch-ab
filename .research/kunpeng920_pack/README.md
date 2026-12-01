# 鲲鹏 920 图下发探索包

先读根目录 Markdown。evidence 下为社区观测、查询和固定源码链接；templates 下是待填数据与实验矩阵。采集 run_id 后分别保存输入标识、环境、原始数据、解析结果及对应 trace。不要在同一列混用主机墙钟和设备时钟。

## 离线复查

从解压根目录运行。两个主机探针使用 Python 3.10+ 标准库，不需要安装 torch 或连接 NPU，源代码和许可证已附带。

```bash
python3 host_binding/probe.py --rounds 11 --loops 200 --output local_results.json
python3 fia_fields/check.py --source host_binding/source/updatable_graph.py --attention fia_fields/source/attention_v1.py
```

host_binding 中的 H1/H2 对应结果 JSON 的 B1_slots_original_bind/B2_slots_schema_bind。fia_fields/counts.json 可按字段与第二条命令输出对照。包内 x86 的局部函数耗时仅作探索证据。具体 920 亲和、内存放置和独立运行对按正文设计；同一进程内 11 个测量块不能替代独立进程/服务重复。

## 现场留档

1. 复制 templates/research_card.md 和 run_manifest.json，为每个数据对记录图模式、CPU/NPU拓扑、rank和固件版本。
2. 按 case_matrix.csv 标记已命中/旁路/不适用。步骤与请求各有一份空白表。各时间戳须保存时钟域和对应原始 trace。
3. 将独立成对运行的汇总值按 paired_results.csv 存好，使用 analysis/paired_blocks.py 计算效果区间；详见同目录中文说明。
4. SHA256SUMS 对应除校验清单自身以外的全部文件。包不含现场 trace、920 测量或已经提交上游的 PR。

## 按模型核对图下发覆盖

model_coverage/probe/ 保存九个官方固定配置、字段摘要及可离线读取实际模型目录的工具。model_coverage/runtime/ 提供已捕获 UpdatableGraph 的只读任务清点及适用边界。templates/model_cases.csv 按架构列出训练外推理验证用例。先记录当前部署的模型与后端，再记录捕获对象和实际重放轨迹；三个层次的证据使用独立字段。
