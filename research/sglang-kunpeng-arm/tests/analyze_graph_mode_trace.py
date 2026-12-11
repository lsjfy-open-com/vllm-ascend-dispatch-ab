"""处理输入分段图（--cuda-graph-backend-prefill breakable）打开后，“处理输入一步”里主机还在做什么。

只读已有的主机 + 卡联合记录（*-27b-graph-cpu-device-trace.json.gz），不需要卡。
分段图把两层注意力之间的算子录进图，主机不再逐个调用；每处注意力仍然逐个调用（“断点”）。
这个脚本统计一步里：
  - 整步、模型前向各用多久；前向里有多少时间落在有记录的主机算子里，多少没有算子记录；
  - 主线程各算子的次数和用时；
  - 每处线性注意力断点：主机用了多久（ wall ），其中有算子记录的部分多久，断点里有哪些算子。
断点的取法：相邻两次 npu::chunk_gated_delta_rule 之间，从上一次结束到下一次结束。
运行：python analyze_graph_mode_trace.py <trace.json.gz>   → 一行 JSON
"""
import collections
import gzip
import json
import sys
from statistics import median

path = sys.argv[1]
tr = json.load(gzip.open(path))
ev = tr["traceEvents"] if isinstance(tr, dict) else tr
steps = [e for e in ev if e.get("name", "").startswith("step[EXTEND")]
st = max(steps, key=lambda e: float(e["dur"]))
pid, tid = st["pid"], st["tid"]
fwd = [e for e in ev if e.get("name") == "sglang.vlm.language_model_prefill" and e.get("pid") == pid][0]
f0, f1 = float(fwd["ts"]), float(fwd["ts"]) + float(fwd["dur"])
win = sorted([e for e in ev if e.get("ph") == "X" and e.get("pid") == pid and e.get("tid") == tid
              and f0 <= float(e["ts"]) and e is not fwd
              and not e["name"].startswith(("sglang.", "scheduler.", "step["))],  # framework annotations are not ops
            key=lambda e: (float(e["ts"]), -float(e.get("dur", 0))))
top = []
end = -1
for e in win:  # top-level spans only: an op that starts after the previous top-level op ended
    if float(e["ts"]) >= end:
        top.append(e)
        end = float(e["ts"]) + float(e.get("dur", 0))
agg = collections.defaultdict(lambda: [0, 0.0])
for e in top:
    agg[e["name"]][0] += 1
    agg[e["name"]][1] += float(e.get("dur", 0))
def _merge(iv):  # union of spans, so overlapping records are not counted twice
    out = []
    for a, b in sorted(iv):
        if a >= b:
            continue
        if out and a <= out[-1][1]:
            out[-1][1] = max(out[-1][1], b)
        else:
            out.append([a, b])
    return out


covered = sum(b - a for a, b in _merge((float(e["ts"]), min(float(e["ts"]) + float(e.get("dur", 0)), f1))
                                       for e in win if float(e["ts"]) <= f1))
gdn = [i for i, e in enumerate(top) if e["name"] == "npu::chunk_gated_delta_rule"]
breaks = []
for a, b in zip(gdn[:-1], gdn[1:]):
    seg = top[a + 1:b + 1]
    if not seg:
        continue
    s = float(top[a]["ts"]) + float(top[a]["dur"])
    t = float(seg[-1]["ts"]) + float(seg[-1]["dur"])
    breaks.append((t - s, sum(float(e.get("dur", 0)) for e in seg)))
ops_in_break = collections.defaultdict(lambda: [0, 0.0])
for a, b in zip(gdn[:-1], gdn[1:]):
    for e in top[a + 1:b + 1]:
        ops_in_break[e["name"]][0] += 1
        ops_in_break[e["name"]][1] += float(e.get("dur", 0))
n = len(breaks)
out = {
    "tag": "graph-mode-step", "trace": path.rsplit("/", 1)[-1], "step": st["name"],
    "step_us": float(st["dur"]), "forward_us": float(fwd["dur"]),
    "forward_covered_by_ops_us": covered, "forward_without_op_record_us": float(fwd["dur"]) - covered,
    "forward_covered_by_ops_including_blocked_us": sum(float(e.get("dur", 0)) for e in top
                                                       if e["name"] in ("aten::item", "aten::_local_scalar_dense")),
    "host_ops": {k: {"count": v[0], "sum_us": round(v[1], 1)} for k, v in sorted(agg.items(), key=lambda kv: -kv[1][1])},
    "gdn_breaks": n,
    "gdn_break_wall_median_us": median(x[0] for x in breaks) if n else None,
    "gdn_break_ops_median_us": median(x[1] for x in breaks) if n else None,
    "gdn_break_ops_per_break": {k: {"count_per_break": round(v[0] / n, 2) if n else 0, "us_per_break": round(v[1] / n, 1) if n else 0}
                                for k, v in sorted(ops_in_break.items(), key=lambda kv: -kv[1][1])},
}
print(json.dumps(out, ensure_ascii=False))
