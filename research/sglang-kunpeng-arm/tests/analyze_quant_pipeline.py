"""把“处理输入一步”里 304 个量化层拆成多级流水线：主机两条线程各做什么、卡什么时候在等。

只读已有的 27B 主机 + 卡联合记录（*-27b-cpu-device-trace.json.gz），不需要卡。
每个量化层在主机上是两次调用：输入转 8 位（dynamic_quant）、8 位矩阵乘（quant_matmul）。
每次调用经过这些级：
  主线程   1 进入算子库（Python 调用到进入算子库；中间没有更细的记录）
           2 算子库入口（按形状选实现、算工作空间大小）
           3 给输出结果申请内存（每个算子 1～3 次）
           4 没有算子记录的时间（子步骤之间和调用末尾）
           5 入队（把这次调用交给另一条线程）
  启动线程 6 排队等待
           7 出队
           8 组装参数并启动内核
  卡       9 启动完成到卡真正开始（卡上先等前一个任务）
          10 卡上执行
另外记下每个内核开始前卡空了多久（>0 表示卡在等主机）。
再把整步分成“带注意力部分的 64 段”和“只有矩阵乘部分的 240 段”，统计每段里卡算了多久、空了多久、主机各算子用了多久。
运行：python analyze_quant_pipeline.py  → 每层一行 JSON，最后一行 summary
"""
import gzip
import json
import os
from collections import Counter, defaultdict
from decimal import Decimal
from statistics import mean, median

D = Decimal
HOST = os.environ.get("HOST", "kunpeng")
TRACE = os.environ.get(
    "TRACE", os.path.join(os.path.dirname(__file__), "results", f"{HOST}-27b-cpu-device-trace.json.gz")
)
OPS = (("quant", "npu::npu_dynamic_quant", "aclnnDynamicQuantV2"),
       ("matmul", "npu::npu_quant_matmul", "aclnnQuantMatmulWeightNz"))
COMPUTE = {"AI_CORE", "AI_VECTOR_CORE", "AI_CPU", "MIX_AIC", "MIX_AIV"}
BLOCKED = {"AscendCL@aclrtSynchronizeStream", "AscendCL@aclrtSynchronizeStreamWithTimeout", "Event::synchronize"}


def load(path):
    with gzip.open(path, "rt") as f:
        trace = json.load(f)
    return trace["traceEvents"] if isinstance(trace, dict) else trace


def stage_rows(events):
    process_names = {e["pid"]: e["args"]["name"] for e in events if e.get("ph") == "M" and e.get("name") == "process_name"}
    steps = [e for e in events if e.get("ph") == "X" and e.get("cat") == "cpu_op" and e["name"].startswith("step[EXTEND")]
    step = max(steps, key=lambda e: D(e["dur"]))
    lo, hi = D(step["ts"]), D(step["ts"]) + D(step["dur"])
    main = (step["pid"], step["tid"])

    def inside(e):
        return e.get("ph") == "X" and lo <= D(e["ts"]) <= hi

    main_events = [e for e in events if inside(e) and (e["pid"], e["tid"]) == main]
    launch_threads = {e["tid"] for e in events if inside(e) and e.get("cat") == "dequeue" and (e["pid"], e["tid"]) != main}
    launch_events = [e for e in events if inside(e) and e["tid"] in launch_threads]
    kernels = defaultdict(dict)
    for e in events:
        if inside(e) and process_names.get(e["pid"]) == "Ascend Hardware" and e.get("args", {}).get("Task Type") in COMPUTE:
            kernels[(e["name"], D(e["ts"]), D(e["dur"]))][e["tid"]] = e
    device = sorted(((ts, ts + dur, name, v) for (name, ts, dur), v in kernels.items()), key=lambda k: k[0])

    rows = []
    for kind, op_name, aclnn in OPS:
        ops = sorted((e for e in main_events if e.get("cat") == "cpu_op" and e["name"] == op_name), key=lambda e: D(e["ts"]))
        enq = sorted((e for e in main_events if e["name"] == f"Enqueue@{aclnn}"), key=lambda e: D(e["ts"]))
        deq = sorted((e for e in launch_events if e["name"] == f"Dequeue@{aclnn}"), key=lambda e: D(e["ts"]))
        cl = sorted((e for e in launch_events if e["name"] == f"AscendCL@{aclnn}"), key=lambda e: D(e["ts"]))
        api = sorted((e for e in launch_events if e["name"] == "AscendCL@aclrtLaunchKernelWithHostArgs"), key=lambda e: D(e["ts"]))
        dev = [k for k in device if k[2].startswith(aclnn)]
        assert len(ops) == len(enq) == len(deq) == len(cl) == len(dev), (kind, len(ops), len(enq), len(deq), len(cl), len(dev))
        api_by_launch = []
        for c in cl:
            a0, a1 = D(c["ts"]), D(c["ts"]) + D(c["dur"])
            inner = [D(x["dur"]) for x in api if a0 <= D(x["ts"]) and D(x["ts"]) + D(x["dur"]) <= a1]
            api_by_launch.append(sum(inner, D(0)))
        for op, en, dq, c, api_us, dv in zip(ops, enq, deq, cl, api_by_launch, dev):
            o0, o1 = D(op["ts"]), D(op["ts"]) + D(op["dur"])
            own = [x for x in main_events if x is not op and o0 <= D(x["ts"]) and D(x["ts"]) + D(x["dur"]) <= o1]
            ac = next(x for x in own if x["name"] == aclnn and x.get("cat") == "cpu_op")
            # 直接子步骤：按时间顺序，不嵌在前一个里面的才算（子步骤之间的空档 = 主机上没有算子记录的时间）
            direct, end, kids = [], o0, defaultdict(float)
            for x in sorted(own, key=lambda x: (D(x["ts"]), -D(x["dur"]))):
                if D(x["ts"]) < end:
                    continue
                direct.append(x)
                end = D(x["ts"]) + D(x["dur"])
                kids[x["name"]] += float(D(x["dur"]))
            allocs = [x for x in own if x["name"] == "aten::empty"]
            idx = device.index(dv)
            prev_end = max((k[1] for k in device[:idx]), default=lo)
            idle = dv[0] - prev_end
            thread_end = D(dq["ts"]) + D(dq["dur"])
            # 空等沿关键路径逐段归因：每一段从“上一段结束”和“卡上一个内核结束”中较晚的时刻算起
            def part(a0, a1):
                return float(max(D(0), a1 - max(a0, prev_end)))
            rows.append({
                "op": kind,
                "op_start": float(o0 - lo),
                "main_total": float(o1 - o0),
                "s1_enter": float(D(ac["ts"]) - o0),
                "s2_workspace_size": float(D(ac["dur"])),
                "s3_alloc": float(sum(D(x["dur"]) for x in allocs)),
                "alloc_count": len(allocs),
                "s4_unrecorded": float(o1 - o0 - sum(D(x["dur"]) for x in direct)),
                "children": dict(kids),
                "s5_enqueue": float(D(en["dur"])),
                "queue_wait": float(D(dq["ts"]) - D(en["ts"]) - D(en["dur"])),
                "s6_dequeue": float(D(dq["dur"])),
                "s7_launch_thread_body": float(D(c["dur"])),
                "of_which_launch_api": float(api_us),
                "s8_launch_done_to_device_start": float(dv[0] - thread_end),
                "s9_device": float(dv[1] - dv[0]),
                "device_start": float(dv[0] - lo),
                "device_end": float(dv[1] - lo),
                "device_idle_before": float(idle),
                "prev_kernel": device[idx - 1][2] if idx else "",
                # 关键路径上的各段（只在这段确实落在空等里时才计入）
                "path_main_op": part(o0, o1),
                "path_queue_wait": part(o1, D(dq["ts"])),
                "path_launch_thread": part(D(dq["ts"]), thread_end),
                "path_launch_done_to_device": part(thread_end, dv[0]),
                "stream": sorted(dv[3])[0],
            })
    return rows, float(D(step["dur"])), step["name"]


def summarise(rows, step_us):
    out = {"step_us": step_us}
    for kind, _, _ in OPS:
        rs = [r for r in rows if r["op"] == kind]
        out[kind] = {"count": len(rs)}
        for key in ("main_total", "s1_enter", "s2_workspace_size", "s3_alloc", "s4_unrecorded", "s5_enqueue",
                    "queue_wait", "s6_dequeue", "s7_launch_thread_body", "of_which_launch_api",
                    "s8_launch_done_to_device_start", "s9_device", "device_idle_before",
                    "path_main_op", "path_queue_wait", "path_launch_thread", "path_launch_done_to_device"):
            vals = [r[key] for r in rs]
            out[kind][key] = {"sum_us": sum(vals), "median_us": median(vals), "mean_us": mean(vals)}
        out[kind]["alloc_count_mean"] = mean(r["alloc_count"] for r in rs)
        out[kind]["device_idle_positive_count"] = sum(1 for r in rs if r["device_idle_before"] > 0.5)
        # 每次调用内部的直接子步骤（按名字合计，再除以调用次数）
        kids = defaultdict(float)
        for r in rs:
            for k, v in r["children"].items():
                kids[k] += v
        out[kind]["children_mean_us"] = {k: v / len(rs) for k, v in sorted(kids.items(), key=lambda kv: -kv[1])}
    return out


def region_rows(events, rows, spans):
    """把整步按主机时间线分成两种段：带注意力部分的 64 段、只有矩阵乘部分的 240 段。
    统计每段里卡算了多久、空了多久，以及主机最外层算子各用了多久。
    （x86 上主机比卡领先约 500 微秒，按主机自己的时间线分段，两端的次数才对得上。）"""
    process_names = {e["pid"]: e["args"]["name"] for e in events if e.get("ph") == "M" and e.get("name") == "process_name"}
    step = max((e for e in events if e.get("ph") == "X" and e.get("cat") == "cpu_op" and e["name"].startswith("step[EXTEND")), key=lambda e: D(e["dur"]))
    main = (step["pid"], step["tid"])
    lo, hi = D(step["ts"]), D(step["ts"]) + D(step["dur"])
    ops = sorted((e for e in events if e.get("ph") == "X" and (e["pid"], e["tid"]) == main and e.get("cat") == "cpu_op"
                  and lo <= D(e["ts"]) <= hi and e["dur"]), key=lambda e: (D(e["ts"]), -D(e["dur"])))
    # 最外层算子：调用栈里只有整步和模型前向这两层包裹
    stack, top = [], []
    for e in ops:
        t0, t1 = D(e["ts"]), D(e["ts"]) + D(e["dur"])
        while stack and stack[-1][0] <= t0:
            stack.pop()
        if all(n == "wrap" for _, n in stack):
            top.append((t0, t1, e["name"]))
        stack.append((t1, "wrap" if e["name"].startswith("step[") or e["name"].startswith("sglang.") else "x"))
    kernels = defaultdict(dict)
    for e in events:
        if e.get("ph") == "X" and process_names.get(e["pid"]) == "Ascend Hardware" and e.get("args", {}).get("Task Type") in COMPUTE:
            kernels[(e["name"], D(e["ts"]), D(e["dur"]))][e["tid"]] = e
    device = sorted((ts, ts + dur) for (_, ts, dur) in kernels)
    quant = [r for r in rows if r["op"] == "quant"]
    matmul = [r for r in rows if r["op"] == "matmul"]
    bounds = [lo + D(str(r["op_start"])) for r in quant] + [lo + D(str(matmul[-1]["op_start"] + matmul[-1]["main_total"]))]

    def busy(spans_, a, b):
        total, last = D(0), a
        for s, e in spans_:
            s, e = max(s, a), min(e, b)
            if e > s and e > last:
                total += e - max(s, last)
                last = e
        return total

    # 带注意力的段：这一段里主机发出了注意力主算子（线性注意力或全注意力）。两端用同一个规则。
    attn_ops = [(t0, t1) for t0, t1, n in top if n in ("npu::chunk_gated_delta_rule", "aten::scaled_dot_product_attention")]
    heavy = {i for i in range(len(spans)) if any(bounds[i] <= t0 < bounds[i + 1] for t0, _ in attn_ops)}
    out = []
    for region in ("attention", "matmul"):
        tot, cnt, wall, dev = defaultdict(float), Counter(), D(0), D(0)
        for i, s in enumerate(spans):
            if (i in heavy) != (region == "attention"):
                continue
            a, b = bounds[i], bounds[i + 1]
            wall += b - a
            dev += busy(device, a, b)
            for t0, t1, n in top:
                if t1 <= a:
                    continue
                if t0 >= b:
                    break
                if not n.startswith(("step[", "sglang.")):
                    tot[n] += float(min(t1, b) - max(t0, a))
                    cnt[n] += 1
        out.append({"tag": "region", "host": HOST, "region": region, "spans": sum(1 for i in range(len(spans)) if (i in heavy) == (region == "attention")),
                    "layers": sorted(i for i in range(len(spans)) if (i in heavy) == (region == "attention")),
                    "wall_us": float(wall), "device_busy_us": float(dev), "device_idle_us": float(wall - dev),
                    "ops": {k: {"sum_us": v, "count": cnt[k]} for k, v in sorted(tot.items(), key=lambda kv: -kv[1])}})
    return out


def layer_rows(events, rows):
    """每个量化层一圈（从本层量化内核开始到下一层量化内核开始）：卡算了多久、空了多久、主机有没有停下来等卡。"""
    process_names = {e["pid"]: e["args"]["name"] for e in events if e.get("ph") == "M" and e.get("name") == "process_name"}
    step = max((e for e in events if e.get("ph") == "X" and e.get("cat") == "cpu_op" and e["name"].startswith("step[EXTEND")), key=lambda e: D(e["dur"]))
    lo = D(step["ts"])
    quant = [r for r in rows if r["op"] == "quant"]
    matmul = [r for r in rows if r["op"] == "matmul"]
    bounds = [lo + D(str(r["device_start"])) for r in quant]
    ends = [lo + D(str(r["device_start"])) for r in quant[1:]] + [lo + D(str(matmul[-1]["device_end"]))]
    # 主机有没有停下来等卡：记下“等卡算完”上的时间（整步和整个模型各是一层包裹调用，主机忙不能按调用时长相加）
    blocked = sorted((D(e["ts"]), D(e["ts"]) + D(e["dur"])) for e in events
                     if e.get("ph") == "X" and (e["pid"], e["tid"]) == (step["pid"], step["tid"]) and e["name"] in BLOCKED)
    kernels = defaultdict(dict)
    for e in events:
        if e.get("ph") == "X" and process_names.get(e["pid"]) == "Ascend Hardware" and e.get("args", {}).get("Task Type") in COMPUTE:
            kernels[(e["name"], D(e["ts"]), D(e["dur"]))][e["tid"]] = e
    device = sorted((ts, ts + dur, name) for (name, ts, dur) in kernels)

    def busy(spans, a, b):
        total, last = D(0), a
        for s, e, *_ in spans:
            s, e = max(s, a), min(e, b)
            if e > s and e > last:
                total += e - max(s, last)
                last = e
        return total

    out = []
    for i, (a, b) in enumerate(zip(bounds, ends)):
        blocked_us, dev = busy(blocked, a, b), busy(device, a, b)
        pair = D(str(quant[i]["s9_device"])) + D(str(matmul[i]["s9_device"]))
        out.append({"tag": "layer_span", "layer": i, "wall_us": float(b - a), "host_blocked_us": float(blocked_us), "device_busy_us": float(dev),
                    "device_idle_us": float(b - a - dev), "pair_kernels_us": float(pair), "other_kernels_us": float(dev - pair)})
    return out


def main():
    events = load(TRACE)
    rows, step_us, step_name = stage_rows(events)
    for r in rows:
        print(json.dumps({"tag": "op", "host": HOST, **r}, ensure_ascii=False))
    spans = layer_rows(events, rows)
    for r in spans:
        print(json.dumps({"tag": "layer", "host": HOST, **r}, ensure_ascii=False))
    for r in region_rows(events, rows, spans):
        print(json.dumps(r, ensure_ascii=False))
    print(json.dumps({"tag": "summary", "host": HOST, "step": step_name, **summarise(rows, step_us)}, ensure_ascii=False))


if __name__ == "__main__":
    main()
