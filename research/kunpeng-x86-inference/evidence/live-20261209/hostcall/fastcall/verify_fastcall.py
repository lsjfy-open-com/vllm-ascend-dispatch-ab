"""Check the fast-call extension of the w8a8 quantized linear layer without an NPU card.

1. fake build  : the extension calls empty mock operators and the operator kernels record what they
                 received; the recorded arguments must be identical to what the generic Python path
                 passes, and the two paths are timed against each other.
2. real build  : the extension is built against the installed torch_npu operators; this only proves
                 that the pre-resolved handles match the installed operator schemas (cannot call them
                 without a card).

Run: python3 verify_fastcall.py TAG        (login shell; needs torch_npu importable)
"""
import json
import os
import statistics as st
import sys
import time
from pathlib import Path

import torch
import torch_npu
from torch.utils.cpp_extension import load

here = Path(__file__).resolve().parent
tag = sys.argv[1] if len(sys.argv) > 1 else ""
FAKE = os.environ.get("KP_FAKE", "1") == "1"


def build(name, fake):
    (here / f"build-{name}").mkdir(exist_ok=True)
    return load(name=name, sources=[str(here / "fastcall.cpp")], build_directory=str(here / f"build-{name}"),
                extra_cflags=["-DKP_FAKE_OPS"] if fake else [], verbose=False)


x = torch.empty(64, 5120, dtype=torch.bfloat16)
w = torch.empty(5120, 5120, dtype=torch.int8)
ws = torch.empty(5120, 1, dtype=torch.float32)
x3 = torch.empty(2, 8, 5120, dtype=torch.bfloat16)


# The operators the generic path calls: the mocks in the fake build, the real ones otherwise.
DQ = QMM = None  # filled in once the extension is loaded


# Exactly the calls in vllm_ascend/quantization/methods/w8a8/w8a8_dynamic.py (AscendW8A8DynamicLinearMethod.apply).
def generic(x):
    global DQ, QMM
    quantized_x, pertoken_scale = DQ(x, dst_type=torch.int8)
    need_unsqz = False
    if pertoken_scale.dim() == 2:
        need_unsqz = True
        quantized_x = quantized_x.squeeze(dim=1)
        pertoken_scale = pertoken_scale.squeeze(dim=1)
    output = QMM(quantized_x, w, ws, pertoken_scale=pertoken_scale, bias=None,
                                        output_dtype=x.dtype)
    return output.unsqueeze(dim=1) if need_unsqz else output


def emit(**kw):
    print(json.dumps(dict(tag=tag, **kw), ensure_ascii=False), flush=True)


if FAKE:
    ext = build("fastcall_fake", True)
    ext.init()
    DQ, QMM = torch.ops.kpmock.npu_dynamic_quant, torch.ops.kpmock.npu_quant_matmul
    with torch.inference_mode():
        a = generic(x)
        ref_2d = ext.calls()
        b = ext.dynamic_quant_matmul(x, w, ws, None, torch.int8, torch.bfloat16)
        fast_2d = ext.calls()
        a3 = generic(x3)
        ref_3d = ext.calls()
        b3 = ext.dynamic_quant_matmul(x3, w, ws, None, torch.int8, torch.bfloat16)
        fast_3d = ext.calls()
    # the separate entry points (used when the input was quantized ahead of time for overlap scheduling)
    with torch.inference_mode():
        q, ps = ext.dynamic_quant(x, torch.int8)
        ext.quant_matmul(q, w, ws, ps, None, torch.bfloat16)
        split = ext.calls()
        q2, ps2 = DQ(x, dst_type=torch.int8)
        QMM(q2, w, ws, pertoken_scale=ps2, bias=None, output_dtype=torch.bfloat16)
        split_ref = ext.calls()
    emit(check="2d_same_args", ok=ref_2d == fast_2d, generic=ref_2d, fast=fast_2d)
    emit(check="3d_same_args", ok=ref_3d == fast_3d, generic=ref_3d, fast=fast_3d)
    emit(check="split_same_args", ok=split_ref == split, generic=split_ref, fast=split)
    emit(check="output_shapes", generic_2d=list(a.shape), fast_2d=list(b.shape), generic_3d=list(a3.shape),
         fast_3d=list(b3.shape))

    ext.record(False)
    arms = [("layer_generic", lambda: generic(x)), ("layer_fast", lambda: ext.dynamic_quant_matmul(x, w, ws, None, torch.int8, torch.bfloat16))]
    for name, fn in arms:
        fn()
        out = []
        with torch.inference_mode():
            for _ in range(7):
                t0 = time.perf_counter_ns()
                for _ in range(20000):
                    fn()
                out.append((time.perf_counter_ns() - t0) / 20000 / 1e3)
        emit(arm=name, us_median=round(st.median(out), 2), us_min=round(min(out), 2))
else:
    ext = build("fastcall_real", False)
    DQ, QMM = torch_npu.npu_dynamic_quant, torch_npu.npu_quant_matmul
    for name in ("npu_dynamic_quant", "npu_quant_matmul"):
        emit(op=name, schema=str(getattr(torch.ops.npu, name).default._schema))
    ext.init_handles()
    emit(check="real_handles_resolved", ok=True)
