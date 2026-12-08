"""Same dense copy, different host queue depths. Each window starts with an empty device stream."""
import json,os,statistics as st,time
import torch,torch_npu
torch.npu.set_device(0)
with torch.inference_mode():
    storage=torch.arange(4096,dtype=torch.float32,device='npu').view(64,64)
    src=storage.T
    dst=torch.empty_like(storage)
    for _ in range(64): dst.copy_(src)
    torch.npu.synchronize()
    for depth in (1,16,64):
        samples=[]
        for _ in range(48):
            t=time.perf_counter_ns(); c=time.thread_time_ns()
            for j in range(depth): dst.copy_(src)
            posted=time.perf_counter_ns(); cpu=time.thread_time_ns()-c
            torch.npu.synchronize()
            samples.append([(posted-t)/depth/1000,cpu/depth/1000,(time.perf_counter_ns()-t)/depth/1000])
        assert torch.equal(dst.cpu(),torch.arange(4096,dtype=torch.float32).view(64,64).T)
        print(json.dumps(dict(mode=os.environ["TASK_QUEUE_ENABLE"],depth=depth,median_us=[st.median(x) for x in zip(*samples)],torch=torch.__version__,plugin=torch_npu.__version__)),flush=True)
