"""How many captured NPU graphs can one process keep alive at the same time?

Why: with the prefill piecewise graph (--cuda-graph-backend-prefill breakable) SGLang keeps one torch.npu.NPUGraph
per captured segment. On the x86 host (driver 25.3.rc1) the 27B server died while capturing bucket 29 of 58 with
"rtStreamBeginCapture ... [SqCqManage]Alloc sq cq fail ... resource alloc fail" (error 207005). This script captures
tiny graphs the same way (shared pool, capture_error_mode="global", a non-default stream) until the first failure,
to tell a per-graph driver limit from a memory problem.

usage: python bench_graph_capture_limit.py [max_graphs]   -> one JSON line
"""
import json
import sys

import torch
import torch_npu

MAX = int(sys.argv[1]) if len(sys.argv) > 1 else 6000
DEV = "npu:0"
x = torch.ones((64, 64), device=DEV)
w = torch.ones((64, 64), device=DEV)
s = torch.npu.Stream()
s.wait_stream(torch.npu.current_stream())
with torch.npu.stream(s):
    for _ in range(3):
        y = x @ w
torch.npu.synchronize()
pool = torch.npu.graph_pool_handle()
graphs = []
first_fail = None
# Captures must run on a non-default stream, as in BreakableCudaGraphBackend.capture_session.
s2 = torch.npu.Stream()
s2.wait_stream(torch.npu.current_stream())
with torch.npu.stream(s2):
    for n in range(MAX):
        try:
            g = torch.npu.NPUGraph()
            g.capture_begin(pool=pool, capture_error_mode="global")
            for _ in range(3):
                y = x @ w
            g.capture_end()
            graphs.append(g)
        except Exception as e:  # the first failure is the result
            first_fail = str(e).replace("\n", " | ")[:600]
            break
print(json.dumps({"tag": "graph-capture-limit", "torch": torch.__version__, "torch_npu": torch_npu.__version__,
                  "graphs_alive": len(graphs), "asked": MAX, "first_fail": first_fail}))
