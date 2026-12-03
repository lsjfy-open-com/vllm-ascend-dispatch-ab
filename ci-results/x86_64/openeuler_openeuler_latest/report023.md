# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:42:13

**变体 B**：FIA / 36 层 / 8 请求；源码 `vendored`；补丁集合 `base`；rounds=4 loops=60。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 8.6 | 8.1 | 8.9 | 8.1 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 71.6 | 71.3 | 72.1 | 71.2 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 84.1 | 83.9 | 84.7 | 83.9 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_fia 36，replay 1，stream_scope_enter 1，stream_scope_exit 1，stream_sync 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=base：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：1（最小 1，最大 6）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：1720
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:42:14

**变体 B**：FIA / 36 层 / 16 请求；源码 `vendored`；补丁集合 `base`；rounds=4 loops=60。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 8.7 | 8.5 | 8.8 | 8.5 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 71.3 | 71.2 | 72.6 | 71.1 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 84.6 | 84.5 | 85.6 | 84.5 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_fia 36，replay 1，stream_scope_enter 1，stream_scope_exit 1，stream_sync 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=base：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：1（最小 -1，最大 7）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：1720
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:42:16

**变体 B**：PA / 36 层 / 8 请求；源码 `vendored`；补丁集合 `base`；rounds=4 loops=60。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 8.6 | 8.5 | 9.1 | 8.4 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 64.8 | 64.6 | 65.1 | 64.6 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 77.8 | 77.5 | 78.4 | 77.5 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_pa 36，pa_get_workspace 1，replay 1，stream_scope_enter 1，stream_scope_exit 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=base：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：0（最小 0，最大 5）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：592
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:42:17

**变体 B**：PA / 36 层 / 16 请求；源码 `vendored`；补丁集合 `base`；rounds=4 loops=60。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 8.7 | 8.6 | 8.9 | 8.6 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 65.6 | 65.2 | 66.0 | 65.1 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 78.1 | 77.9 | 78.3 | 77.9 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_pa 36，pa_get_workspace 1，replay 1，stream_scope_enter 1，stream_scope_exit 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=base：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：0（最小 -2，最大 6）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：592
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:42:18

**变体 B**：FIA / 36 层 / 8 请求；源码 `vendored`；补丁集合 `base`；rounds=4 loops=60。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 8.4 | 8.1 | 8.9 | 8.1 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 70.6 | 70.1 | 70.9 | 70.0 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 83.5 | 83.1 | 83.8 | 83.0 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_fia 36，replay 1，stream_scope_enter 1，stream_scope_exit 1，stream_sync 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=base：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：1（最小 1，最大 6）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：1720
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:42:19

**变体 B**：FIA / 36 层 / 16 请求；源码 `vendored`；补丁集合 `base`；rounds=4 loops=60。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 8.6 | 8.6 | 8.7 | 8.5 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 70.3 | 70.0 | 71.0 | 69.9 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 84.8 | 83.9 | 85.9 | 83.7 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_fia 36，replay 1，stream_scope_enter 1，stream_scope_exit 1，stream_sync 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=base：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：1（最小 -1，最大 7）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：1720
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:42:21

**变体 B**：PA / 36 层 / 8 请求；源码 `vendored`；补丁集合 `base`；rounds=4 loops=60。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 8.0 | 7.9 | 8.4 | 7.9 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 65.3 | 65.1 | 66.5 | 65.0 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 77.7 | 77.5 | 78.3 | 77.4 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_pa 36，pa_get_workspace 1，replay 1，stream_scope_enter 1，stream_scope_exit 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=base：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：0（最小 0，最大 5）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：592
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:42:22

**变体 B**：PA / 36 层 / 16 请求；源码 `vendored`；补丁集合 `base`；rounds=4 loops=60。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 8.3 | 8.2 | 8.6 | 8.2 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 65.5 | 65.3 | 65.9 | 65.3 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 78.4 | 77.9 | 78.7 | 77.8 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_pa 36，pa_get_workspace 1，replay 1，stream_scope_enter 1，stream_scope_exit 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=base：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：0（最小 -2，最大 6）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：592
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:42:23

**变体 B**：FIA / 36 层 / 8 请求；源码 `vendored`；补丁集合 `base`；rounds=4 loops=60。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 8.6 | 8.3 | 8.9 | 8.3 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 70.4 | 69.6 | 71.1 | 69.4 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 82.9 | 82.5 | 84.1 | 82.5 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_fia 36，replay 1，stream_scope_enter 1，stream_scope_exit 1，stream_sync 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=base：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：1（最小 1，最大 6）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：1720
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:42:24

**变体 B**：FIA / 36 层 / 16 请求；源码 `vendored`；补丁集合 `base`；rounds=4 loops=60。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 8.6 | 8.4 | 9.0 | 8.3 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 70.5 | 70.4 | 70.9 | 70.3 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 83.5 | 83.4 | 83.9 | 83.4 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_fia 36，replay 1，stream_scope_enter 1，stream_scope_exit 1，stream_sync 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=base：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：1（最小 -1，最大 7）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：1720
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:42:25

**变体 B**：PA / 36 层 / 8 请求；源码 `vendored`；补丁集合 `base`；rounds=4 loops=60。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 8.1 | 8.0 | 8.7 | 8.0 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 65.5 | 65.2 | 65.9 | 65.1 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 78.5 | 78.4 | 78.8 | 78.3 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_pa 36，pa_get_workspace 1，replay 1，stream_scope_enter 1，stream_scope_exit 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=base：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：0（最小 0，最大 5）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：592
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:42:27

**变体 B**：PA / 36 层 / 16 请求；源码 `vendored`；补丁集合 `base`；rounds=4 loops=60。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 8.3 | 8.1 | 8.6 | 8.0 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 65.4 | 65.0 | 66.3 | 65.0 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 77.5 | 77.3 | 77.7 | 77.3 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_pa 36，pa_get_workspace 1，replay 1，stream_scope_enter 1，stream_scope_exit 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=base：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：0（最小 -2，最大 6）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：592
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:42:30

**变体 B**：FIA / 36 层 / 8 请求；源码 `vendored`；补丁集合 `210`；rounds=4 loops=60。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 8.5 | 8.4 | 8.7 | 8.4 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 63.1 | 62.8 | 63.4 | 62.6 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 76.6 | 76.2 | 77.0 | 76.2 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_fia 36，replay 1，stream_scope_enter 1，stream_scope_exit 1，stream_sync 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=210：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied），210-fia-capture-plan.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：1（最小 1，最大 6）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：2152
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:42:31

**变体 B**：FIA / 36 层 / 16 请求；源码 `vendored`；补丁集合 `210`；rounds=4 loops=60。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 8.4 | 8.3 | 8.5 | 8.3 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 62.3 | 62.2 | 62.7 | 62.2 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 76.5 | 76.1 | 76.6 | 76.0 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_fia 36，replay 1，stream_scope_enter 1，stream_scope_exit 1，stream_sync 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=210：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied），210-fia-capture-plan.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：1（最小 -1，最大 7）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：2152
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:42:32

**变体 B**：PA / 36 层 / 8 请求；源码 `vendored`；补丁集合 `210`；rounds=4 loops=60。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 9.0 | 8.9 | 10.3 | 8.8 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 66.4 | 66.2 | 66.6 | 66.2 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 79.7 | 79.6 | 80.7 | 79.6 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_pa 36，pa_get_workspace 1，replay 1，stream_scope_enter 1，stream_scope_exit 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=210：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied），210-fia-capture-plan.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：0（最小 0，最大 5）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：592
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:42:34

**变体 B**：PA / 36 层 / 16 请求；源码 `vendored`；补丁集合 `210`；rounds=4 loops=60。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 11.4 | 10.1 | 13.1 | 9.8 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 103.9 | 100.1 | 105.7 | 99.2 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 121.9 | 107.2 | 125.9 | 103.1 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_pa 36，pa_get_workspace 1，replay 1，stream_scope_enter 1，stream_scope_exit 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=210：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied），210-fia-capture-plan.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：0（最小 -2，最大 6）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：592
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:42:35

**变体 B**：FIA / 36 层 / 8 请求；源码 `vendored`；补丁集合 `210`；rounds=4 loops=60。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 8.1 | 8.0 | 8.7 | 7.9 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 63.8 | 63.5 | 64.1 | 63.4 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 76.9 | 76.8 | 77.5 | 76.8 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_fia 36，replay 1，stream_scope_enter 1，stream_scope_exit 1，stream_sync 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=210：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied），210-fia-capture-plan.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：1（最小 1，最大 6）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：2152
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:42:36

**变体 B**：FIA / 36 层 / 16 请求；源码 `vendored`；补丁集合 `210`；rounds=4 loops=60。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 8.6 | 8.4 | 8.8 | 8.3 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 63.0 | 62.4 | 63.7 | 62.3 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 78.1 | 78.0 | 79.0 | 77.9 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_fia 36，replay 1，stream_scope_enter 1，stream_scope_exit 1，stream_sync 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=210：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied），210-fia-capture-plan.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：1（最小 -1，最大 7）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：2152
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:42:37

**变体 B**：PA / 36 层 / 8 请求；源码 `vendored`；补丁集合 `210`；rounds=4 loops=60。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 8.1 | 8.1 | 8.7 | 8.1 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 64.4 | 64.4 | 69.8 | 64.4 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 76.9 | 76.7 | 77.1 | 76.6 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_pa 36，pa_get_workspace 1，replay 1，stream_scope_enter 1，stream_scope_exit 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=210：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied），210-fia-capture-plan.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：0（最小 0，最大 5）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：592
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:42:39

**变体 B**：PA / 36 层 / 16 请求；源码 `vendored`；补丁集合 `210`；rounds=4 loops=60。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 8.6 | 8.4 | 9.5 | 8.3 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 65.3 | 64.6 | 66.0 | 64.5 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 78.0 | 77.7 | 79.8 | 77.6 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_pa 36，pa_get_workspace 1，replay 1，stream_scope_enter 1，stream_scope_exit 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=210：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied），210-fia-capture-plan.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：0（最小 -2，最大 6）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：592
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:42:40

**变体 B**：FIA / 36 层 / 8 请求；源码 `vendored`；补丁集合 `210`；rounds=4 loops=60。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 8.3 | 8.2 | 8.6 | 8.2 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 63.5 | 63.3 | 64.0 | 63.2 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 77.4 | 77.2 | 77.4 | 77.2 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_fia 36，replay 1，stream_scope_enter 1，stream_scope_exit 1，stream_sync 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=210：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied），210-fia-capture-plan.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：1（最小 1，最大 6）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：2152
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:42:41

**变体 B**：FIA / 36 层 / 16 请求；源码 `vendored`；补丁集合 `210`；rounds=4 loops=60。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 8.4 | 8.3 | 8.7 | 8.3 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 63.0 | 62.7 | 63.0 | 62.6 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 78.2 | 77.8 | 78.6 | 77.8 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_fia 36，replay 1，stream_scope_enter 1，stream_scope_exit 1，stream_sync 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=210：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied），210-fia-capture-plan.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：1（最小 -1，最大 7）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：2152
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:42:42

**变体 B**：PA / 36 层 / 8 请求；源码 `vendored`；补丁集合 `210`；rounds=4 loops=60。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 8.2 | 7.9 | 8.6 | 7.8 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 65.1 | 64.9 | 65.5 | 64.9 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 77.7 | 77.6 | 78.6 | 77.6 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_pa 36，pa_get_workspace 1，replay 1，stream_scope_enter 1，stream_scope_exit 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=210：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied），210-fia-capture-plan.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：0（最小 0，最大 5）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：592
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:42:43

**变体 B**：PA / 36 层 / 16 请求；源码 `vendored`；补丁集合 `210`；rounds=4 loops=60。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 8.3 | 8.3 | 8.5 | 8.3 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 66.2 | 66.0 | 66.4 | 66.0 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 78.5 | 78.3 | 79.8 | 78.2 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_pa 36，pa_get_workspace 1，replay 1，stream_scope_enter 1，stream_scope_exit 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=210：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied），210-fia-capture-plan.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：0（最小 -2，最大 6）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：592
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:42:47

**变体 B**：FIA / 36 层 / 8 请求；源码 `vendored`；补丁集合 `211`；rounds=4 loops=60。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 8.2 | 8.1 | 8.6 | 8.1 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 59.3 | 59.1 | 59.4 | 59.1 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 72.4 | 72.3 | 72.5 | 72.3 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_fia 36，replay 1，stream_scope_enter 1，stream_scope_exit 1，stream_sync 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=211：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied），210-fia-capture-plan.patch（applied），211-fia-shared-kwargs.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：1（最小 1，最大 6）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：1752
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:42:48

**变体 B**：FIA / 36 层 / 16 请求；源码 `vendored`；补丁集合 `211`；rounds=4 loops=60。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 8.6 | 8.3 | 11.9 | 8.3 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 60.0 | 59.8 | 76.3 | 59.8 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 83.6 | 73.3 | 97.8 | 73.1 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_fia 36，replay 1，stream_scope_enter 1，stream_scope_exit 1，stream_sync 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=211：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied），210-fia-capture-plan.patch（applied），211-fia-shared-kwargs.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：1（最小 -1，最大 7）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：1752
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:42:49

**变体 B**：PA / 36 层 / 8 请求；源码 `vendored`；补丁集合 `211`；rounds=4 loops=60。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 8.2 | 8.0 | 8.7 | 7.9 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 67.0 | 66.8 | 68.7 | 66.8 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 79.8 | 79.3 | 80.3 | 79.2 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_pa 36，pa_get_workspace 1，replay 1，stream_scope_enter 1，stream_scope_exit 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=211：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied），210-fia-capture-plan.patch（applied），211-fia-shared-kwargs.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：0（最小 0，最大 5）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：592
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:42:51

**变体 B**：PA / 36 层 / 16 请求；源码 `vendored`；补丁集合 `211`；rounds=4 loops=60。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 8.2 | 8.2 | 8.6 | 8.2 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 66.5 | 65.6 | 67.5 | 65.4 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 78.8 | 78.1 | 79.4 | 78.0 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_pa 36，pa_get_workspace 1，replay 1，stream_scope_enter 1，stream_scope_exit 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=211：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied），210-fia-capture-plan.patch（applied），211-fia-shared-kwargs.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：0（最小 -2，最大 6）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：592
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:42:52

**变体 B**：FIA / 36 层 / 8 请求；源码 `vendored`；补丁集合 `211`；rounds=4 loops=60。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 8.2 | 8.1 | 8.6 | 8.1 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 59.9 | 59.6 | 60.1 | 59.6 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 75.1 | 74.8 | 75.4 | 74.6 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_fia 36，replay 1，stream_scope_enter 1，stream_scope_exit 1，stream_sync 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=211：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied），210-fia-capture-plan.patch（applied），211-fia-shared-kwargs.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：1（最小 1，最大 6）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：1752
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:42:53

**变体 B**：FIA / 36 层 / 16 请求；源码 `vendored`；补丁集合 `211`；rounds=4 loops=60。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 8.4 | 8.3 | 9.0 | 8.3 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 59.5 | 59.0 | 59.7 | 58.9 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 73.5 | 72.5 | 73.8 | 72.1 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_fia 36，replay 1，stream_scope_enter 1，stream_scope_exit 1，stream_sync 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=211：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied），210-fia-capture-plan.patch（applied），211-fia-shared-kwargs.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：1（最小 -1，最大 7）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：1752
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:42:54

**变体 B**：PA / 36 层 / 8 请求；源码 `vendored`；补丁集合 `211`；rounds=4 loops=60。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 8.2 | 7.8 | 9.2 | 7.8 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 65.5 | 65.4 | 65.8 | 65.4 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 77.6 | 77.3 | 77.8 | 77.3 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_pa 36，pa_get_workspace 1，replay 1，stream_scope_enter 1，stream_scope_exit 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=211：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied），210-fia-capture-plan.patch（applied），211-fia-shared-kwargs.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：0（最小 0，最大 5）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：592
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:42:55

**变体 B**：PA / 36 层 / 16 请求；源码 `vendored`；补丁集合 `211`；rounds=4 loops=60。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 8.3 | 8.2 | 8.7 | 8.2 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 65.3 | 64.9 | 67.2 | 64.9 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 78.1 | 77.8 | 78.7 | 77.7 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_pa 36，pa_get_workspace 1，replay 1，stream_scope_enter 1，stream_scope_exit 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=211：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied），210-fia-capture-plan.patch（applied），211-fia-shared-kwargs.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：0（最小 -2，最大 6）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：592
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:42:56

**变体 B**：FIA / 36 层 / 8 请求；源码 `vendored`；补丁集合 `211`；rounds=4 loops=60。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 8.2 | 8.1 | 8.6 | 8.0 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 60.1 | 59.8 | 60.5 | 59.7 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 73.0 | 72.7 | 74.3 | 72.7 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_fia 36，replay 1，stream_scope_enter 1，stream_scope_exit 1，stream_sync 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=211：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied），210-fia-capture-plan.patch（applied），211-fia-shared-kwargs.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：1（最小 1，最大 6）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：1752
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:42:58

**变体 B**：FIA / 36 层 / 16 请求；源码 `vendored`；补丁集合 `211`；rounds=4 loops=60。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 8.4 | 8.3 | 8.6 | 8.2 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 58.7 | 58.3 | 58.9 | 58.2 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 72.7 | 72.1 | 73.9 | 71.9 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_fia 36，replay 1，stream_scope_enter 1，stream_scope_exit 1，stream_sync 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=211：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied），210-fia-capture-plan.patch（applied），211-fia-shared-kwargs.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：1（最小 -1，最大 7）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：1752
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:42:59

**变体 B**：PA / 36 层 / 8 请求；源码 `vendored`；补丁集合 `211`；rounds=4 loops=60。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 8.1 | 7.9 | 8.5 | 7.9 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 66.6 | 66.4 | 67.1 | 66.4 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 79.1 | 79.0 | 79.4 | 79.0 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_pa 36，pa_get_workspace 1，replay 1，stream_scope_enter 1，stream_scope_exit 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=211：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied），210-fia-capture-plan.patch（applied），211-fia-shared-kwargs.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：0（最小 0，最大 5）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：592
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:43:00

**变体 B**：PA / 36 层 / 16 请求；源码 `vendored`；补丁集合 `211`；rounds=4 loops=60。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 8.1 | 8.0 | 9.4 | 7.9 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 64.7 | 64.5 | 64.9 | 64.5 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 77.4 | 76.9 | 77.5 | 76.8 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_pa 36，pa_get_workspace 1，replay 1，stream_scope_enter 1，stream_scope_exit 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=211：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied），210-fia-capture-plan.patch（applied），211-fia-shared-kwargs.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：0（最小 -2，最大 6）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：592
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
