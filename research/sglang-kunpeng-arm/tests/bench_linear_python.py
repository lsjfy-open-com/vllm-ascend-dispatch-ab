"""No-card check of a claim from notes/01: how much the pure-Python part of one quantized-linear-layer call costs on
the Kunpeng CPU (a function-local import, an isinstance check, two forwarding calls). The claim there was 10-30 us per
call; this measures it.

Run (Kunpeng):   python bench_linear_python.py
"""
import json
import statistics
import time


class Layer:
    pass


class RowParallelLinear(Layer):
    pass


class ColumnParallelLinear(Layer):
    pass


def kernel_apply(layer, x):
    return x


def scheme_apply(layer, x):  # forwarding layer 1
    return kernel_apply(layer, x)


def method_apply(layer, x):  # forwarding layer 2
    return scheme_apply(layer, x)


def current(layer, x):
    from sglang.srt.layers.linear import RowParallelLinear  # noqa: F401  (what linear_method_npu.py:100 does)

    is_row = isinstance(layer, RowParallelLinear)
    return method_apply(layer, x) if is_row else kernel_apply(layer, x)


def without(layer, x):
    return method_apply(layer, x)


def import_only():
    from sglang.srt.layers.linear import RowParallelLinear  # noqa: F401


def timeit(fn, n=200000):
    ts = []
    for _ in range(n):
        t = time.perf_counter()
        fn()
        ts.append((time.perf_counter() - t) * 1e6)
    return round(statistics.median(ts), 3)


row = RowParallelLinear()
import sglang.srt.layers.linear  # noqa: E402  (already imported, as it is when the server serves requests)

print(json.dumps({"tag": "env"}))
print(json.dumps({"tag": "linear_python_chain", "variant": "current (import + isinstance + 2 forwards)",
                  "us_median": timeit(lambda: current(row, 1))}))
print(json.dumps({"tag": "linear_python_chain", "variant": "2 forwards only",
                  "us_median": timeit(lambda: without(row, 1))}))
print(json.dumps({"tag": "linear_python_chain", "variant": "function-local import only",
                  "us_median": timeit(import_only)}))
