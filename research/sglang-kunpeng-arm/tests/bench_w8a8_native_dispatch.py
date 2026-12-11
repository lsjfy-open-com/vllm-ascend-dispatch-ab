"""Compare W8A8 dispatcher entry points with the same real NPU ops and tensors."""
import importlib.util
import json
import os
from pathlib import Path
from statistics import median
from time import perf_counter_ns

import torch
import torch_npu

build = Path("/data/gdn-fastcall/build-fastcall_real")
library, = build.glob("fastcall_real*.so")
spec = importlib.util.spec_from_file_location("fastcall_real", library)
extension = importlib.util.module_from_spec(spec)
spec.loader.exec_module(extension)
extension.init_handles()

width = int(os.getenv("GDN_QUANT_WIDTH", "512"))
enable_nz = os.getenv("GDN_QUANT_NZ", "0") == "1"
torch_npu.npu.config.allow_internal_format = enable_nz
torch.manual_seed(517)
with torch.inference_mode():
    weight = torch.randint(-8, 8, (width, width), dtype=torch.int8).npu()
    weight = torch_npu.npu_format_cast(weight, 29)
    scale = torch.full((width,), 0.01, dtype=torch.float32).npu()
    for tokens in (1, 64, 256):
        activation = torch.randn(tokens, width, dtype=torch.bfloat16).npu()

        def generic():
            quantized, scales = torch.ops.npu.npu_dynamic_quant(activation)
            return torch.ops.npu.npu_quant_matmul(
                quantized, weight, scale, pertoken_scale=scales.flatten(),
                bias=None, output_dtype=activation.dtype,
            )

        def native():
            return extension.dynamic_quant_matmul(
                activation, weight, scale, None, torch.int8, activation.dtype,
            )

        expected = generic()
        actual = native()
        torch.testing.assert_close(expected.cpu(), actual.cpu(), rtol=0, atol=0)
        samples = {"generic": [], "native": []}
        for i in range(120):
            methods = (generic, native) if i % 2 == 0 else (native, generic)
            for method in methods:
                torch.npu.synchronize()
                start = perf_counter_ns()
                result = method()
                submitted = perf_counter_ns()
                torch.npu.synchronize()
                finished = perf_counter_ns()
                if i >= 20:
                    samples[method.__name__].append(
                        [(submitted - start) / 1000, (finished - start) / 1000]
                    )
        print(json.dumps({
            "tokens": tokens, "width": width, "weight_format": torch_npu.get_npu_format(weight),
            "correct": True,
            "samples": samples,
            "median_us": {k: list(map(median, zip(*v))) for k, v in samples.items()},
        }), flush=True)
