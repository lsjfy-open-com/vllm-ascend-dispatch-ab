"""Host-only differential for a proposed FIA-v1 parameter plan. Run: python bind_plan_demo.py
Reads no device data; it demonstrates parameter selection, not runtime acceleration.
Optional --source PATH or --attention PATH to use local pinned source text.
"""
import argparse,ast,dataclasses,hashlib,json
from pathlib import Path
from collections import Counter
from urllib.request import urlopen

REPO='https://raw.githubusercontent.com/vllm-project/vllm-ascend/94f44dbb923a64313a40710ef523dd1a234ba4cc/vllm_ascend/'
DYNAMIC=('actual_seq_lengths','actual_seq_lengths_kv','block_table','atten_mask','sparse_mode')
ap=argparse.ArgumentParser();ap.add_argument('--source',type=Path);ap.add_argument('--attention',type=Path);opt=ap.parse_args()
def read(path,suffix):return path.read_bytes() if path else urlopen(REPO+suffix,timeout=15).read()
code=read(opt.source,'compilation/updatable_graph.py');att=read(opt.attention,'attention/attention_v1.py')
tree=ast.parse(code)
task=next(n for n in tree.body if isinstance(n,ast.ClassDef) and n.name=='GraphUpdateTask')
space={'dataclass':dataclasses.dataclass,'replace':dataclasses.replace,'Any':object,'Callable':object,'ParamProvider':object,'Params':dict}
exec('from __future__ import annotations\n'+ast.unparse(task),space)
cls=space['GraphUpdateTask']
# Derive the representative captured fixed keyword set from the pinned FIA-v1 call.
a=ast.parse(att)
node=next(n for n in ast.walk(a) if isinstance(n,ast.Call) and isinstance(n.func,ast.Name) and n.func.id=='register_task' and ast.unparse(n.args[0])=='torch_npu.npu_fused_infer_attention_score.out')
keys=[k.value for k in node.args[1].keys if isinstance(k,ast.Constant)]
assert set(DYNAMIC)<=set(keys)
class Counting(dict):
 def get(self,k,v=None):self.calls+=1;return super().get(k,v)
def plan_reference(task,row):
 # This binds only the known dynamic slots. A native plan would consume them directly.
 # Reconstructing kwargs is an oracle for equality here, not a fast implementation.
 vals=[row.get(k,task.kwargs[k]) for k in DYNAMIC]
 result=task.kwargs.copy();result.update(zip(DYNAMIC,vals));return result
cases=0; baseline=Counter();proposal=Counter()
for i in range(32):
 init={k:object() for k in keys}
 t=cls('fia',init,'provider',i,'handle','event')
 for mask_present,block_present in [(True,True),(False,True),(False,False),(True,False),(True,True)]:
  row=Counting(actual_seq_lengths=[i+1],actual_seq_lengths_kv=[i+7],unrecognized_extra=7)
  if mask_present: row.update(atten_mask=None,sparse_mode=0)
  if block_present:row['block_table']=None
  row.calls=0; old=t.bind(row);baseline['get_calls']+=row.calls;baseline['task_copies']+=int(old is not t)
  row.calls=0; new=plan_reference(t,row);proposal['get_calls']+=row.calls
  assert old.kwargs.keys()==new.keys() and all(old.kwargs[k] is new[k] for k in keys)
  cases+=1
print(json.dumps(dict(evidence='Python-only semantic and operation-count fixture for FIA-v1 fixed keyword set, excludes **extra_args, no device or elapsed-time measurement. Native plan not implemented.',
 cases=cases,keys=keys,dynamic=DYNAMIC,baseline=dict(baseline),proposed_fixed_fields=dict(proposal),source_sha256=hashlib.sha256(code).hexdigest(),attention_sha256=hashlib.sha256(att).hexdigest()),indent=2))
