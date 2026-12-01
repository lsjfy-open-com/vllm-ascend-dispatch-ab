# 清点某个已捕获 ACLGraph 中注册的主机更新任务

可用此工具验证模型架构与实际更新路径的对应关系。例如，某混合模型配置中有 48 层；在某一 rank 的某一张图中，到底有多少 FIA 更新任务，可以在录图后清点。输入须为对应 Worker 进程内已成功完成捕获的 `UpdatableGraph`，源码基线为 vLLM-Ascend `94f44dbb923a64313a40710ef523dd1a234ba4cc`。手工检查目标版本类布局与该版本一致后再接入。[任务注册和实际绑定](https://github.com/vllm-project/vllm-ascend/blob/94f44dbb923a64313a40710ef523dd1a234ba4cc/vllm_ascend/compilation/updatable_graph.py#L120-L154)

**读取时机。** 在 Worker 的一次捕获成功返回后、图对象已经写入管理器时，由拥有该图的 Worker 拿到图对象和描述符，调用一次。须在没有并发捕获、销毁或重建的时点。构造后尚未捕获的对象也可能有空列表，调用者须核对“已成功返回”这一前提。下面是嵌入点的用法示例，其中图、描述符、rank、代次和目录由本地 Runner 提供。不同进程或对象代次应使用不同输出文件。

```python
import json
from pathlib import Path
from capture_inventory import capture_inventory

record = capture_inventory(graph, desc=descriptor, rank=worker_rank,
                           capture_generation=generation)
Path(result_path).write_text(json.dumps(record, ensure_ascii=False, indent=2),
                             encoding="utf-8")
```

| 状态／字段 | 读法 |
|---|---|
| observed | 该图的主机更新任务清单非空。按注册顺序输出每项，操作名汇总另列。 |
| observed_empty | 已确认该对象是支持的类型，清单可读，登记 0 个任务。图的设备算子仍可能照常执行。 |
| unobserved | 图不是该类、未提供、处于捕获中，或任务清单不可读；数量为空。其他 runner、原生图、分段图及设备元数据路径需要各自的入口。 |
| layer_name、provider_index | 源程序提供的层名和该 provider 的注册序号。相同层可能有多个任务，同层名不构成动态参数可以共享的证明。 |
| capture_kwarg_keys | 捕获时出现的字段名。没有读取张量、块表或实际长度，也不能据此直接认定哪些字段每步变化。 |
| descriptor | 只列安全可读的标量／枚举字段。字段缺少表示未取得；显式 null 则是原对象上的 None。 |
| unknown_operation_count | 对普通函数、内建函数、具有已知名称字段的 torch operator 解析名称。未识别的调用对象保留序号并单独计数。 |

**使用边界。** 该清单描述某个 rank、描述符及代次下构建的对象。每步是否选中它、哪条提交分支被执行、各层更新和设备开工时间，还需另外对照 replay 命中计数与主机／设备轨迹。工具不调用任何任务、provider.resolve、event 或设备 API，也不输出对象地址。自检只使用 Python 标准库和模拟对象，不代表在昇腾环境已经验证过。

```bash
python3 capture_inventory.py
```
