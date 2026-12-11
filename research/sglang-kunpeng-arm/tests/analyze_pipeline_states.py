"""把“处理输入一步”里三条线放在同一条时间轴上，按阶段统计谁在忙、谁在等谁、谁空着。

只读已有的主机 + 卡联合记录（*-27b-cpu-device-trace.json.gz），不需要卡。
三条线：
  主线程    有算子记录的时间算“在下发任务”；向卡取数（aten::item 等）和同步调用算“停下来等卡”；
            其余时间没有记录，是在跑框架自己的 Python 代码（也可能在等锁，记录分不出来）。
            “模型前向”“运行这一批”这类框架自带的整段标记不算算子，不计入下发。
  启动线程  有记录的时间算“在启动内核”，其余算空着。
  卡        在执行计算内核的时间算“在算”，其余算空着。
主机有“下发 / 跑 Python / 等卡”三种状态，卡有“在算 / 空着”两种，合起来六种情况。
阶段：
  前向之前（取批次、准备）→ 模型前向（再按层拆开）→ 前向之后（收尾）。
  模型前向的拆法：每遇到一次注意力算子（线性注意力 npu::chunk_gated_delta_rule，
  或全注意力 aten::scaled_dot_product_attention）就在它结束处切开一段；这一段以哪种注意力结尾，
  就算哪种层。两端同一规则。
运行：python analyze_pipeline_states.py <trace.json.gz> [trace2 ...]   → 每个记录一行 JSON
"""
import collections
import gzip
import json
import sys
from statistics import median

COMPUTE = {"AI_CORE", "AI_VECTOR_CORE", "AI_CPU", "MIX_AIC", "MIX_AIV"}  # same set as analyze_quant_pipeline.py
BLOCKED = {"AscendCL@aclrtSynchronizeStream", "AscendCL@aclrtSynchronizeStreamWithTimeout", "Event::synchronize",
           "aten::item", "aten::_local_scalar_dense", "aten::nonzero", "aten::nonzero_numpy"}
ATTN = {"npu::chunk_gated_delta_rule": "线性注意力层", "aten::scaled_dot_product_attention": "全注意力层"}
WRAP = ("sglang.", "scheduler.", "step[")  # framework annotations, not ops
FWD = "sglang.vlm.language_model_prefill"


def merge(iv):
    out = []
    for a, b in sorted(iv):
        if a >= b:
            continue
        if out and a <= out[-1][1]:
            out[-1][1] = max(out[-1][1], b)
        else:
            out.append([a, b])
    return out


def inter(x, y):
    out, i, j = [], 0, 0
    while i < len(x) and j < len(y):
        a, b = max(x[i][0], y[j][0]), min(x[i][1], y[j][1])
        if a < b:
            out.append([a, b])
        if x[i][1] < y[j][1]:
            i += 1
        else:
            j += 1
    return out


def subtract(x, y):
    out = list(x)
    for a, b in y:
        nxt = []
        for s, e in out:
            if b <= s or a >= e:
                nxt.append([s, e])
            else:
                if s < a:
                    nxt.append([s, a])
                if b < e:
                    nxt.append([b, e])
        out = nxt
    return out


def total(iv):
    return sum(b - a for a, b in iv)


def analyse(path):
    tr = json.load(gzip.open(path))
    ev = tr["traceEvents"] if isinstance(tr, dict) else tr
    for e in ev:  # some records carry these as strings
        if e.get("ph") == "X":
            e["ts"], e["dur"] = float(e["ts"]), float(e["dur"])
    names = {e["pid"]: e["args"]["name"] for e in ev if e.get("ph") == "M" and e.get("name") == "process_name"}
    step = max((e for e in ev if e.get("ph") == "X" and e.get("cat") == "cpu_op" and e["name"].startswith("step[EXTEND")),
               key=lambda e: e["dur"])
    t0, t1 = step["ts"], step["ts"] + step["dur"]
    main = (step["pid"], step["tid"])
    on_main = [e for e in ev if e.get("ph") == "X" and (e["pid"], e["tid"]) == main and t0 <= e["ts"] and e["ts"] < t1
               and e is not step]
    blocked = merge([(e["ts"], e["ts"] + e["dur"]) for e in on_main if e["name"] in BLOCKED])
    ops = [e for e in on_main if (e.get("cat") == "cpu_op" or e.get("cat") == "enqueue") and not e["name"].startswith(WRAP)]
    dispatch = subtract(merge([(e["ts"], e["ts"] + e["dur"]) for e in ops]), blocked)
    launch_tids = {e["tid"] for e in ev if e.get("ph") == "X" and e.get("cat") == "dequeue" and e["pid"] == step["pid"]
                   and t0 <= e["ts"] <= t1}
    launch = merge([(e["ts"], e["ts"] + e["dur"]) for e in ev if e.get("ph") == "X" and e["pid"] == step["pid"]
                    and e["tid"] in launch_tids and t0 <= e["ts"] and e["ts"] + e["dur"] <= t1])
    dev = merge([(e["ts"], e["ts"] + e["dur"]) for e in ev if e.get("ph") == "X" and names.get(e["pid"]) == "Ascend Hardware"
                 and e.get("args", {}).get("Task Type") in COMPUTE and t0 <= e["ts"] and e["ts"] + e["dur"] <= t1])

    def states(a, b):
        w = [[a, b]]
        d, k, bl = inter(dispatch, w), inter(dev, w), inter(blocked, w)
        py = subtract(subtract(w, d), bl)
        return {"wall_us": b - a,
                "host_dispatch_card_busy_us": total(inter(d, k)), "host_dispatch_card_idle_us": total(d) - total(inter(d, k)),
                "host_blocked_card_busy_us": total(inter(bl, k)), "host_blocked_card_idle_us": total(bl) - total(inter(bl, k)),
                "host_python_card_busy_us": total(inter(py, k)), "host_python_card_idle_us": total(py) - total(inter(py, k)),
                "card_busy_us": total(k), "launch_thread_busy_us": total(inter(launch, w))}

    # top-level ops on the main thread (framework annotations and blocked calls removed)
    top, end = [], t0
    for e in sorted((e for e in ops if e.get("cat") == "cpu_op"), key=lambda e: (e["ts"], -e["dur"])):
        if e["ts"] >= end:
            top.append(e)
            end = e["ts"] + e["dur"]

    stages = collections.OrderedDict()

    def add(name, a, b):
        s = stages.setdefault(name, {"wins": [], "n": 0})
        s["wins"].append([a, b])
        s["n"] += 1

    fwd = [e for e in on_main if e["name"] == FWD]
    if fwd:
        f = max(fwd, key=lambda e: e["dur"])
        f0, f1 = f["ts"], f["ts"] + f["dur"]
        add("前向之前（取批次、准备）", t0, f0)
        cuts = [e for e in top if f0 <= e["ts"] and e["ts"] + e["dur"] <= f1 and e["name"] in ATTN]
        pos = f0
        for c in cuts:
            seg_end = c["ts"] + c["dur"]
            add(ATTN[c["name"]], pos, seg_end)
            pos = seg_end
        add("结尾（最后一处注意力之后）", pos, f1)
        add("模型前向（合计）", f0, f1)
        add("前向之后（收尾）", f1, t1)
    else:
        add("（记录里没有模型前向标记）", t0, t1)
    out = {"tag": "pipeline-states", "trace": path.rsplit("/", 1)[-1], "step": step["name"], "step_us": step["dur"],
           "launch_threads": len(launch_tids), "whole_step": states(t0, t1)}
    per = {}
    for name, s in stages.items():
        acc = collections.defaultdict(float)
        walls = []
        for a, b in merge(s["wins"]):
            r = states(a, b)
            walls.append(r["wall_us"])
            for k, v in r.items():
                if k != "wall_us":
                    acc[k] += v
        per[name] = {"count": s["n"], "wall_us": round(sum(walls), 1),
                     "wall_median_us": round(median(walls), 1) if walls else 0,
                     "host_dispatch_us": round(acc["host_dispatch_card_busy_us"] + acc["host_dispatch_card_idle_us"], 1),
                     "host_python_us": round(acc["host_python_card_busy_us"] + acc["host_python_card_idle_us"], 1),
                     "host_blocked_us": round(acc["host_blocked_card_busy_us"] + acc["host_blocked_card_idle_us"], 1),
                     "card_busy_us": round(acc["card_busy_us"], 1),
                     "card_idle_us": round(sum(walls) - acc["card_busy_us"], 1),
                     "launch_thread_busy_us": round(acc["launch_thread_busy_us"], 1)}
    out["stages"] = per
    calls = [e["dur"] for e in on_main if e["name"] in ("aten::item", "aten::_local_scalar_dense")]
    out["host_blocked_calls"] = {"count": len(calls), "median_us": median(calls) if calls else 0, "max_us": max(calls) if calls else 0}
    if fwd:
        in_fwd = [e for e in top if f0 <= e["ts"] and e["ts"] + e["dur"] <= f1]
        out["forward_top_level_ops"] = len(in_fwd)
        # time on the main thread with no op record and not blocked, by length of each stretch
        py = subtract(subtract([[f0, f1]], dispatch), blocked)
        lens = sorted(b - a for a, b in py)
        edges = (0, 10, 20, 50, 100, 500, 1000, 10**9)
        out["forward_no_record_stretches"] = {"count": len(lens), "total_us": round(sum(lens), 1),
                                              "median_us": median(lens) if lens else 0,
                                              "by_length_us": {"%d-%d" % (a, b if b < 10**9 else -1): {"count": sum(1 for x in lens if a <= x < b), "sum_us": round(sum(x for x in lens if a <= x < b), 1)}
                                                               for a, b in zip(edges[:-1], edges[1:])}}
        opd = sorted(e["dur"] for e in in_fwd)
        out["forward_op_call"] = {"count": len(opd), "sum_us": round(sum(opd), 1), "median_us": median(opd) if opd else 0}
    return out


for p in sys.argv[1:]:
    print(json.dumps(analyse(p), ensure_ascii=False))
