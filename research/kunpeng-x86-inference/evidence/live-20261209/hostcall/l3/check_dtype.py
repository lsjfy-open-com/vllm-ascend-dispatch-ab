"""What integer do the mock operators receive when Python passes torch.int8 / torch.bfloat16 for an `int?` argument?"""
import torch
from torch.utils.cpp_extension import load
from pathlib import Path
ext = load(name="l3ext", sources=[str(Path(__file__).resolve().parent / "l3ext.cpp")],
           build_directory=str(Path(__file__).resolve().parent / "build"), verbose=False)
ext.init_outputs()
torch.ops.kpmock.npu_dynamic_quant(torch.empty(2, 4), dst_type=torch.int8)
torch.ops.kpmock.npu_quant_matmul(torch.empty(2, 4, dtype=torch.int8), torch.empty(4, 4, dtype=torch.int8),
                                  torch.empty(4, 1), output_dtype=torch.bfloat16)
print("received dst_type / output_dtype =", ext.last_dtype_args(), "| at::kChar = 1, at::kBFloat16 = 15")
for name in ("__index__", "__int__"):
    print("torch.int8 has", name, ":", hasattr(torch.int8, name))
