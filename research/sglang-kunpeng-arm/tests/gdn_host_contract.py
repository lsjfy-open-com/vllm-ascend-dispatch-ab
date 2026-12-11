"""Execute the installed chunk_gdn body on CPU and intercept the device call."""
import ast
import sys
from pathlib import Path
from types import SimpleNamespace
import torch

path = Path(sys.argv[1])
node, = [n for n in ast.walk(ast.parse(path.read_text())) if isinstance(n, ast.FunctionDef) and n.name == 'chunk_gdn']
node.decorator_list = []
def capture(q,k,v,**kw):
    h = kw['chunk_state']
    assert h.dtype == state.dtype, (h.dtype, state.dtype)
    assert h.shape == (chunks, 4, 8, 16)
    assert kw['initial_state'] is state and kw['actual_seq_lengths'] is lengths
    assert kw['scale'] == 0.25 and kw['g'].dtype == torch.float32
    return v, state

proxy = SimpleNamespace(float32=torch.float32,ops=SimpleNamespace(npu=SimpleNamespace(chunk_gated_delta_rule=capture)))
env = dict(torch=proxy,l2norm_fwd=lambda x:x,prepare_chunk_indices=lambda cu,n:range(sum((b-a+n-1)//n for a,b in zip(cu,cu[1:]))))
exec(compile(ast.Module([node],type_ignores=[]),str(path),'exec'),env)
for lens in ([1],[64],[65],[1,64,65]):
    lengths=torch.tensor(lens)
    cu=[0]+lengths.cumsum(0).tolist()
    chunks=sum((n+63)//64 for n in lens)
    k=torch.empty(sum(lens),2,16,dtype=torch.bfloat16)
    v=torch.empty(sum(lens),4,8,dtype=k.dtype)
    for dtype in (torch.bfloat16,torch.float32):
        state=torch.empty(len(lens),4,8,16,dtype=dtype)
        out,last,h=env['chunk_gdn'](SimpleNamespace(actual_seq_lengths=lengths),k,k,v,k,k,state,cu)
        assert out is v and last is state
print('PASS: 8 CPU argument-contract cases')
