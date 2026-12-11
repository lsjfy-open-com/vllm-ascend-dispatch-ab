"""Attribute selected CPU ranges to prefill and decode spans in Ascend traces."""
import argparse
import gzip
import json
from collections import defaultdict
from decimal import Decimal
from pathlib import Path
from statistics import median

OP_NAMES = {
    "Event::synchronize",
    "aten::arange",
    "aten::copy_",
    "aten::cumsum",
    "aten::flatten",
    "aten::item",
    "aten::nonzero",
    "aten::stack",
    "npu::chunk_gated_delta_rule",
    "npu::npu_dynamic_quant",
    "npu::npu_quant_matmul",
}


DEVICE_COMPUTE = {"AI_CORE", "AI_VECTOR_CORE", "AI_CPU", "MIX_AIC", "MIX_AIV"}
DEVICE_DMA = {"SDMA_SQE", "PCIE_DMA_SQE"}
STREAM_SYNC = {"AscendCL@aclrtSynchronizeStream", "AscendCL@aclrtSynchronizeStreamWithTimeout"}
GAP_LIMITS_US = (20, 50, 100, 500, 1000)
FLOW_CATEGORIES = {"async_task_queue", "async_npu", "HostToDevice"}


def timeline_spans(events):
    process_names = {
        e["pid"]: e["args"]["name"] for e in events
        if e.get("ph") == "M" and e.get("name") == "process_name"
    }
    spans = defaultdict(list)
    for event in events:
        if event.get("ph") != "X":
            continue
        process_name = process_names.get(event["pid"])
        task_type = event.get("args", {}).get("Task Type")
        if process_name == "Ascend Hardware" and task_type in DEVICE_COMPUTE:
            activity = "compute"
        elif process_name == "Ascend Hardware" and task_type in DEVICE_DMA:
            activity = "dma"
        elif process_name == "CANN" and event["name"] in STREAM_SYNC:
            activity = "stream_sync"
        else:
            continue
        start = Decimal(str(event["ts"]))
        spans[activity].append((start, start + Decimal(str(event["dur"]))))
    return spans


def clipped_intervals(spans, start, end):
    return sorted((max(a, start), min(b, end)) for a, b in spans if a < end and b > start)


def device_busy_us(spans, start, end):
    last = start
    busy = Decimal(0)
    for a, b in clipped_intervals(spans, start, end):
        busy += max(Decimal(0), b - max(a, last))
        last = max(last, b)
    return float(busy)


def compute_gap_histogram(spans, start, end):
    gaps = []
    last = start
    for a, b in clipped_intervals(spans, start, end):
        if a > last:
            gaps.append(a - last)
        last = max(last, b)
    if last < end:
        gaps.append(end - last)

    histogram = []
    lower = 0
    for upper in (*GAP_LIMITS_US, float("inf")):
        bucket = [gap for gap in gaps if lower <= gap < upper]
        histogram.append({
            "min_us": lower,
            "max_us_exclusive": None if upper == float("inf") else upper,
            "count": len(bucket),
            "sum_us": float(sum(bucket)),
        })
        lower = upper
    return histogram


def trace_flows(events):
    markers = defaultdict(lambda: defaultdict(list))
    for event in events:
        category = event.get("cat")
        phase = event.get("ph")
        if category in FLOW_CATEGORIES and phase in {"s", "f"} and "id" in event:
            markers[category, event["id"]][phase].append(Decimal(str(event["ts"])))
    flows = defaultdict(list)
    for (category, _), marker in markers.items():
        if len(marker["s"]) == len(marker["f"]) == 1:
            flows[category].append((marker["s"][0], marker["f"][0]))
    return flows


def flow_latencies(flows, start, end):
    summary = {}
    for category, spans in sorted(flows.items()):
        elapsed = sorted(b - a for a, b in spans if start <= a <= b <= end)
        if elapsed:
            summary[category] = {
                "count": len(elapsed),
                "median_us": float(median(elapsed)),
                "p95_lower_us": float(elapsed[(len(elapsed) - 1) * 95 // 100]),
            }
    return summary


def summarize(path):
    open_trace = gzip.open if path.suffix == ".gz" else open
    with open_trace(path, "rt") as trace:
        events = json.load(trace)
    timeline = timeline_spans(events)
    flows = trace_flows(events)
    by_thread = defaultdict(list)
    for event in events:
        if event.get("cat") != "cpu_op" or event.get("ph") != "X":
            continue
        begin = Decimal(str(event["ts"]))
        duration = Decimal(str(event["dur"]))
        name = event["name"]
        if name.startswith("step[") or name in OP_NAMES:
            by_thread[event["pid"], event["tid"]].append((begin, begin + duration, name))

    steps = []
    for spans in by_thread.values():
        for start, end, step in spans:
            if not step.startswith("step["):
                continue
            durations = defaultdict(list)
            for op_start, op_end, name in spans:
                if name in OP_NAMES and start <= op_start and op_end <= end:
                    durations[name].append(op_end - op_start)
            measured = {
                "step": step,
                "duration_us": float(end - start),
                "ranges": {
                    name: {"count": len(values), "sum_us": float(sum(values))}
                    for name, values in sorted(durations.items())
                },
            }
            if timeline["compute"]:
                compute = device_busy_us(timeline["compute"], start, end)
                covered = device_busy_us(timeline["compute"] + timeline["stream_sync"], start, end)
                measured["device_compute_busy_us"] = compute
                measured["device_dma_busy_us"] = device_busy_us(timeline["dma"], start, end)
                measured["stream_sync_busy_us"] = device_busy_us(timeline["stream_sync"], start, end)
                measured["stream_sync_outside_compute_us"] = round(covered - compute, 6)
                measured["device_compute_gap_histogram"] = compute_gap_histogram(timeline["compute"], start, end)
                measured["flow_latencies"] = flow_latencies(flows, start, end)
            steps.append(measured)
    return {"trace": path.name, "steps": steps}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("traces", nargs="+", type=Path)
    args = parser.parse_args()
    for trace in args.traces:
        print(json.dumps(summarize(trace)))


if __name__ == "__main__":
    main()
