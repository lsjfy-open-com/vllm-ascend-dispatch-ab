"""Framework cost of one operator call, measured without a card.

The two operators of a w8a8 quantized linear layer are replaced by mocks with the same schema
and empty CPU kernels, so a call costs only the Python -> torch -> dispatcher path.

Run: python3 bench_l3.py [TAG]             build l3ext.cpp next to this file, time every arm (one JSON line each)
     python3 bench_l3.py --loop ARM SECONDS   run one arm in a loop, for a sampler
"""
import json
import os
import statistics as st
import sys
import time
from pathlib import Path

import torch
import torch_npu  # noqa: F401  (only to prove the schemas below are the installed ones)
from torch.utils.cpp_extension import load

here = Path(__file__).resolve().parent
tag = sys.argv[1] if len(sys.argv) > 1 and sys.argv[1] != "--loop" else ""
LOOP = sys.argv[1] == "--loop"
ext = load(name="l3ext", sources=[str(here / "l3ext.cpp")], build_directory=str(here / "build"),
           verbose=False)

# The mock schemas must be the installed ones.
for name in ("npu_dynamic_quant", "npu_quant_matmul"):
    real = str(getattr(torch.ops.npu, name).default._schema).replace("npu::", "kpmock::", 1)
    mock = str(getattr(torch.ops.kpmock, name).default._schema)
    assert real == mock, (real, mock)

ext.init_outputs()
pkt_dq, pkt_qmm = torch.ops.kpmock.npu_dynamic_quant, torch.ops.kpmock.npu_quant_matmul
ovl_dq, ovl_qmm = pkt_dq.default, pkt_qmm.default

x = torch.empty(64, 5120, dtype=torch.bfloat16)
q = torch.empty(64, 5120, dtype=torch.int8)
ps = torch.empty(64, dtype=torch.float32)
w = torch.empty(5120, 5120, dtype=torch.int8)
ws = torch.empty(5120, 1, dtype=torch.float32)
INT8, BF16 = torch.int8, torch.bfloat16

# The same calls as vllm_ascend/quantization/methods/w8a8/w8a8_dynamic.py, on the mock operators.
def layer_today():
    quantized_x, pertoken_scale = pkt_dq(x, dst_type=INT8)
    return pkt_qmm(quantized_x, w, ws, pertoken_scale=pertoken_scale, bias=None,
                                      output_dtype=BF16)


def layer_prebound():
    quantized_x, pertoken_scale = ovl_dq(x, dst_type=INT8)
    return ovl_qmm(quantized_x, w, ws, pertoken_scale=pertoken_scale, bias=None, output_dtype=BF16)


ARMS = [
    ("dq_packet_kwargs", lambda: pkt_dq(x, dst_type=INT8)),
    ("dq_overload_kwargs", lambda: ovl_dq(x, dst_type=INT8)),
    ("dq_cpp_direct", lambda: ext.dynamic_quant_direct(x)),
    ("qmm_packet_kwargs", lambda: pkt_qmm(q, w, ws, pertoken_scale=ps, bias=None, output_dtype=BF16)),
    ("qmm_overload_kwargs", lambda: ovl_qmm(q, w, ws, pertoken_scale=ps, bias=None, output_dtype=BF16)),
    ("qmm_cpp_direct", lambda: ext.quant_matmul_direct(q, w, ws, ps, None)),
    ("layer_today", layer_today),
    ("layer_prebound", layer_prebound),
    ("layer_cpp_pair_direct", lambda: ext.pair_direct(x, w, ws, None)),
    ("dq_cpp_fastcall", lambda: ext.dynamic_quant_fast(x)),
    ("qmm_cpp_fastcall", lambda: ext.quant_matmul_fast(q, w, ws, ps, None)),
    ("layer_cpp_pair_fastcall", lambda: ext.pair_fast(x, w, ws, None)),
    ("floor_fastcall_noop_1_arg", lambda: ext.noop1_fast(x)),
    ("floor_pybind_noop_5_args", lambda: ext.noop5(q, w, ws, ps, None)),
    ("floor_pybind_noop_1_arg", lambda: ext.noop1(x)),
    ("floor_torch_empty0", lambda: torch.empty(0)),
]


def bench(fn, n=20000, reps=7):
    fn()
    out = []
    with torch.inference_mode(INFERENCE):
        for _ in range(reps):
            t0 = time.perf_counter_ns()
            for _ in range(n):
                fn()
            out.append((time.perf_counter_ns() - t0) / n / 1e3)
    return round(st.median(out), 2), round(min(out), 2)


# The vLLM-Ascend worker runs the model under torch.inference_mode() (worker.py), which lets the
# dispatcher skip the autograd kernels. KP_INFERENCE=1 measures under the same condition.
INFERENCE = os.environ.get("KP_INFERENCE") == "1"
tag += "-inference" if INFERENCE else "-gradmode"


if LOOP:
    fn, seconds, n, t0 = dict(ARMS)[sys.argv[2]], float(sys.argv[3]), 0, time.perf_counter()
    fn()
    with torch.inference_mode(INFERENCE):
        while time.perf_counter() - t0 < seconds:
            fn()
            n += 1
    print("calls", n, "us_per_call", round((time.perf_counter() - t0) / n * 1e6, 1), flush=True)
    sys.exit(0)

for name, fn in ARMS:
    med, lo = bench(fn)
    print(json.dumps(dict(tag=tag, arm=name, us_median=med, us_min=lo)), flush=True)
