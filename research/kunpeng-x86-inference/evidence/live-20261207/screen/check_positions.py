"""Check the private runner's helper against the archived runner's NumPy expressions."""
import ast
import subprocess
import sys
import tarfile
import tempfile
from pathlib import Path
from types import SimpleNamespace

import numpy as np

here=Path(__file__).resolve().parent
archive=here.parents[2]/"collected/shutdown-archive/arm/serving-source.tar.gz"
with tarfile.open(archive) as tar:
    base=tar.extractfile("vllm_ascend/worker/model_runner_v1.py").read()
    gpu=tar.extractfile("vllm/v1/worker/gpu_model_runner.py").read()
def get_function(source, name):
    fn=next(f for f in ast.walk(ast.parse(source)) if isinstance(f,ast.FunctionDef) and f.name==name)
    env={"np":np}
    future=ast.ImportFrom(module="__future__",names=[ast.alias("annotations")],level=0)
    tree=ast.fix_missing_locations(ast.Module([future,fn],type_ignores=[]))
    exec(compile(tree,"<runner>","exec"),env)
    return env[name]
with tempfile.TemporaryDirectory() as tmp:
    p=Path(tmp)/"model_runner.py"
    p.write_bytes(base)
    subprocess.run([sys.executable,str(here/"make_positions.py"),str(p)],check=True)
    helper=get_function(p.read_bytes(),"_screen_prepare_positions")
cumsum=get_function(gpu,"_get_cumsum_and_arange")
tested=0
for counts in ([1],[64],[65],[1]*4,[1]*32,[1,16,3,64],[3,0,1],[0,2,1]):
    n,total=len(counts),sum(counts)
    counts=np.array(counts,dtype=np.int32)
    for direct in (False,True):
        obj=SimpleNamespace(_positions_np_buf=np.full(512,-99,dtype=np.int64),
                            query_pos=SimpleNamespace(np=np.full(512,-99,dtype=np.int32)),
                            arange_np=np.arange(512,dtype=np.int64),
                            input_batch=SimpleNamespace(num_computed_tokens_cpu=np.arange(n,dtype=np.int32)*7))
        obj._get_cumsum_and_arange=lambda counts,out:cumsum(obj,counts,out)
        rows,cu,pos=helper(obj,counts,n,total,direct)
        expected_rows=np.repeat(obj.arange_np[:n],counts)
        expected_cu=np.cumsum(counts)
        expected_offsets=np.concatenate([np.arange(k) for k in counts])
        expected_pos=obj.input_batch.num_computed_tokens_cpu[expected_rows]+expected_offsets
        assert rows.dtype==expected_rows.dtype and cu.dtype==expected_cu.dtype
        assert all(np.array_equal(a,b) for a,b in [(rows,expected_rows),(cu,expected_cu),(pos,expected_pos),
                   (obj.query_pos.np[:total],expected_offsets)])
        assert np.all(obj._positions_np_buf[total:]==-99) and np.all(obj.query_pos.np[total:]==-99)
        tested+=1
print(tested,"position-array comparisons passed")
