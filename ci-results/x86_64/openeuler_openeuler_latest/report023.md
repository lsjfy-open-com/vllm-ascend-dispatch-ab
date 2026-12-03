# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:36:10

**变体 B**：FIA / 36 层 / 8 请求；源码 `vendored`；补丁集合 `base`；rounds=2 loops=20。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 12.3 | 12.2 | 12.2 | 12.2 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 94.8 | 94.6 | 94.6 | 94.6 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 117.9 | 117.6 | 117.6 | 117.6 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_fia 36，replay 1，stream_scope_enter 1，stream_scope_exit 1，stream_sync 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=base：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：3.5（最小 0，最大 6）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：1720
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:36:11

**变体 B**：FIA / 36 层 / 16 请求；源码 `vendored`；补丁集合 `base`；rounds=2 loops=20。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 12.6 | 11.7 | 11.7 | 11.7 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 95.7 | 95.0 | 95.0 | 95.0 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 119.7 | 118.4 | 118.4 | 118.4 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_fia 36，replay 1，stream_scope_enter 1，stream_scope_exit 1，stream_sync 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=base：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：3（最小 -1，最大 7）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：1720
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:36:13

**变体 B**：PA / 36 层 / 8 请求；源码 `vendored`；补丁集合 `base`；rounds=2 loops=20。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 12.0 | 11.6 | 11.6 | 11.6 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 90.5 | 90.3 | 90.3 | 90.3 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 112.5 | 112.2 | 112.2 | 112.2 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_pa 36，pa_get_workspace 1，replay 1，stream_scope_enter 1，stream_scope_exit 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=base：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：3（最小 -2，最大 4）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：592
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:36:14

**变体 B**：PA / 36 层 / 16 请求；源码 `vendored`；补丁集合 `base`；rounds=2 loops=20。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 12.1 | 12.0 | 12.0 | 12.0 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 88.9 | 88.8 | 88.8 | 88.8 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 112.2 | 112.1 | 112.1 | 112.1 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_pa 36，pa_get_workspace 1，replay 1，stream_scope_enter 1，stream_scope_exit 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=base：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：2（最小 -4，最大 5）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：592
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:36:18

**变体 B**：FIA / 36 层 / 8 请求；源码 `vendored`；补丁集合 `210`；rounds=2 loops=20。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 12.4 | 12.4 | 12.4 | 12.4 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 88.0 | 87.7 | 87.7 | 87.7 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 113.9 | 112.6 | 112.6 | 112.6 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_fia 36，replay 1，stream_scope_enter 1，stream_scope_exit 1，stream_sync 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=210：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied），210-fia-capture-plan.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：4（最小 -2，最大 6）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：2152
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:36:20

**变体 B**：FIA / 36 层 / 16 请求；源码 `vendored`；补丁集合 `210`；rounds=2 loops=20。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 12.9 | 12.0 | 12.0 | 12.0 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 88.7 | 88.5 | 88.5 | 88.5 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 113.9 | 113.8 | 113.8 | 113.8 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_fia 36，replay 1，stream_scope_enter 1，stream_scope_exit 1，stream_sync 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=210：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied），210-fia-capture-plan.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：3（最小 -2，最大 7）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：2152
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:36:21

**变体 B**：PA / 36 层 / 8 请求；源码 `vendored`；补丁集合 `210`；rounds=2 loops=20。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 12.6 | 12.1 | 12.1 | 12.1 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 102.7 | 102.2 | 102.2 | 102.2 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 115.5 | 115.2 | 115.2 | 115.2 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_pa 36，pa_get_workspace 1，replay 1，stream_scope_enter 1，stream_scope_exit 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=210：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied），210-fia-capture-plan.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：3（最小 -1，最大 5）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：592
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:36:23

**变体 B**：PA / 36 层 / 16 请求；源码 `vendored`；补丁集合 `210`；rounds=2 loops=20。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 12.1 | 11.8 | 11.8 | 11.8 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 90.6 | 89.7 | 89.7 | 89.7 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 112.2 | 111.6 | 111.6 | 111.6 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_pa 36，pa_get_workspace 1，replay 1，stream_scope_enter 1，stream_scope_exit 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=210：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied），210-fia-capture-plan.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：2（最小 -2，最大 6）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：592
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:36:26

**变体 B**：FIA / 36 层 / 8 请求；源码 `vendored`；补丁集合 `211`；rounds=2 loops=20。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 13.7 | 12.5 | 12.5 | 12.5 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 82.6 | 82.3 | 82.3 | 82.3 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 108.5 | 108.0 | 108.0 | 108.0 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_fia 36，replay 1，stream_scope_enter 1，stream_scope_exit 1，stream_sync 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=211：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied），210-fia-capture-plan.patch（applied），211-fia-shared-kwargs.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：5（最小 0，最大 6）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：1752
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:36:28

**变体 B**：FIA / 36 层 / 16 请求；源码 `vendored`；补丁集合 `211`；rounds=2 loops=20。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 12.2 | 11.7 | 11.7 | 11.7 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 81.3 | 81.2 | 81.2 | 81.2 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 107.8 | 106.1 | 106.1 | 106.1 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_fia 36，replay 1，stream_scope_enter 1，stream_scope_exit 1，stream_sync 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=211：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied），210-fia-capture-plan.patch（applied），211-fia-shared-kwargs.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：3（最小 -2，最大 7）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：1752
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:36:29

**变体 B**：PA / 36 层 / 8 请求；源码 `vendored`；补丁集合 `211`；rounds=2 loops=20。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 12.7 | 11.5 | 11.5 | 11.5 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 92.8 | 92.5 | 92.5 | 92.5 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 117.6 | 115.8 | 115.8 | 115.8 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_pa 36，pa_get_workspace 1，replay 1，stream_scope_enter 1，stream_scope_exit 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=211：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied），210-fia-capture-plan.patch（applied），211-fia-shared-kwargs.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：3.5（最小 0，最大 4）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：592
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:36:31

**变体 B**：PA / 36 层 / 16 请求；源码 `vendored`；补丁集合 `211`；rounds=2 loops=20。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 12.5 | 12.1 | 12.1 | 12.1 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 90.5 | 89.9 | 89.9 | 89.9 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 113.3 | 112.6 | 112.6 | 112.6 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_pa 36，pa_get_workspace 1，replay 1，stream_scope_enter 1，stream_scope_exit 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=211：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied），210-fia-capture-plan.patch（applied），211-fia-shared-kwargs.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：2（最小 -3，最大 6）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：592
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
