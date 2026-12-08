
# Diagnostic only. Accumulate resident replay decisions within each real forward.
import os as _sg_os
import json as _sg_json
from pathlib import Path as _SGPath
from vllm_ascend.compilation.acl_graph import ACLGraphWrapper as _SGWrapper
_sg_root = _SGPath(_sg_os.environ["RESULT_DIR"])
_sg_counts = None
_sg_call = _SGWrapper.__call__
def _sg_wrapper(self,*args,**kwargs):
    if _sg_counts is not None:
        ctx=get_forward_context()
        if ctx.cudagraph_runtime_mode==self.runtime_mode:
            ent=self.concrete_aclgraph_entries.get(ctx.batch_descriptor)
            _sg_counts["resident" if ent is not None and ent.aclgraph is not None else "cold"]+=1
    return _sg_call(self,*args,**kwargs)
_SGWrapper.__call__ = _sg_wrapper
_sg_forward=NPUModelRunner._model_forward
def _sg_measure(self,num_tokens_padded,*args,**kwargs):
    global _sg_counts
    if not (_sg_root/"trace-on").exists():
        return _sg_forward(self,num_tokens_padded,*args,**kwargs)
    ctx=get_forward_context()
    _sg_counts=dict(resident=0,cold=0)
    try:
        return _sg_forward(self,num_tokens_padded,*args,**kwargs)
    finally:
        with (_sg_root/"steps.jsonl").open("a") as f:
            print(_sg_json.dumps(dict(padded=num_tokens_padded,mode=ctx.cudagraph_runtime_mode.name,**_sg_counts)),file=f)
        _sg_counts=None
NPUModelRunner._model_forward = _sg_measure
