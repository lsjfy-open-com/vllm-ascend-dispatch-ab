"""Summarise the GDN host ledger (probe arm) and probe overhead (plain vs probe).

Usage: python3 analyze.py HOST_DIR [HOST_DIR ...]   (dir contains out/<trial>/...)
Values are per request (sum over the 24 linear-attention layers of one prefill pass),
median over requests, then median over the probe processes. Unit: milliseconds.
"""
import json
import statistics as st
import sys
from collections import Counter, defaultdict
from pathlib import Path

STEPS = ["wait_connector", "conv", "gating", "gather_state", "l2norm_q", "l2norm_k", "v_contig", "g_cast_contig",
         "beta_contig", "state_contig", "q_bnsd_contig", "k_bnsd_contig", "v_bnsd_contig",
         "state_transpose_contig", "state_gather_contig", "fused_fwd", "final_fill_contig",
         "final_transpose_contig", "scatter_state"]


def med(values):
    return round(st.median(values), 4) if values else None


def load(trial):
    files = sorted(trial.glob("gdn.*.jsonl"))
    if not files:
        return None
    rows = [json.loads(line) for line in files[0].read_text().splitlines() if line.strip()]
    rows.sort(key=lambda r: r["t"])
    return rows, json.loads(Path(str(files[0]) + ".meta").read_text())


def requests(trial, wave):
    path = trial / wave / "requests.jsonl"
    return [json.loads(line) for line in path.read_text().splitlines()] if path.exists() else []


def batches(rows, lo, hi, layers=24):
    """Split records in [lo, hi) into prefill passes: one conv record per layer."""
    out, current, convs = [], [], 0
    for r in rows:
        if not lo <= r["t"] < hi:
            continue
        current.append(r)
        if r["n"] == "conv":
            convs += 1
            if convs == layers:
                out.append(current)
                current, convs = [], 0
    return out


def summarise(batch):
    wall, cpu = defaultdict(int), defaultdict(int)
    for r in batch:
        wall[r["n"]] += r["w"]
        cpu[r["n"]] += r["c"]
    first = min(r["t"] for r in batch)
    last = max(r["t"] + r["w"] for r in batch)
    return dict(span=(last - first) / 1e6, ntok=sorted({r["x"] for r in batch if r["n"] == "conv"}),
                counts={k: sum(1 for r in batch if r["n"] == k) for k in wall},
                wall={k: v / 1e6 for k, v in wall.items()}, cpu={k: v / 1e6 for k, v in cpu.items()})


def agg(blist):
    keys = sorted({k for b in blist for k in b["wall"]}, key=lambda s: STEPS.index(s) if s in STEPS else 99)
    return dict(passes=len(blist), ntok=blist[0]["ntok"] if blist else None, span=med([b["span"] for b in blist]),
                steps={k: dict(count=blist[0]["counts"].get(k, 0), wall=med([b["wall"][k] for b in blist if k in b["wall"]]),
                               cpu=med([b["cpu"][k] for b in blist if k in b["cpu"]])) for k in keys})


def trial_summary(trial):
    loaded = load(trial)
    if not loaded:
        return None
    rows, meta = loaded
    m = json.loads((trial / "serial" / "service-metrics.json").read_text())
    reqs = requests(trial, "serial")
    spans, ttfts = [], []
    for i, r in enumerate(reqs):
        begin = r["request_begin_monotonic_ns"]
        end = reqs[i + 1]["request_begin_monotonic_ns"] if i + 1 < len(reqs) else m["window_end_monotonic_ns"]
        b = [summarise(x) for x in batches(rows, begin, end)]
        if len(b) == 1 and i >= 3:
            spans.append(b[0])
            ttfts.append(r["ttft_ms"])
    f = json.loads((trial / "four" / "service-metrics.json").read_text())
    fb = [summarise(x) for x in batches(rows, f["window_start_monotonic_ns"], f["window_end_monotonic_ns"])]
    by_ntok = {}
    for n in sorted({tuple(b["ntok"]) for b in fb}):
        group = [b for b in fb if tuple(b["ntok"]) == n][1:]
        if group:
            by_ntok["x".join(map(str, n)) or "mixed"] = agg(group)
    return dict(meta=meta, serial=agg(spans), serial_ttft_ms=med(ttfts), four=by_ntok)


def host(out):
    out = Path(out)
    if (out / "out").is_dir():
        out = out / "out"
    result = dict(host=out.parent.name, trials={}, plain={}, probe={})
    for trial in sorted(out.glob("*-probe")):
        s = trial_summary(trial)
        if s:
            result["trials"][trial.name] = s
    for wave in ("serial", "four"):
        for kind in ("plain", "probe"):
            values = []
            for p in sorted(out.glob(f"*-{kind}/{wave}/service-metrics.json")):
                m = json.loads(p.read_text())
                values.append(dict(ttft=med(m["ttft_ms"]), tpot=med(m["tpot_ms"]), ready=round(m["ready_s"], 1),
                                   digest=m["correctness_digest"][:10]))
            result[kind][wave] = values
    return result


if __name__ == "__main__":
    for d in sys.argv[1:]:
        print(json.dumps(host(d), ensure_ascii=False))
