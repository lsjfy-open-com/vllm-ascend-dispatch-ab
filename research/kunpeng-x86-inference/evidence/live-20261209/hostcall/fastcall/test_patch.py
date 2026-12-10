"""No-card check of the patched AscendW8A8DynamicLinearMethod.apply against the generic path.

The vllm_ascend package used is the patched copy in ./overlay (put first on PYTHONPATH by run_patch_test.sh),
with a fake build of the extension (empty mock operators that record their arguments).

Run: bash run_patch_test.sh        -> prints whether the patched call path and the generic one pass the same arguments
"""
import json
import types

import torch
import torch_npu

import vllm_ascend.quantization.methods.w8a8.w8a8_dynamic as m

import vllm_ascend
print(json.dumps({"vllm_ascend_file": vllm_ascend.__file__}))
ext = m._fastcall._ext
print(json.dumps({"check": "patched_module_imports", "fastcall_loaded": ext is not None}))
assert ext is not None

# The generic path calls torch_npu.npu_dynamic_quant / npu_quant_matmul; point those names at the mock operators
# so that both paths can run on this host (no card) and be recorded.
torch_npu.npu_dynamic_quant = torch.ops.kpmock.npu_dynamic_quant
torch_npu.npu_quant_matmul = torch.ops.kpmock.npu_quant_matmul

x = torch.empty(64, 5120, dtype=torch.bfloat16)
bias = torch.empty(5120, dtype=torch.bfloat16)
layer = types.SimpleNamespace(weight=torch.empty(5120, 5120, dtype=torch.int8),
                              weight_scale=torch.empty(5120, 1, dtype=torch.float32))
meth = object.__new__(m.AscendW8A8DynamicLinearMethod)
meth.act_quant_type = torch.int8

with torch.inference_mode():
    meth.apply(layer, x, bias)
    fast = ext.calls()
    saved, m._fastcall._ext = m._fastcall._ext, None
    meth.apply(layer, x, bias)
    generic = ext.calls()
    m._fastcall._ext = saved
    # outside inference mode the patch must leave the generic path in use
    outside = None
with torch.no_grad():
    meth.apply(layer, x, bias)
    outside = ext.calls()

print(json.dumps({"check": "same_arguments", "ok": fast == generic, "fast": fast, "generic": generic}))
print(json.dumps({"check": "outside_inference_mode_uses_generic_path", "ok": outside == generic and len(outside) == 2}))
