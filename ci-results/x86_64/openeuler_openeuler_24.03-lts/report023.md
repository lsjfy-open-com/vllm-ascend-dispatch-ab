# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T10:13:42

**变体 B**：FIA / 36 层 / 8 请求；源码 `vendored`；补丁集合 `base`；rounds=2 loops=20。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 10.4 | 9.9 | 9.9 | 9.9 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 83.1 | 82.3 | 82.3 | 82.3 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 97.9 | 97.5 | 97.5 | 97.5 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_fia 36，replay 1，stream_scope_enter 1，stream_scope_exit 1，stream_sync 1，update_begin 36，update_end 36
- 仓库版本：r4（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=base：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：5（最小 0，最大 5）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：1720
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T10:13:43

**变体 B**：FIA / 36 层 / 16 请求；源码 `vendored`；补丁集合 `base`；rounds=2 loops=20。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 12.1 | 10.6 | 10.6 | 10.6 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 84.8 | 84.6 | 84.6 | 84.6 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 100.2 | 99.8 | 99.8 | 99.8 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_fia 36，replay 1，stream_scope_enter 1，stream_scope_exit 1，stream_sync 1，update_begin 36，update_end 36
- 仓库版本：r4（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=base：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：3（最小 -2，最大 7）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：1720
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T10:13:45

**变体 B**：PA / 36 层 / 8 请求；源码 `vendored`；补丁集合 `base`；rounds=2 loops=20。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 10.8 | 10.1 | 10.1 | 10.1 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 76.8 | 76.5 | 76.5 | 76.5 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 91.7 | 91.4 | 91.4 | 91.4 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_pa 36，pa_get_workspace 1，replay 1，stream_scope_enter 1，stream_scope_exit 1，update_begin 36，update_end 36
- 仓库版本：r4（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=base：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：3（最小 -2，最大 5）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：592
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T10:13:46

**变体 B**：PA / 36 层 / 16 请求；源码 `vendored`；补丁集合 `base`；rounds=2 loops=20。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 11.0 | 10.4 | 10.4 | 10.4 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 75.8 | 75.3 | 75.3 | 75.3 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 90.9 | 90.1 | 90.1 | 90.1 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_pa 36，pa_get_workspace 1，replay 1，stream_scope_enter 1，stream_scope_exit 1，update_begin 36，update_end 36
- 仓库版本：r4（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=base：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：2（最小 -2，最大 6）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：592
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T10:13:49

**变体 B**：FIA / 36 层 / 8 请求；源码 `vendored`；补丁集合 `210`；rounds=2 loops=20。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 10.7 | 10.0 | 10.0 | 10.0 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 70.4 | 70.1 | 70.1 | 70.1 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 85.4 | 84.5 | 84.5 | 84.5 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_fia 36，replay 1，stream_scope_enter 1，stream_scope_exit 1，stream_sync 1，update_begin 36，update_end 36
- 仓库版本：r4（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=210：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied），210-fia-capture-plan.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：5（最小 0，最大 5）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：2152
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T10:13:51

**变体 B**：FIA / 36 层 / 16 请求；源码 `vendored`；补丁集合 `210`；rounds=2 loops=20。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 10.9 | 10.5 | 10.5 | 10.5 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 72.6 | 72.4 | 72.4 | 72.4 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 88.3 | 88.0 | 88.0 | 88.0 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_fia 36，replay 1，stream_scope_enter 1，stream_scope_exit 1，stream_sync 1，update_begin 36，update_end 36
- 仓库版本：r4（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=210：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied），210-fia-capture-plan.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：3（最小 -4，最大 7）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：2152
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T10:13:52

**变体 B**：PA / 36 层 / 8 请求；源码 `vendored`；补丁集合 `210`；rounds=2 loops=20。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 11.1 | 10.6 | 10.6 | 10.6 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 77.7 | 75.9 | 75.9 | 75.9 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 93.2 | 93.0 | 93.0 | 93.0 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_pa 36，pa_get_workspace 1，replay 1，stream_scope_enter 1，stream_scope_exit 1，update_begin 36，update_end 36
- 仓库版本：r4（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=210：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied），210-fia-capture-plan.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：2（最小 -1，最大 4）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：592
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T10:13:53

**变体 B**：PA / 36 层 / 16 请求；源码 `vendored`；补丁集合 `210`；rounds=2 loops=20。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 10.3 | 10.0 | 10.0 | 10.0 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 76.3 | 76.0 | 76.0 | 76.0 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 92.6 | 92.2 | 92.2 | 92.2 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_pa 36，pa_get_workspace 1，replay 1，stream_scope_enter 1，stream_scope_exit 1，update_begin 36，update_end 36
- 仓库版本：r4（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=210：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied），210-fia-capture-plan.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：2（最小 -3，最大 6）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：592
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T10:13:56

**变体 B**：FIA / 36 层 / 8 请求；源码 `vendored`；补丁集合 `211`；rounds=2 loops=20。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 10.3 | 9.9 | 9.9 | 9.9 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 68.6 | 67.3 | 67.3 | 67.3 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 83.6 | 82.8 | 82.8 | 82.8 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_fia 36，replay 1，stream_scope_enter 1，stream_scope_exit 1，stream_sync 1，update_begin 36，update_end 36
- 仓库版本：r4（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=211：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied），210-fia-capture-plan.patch（applied），211-fia-shared-kwargs.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：3.5（最小 0，最大 6）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：1752
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T10:13:58

**变体 B**：FIA / 36 层 / 16 请求；源码 `vendored`；补丁集合 `211`；rounds=2 loops=20。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 11.4 | 11.0 | 11.0 | 11.0 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 68.6 | 68.3 | 68.3 | 68.3 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 85.8 | 85.8 | 85.8 | 85.8 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_fia 36，replay 1，stream_scope_enter 1，stream_scope_exit 1，stream_sync 1，update_begin 36，update_end 36
- 仓库版本：r4（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=211：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied），210-fia-capture-plan.patch（applied），211-fia-shared-kwargs.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：3（最小 -1，最大 7）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：1752
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T10:13:59

**变体 B**：PA / 36 层 / 8 请求；源码 `vendored`；补丁集合 `211`；rounds=2 loops=20。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 10.8 | 10.2 | 10.2 | 10.2 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 76.0 | 75.5 | 75.5 | 75.5 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 91.3 | 91.0 | 91.0 | 91.0 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_pa 36，pa_get_workspace 1，replay 1，stream_scope_enter 1，stream_scope_exit 1，update_begin 36，update_end 36
- 仓库版本：r4（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=211：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied），210-fia-capture-plan.patch（applied），211-fia-shared-kwargs.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：4（最小 -2，最大 5）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：592
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T10:14:00

**变体 B**：PA / 36 层 / 16 请求；源码 `vendored`；补丁集合 `211`；rounds=2 loops=20。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 10.8 | 10.6 | 10.6 | 10.6 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 78.2 | 76.5 | 76.5 | 76.5 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 91.0 | 90.7 | 90.7 | 90.7 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_pa 36，pa_get_workspace 1，replay 1，stream_scope_enter 1，stream_scope_exit 1，update_begin 36，update_end 36
- 仓库版本：r4（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=211：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied），210-fia-capture-plan.patch（applied），211-fia-shared-kwargs.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：2（最小 -2，最大 5）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：592
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
