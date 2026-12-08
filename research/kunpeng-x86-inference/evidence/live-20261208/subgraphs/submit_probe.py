"""Same process, stream, model, buffers, 16 ordered async submissions, single fence."""
import ctypes as C
import json
import statistics as stats
import time
from pathlib import Path
import acl
import numpy as np

def ok(status):
    if status: raise RuntimeError(status)
def got(result):
    item,status=result
    ok(status)
    return item

ok(acl.init())
ok(acl.rt.set_device(0))
stream=got(acl.rt.create_stream())
model=got(acl.mdl.load_from_file("silu-96.om"))
buf=np.linspace(-4,4,96*128,dtype=np.float32)
dest=np.empty_like(buf)
x=got(acl.rt.malloc(buf.nbytes,0))
y=got(acl.rt.malloc(buf.nbytes,0))
inputs,outputs=acl.mdl.create_dataset(),acl.mdl.create_dataset()
xb,yb=acl.create_data_buffer(x,buf.nbytes),acl.create_data_buffer(y,buf.nbytes)
got(acl.mdl.add_dataset_buffer(inputs,xb))
got(acl.mdl.add_dataset_buffer(outputs,yb))
ok(acl.rt.memcpy(x,buf.nbytes,buf.ctypes.data,buf.nbytes,1))
def python_calls(n):
    for _ in range(n):
        ok(acl.mdl.execute_async(model,inputs,outputs,stream))
def native_calls(name):
    fn=C.CDLL("./"+name+".so").submit_many
    fn.argtypes=[C.c_uint,C.c_void_p,C.c_void_p,C.c_void_p,C.c_uint]
    fn.restype=C.c_int
    return lambda n:ok(fn(model,inputs,outputs,stream,n))
modes=[python_calls,native_calls("generic"),native_calls("native")]
for fn in modes:
    fn(16)
    ok(acl.rt.synchronize_stream(stream))
for round_id in range(24):
    for mode in ((0,1,2),(2,1,0),(1,0,2),(2,0,1))[round_id%4]:
        start=time.perf_counter_ns()
        modes[mode](16)
        submit=time.perf_counter_ns()
        ok(acl.rt.synchronize_stream(stream))
        stop=time.perf_counter_ns()
        print(json.dumps(dict(round=round_id,mode=mode,submit_us=(submit-start)/1e3,wall_us=(stop-start)/1e3)))
ok(acl.rt.memcpy(dest.ctypes.data,buf.nbytes,y,buf.nbytes,2))
np.testing.assert_allclose(dest,buf/(1+np.exp(-buf)),rtol=.002,atol=.005)
ok(acl.mdl.unload(model))
for d in (xb,yb):ok(acl.destroy_data_buffer(d))
for d in (inputs,outputs):ok(acl.mdl.destroy_dataset(d))
for ptr in (x,y):ok(acl.rt.free(ptr))
ok(acl.rt.destroy_stream(stream))
ok(acl.rt.reset_device(0))
ok(acl.finalize())
