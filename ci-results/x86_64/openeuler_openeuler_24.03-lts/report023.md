# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:41:44

**变体 B**：FIA / 36 层 / 8 请求；源码 `vendored`；补丁集合 `base`；rounds=2 loops=20。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 14.1 | 13.9 | 13.9 | 13.9 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 109.5 | 109.3 | 109.3 | 109.3 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 138.1 | 136.8 | 136.8 | 136.8 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_fia 36，replay 1，stream_scope_enter 1，stream_scope_exit 1，stream_sync 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=base：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：4.5（最小 1，最大 6）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：1720
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:41:45

**变体 B**：FIA / 36 层 / 16 请求；源码 `vendored`；补丁集合 `base`；rounds=2 loops=20。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 14.5 | 14.4 | 14.4 | 14.4 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 111.4 | 111.2 | 111.2 | 111.2 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 139.8 | 139.5 | 139.5 | 139.5 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_fia 36，replay 1，stream_scope_enter 1，stream_scope_exit 1，stream_sync 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=base：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：3（最小 -2，最大 7）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：1720
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:41:47

**变体 B**：PA / 36 层 / 8 请求；源码 `vendored`；补丁集合 `base`；rounds=2 loops=20。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 13.5 | 13.1 | 13.1 | 13.1 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 102.3 | 102.0 | 102.0 | 102.0 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 129.0 | 126.7 | 126.7 | 126.7 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_pa 36，pa_get_workspace 1，replay 1，stream_scope_enter 1，stream_scope_exit 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=base：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：4（最小 0，最大 5）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：592
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:41:48

**变体 B**：PA / 36 层 / 16 请求；源码 `vendored`；补丁集合 `base`；rounds=2 loops=20。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 14.6 | 14.5 | 14.5 | 14.5 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 102.0 | 102.0 | 102.0 | 102.0 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 145.5 | 129.7 | 129.7 | 129.7 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_pa 36，pa_get_workspace 1，replay 1，stream_scope_enter 1，stream_scope_exit 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=base：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：1.5（最小 -4，最大 6）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：592
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:41:53

**变体 B**：FIA / 36 层 / 8 请求；源码 `vendored`；补丁集合 `210`；rounds=2 loops=20。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 14.0 | 13.3 | 13.3 | 13.3 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 99.3 | 98.4 | 98.4 | 98.4 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 127.1 | 126.8 | 126.8 | 126.8 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_fia 36，replay 1，stream_scope_enter 1，stream_scope_exit 1，stream_sync 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=210：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied），210-fia-capture-plan.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：5（最小 -1，最大 6）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：2152
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:41:54

**变体 B**：FIA / 36 层 / 16 请求；源码 `vendored`；补丁集合 `210`；rounds=2 loops=20。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 14.1 | 13.9 | 13.9 | 13.9 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 95.6 | 95.5 | 95.5 | 95.5 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 121.8 | 121.3 | 121.3 | 121.3 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_fia 36，replay 1，stream_scope_enter 1，stream_scope_exit 1，stream_sync 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=210：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied），210-fia-capture-plan.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：3（最小 -1，最大 7）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：2152
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:41:56

**变体 B**：PA / 36 层 / 8 请求；源码 `vendored`；补丁集合 `210`；rounds=2 loops=20。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 13.8 | 13.7 | 13.7 | 13.7 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 102.7 | 101.9 | 101.9 | 101.9 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 131.0 | 127.9 | 127.9 | 127.9 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_pa 36，pa_get_workspace 1，replay 1，stream_scope_enter 1，stream_scope_exit 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=210：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied），210-fia-capture-plan.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：4（最小 0，最大 5）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：592
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:41:58

**变体 B**：PA / 36 层 / 16 请求；源码 `vendored`；补丁集合 `210`；rounds=2 loops=20。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 14.1 | 13.3 | 13.3 | 13.3 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 108.7 | 103.5 | 103.5 | 103.5 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 129.4 | 128.0 | 128.0 | 128.0 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_pa 36，pa_get_workspace 1，replay 1，stream_scope_enter 1，stream_scope_exit 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=210：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied），210-fia-capture-plan.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：2（最小 -2，最大 6）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：592
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:42:02

**变体 B**：FIA / 36 层 / 8 请求；源码 `vendored`；补丁集合 `211`；rounds=2 loops=20。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 13.9 | 13.0 | 13.0 | 13.0 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 90.6 | 90.6 | 90.6 | 90.6 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 117.9 | 117.0 | 117.0 | 117.0 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_fia 36，replay 1，stream_scope_enter 1，stream_scope_exit 1，stream_sync 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=211：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied），210-fia-capture-plan.patch（applied），211-fia-shared-kwargs.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：5（最小 1，最大 6）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：1752
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:42:04

**变体 B**：FIA / 36 层 / 16 请求；源码 `vendored`；补丁集合 `211`；rounds=2 loops=20。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 14.6 | 13.9 | 13.9 | 13.9 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 94.7 | 92.7 | 92.7 | 92.7 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 120.7 | 120.3 | 120.3 | 120.3 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_fia 36，replay 1，stream_scope_enter 1，stream_scope_exit 1，stream_sync 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=211：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied），210-fia-capture-plan.patch（applied），211-fia-shared-kwargs.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：3（最小 -1，最大 7）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：1752
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:42:05

**变体 B**：PA / 36 层 / 8 请求；源码 `vendored`；补丁集合 `211`；rounds=2 loops=20。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 14.6 | 14.4 | 14.4 | 14.4 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 111.2 | 108.6 | 108.6 | 108.6 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 135.6 | 134.1 | 134.1 | 134.1 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_pa 36，pa_get_workspace 1，replay 1，stream_scope_enter 1，stream_scope_exit 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=211：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied），210-fia-capture-plan.patch（applied），211-fia-shared-kwargs.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：2.5（最小 -2，最大 4）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：592
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
# vllm-ascend 0.23.0 ⑤ 图参数更新 A/B（NPU 调用 mock）— 2026-12-03T09:42:07

**变体 B**：PA / 36 层 / 16 请求；源码 `vendored`；补丁集合 `211`；rounds=2 loops=20。

| 段 | 中位数 µs | p25 | p75 | 最小 | 说明 |
|---|---:|---:|---:|---:|---|
| ③ build | 13.7 | 13.3 | 13.3 | 13.3 | AscendAttentionMetadataBuilder.build，每组每步一次 |
| ⑤ update | 103.7 | 102.5 | 102.5 | 102.5 | update_graph_params：36 次 begin / end / 算子 / record |
| 整步 | 128.0 | 127.2 | 127.2 | 127.2 | build + synchronize + replay + update |

- 一步的跨界计数：event_record 36，op_pa 36，pa_get_workspace 1，replay 1，stream_scope_enter 1，stream_scope_exit 1，update_begin 36，update_end 36
- 仓库版本：r3（2026-12-03）；这份结果由该版的脚本写出
- 补丁集合 set=211：110-s2-reuse-query-start-loc.patch（applied），120-s2-cache-pa-workspace.patch（applied），210-fia-capture-plan.patch（applied），211-fia-shared-kwargs.patch（applied）
- 每步的 Python 堆块净增量（`sys.getallocatedblocks()` 一步前后的差值的中位数；建了又释放的对象和空闲链表复用都不计，各变体都会接近 0）：2（最小 -2，最大 6）
- 调用算子时 ⑤ 这段代码仍持有的内存字节数（tracemalloc 快照，按 attention_v1.py 过滤，各次调用取中位数；只报告，作为「少分配对象」的旁证，不下结论）：592
- 等价核对（本进程内 B 与自身的 4 个步输入）：4/4 组通过；跨变体的核对用 `--compare <A.json> <B.json>`。
- 口径：NPU 调用只计数、不耗时（除非 mock=acl-h2d）；torch_npu 内部、aclnn 调用、图回放与设备执行时间不在测量内。
- 本机或 CI 上 Python 3.9 运行时是开发模式（编译期补 `from __future__ import annotations`），数字不可汇报。
