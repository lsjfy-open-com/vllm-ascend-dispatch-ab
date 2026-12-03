#!/usr/bin/env python3
"""算子下发的主机开销（真卡，独立进程，不依赖 vLLM）。

    ASCEND_RT_VISIBLE_DEVICES=<卡> python3 op_host_cost.py [并发…]（默认 1 8 16）

对每个并发，量三种调用在主机上每次花多少时间（perf_counter_ns，只计主机调用本身，最后统一同步一次）：
    FIA   torch_npu.npu_fused_infer_attention_score   解码形状，参数和 vllm-ascend 每层更新时传的一致（17 个命名参数）
    FIA(少参数)  同上，但只传必需的位置参数        用来看命名参数解析占多少
    mul   a * b                                    一个最简单的算子，作为"一次下发至少要多少"的参照
输出每层平均主机耗时（µs）。说明：这里 FIA 是普通模式（真的在卡上执行），vLLM 图更新模式下的调用不执行；
两者主机侧走的准备逻辑相同，所以这个数可以和逐层打点里的"算子调用"一列对照。
"""
import sys
import time

import torch
import torch_npu


def bench(fn, n=300, warm=30):
    for _ in range(warm):
        fn()
    torch.npu.synchronize()
    t0 = time.perf_counter_ns()
    for _ in range(n):
        fn()
    host = (time.perf_counter_ns() - t0) / n / 1000
    torch.npu.synchronize()
    return host


def main():
    concs = [int(x) for x in sys.argv[1:]] or [1, 8, 16]
    dev = "npu:0"
    heads, kv_heads, dim, block = 16, 8, 128, 128
    print("并发  FIA(17 个命名参数)  FIA(少参数)  a*b   —— 主机侧每次调用 µs")
    for bs in concs:
        max_blocks = 8
        q = torch.randn(bs, 1, heads, dim, dtype=torch.bfloat16, device=dev)
        k = torch.randn(bs * max_blocks, block, kv_heads, dim, dtype=torch.bfloat16, device=dev)
        v = torch.randn_like(k)
        bt = torch.arange(bs * max_blocks, dtype=torch.int32, device=dev).reshape(bs, max_blocks)
        qlen = torch.ones(bs, dtype=torch.int32, device=dev)
        kvlen = torch.full((bs,), bs * max_blocks * block // bs, dtype=torch.int32, device=dev)
        a = torch.randn(256, 256, device=dev)
        b = torch.randn(256, 256, device=dev)

        def fia():
            torch_npu.npu_fused_infer_attention_score(
                q, k, v, None, bt, "BSND", block, qlen, kvlen, kv_heads, heads, 1, 1, dim ** -0.5, 0, None, [q, None])

        def fia_kw():
            torch_npu.npu_fused_infer_attention_score(
                query=q, key=k, value=v, atten_mask=None, block_table=bt, input_layout="BSND", block_size=block,
                actual_seq_lengths=qlen, actual_seq_lengths_kv=kvlen, num_key_value_heads=kv_heads, num_heads=heads,
                pre_tokens=1, next_tokens=1, scale=dim ** -0.5, sparse_mode=0, workspace=None, out=[q, None])

        def mul():
            a * b

        cells = []
        for f in (fia_kw, fia, mul):
            try:
                cells.append(f"{bench(f):.1f}")
            except Exception as e:  # noqa: BLE001
                cells.append(f"失败 {type(e).__name__}")
        print(f"{bs:>4}  {cells[0]:>16}  {cells[1]:>12}  {cells[2]:>8}")


if __name__ == "__main__":
    main()
