"""只走主机、不下发到卡的调用各要多少时间：把“Python 解释器慢”和“PyTorch 调度慢”分开量。

单位微秒，每次调用前不做别的事，连续调用取中位数。
运行：python bench_host_dispatch_breakdown.py
"""
import json
import math
import os
import statistics
from time import perf_counter_ns

import torch

Q = lambda d: json.dumps(d, ensure_ascii=False)


def t(fn, n=3000):
    for _ in range(200):
        fn()
    xs = []
    for _ in range(n):
        a = perf_counter_ns()
        fn()
        xs.append((perf_counter_ns() - a) / 1000)
    return statistics.median(xs)


def row(group, item, fn, **extra):
    print(Q({"tag": group, "arch": os.uname().machine, "item": item, "us": t(fn), **extra}), flush=True)


class A:
    def f(self):
        return 1


a = A()
d = {"k": 1}
one = torch.ones(1)
one2 = torch.ones(1)
ops_add = torch.ops.aten.add.Tensor; ops_add.default = ops_add
row("python", "空函数调用", lambda: (lambda: None)())
row("python", "对象方法调用", a.f)
row("python", "字典取值", lambda: d["k"])
row("python", "math.sin（内置 C 函数）", lambda: math.sin(1.0))
row("python", "perf_counter_ns（内置 C 函数）", perf_counter_ns)
row("python", "isinstance(张量, torch.Tensor)", lambda: isinstance(one, torch.Tensor))
row("python", "张量的 .shape", lambda: one.shape)
row("python", "张量的 .dim()", one.dim)
row("python", "张量的 .device", lambda: one.device)
row("torch", "torch.get_num_threads()（pybind11，无张量参数）", torch.get_num_threads)
row("torch", "torch.empty(1)（CPU，分配内存）", lambda: torch.empty(1))
row("torch", "torch.empty(1, device='cpu')（带关键字参数）", lambda: torch.empty(1, device="cpu"))
row("torch", "CPU 张量 + 1（出新的张量）", lambda: one + 1)
row("torch", "CPU 张量 += 1（原地）", lambda: one.add_(1))
row("torch", "torch.ops.aten.add(one, 1)（走 op 包装层）", lambda: ops_add(one, one2))
row("torch", "torch.ops.aten.add.default(one, 1)（提前取好重载）", lambda: ops_add.default(one, one2))
row("torch", "torch.add(one, 1)", lambda: torch.add(one, one2))
row("torch", "torch.mul(one, 2)", lambda: torch.mul(one, 2))
row("torch", "one.view(1)（只做视图）", lambda: one.view(1))
row("torch", "one.reshape(1)", lambda: one.reshape(1))
row("torch", "one.clone()", one.clone)
row("torch", "torch.stack([one, one2])", lambda: torch.stack([one, one2]))
with torch.inference_mode():
    row("torch", "CPU 张量 + 1（推理模式下）", lambda: one + 1)
    row("torch", "torch.empty(1)（推理模式下）", lambda: torch.empty(1))
