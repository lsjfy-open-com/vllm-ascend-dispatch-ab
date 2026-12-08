"""Run both actual GDN adapter bodies against identical fixed batches on the NPU."""
import ast
import json
from pathlib import Path

import torch
import torch_npu
from fla_npu.ops.ascendc import chunk_gated_delta_rule_fwd
from vllm_ascend.ops.gdn_attn_builder import _build_non_spec_chunked_prefill_metadata


def method(path):
    module = ast.parse(path.read_bytes())
    cls = next(n for n in module.body if isinstance(n, ast.ClassDef) and n.name == "BaseDeviceAdaptor")
    fn = next(n for n in cls.body if isinstance(n, ast.FunctionDef) and n.name == "fla_gdn_prefill")
    fn.decorator_list = []
    env = {"torch": torch}
    exec(compile(ast.Module([fn], type_ignores=[]), str(path), "exec"), env)
    return env[fn.name]


def run():
    bodies = [method(Path(v)/"vllm_ascend/device/device_op.py") for v in ("layout","packed")]
    torch.manual_seed(930)
    results = []
    for lens in ((1,), (63,), (64,), (65,), (16,48), (64,64,64,64), (0,32,0,32)):
        length = sum(lens)
        cu = torch.tensor((0,*lens),dtype=torch.int32).cumsum(0,dtype=torch.int32)
        meta = _build_non_spec_chunked_prefill_metadata(None, cu, torch.device("npu"), build_device_metadata=False)
        for head_first in (True, False):
            def data(heads):
                shape = (1,heads,length,128) if head_first else (1,length,heads,128)
                x = torch.randn(shape, dtype=torch.bfloat16).to("npu")
                return x.transpose(1,2) if head_first else x
            q,k,v = data(16),data(16),data(32)
            g = -torch.rand(1,length,32).to("npu")
            beta = torch.rand(1,length,32,dtype=torch.bfloat16).to("npu")
            state = torch.randn(len(lens),32,128,128).to("npu")
            outputs = []
            pair = torch.cat((q.transpose(1,2)[0],k.transpose(1,2)[0]),dim=0).contiguous() if head_first else None
            for index, body in enumerate(bodies):
                kwargs = {"packed_qk":pair} if index == 1 else {}
                value, recurrent = body(q,k,v,g,beta,state.clone(),128**-0.5,meta,chunk_gated_delta_rule_fwd,**kwargs)
                outputs.append((value.cpu(),recurrent.cpu()))
            equal = [torch.equal(a,b) for a,b in zip(*outputs)]
            results.append(dict(lengths=lens,head_first=head_first,output_exact=equal[0],state_exact=equal[1]))
            print(json.dumps(results[-1]),flush=True)
    assert all(r["output_exact"] and r["state_exact"] for r in results)

if __name__ == "__main__":
    with torch.inference_mode():
        run()
