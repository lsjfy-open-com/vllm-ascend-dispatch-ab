# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T10:13:27

**变体 B**：FIA / 36 层 / 8 请求；源码 `vendored`；补丁集合 `base`；rounds=2 loops=20。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 8.9 | 8.4 | 8.4 | 8.4 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 72.2 | 71.9 | 71.9 | 71.9 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 86.4 | 85.6 | 85.6 | 85.6 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_fia 36，replay 1，stream_scope_enter 1，stream_scope_exit 1，stream_sync 1，update_begin 36，update_end 36
- 仓库版本：r4（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=base：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：4.5（最小 0，最大 6）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：1720
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T10:13:28

**变体 B**：FIA / 36 层 / 16 请求；源码 `vendored`；补丁集合 `base`；rounds=2 loops=20。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 9.6 | 8.8 | 8.8 | 8.8 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 70.5 | 70.4 | 70.4 | 70.4 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 85.7 | 84.8 | 84.8 | 84.8 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_fia 36，replay 1，stream_scope_enter 1，stream_scope_exit 1，stream_sync 1，update_begin 36，update_end 36
- 仓库版本：r4（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=base：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：3（最小 -1，最大 7）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：1720
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T10:13:29

**变体 B**：PA / 36 层 / 8 请求；源码 `vendored`；补丁集合 `base`；rounds=2 loops=20。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 9.2 | 8.7 | 8.7 | 8.7 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 67.3 | 67.3 | 67.3 | 67.3 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 82.1 | 80.5 | 80.5 | 80.5 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_pa 36，pa_get_workspace 1，replay 1，stream_scope_enter 1，stream_scope_exit 1，update_begin 36，update_end 36
- 仓库版本：r4（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=base：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：3（最小 -2，最大 5）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：592
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T10:13:30

**变体 B**：PA / 36 层 / 16 请求；源码 `vendored`；补丁集合 `base`；rounds=2 loops=20。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 9.8 | 9.7 | 9.7 | 9.7 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 70.7 | 70.3 | 70.3 | 70.3 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 84.6 | 83.7 | 83.7 | 83.7 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_pa 36，pa_get_workspace 1，replay 1，stream_scope_enter 1，stream_scope_exit 1，update_begin 36，update_end 36
- 仓库版本：r4（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=base：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：2（最小 -2，最大 5）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：592
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T10:13:33

**变体 B**：FIA / 36 层 / 8 请求；源码 `vendored`；补丁集合 `210`；rounds=2 loops=20。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 8.8 | 8.5 | 8.5 | 8.5 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 64.7 | 64.6 | 64.6 | 64.6 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 78.1 | 77.7 | 77.7 | 77.7 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_fia 36，replay 1，stream_scope_enter 1，stream_scope_exit 1，stream_sync 1，update_begin 36，update_end 36
- 仓库版本：r4（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=210：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied），210-fia-capture-plan.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：4.5（最小 0，最大 6）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：2152
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T10:13:34

**变体 B**：FIA / 36 层 / 16 请求；源码 `vendored`；补丁集合 `210`；rounds=2 loops=20。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 10.7 | 8.9 | 8.9 | 8.9 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 68.7 | 66.7 | 66.7 | 66.7 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 81.6 | 80.8 | 80.8 | 80.8 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_fia 36，replay 1，stream_scope_enter 1，stream_scope_exit 1，stream_sync 1，update_begin 36，update_end 36
- 仓库版本：r4（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=210：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied），210-fia-capture-plan.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：3（最小 -2，最大 7）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：2152
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T10:13:35

**变体 B**：PA / 36 层 / 8 请求；源码 `vendored`；补丁集合 `210`；rounds=2 loops=20。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 9.5 | 9.0 | 9.0 | 9.0 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 67.6 | 67.6 | 67.6 | 67.6 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 81.8 | 80.9 | 80.9 | 80.9 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_pa 36，pa_get_workspace 1，replay 1，stream_scope_enter 1，stream_scope_exit 1，update_begin 36，update_end 36
- 仓库版本：r4（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=210：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied），210-fia-capture-plan.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：2.5（最小 -2，最大 4）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：592
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T10:13:37

**变体 B**：PA / 36 层 / 16 请求；源码 `vendored`；补丁集合 `210`；rounds=2 loops=20。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 9.5 | 9.2 | 9.2 | 9.2 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 68.2 | 67.6 | 67.6 | 67.6 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 81.6 | 81.2 | 81.2 | 81.2 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_pa 36，pa_get_workspace 1，replay 1，stream_scope_enter 1，stream_scope_exit 1，update_begin 36，update_end 36
- 仓库版本：r4（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=210：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied），210-fia-capture-plan.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：2（最小 -2，最大 5）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：592
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T10:13:40

**变体 B**：FIA / 36 层 / 8 请求；源码 `vendored`；补丁集合 `211`；rounds=2 loops=20。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 10.1 | 10.0 | 10.0 | 10.0 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 63.5 | 63.1 | 63.1 | 63.1 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 79.0 | 78.0 | 78.0 | 78.0 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_fia 36，replay 1，stream_scope_enter 1，stream_scope_exit 1，stream_sync 1，update_begin 36，update_end 36
- 仓库版本：r4（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=211：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied），210-fia-capture-plan.patch（applied），211-fia-shared-kwargs.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：5（最小 0，最大 6）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：1752
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T10:13:41

**变体 B**：FIA / 36 层 / 16 请求；源码 `vendored`；补丁集合 `211`；rounds=2 loops=20。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 10.1 | 9.6 | 9.6 | 9.6 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 60.1 | 59.9 | 59.9 | 59.9 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 75.0 | 74.6 | 74.6 | 74.6 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_fia 36，replay 1，stream_scope_enter 1，stream_scope_exit 1，stream_sync 1，update_begin 36，update_end 36
- 仓库版本：r4（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=211：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied），210-fia-capture-plan.patch（applied），211-fia-shared-kwargs.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：3（最小 -1，最大 7）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：1752
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T10:13:42

**变体 B**：PA / 36 层 / 8 请求；源码 `vendored`；补丁集合 `211`；rounds=2 loops=20。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 9.5 | 8.9 | 8.9 | 8.9 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 69.3 | 69.1 | 69.1 | 69.1 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 83.4 | 82.9 | 82.9 | 82.9 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_pa 36，pa_get_workspace 1，replay 1，stream_scope_enter 1，stream_scope_exit 1，update_begin 36，update_end 36
- 仓库版本：r4（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=211：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied），210-fia-capture-plan.patch（applied），211-fia-shared-kwargs.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：3（最小 -1，最大 4）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：592
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T10:13:43

**变体 B**：PA / 36 层 / 16 请求；源码 `vendored`；补丁集合 `211`；rounds=2 loops=20。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 9.9 | 8.7 | 8.7 | 8.7 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 68.7 | 68.3 | 68.3 | 68.3 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 81.4 | 80.6 | 80.6 | 80.6 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_pa 36，pa_get_workspace 1，replay 1，stream_scope_enter 1，stream_scope_exit 1，update_begin 36，update_end 36
- 仓库版本：r4（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=211：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied），210-fia-capture-plan.patch（applied），211-fia-shared-kwargs.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：1.5（最小 -2，最大 5）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：592
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
