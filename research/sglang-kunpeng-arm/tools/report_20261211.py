#!/usr/bin/env python3
"""生成 SGLang 27B 双机对照报告（2026-12-11 重写版）。

数字全部从 tests/results 下的原始记录重新计算（每轮的 c1.jsonl / c4.jsonl、微基准记录、trace 摘要）；
补丁、构建脚本原样读文件展示。
运行：python3 tools/report_20261211.py → notes/report-20261211.html
"""
import html
import json
import math
import re
from collections import Counter
from pathlib import Path
from statistics import mean, median

ROOT = Path(__file__).resolve().parent.parent
RES = ROOT / "tests" / "results"
OUT = ROOT / "notes" / "report-20261211.html"

PAL = ["#2d6cdf", "#f29b3a", "#39a86b", "#d95555", "#8d6bd1", "#9aa3ad"]


# ---------- 小工具 ----------
def esc(s):
    return html.escape(str(s), quote=False)


def tag(kind):
    cls = {"已核实": "v", "社区报告": "c", "推算": "e", "待验证": "p"}.get(kind, "e")
    return f'<span class="tag {cls}">{kind}</span>'


def span(v, d=1):
    """带正负号和颜色的百分比；传入的是 red() 的结果（正数 = 更快），正数为绿，负数（变慢）为红。"""
    cls = "" if abs(v) < 0.05 else ("ok" if v > 0 else "bad")
    return f'<span class="{cls}">{("+" if v > 0 else "−") if abs(v) >= 0.05 else ""}{abs(v):.{d}f}%</span>'


def red(a, b):
    """b 相对 a 省了多少（正数 = 更快）。"""
    return (a - b) / a * 100


def read_run(run, c):
    line, = (RES / run / f"c{c}.jsonl").read_text().splitlines()
    marker, _, payload = line.partition(" ")
    assert marker == "HOSTCARD", run
    return json.loads(payload)


def summ(r):
    q, k = r["per_request"], r["requests_at_once"]
    batch_ms = sum(max(x["total_ms"] for x in q[i:i + k]) for i in range(0, len(q), k))
    return dict(
        ttft=median(x["first_token_ms"] for x in q), lo=min(x["first_token_ms"] for x in q),
        hi=max(x["first_token_ms"] for x in q), n=len(q),
        tps=sum(x["completion_tokens"] for x in q) * 1000 / batch_ms,
        gap=median((x["total_ms"] - x["first_token_ms"]) / (x["completion_tokens"] - 1)
                   for x in q if x["completion_tokens"] > 1))


def batch_sig(r):
    q, k = r["per_request"], r["requests_at_once"]
    return [Counter(tuple(x["output_ids"]) for x in q[i:i + k]) for i in range(0, len(q), k)]


def by_prompt(r):
    q = r["per_request"]
    return {x["prompt"]: tuple(x["output_ids"]) for x in q} if "prompt" in q[0] else None


def outputs_same(a, b):
    """两份记录的输出是否一致。能按提示逐条比就逐条比，否则按批比。"""
    pa, pb = by_prompt(a), by_prompt(b)
    if pa is not None and pb is not None:
        return pa == pb, "按提示逐条"
    return batch_sig(a) == batch_sig(b), "按批"


# ---------- 实验 ----------
K, KP = "kunpeng-27b-paired", "kunpeng-27b-pgo-tsv110"
KT, IT = "kunpeng-27b-gdn-track-paired", "intel-27b-gdn-track-paired"
IPGO, IGDN, IW = "intel-27b-pgo-recheck", "intel-27b-gdn-count-recheck", "intel-27b-gdn-count-recheck"
IOLD, IWD = "intel-27b-paired", "intel-27b-host-width-paired"

EXPS = [
    dict(id="pgo", code=False, pairs=[
        ("正序", (K, "1-base"), (K, "2-pgo"), (IPGO, "1-base"), (IPGO, "2-pgo")),
        ("逆序", (K, "4-base"), (K, "3-pgo"), (IPGO, "4-base"), (IPGO, "3-pgo"))]),
    dict(id="gdn", code=True, pairs=[
        ("正序", (K, "6-base"), (K, "5-gdn"), (IGDN, "2-base"), (IGDN, "1-gdn")),
        ("逆序", (K, "9-base"), (K, "10-gdn"), (IGDN, "3-base"), (IGDN, "4-gdn"))]),
    dict(id="track", code=True, pairs=[
        ("正序", (KT, "1-base"), (KT, "2-gdn_track"), (IT, "1-base"), (IT, "2-gdn_track")),
        ("逆序", (KT, "4-base"), (KT, "3-gdn_track"), (IT, "4-base"), (IT, "3-gdn_track"))]),
    dict(id="w8a8", code=True, pairs=[
        ("正序", (K, "6-base"), (K, "7-w8a8"), (IOLD, "6-base"), (IOLD, "7-w8a8")),
        ("逆序", (K, "9-base"), (K, "8-w8a8"), (IOLD, "9-base"), (IOLD, "8-w8a8"))]),
    dict(id="tsv", code=False, pairs=[
        ("正序", (KP, "1-pgo"), (KP, "2-pgo_tsv110"), None, None),
        ("逆序", (KP, "4-pgo"), (KP, "3-pgo_tsv110"), None, None)]),
    dict(id="width", code=True, pairs=[
        ("正序", None, None, (IWD, "1-base"), (IWD, "2-host_width")),
        ("逆序", None, None, (IWD, "4-base"), (IWD, "3-host_width"))]),
]


def pair_rows(e):
    rows = []
    for label, kb, kc, ib, ic in e["pairs"]:
        for c in (1, 4):
            row = dict(label=label, c=c)
            if kb:
                b, x = summ(read_run(kb[0] + "/" + kb[1], c)), summ(read_run(kc[0] + "/" + kc[1], c))
                ok_k, how_k = outputs_same(read_run(kb[0] + "/" + kb[1], c), read_run(kc[0] + "/" + kc[1], c))
                row.update(kb=b, kc=x, kred=red(b["ttft"], x["ttft"]), ok_k=ok_k, how_k=how_k)
            if ib:
                b, x = summ(read_run(ib[0] + "/" + ib[1], c)), summ(read_run(ic[0] + "/" + ic[1], c))
                ok_i, how_i = outputs_same(read_run(ib[0] + "/" + ib[1], c), read_run(ic[0] + "/" + ic[1], c))
                row.update(ib=b, ic=x, ired=red(b["ttft"], x["ttft"]), ok_i=ok_i, how_i=how_i)
            if kb and ib:
                row.update(r0=row["kb"]["ttft"] / row["ib"]["ttft"], r1=row["kc"]["ttft"] / row["ic"]["ttft"])
                # 跨机：原版对原版、候选对候选
                row["cross"] = all(outputs_same(read_run(a, c), read_run(b, c))[0] for a, b in (
                    (kb[0] + "/" + kb[1], ib[0] + "/" + ib[1]), (kc[0] + "/" + kc[1], ic[0] + "/" + ic[1])))
            rows.append(row)
    return rows


ROWS = {e["id"]: pair_rows(e) for e in EXPS}


def rng1(a, b, d=1):
    """两个数差不多就只写一个。"""
    return f"快 {a:.{d}f}%" if abs(a - b) < 0.1 else f"快 {min(a, b):.{d}f}%～{max(a, b):.{d}f}%"


def bars(e, host):
    """某台机器各档（原版, 改后）的首字延迟。"""
    return [(f"{'鲲鹏' if host == 'k' else 'x86'} {'单并发' if r['c'] == 1 else '四并发'} {r['label']}", r[host + "b"]["ttft"], r[host + "c"]["ttft"])
            for r in ROWS[e] if host + "b" in r]


def step_summary(name):
    """Intel 各次 CPU trace 的分步摘要（按 trace 文件名）。"""
    for d in jsonl("intel-27b-trace-step-summary.jsonl"):
        if d["trace"].startswith(name):
            return next(s for s in d["steps"] if "EXTEND" in s["step"])


# ---------- 图 ----------
def pairbars(title, groups, note=""):
    mx = max(max(b, a) for _, b, a in groups)
    rows = []
    for label, b, a in groups:
        for name, v, cls in ((f"{label} 原版", b, "b0"), (f"{label} 改后", a, "b1" if a < b else "b2")):
            rows.append(f'<div class="brow"><div class="bname">{esc(name)}</div><div class="btrack">'
                        f'<div class="bar {cls}" style="width:{v / mx * 100:.1f}%"></div>'
                        f'<span class="bval">{v:.1f} ms</span></div></div>')
    return (f'<figure class="chart"><figcaption>{title}</figcaption>{"".join(rows)}'
            f'{f"<p class=note>{note}</p>" if note else ""}</figure>')


def pie(items, title, note=""):
    size, total = 220, sum(v for _, v, *_ in items)
    cx = cy = size / 2
    r, ri = size / 2 - 10, (size / 2 - 10) * 0.55
    ang, parts, legend = -math.pi / 2, [], []
    for i, it in enumerate(items):
        label, v = it[0], it[1]
        color = it[2] if len(it) > 2 else PAL[i]
        frac = v / total
        a0, a1 = ang, ang + frac * 2 * math.pi
        ang = a1
        if frac >= 0.9999:
            path = f'<circle cx="{cx}" cy="{cy}" r="{(r + ri) / 2}" fill="none" stroke="{color}" stroke-width="{r - ri}"/>'
        elif frac > 0:
            def pt(rad, a):
                return cx + rad * math.cos(a), cy + rad * math.sin(a)
            x0, y0 = pt(r, a0)
            x1, y1 = pt(r, a1)
            x2, y2 = pt(ri, a1)
            x3, y3 = pt(ri, a0)
            large = 1 if (a1 - a0) > math.pi else 0
            path = (f'<path d="M{x0:.2f} {y0:.2f}A{r} {r} 0 {large} 1 {x1:.2f} {y1:.2f}L{x2:.2f} {y2:.2f}'
                    f'A{ri} {ri} 0 {large} 0 {x3:.2f} {y3:.2f}Z" fill="{color}"/>')
        else:
            path = ""
        parts.append(path)
        legend.append(f'<li><i style="background:{color}"></i><b>{esc(label)}</b><span>{v:.1f} ms · {frac * 100:.1f}%</span></li>')
    return (f'<figure class="pie"><figcaption>{title}</figcaption><div class="piewrap">'
            f'<svg viewBox="0 0 {size} {size}" role="img" aria-label="{esc(title)}">{"".join(parts)}'
            f'<text x="{cx}" y="{cy - 4}" text-anchor="middle" font-size="20" font-weight="600" fill="#1b1b1b">{total:.1f} ms</text>'
            f'<text x="{cx}" y="{cy + 15}" text-anchor="middle" font-size="11" fill="#666">这一步合计</text></svg>'
            f'<ul class="legend">{"".join(legend)}</ul></div>{f"<p class=note>{note}</p>" if note else ""}</figure>')


def code(path, note=""):
    lines = [l for l in (ROOT / path).read_text(encoding="utf-8").splitlines() if not l.startswith("index ")]
    return (f'<div class="code"><div class="codehd"><code>{esc(path)}</code>'
            f'{f"<span>{esc(note)}</span>" if note else ""}</div><pre>{esc(chr(10).join(lines))}</pre></div>')


def tw(head, rows):
    h = "".join(f"<th>{x}</th>" for x in head)
    b = "".join("<tr>" + "".join(f"<td>{c}</td>" for c in r) + "</tr>" for r in rows)
    return f'<div class="tw"><table><tr>{h}</tr>{b}</table></div>'


# ---------- 原始记录解析 ----------
def jsonl(path):
    return [json.loads(l) for l in (RES / path).read_text().splitlines() if l.strip()]


def gdn_micro(path):
    out = {}
    for line in (RES / path).read_text().splitlines()[1:]:
        m = re.match(r"^\[(.*?)\] (\w+) ([\d.]+)$", line)
        if m:
            out.setdefault((m.group(1), m.group(2)), []).append(float(m.group(3)))
    return {k: median(v) for k, v in out.items()}


GM = {"鲲鹏": gdn_micro("gdn-paired-kunpeng.txt"), "x86": gdn_micro("gdn-paired-intel.txt")}
LENS = ["64", "1, 64, 65", "0, 63, 129", "512, 512, 512, 512, 512, 512, 512, 512"]


def two_num(path, prefix):
    for line in (RES / path).read_text().splitlines():
        p = line.split()
        if p and p[0] == "48" and (len(p) == 3 or p[1] == prefix):
            return (float(p[1]), float(p[2])) if len(p) == 3 else (float(p[2]), float(p[3]))


def fastcall(path):
    out = {}
    for d in jsonl(path):
        v = d["samples"]
        out[d["tokens"]] = {k: median(x[0] for x in v[k]) for k in v}
    return out


FZ = {"鲲鹏": fastcall("quant-fastcall-nz-kunpeng.jsonl"), "x86": fastcall("quant-fastcall-nz-intel.jsonl")}


def numa(path):
    return {d["tokens"]: median(x[0] for x in d["samples"]["generic"]) for d in jsonl(path)}


NUMA = {"远离卡（4 号核）": [numa(f"kunpeng-numa-dispatch/{i}-cpu4.jsonl") for i in (1, 4)],
        "卡旁（148 号核）": [numa(f"kunpeng-numa-dispatch/{i}-cpu148.jsonl") for i in (2, 3)]}


def dev(path):
    return jsonl(path)[0]["steps"][0]


DEV = {"x86": dev("intel-27b-cpu-device-summary.jsonl"), "鲲鹏": dev("kunpeng-27b-cpu-device-summary.jsonl")}


def gaps(d, lo, hi):
    hits = [b for b in d["device_compute_gap_histogram"] if b["min_us"] >= lo and (b["max_us_exclusive"] or 1e9) <= hi]
    return sum(b["count"] for b in hits), sum(b["sum_us"] for b in hits) / 1000


def trace(run):
    d = json.loads((RES / run / "trace-summary.jsonl").read_text().splitlines()[0])
    s = next(s for s in d["steps"] if "EXTEND" in s["step"])
    return s


def throttled():
    out = {}
    for run in sorted(p for p in RES.iterdir() if p.is_dir() and "27b" in p.name and "paired" in p.name):
        for rnd in sorted(p for p in run.iterdir() if p.is_dir()):
            a = rnd / "cpu-before-requests.txt"
            if not a.exists():
                a = rnd / "cpu-before.txt"
            b = rnd / "cpu-after.txt"
            if a.exists() and b.exists():
                f = lambda p: int(re.search(r"nr_throttled (\d+)", p.read_text()).group(1))
                out[f"{run.name}/{rnd.name}"] = f(b) - f(a)
    return out


THR = throttled()


def base_runs(host):
    """某台机器上所有“原版”启动的首字延迟，用来看启动之间的波动。"""
    out = {1: [], 4: []}
    for d in sorted(RES.glob(f"{host}-27b*/*base*")):
        if (d / "c1.jsonl").exists() and THR.get(f"{d.parent.name}/{d.name}", 0) == 0:
            for c in (1, 4):
                out[c].append(summ(read_run(f"{d.parent.name}/{d.name}", c))["ttft"])
    return out


VAR = {"鲲鹏": base_runs("kunpeng"), "x86": base_runs("intel")}


def vary(h, c):
    v = VAR[h][c]
    return f"{len(v)} 次启动在 {min(v):.1f}～{max(v):.1f} ms 之间，最高比最低高 {(max(v) - min(v)) / min(v) * 100:.1f}%"


# ---------- 基线 ----------
B = {h: {c: summ(read_run(run, c)) for c in (1, 4)} for h, run in (("鲲鹏", K + "/1-base"), ("x86", IT + "/1-base"))}
BASE_OUT = {c: outputs_same(read_run(K + "/1-base", c), read_run(IT + "/1-base", c)) for c in (1, 4)}

CSS = """
body{font:15px/1.65 -apple-system,BlinkMacSystemFont,"PingFang SC","Microsoft YaHei",sans-serif;color:#1b1b1b;background:#f6f7f9;margin:0}
main{max-width:1080px;margin:0 auto;padding:28px 20px 60px}h1{font-size:26px;margin:0 0 6px}
h2{font-size:20px;margin:38px 0 10px;padding-bottom:6px;border-bottom:2px solid #2d6cdf}
h3{font-size:16px;margin:24px 0 8px}.sub{color:#666;margin:0 0 12px}
.top{margin:8px 0}.top a{margin-right:10px;font-size:13px}
table{border-collapse:collapse;width:100%;background:#fff;font-size:13.5px}
th,td{border:1px solid #e3e3e3;padding:6px 9px;text-align:left;vertical-align:top}
th{background:#eef2f8;white-space:nowrap}.tw{overflow-x:auto;margin:10px 0}
code{background:#eee;padding:1px 5px;border-radius:4px;font-size:12.5px}
.tag{font-size:11px;padding:1px 7px;border-radius:10px;white-space:nowrap;margin-left:4px}
.tag.v{background:#e3f5ea;color:#1c6b3a}.tag.c{background:#e5edfb;color:#1f4a94}.tag.e{background:#fbefd8;color:#7a5410}
.tag.p{background:#f9e3e3;color:#942c2c}
.ok{color:#1c8a4a;font-weight:600}.bad{color:#c23b3b;font-weight:600}
.callout{background:#fff;border-left:4px solid #2d6cdf;padding:12px 16px;margin:12px 0;border-radius:0 8px 8px 0}
.callout.warn{border-color:#d95555}ul.tight{margin:6px 0;padding-left:1.3em}ul.tight li{margin:5px 0}
.note{color:#666;font-size:12.5px;margin:6px 0}.grid{display:grid;grid-template-columns:1fr 1fr;gap:14px}
figure.pie{background:#fff;border:1px solid #e3e3e3;border-radius:8px;margin:10px 0;padding:10px}
figcaption{font-weight:600;font-size:14px;margin-bottom:6px}
.piewrap{display:flex;gap:16px;align-items:center}.piewrap svg{width:190px;height:190px;flex:none}
ul.legend{list-style:none;margin:0;padding:0}ul.legend li{display:flex;align-items:center;gap:8px;margin:6px 0;font-size:13px}
ul.legend i{width:11px;height:11px;border-radius:3px;display:inline-block}ul.legend span{color:#666;margin-left:auto}
figure.chart{background:#fff;border:1px solid #e3e3e3;border-radius:8px;margin:10px 0;padding:10px 14px}
.brow{display:flex;align-items:center;gap:10px;margin:4px 0}.bname{width:150px;flex:none;font-size:13px}
.btrack{flex:1;background:#eef0f3;border-radius:4px;height:20px;position:relative}
.bar{height:100%;border-radius:4px}.bar.b0{background:#9aa3ad}.bar.b1{background:#39a86b}.bar.b2{background:#d95555}
.bval{position:absolute;right:8px;top:0;font-size:12px;line-height:20px;color:#333}
.code{margin:10px 0;border:1px solid #e3e3e3;border-radius:8px;background:#fff;overflow:hidden}
.codehd{display:flex;justify-content:space-between;padding:7px 12px;background:#eef2f8;font-size:12.5px;color:#555}
.code pre{margin:0;padding:12px;overflow-x:auto;font-size:12px;line-height:1.5;background:#fbfbfb}
@media(max-width:800px){.grid{grid-template-columns:1fr}}
@media(prefers-color-scheme:dark){body{background:#141414;color:#e8e8e8}h2{border-color:#333}
table,.callout,figure.pie,figure.chart,.code{background:#1d1d1d;border-color:#333}th{background:#252525}th,td{border-color:#333}
code{background:#2a2a2a}.sub,.note,.codehd{color:#aaa}.btrack{background:#2a2a2a}.code pre{background:#1d1d1d}.bval{color:#ddd}
.ok{color:#7fd6a4}.bad{color:#f0a0a0}.tag.v{background:#1f4a33;color:#9fe0bb}.tag.c{background:#1f3556;color:#a8c8f5}
.tag.e{background:#4a3415;color:#f3cf96}.tag.p{background:#4d1f1f;color:#f3a9a9}}
"""

P = []
A = P.append
V, C_, E_, Q = tag("已核实"), tag("社区报告"), tag("推算"), tag("待验证")
x86_main_thr = [v for k, v in THR.items() if k.startswith(IOLD)]
k_thr = [v for k, v in THR.items() if k.startswith(K)]

A('<!doctype html>\n<html lang="zh-CN"><head><meta charset="utf-8">')
A('<meta name="viewport" content="width=device-width,initial-scale=1">')
A("<title>SGLang 27B 双机对照：主机侧优化实验报告（12-10 ～ 12-11）</title>")
A(f"<style>{CSS}</style></head><body><main>")
A("<h1>SGLang 27B 双机对照：主机侧优化实验报告</h1>")
A('<p class="sub">模型 Qwen3.8-27B-w8a8，单卡；鲲鹏 920 + 910B2 对 x86 + 910B2C；并发 1 和 4。'
  '数据来自 2026-12-10 夜间到 12-11 凌晨 Codex 跑的实验，本报告按贡献评判口径重写，所有数字从原始记录重新计算。</p>')
A('<p class="top"><a href="#tldr">一页结论</a><a href="#rule">怎么评判</a><a href="#env">环境和测法</a><a href="#base">基线：慢在哪</a>'
  '<a href="#table">实验总表</a><a href="#pgo">重编解释器</a><a href="#gdn">线性注意力：块数</a><a href="#track">线性注意力：跟踪行</a>'
  '<a href="#width">全注意力：块表宽度</a><a href="#w8a8">8 位量化：合并调用</a><a href="#pipe">量化层流水线</a><a href="#graph">处理输入分段图</a><a href="#cfg">绑核</a>'
  '<a href="#correct">正确性</a><a href="#limits">边界和未解决</a><a href="#files">证据索引</a></p>')

# ---- 量化层流水线的拆分结果（第 10 节用，一页结论也要用）
QP = {}
for h_ in ("kunpeng", "intel"):
    recs_ = jsonl(f"quant-pipeline-{h_}.jsonl")
    QP[h_] = dict(step=next(r for r in recs_ if r["tag"] == "summary"),
                  ops={o: [r for r in recs_ if r["tag"] == "op" and r["op"] == o] for o in ("quant", "matmul")},
                  spans={r["layer"]: r for r in recs_ if r["tag"] == "layer_span"},
                  regions={r["region"]: r for r in recs_ if r["tag"] == "region"})
idle_k = sum(r["device_idle_us"] for r in QP["kunpeng"]["spans"].values())
idle_i = sum(r["device_idle_us"] for r in QP["intel"]["spans"].values())
r = ROWS["pgo"]
pgo_k = [x["kred"] for x in r]
pgo_i = [x["ired"] for x in r]
pgo_r = [(x["r0"], x["r1"]) for x in r]
g = ROWS["gdn"]
gdn_k = [x["kred"] for x in g]
gdn_i = [x["ired"] for x in g]
gdn_r = [(x["r0"], x["r1"]) for x in g]
t = ROWS["track"]
tr_k = [x["kred"] for x in t]
tr_i = [x["ired"] for x in t]
w = ROWS["w8a8"]
w_k = [x["kred"] for x in w]
s = ROWS["tsv"]
tsv_k = [x["kred"] for x in s]
wd = ROWS["width"]
wd_i = [x["ired"] for x in wd]
# ---- 处理输入分段图：两端对照、按阶段看三条线（第 11 节用）
GDIR = {"kunpeng": "kunpeng-27b-graph-paired", "intel": "intel-27b-graph-paired"}
G = {h_: {"base": {}, "graph": {}} for h_ in GDIR}
GRED, GSAME, GPAIR = {}, {}, {}
for h_, d_ in GDIR.items():
    for i_ in (1, 3, 5):
        for c_ in (1, 4):
            rb_, rg_ = read_run(f"{d_}/{i_}-base", c_), read_run(f"{d_}/{i_ + 1}-graph", c_)
            G[h_]["base"][(i_, c_)], G[h_]["graph"][(i_ + 1, c_)] = summ(rb_), summ(rg_)
            GRED[(h_, i_, c_)] = red(summ(rb_)["ttft"], summ(rg_)["ttft"])
            GSAME[(h_, i_, c_)] = outputs_same(rb_, rg_)[0]
            if h_ == "intel":
                GPAIR[c_] = outputs_same(rg_, read_run(f"{GDIR['kunpeng']}/{i_}-base", c_))[0]


def gmed(h_, kind, c_):
    return median(G[h_][kind][(i_, cc)]["ttft"] for (i_, cc) in G[h_][kind] if cc == c_)


def grng(h_, c_):
    v = [GRED[(h_, i_, c_)] for i_ in (1, 3, 5)]
    return f"{min(v):.1f}%～{max(v):.1f}%"


A('<h2 id="tldr">一页结论</h2>')
A(f"""<div class="callout"><b>一句话：</b>这一轮一共试了 7 个方向。按 12-11 更正后的口径（不设降幅门槛，但鲲鹏必须比 x86 降得多）衡量：
真正改了代码的 4 项里，只有“线性注意力层块数在主机上算”方向符合（鲲鹏 4 档都降 {min(gdn_k):.1f}%～{max(gdn_k):.1f}%，x86 只降 {min(gdn_i):.1f}%～{max(gdn_i):.1f}%），
但降幅落在鲲鹏两次启动之间的波动范围内，也解释不了，还要复测确认；其余 3 项不符合。
效果最大的是“重编 Python 解释器”（鲲鹏首字延迟降 {min(pgo_k):.1f}%～{max(pgo_k):.1f}%，4 档都缩小了和 x86 的差距），但它只是打开了 Python 自带的编译选项，没有改代码，不算贡献。</div>""")
A('<ul class="tight">'
  f'<li><b>差距有多大：</b>原版首字延迟，单并发鲲鹏 {B["鲲鹏"][1]["ttft"]:.1f} ms、x86 {B["x86"][1]["ttft"]:.1f} ms（{B["鲲鹏"][1]["ttft"] / B["x86"][1]["ttft"]:.2f} 倍）；'
  f'四并发 {B["鲲鹏"][4]["ttft"]:.1f} ms 对 {B["x86"][4]["ttft"]:.1f} ms（{B["鲲鹏"][4]["ttft"] / B["x86"][4]["ttft"]:.2f} 倍）。'
  f'第一个字出来之后，两边每个字的间隔一样（单并发 {B["鲲鹏"][1]["gap"]:.1f} ms 对 {B["x86"][1]["gap"]:.1f} ms），所以差距全在“处理输入”这一步。{V}</li>'
  f'<li><b>慢在哪：</b>同一个 257 词的请求，卡实际在算的时间两边几乎一样（x86 {DEV["x86"]["device_compute_busy_us"] / 1000:.1f} ms、鲲鹏 {DEV["鲲鹏"]["device_compute_busy_us"] / 1000:.1f} ms），'
  f'但这一步的总时长是 {DEV["x86"]["duration_us"] / 1000:.1f} ms 对 {DEV["鲲鹏"]["duration_us"] / 1000:.1f} ms。鲲鹏慢在主机把任务一条条交给卡的速度跟不上，卡大部分时间在等。{V}{E_}</li>'
  f'<li><b>有效但不算贡献（没改代码）：</b>重编解释器，鲲鹏降 {min(pgo_k):.1f}%～{max(pgo_k):.1f}%，x86 降 {min(pgo_i):.1f}%～{max(pgo_i):.1f}%，'
  '鲲鹏降得更多，输出逐条一致。它和“改启动参数”是同一类，记为部署措施。</li>'
  f'<li><b>改了代码、方向符合但还要确认：</b>'
  f'线性注意力层“块数改在主机上算”：鲲鹏 4 档都快了（{min(gdn_k):.1f}%～{max(gdn_k):.1f}%），x86 只降 {min(gdn_i):.1f}%～{max(gdn_i):.1f}%，是只对鲲鹏起作用的改动；'
  f'而且单独测这一项每次只省约 {GM["鲲鹏"][("64", "reuse")] - GM["鲲鹏"][("64", "cpu_count")]:.1f} 微秒，解释不了服务端几毫秒的下降，这部分下降很可能主要是启动之间的波动。{E_}</li>'
  f'<li><b>改了代码、不符合口径：</b>“复用跟踪行”鲲鹏 3 档变快、1 档变慢（最快一档快 {max(tr_k):.1f}%，最慢一档慢 {abs(min(tr_k)):.1f}%），x86 4 档都变快，有 2 档是 x86 降得更多；'
  f'“量化和矩阵乘并成一次 C++ 调用”鲲鹏 4 档里 {sum(v < 0 for v in w_k)} 档变慢，最慢一档慢 {abs(min(w_k)):.1f}%；'
  f'“块表宽度用主机长度”只在 x86 测了，单并发慢 {abs(sorted(wd_i)[0]):.1f}% 和 {abs(sorted(wd_i)[1]):.1f}%，四并发快 {abs(sorted(wd_i)[2]):.1f}% 和 {abs(sorted(wd_i)[3]):.1f}%。</li>'
  f'<li><b>空档具体在哪（第 10 节）：</b>处理输入一步两端相差 {(QP["kunpeng"]["step"]["step_us"] - QP["intel"]["step"]["step_us"]) / 1000:.0f} ms，约三分之二在带注意力的 64 层、三分之一在只有矩阵乘的 240 层。'
  f'鲲鹏上每一层都是卡在等主机，卡空等 {idle_k / 1000:.0f} ms（x86 {idle_i / 1000:.0f} ms）。减少空档要降主机每次调用的固定开销、少发调用，或者录成图一次重放；'
  '这些办法在 x86 上能省的时间很有限，所以鲲鹏的收益会明显大于 x86。具体能省多少目前只有上限估算。' + V + E_ + '</li>'
  f'<li><b>效果最大但不算贡献：</b>只加一个启动参数打开处理输入分段图（第 11 节），鲲鹏首字延迟单并发降 {red(gmed("kunpeng", "base", 1), gmed("kunpeng", "graph", 1)):.0f}%、四并发降 {red(gmed("kunpeng", "base", 4), gmed("kunpeng", "graph", 4)):.0f}%，'
  f'x86 降 {red(gmed("intel", "base", 1), gmed("intel", "graph", 1)):.0f}% 和 {red(gmed("intel", "base", 4), gmed("intel", "graph", 4)):.0f}%，输出逐个相同。'
  '卡空着的时间从约三分之二降到约一半，剩下的差距仍在主机一侧。' + V + '</li>'
  f'<li><b>鲲鹏专属编译参数（-mtune=tsv110）：</b>相对通用重编，单并发一次慢 {abs(min(tsv_k)):.1f}%、一次快 {max(tsv_k):.1f}%，没有稳定收益，不算也不必再试。</li>'
  '<li><b>和 12-10 白天的结果比：</b>那个环境下补丁 0009（清空线性注意力缓存槽）鲲鹏单机 6 对全部下降、中位数降 4.5%，是这条线上最符合口径的代码改动；'
  '它没有进入这一轮的双机配对实验，x86 上是否变慢还没测。详见 <a href="#p0009">第 13 节</a>。</li>'
  '</ul>')

# ---- 评判口径
A('<h2 id="rule">1. 怎么评判算不算贡献</h2>')
A(tw(["问题", "口径"], [
    ["什么算“改了代码”", "改了框架代码（SGLang、vLLM），或者改了底层代码（Python 解释器源码、PyTorch / torch_npu、Triton、TileLang、算子）。层级越低越好，针对鲲鹏做的更好。"],
    ["什么不算", "只改配置：启动参数、环境变量、绑核方式，以及只改编译选项（包括重编解释器时打开自带的优化开关）。源码一行没动就不算。"],
    ["性能口径", "不设固定降幅门槛，降得少也算。要同时满足四条：鲲鹏首字延迟下降；鲲鹏的降幅大于 x86 的降幅；正序、逆序多轮方向一致；输出一致。12-11 之前写的是“鲲鹏降 4% 以上”，已按更正后的口径改掉。"],
    ["x86 和鲲鹏专属", "x86 不应变差。只对鲲鹏起作用、x86 上基本不变的改法最好。鲲鹏 ÷ x86 的耗时倍数应缩小；只是“两边一起变快”的不算。"],
]))
A('<p class="note">说明：每一档（单并发、四并发）在每台机器上各有一个“原版”和一个“改后”，一轮就是重新启动一次服务。'
  '百分比都按各自的原版算。</p>')

# ---- 环境
A('<h2 id="env">2. 环境和测法</h2>')
A(tw(["项目", "鲲鹏机", "x86 机"], [
    ["处理器 / 加速卡", "鲲鹏 920（aarch64）/ 910B2", "x86_64 / 910B2C"],
    ["软件（两边相同）", "CANN 9.0.0、Python 3.11.15、torch 2.10.0+cpu、torch_npu 2.10.0、Triton Ascend 3.6.0.post2、SGLang 发布版 1.0.0（提交 c7703591a5ac）", "同左"],
    ["驱动版本（两边不同）", "x86 机 npu-smi 25.3.rc1，鲲鹏机 npu-smi 26.1.1。x86 机的驱动能同时保活的录好的图有上限（见第 11.5 节）。" + V],
    ["代码是否一致", "两端 5407 个 Python 文件的校验清单逐行相同；算子包的 230 个 Python 文件也相同（二进制各自是 aarch64 和 x86_64 版本）", "同左"],
    ["权重", "Qwen3.8-27B-w8a8，10 个分片，校验值两端一致", "同左"],
    ["绑核", "145～152 号共 8 个核，和加速卡在同一个内存节点；容器配额 12 核", "1～8 号共 8 个核，和加速卡在同一个内存节点；容器配额 8 核"],
    ["请求期间被暂停的次数", f"这一轮有暂停次数记录的 {len(k_thr)} 次启动全部是 0 次", f"复测的各轮是 0 次；最早一轮主试次（旧客户端）每次启动期间增加 {min(x86_main_thr)}～{max(x86_main_thr)} 次，数据只作参考"],
]))
A(f'<p><b>怎么测：</b>请求是固定的一段话（{read_run(K + "/1-base", 1)["per_request"][0]["prompt_tokens"]} 个词，四并发时加上编号是 62～63 个词），输出 16 个词，固定选概率最高的词。'
  '每次启动服务后，先发 2 批热身，再发 8 批计时；单并发是 8 个请求，四并发是 4 个同时发、共 32 个请求。首字延迟取中位数。'
  '每个实验按“原版 → 改后”跑一对，再按“改后 → 原版”跑一对（逆序），用来排除机器状态随时间的变化。'
  '性能测完后再单独抓一次 257 词请求的记录（trace），用来看主机和卡各在干什么。' + V + '</p>')
A(f'<div class="callout warn"><b>x86 最早一轮主试次的数据不能直接用。</b>那一轮（解释器、块数、8 位量化三组）用的是旧版客户端，而且每次启动期间容器被暂停了 '
  f'{min(x86_main_thr)}～{max(x86_main_thr)} 次，原版四并发里出现过 {summ(read_run(IOLD + "/4-base", 4))["ttft"]:.1f} ms 这种偏高的值。'
  '解释器和块数两组后来在 x86 上重测了（下文用重测的数据）；8 位量化那组在 x86 上没有重测。' + V + '</div>')

# ---- 基线
A('<h2 id="base">3. 基线：鲲鹏慢在哪</h2>')
rows = []
for c in (1, 4):
    k, x = B["鲲鹏"][c], B["x86"][c]
    rows.append([f"{'单并发' if c == 1 else '四并发'}（{k['n']} 个请求）", f"{x['ttft']:.1f} ms", f"{k['ttft']:.1f} ms",
                 f"{k['ttft'] / x['ttft']:.2f} 倍", f"{k['ttft'] - x['ttft']:.1f} ms",
                 f"{x['tps']:.1f} / {k['tps']:.1f} 词/秒", f"{x['gap']:.1f} / {k['gap']:.1f} ms",
                 "一致（" + BASE_OUT[c][1] + "）"])
A(tw(["并发", "x86 首字延迟", "鲲鹏首字延迟", "鲲鹏是 x86 的几倍", "相差", "输出吞吐 x86 / 鲲鹏", "每个词的间隔 x86 / 鲲鹏", "两端输出"], rows))
A('<p class="note">原版对原版，各一次启动。' + V + '</p>')
dx, dk = DEV["x86"], DEV["鲲鹏"]
A('<div class="grid">')
A(pie([("卡在计算", dx["device_compute_busy_us"] / 1000, PAL[2]), ("其余（主要是卡在等主机）", (dx["duration_us"] - dx["device_compute_busy_us"]) / 1000, PAL[1])],
      f"x86：处理输入一步 {dx['duration_us'] / 1000:.1f} ms 花在哪"))
A(pie([("卡在计算", dk["device_compute_busy_us"] / 1000, PAL[2]), ("其余（主要是卡在等主机）", (dk["duration_us"] - dk["device_compute_busy_us"]) / 1000, PAL[1])],
      f"鲲鹏：处理输入一步 {dk['duration_us'] / 1000:.1f} ms 花在哪"))
A('</div>')
gx, gy = gaps(dx, 50, 500), gaps(dk, 50, 500)
A(tw(["同一个 257 词请求的处理输入一步", "x86", "鲲鹏"], [
    ["这一步总时长", f"{dx['duration_us'] / 1000:.1f} ms", f"{dk['duration_us'] / 1000:.1f} ms"],
    ["卡在计算的时间（各段合并后）", f"{dx['device_compute_busy_us'] / 1000:.1f} ms", f"{dk['device_compute_busy_us'] / 1000:.1f} ms"],
    ["卡两次计算之间 50～500 微秒的空档", f"{gx[0]} 个，共 {gx[1]:.1f} ms", f"{gy[0]} 个，共 {gy[1]:.1f} ms"],
    ["主机提交一条任务到它进入卡的执行队列（中位数）", f"{dx['flow_latencies']['async_task_queue']['median_us']:.2f} 微秒", f"{dk['flow_latencies']['async_task_queue']['median_us']:.2f} 微秒"],
]))
A(f'<p><b>怎么读：</b>两边卡在计算的时间几乎相同（差 {abs(dx["device_compute_busy_us"] - dk["device_compute_busy_us"]) / 1000:.2f} ms），'
  f'差的是卡停下来等主机的部分：鲲鹏比 x86 多 {(dk["duration_us"] - dk["device_compute_busy_us"] - dx["duration_us"] + dx["device_compute_busy_us"]) / 1000:.0f} ms。'
  f'鲲鹏上这种 50～500 微秒的空档有 {gy[0]} 个，是 x86 的 {gy[0] / gx[0]:.0f} 倍。'
  '也就是说，卡不是算得慢，是主机每交一件活都要停一下，卡跟着停。优化方向因此是让主机少做事、少等卡。' + V + '</p>')
A('<p class="note">这一步只有一条请求、各抓了一次记录，而且两张卡型号不同（910B2 和 910B2C），只能用来看时间的分布，不能当作统计结论。“其余”这段时间里具体在等什么，记录里没有全部标出来。' + E_ + '</p>')

# ---- 实验总表
A('<h2 id="table">4. 实验总表（按贡献口径）</h2>')


def rng(v, d=1):
    return f"{min(v):.{d}f}%～{max(v):.{d}f}%".replace("-", "−")


def all_same(rows_, key):
    return all(r[key] for r in rows_ if key in r)


SEC = {"pgo": 5, "gdn": 6, "track": 7, "width": 8, "w8a8": 9, "tsv": "12.1"}


def verdict(e):
    i = e["id"]
    if i == "pgo":
        return ["鲲鹏 4 档都降，每一档都比 x86 降得多，倍数都缩小", "没改代码：不算贡献，记为部署措施"]
    if i == "gdn":
        return [f"鲲鹏 4 档都降（{min(gdn_k):.1f}%～{max(gdn_k):.1f}%），x86 基本不变（{min(gdn_i):.1f}%～{max(gdn_i):.1f}%），倍数都缩小", "算改代码，鲲鹏专用，待复测确认"]
    if i == "track":
        return ["鲲鹏 3 快 1 慢；有 2 档 x86 降得比鲲鹏多", "算改代码，鲲鹏没有多受益"]
    if i == "w8a8":
        return ["鲲鹏 3 档变慢", "算改代码，结果为负"]
    if i == "tsv":
        return ["相对通用重编时快时慢", "没改代码，无收益"]
    return ["只在 x86 测了：单并发略慢、四并发略快", "算改代码，数据不足"]


rows = []
for e in EXPS:
    r = ROWS[e["id"]]
    ks = [x["kred"] for x in r if "kred" in x]
    is_ = [x["ired"] for x in r if "ired" in x]
    rr = [(x["r0"], x["r1"]) for x in r if "r0" in x]
    nm = {"pgo": "重编 Python 解释器", "gdn": "线性注意力层：块数在主机上算", "track": "线性注意力层：复用跟踪行",
          "w8a8": "8 位量化层：两次调用并成一次", "tsv": "解释器加鲲鹏专属编译参数", "width": "全注意力层：块表宽度用主机长度"}[e["id"]]
    kind = {"pgo": "只改编译选项", "gdn": "改 SGLang 代码", "track": "改 SGLang 代码", "w8a8": "改 SGLang 代码，另加一个 C++ 扩展",
            "tsv": "只改编译选项", "width": "改 SGLang 代码"}[e["id"]]
    ratio = f"{min(a for a, _ in rr):.2f}～{max(a for a, _ in rr):.2f} 倍 → {min(b for _, b in rr):.2f}～{max(b for _, b in rr):.2f} 倍" if rr else "—"
    ok = ""
    if ks or is_:
        ok = "一致" if all([x["ok_k"] for x in r if "ok_k" in x] + [x["ok_i"] for x in r if "ok_i" in x]) else "有不同"
        if all("cross" in x for x in r):
            ok += "（跨机也一致）" if all(x["cross"] for x in r) else "（跨机有不同）"
    rows.append([f"<b>{nm}</b><br><a href='#{e['id']}'>详见第 {SEC[e['id']]} 节</a>",
                 kind, "是" if e["code"] else "<b>否</b>",
                 rng(ks) if ks else "没测", rng(is_) if is_ else "没测", ratio, ok, verdict(e)[0], f"<b>{verdict(e)[1]}</b>"])
rows.append(["<b>处理输入分段图</b><br><a href='#graph'>详见第 11 节</a>", "只改启动参数", "<b>否</b>",
             f"{grng('kunpeng', 1)}（单并发）<br>{grng('kunpeng', 4)}（四并发）", f"{grng('intel', 1)}<br>{grng('intel', 4)}",
             f"{gmed('kunpeng', 'base', 1) / gmed('intel', 'base', 1):.2f} → {gmed('kunpeng', 'graph', 1) / gmed('intel', 'graph', 1):.2f} 倍", "一致（跨机也一致）",
             "鲲鹏降四成，x86 降一成左右，倍数都缩小", "<b>没改代码：不算贡献，记为部署措施</b>"])
A(tw(["做了什么", "改了什么", "算改代码吗", "鲲鹏首字延迟降了多少", "x86 首字延迟降了多少", "鲲鹏 ÷ x86 倍数<br>原版 → 改后", "输出", "现象", "判定"], rows))
A('<p class="note">“降了多少”是正数表示更快，范围取各对、各并发（最多 4 档）的最小和最大值。8 位量化那项的 x86 数据来自不可靠的最早一轮。' + V + '</p>')


def exp_table(i):
    out = []
    for r in ROWS[i]:
        k = f'{r["kb"]["ttft"]:.1f} → {r["kc"]["ttft"]:.1f} ms' if "kb" in r else "没测"
        kr = ("<b>" + span(r["kred"], 2) + "</b>") if "kred" in r and r["kred"] >= 4 else (span(r["kred"], 2) if "kred" in r else "—")
        x = f'{r["ib"]["ttft"]:.1f} → {r["ic"]["ttft"]:.1f} ms' if "ib" in r else "没测"
        xr = span(r["ired"], 2) if "ired" in r else "—"
        ratio = f'{r["r0"]:.2f} → {r["r1"]:.2f} 倍' if "r0" in r else "—"
        ok = "、".join([s_ for s_ in (
            f'鲲鹏{"一致" if r["ok_k"] else "有不同"}' if "ok_k" in r else "",
            f'x86{"一致" if r["ok_i"] else "有不同"}' if "ok_i" in r else "",
            "跨机一致" if r.get("cross") else ("跨机有不同" if "cross" in r else "")) if s_])
        out.append([f'{r["label"]} · {"单并发" if r["c"] == 1 else "四并发"}', k, kr, x, xr, ratio, ok])
    return tw(["轮次", "鲲鹏首字延迟<br>原版 → 改后", "鲲鹏降了多少<br>（正数 = 更快）", "x86 首字延迟<br>原版 → 改后", "x86 降了多少<br>（正数 = 更快）", "鲲鹏 ÷ x86", "输出是否一致"], out)


# ---- 5 PGO
A('<h2 id="pgo">5. 重编 Python 解释器（打开自带的优化选项）</h2>')
A(f'<p><b>做了什么：</b>拿 CPython 3.11.15 的源码，加上它自带的两个选项 <code>--enable-optimizations</code>（按运行数据优化，并顺带解除符号插入）和 '
  '<code>--with-lto</code>（跨文件合并）重新编译，装在独立目录。解释器的源码没有改动。两台机器各编了一个。' + V + '</p>')
A(pairbars("重编解释器：首字延迟（鲲鹏 4 档 + x86 4 档）", bars("pgo", "k") + bars("pgo", "i"),
    "灰色是原版，绿色是重编后变快，红色是变慢。x86 用的是重测的数据。"))
A(exp_table("pgo"))
A('<ul class="tight">'
  f'<li><b>结果：</b>鲲鹏 4 档降 {rng(pgo_k, 2)}，x86 降 {rng(pgo_i, 2)}；每一档都是鲲鹏降得更多，鲲鹏 ÷ x86 的倍数 4 档都缩小了。'
  f'每一档都是鲲鹏降得更多。{V}</li>'
  '<li><b>算不算贡献：</b>不算。没有改任何源码，只是把现成的编译开关打开，和改启动参数是同一类。'
  '它是这一轮里效果最大、最稳定的手段，建议作为部署措施记录。' + V + '</li>'
  f'<li><b>和卡的关系：</b>处理输入一步的记录里，鲲鹏原版两次记录是 {trace(K + "/1-base")["duration_us"] / 1000:.0f} ms 和 {trace(K + "/4-base")["duration_us"] / 1000:.0f} ms，重编后 '
  f'{trace(K + "/2-pgo")["duration_us"] / 1000:.0f} ms 和 {trace(K + "/3-pgo")["duration_us"] / 1000:.0f} ms，发往卡的调用次数和种类没有变。'
  '说明快出来的是主机自己的执行时间。各只有一次记录。' + E_ + '</li>'
  '<li><b>还没做：</b>原计划“用推理负载做训练集”这一步没有做，现在用的是 CPython 自带的测试集。即使做了，也仍然属于改构建配置。' + Q + '</li>'
  '</ul>')
A(code("tests/build_cpython_pgo.sh", "重编解释器用的脚本（原样）"))

# ---- 6 GDN
A('<h2 id="gdn">6. 线性注意力层：要分几块，改在主机上直接算</h2>')
A('<div class="callout"><b>问题：</b>处理输入时，线性注意力层（27B 里有 48 层）每一层都要先知道“这一批一共要分几块”，才能分配中间结果。'
  '原来的做法是在卡上生成一张“第几块属于第几个请求”的表，再数这张表有几行。数行数本身很便宜，但生成表、把表放到卡上这一串操作要主机来做。'
  '调度器手里其实已经有每个请求这次新来了多少个词，块数可以直接在主机上算：每个词数除以 64 向上取整，再加起来。' + V + '</div>')
A('<p><b>改了什么：</b>只改了 SGLang 的一个文件（<code>ascend_gdn_backend.py</code>）。每批请求准备元数据时顺手算一次块数，存下来；'
  '48 层里原来“生成表、再数行数”的那两行，改成直接用存下来的数。遇到不属于普通处理输入的批次（解码、投机解码、带填充等），或者主机上的词数对不上，就回到原来的做法。</p>')
A(code("patches/gdn-prefill-host-length.patch", "补丁（原样，去掉了 index 行）"))
rows = []
for name in ("fresh", "reuse", "cpu_count"):
    nm = {"fresh": "原做法（每次新建那张表）", "reuse": "原做法（表已经建好，直接复用）", "cpu_count": "改后：用主机上的词数直接算"}[name]
    rows.append([nm] + [f'{GM[h][(L, name)]:.2f}' for L in LENS[:3] for h in ("x86", "鲲鹏")] + [f'{GM["x86"][(LENS[3], name)]:.2f}', f'{GM["鲲鹏"][(LENS[3], name)]:.2f}'])
LN = {LENS[0]: "1 条 × 64 词", LENS[1]: "3 条：1、64、65 词", LENS[2]: "3 条：0、63、129 词", LENS[3]: "8 条 × 512 词"}
A(tw(["算块数的办法"] + [f"{LN[l]}<br>{h}" for l in LENS for h in ("x86", "鲲鹏")], rows))
A('<p class="note">单位：微秒 / 次，每台机器独立跑 3 次、每次 200 回合，取三轮中位数。只测主机这一段，没有真的让卡算。' + V + ' 原始记录：<code>gdn-paired-intel.txt</code>、<code>gdn-paired-kunpeng.txt</code>。</p>')
d_i, d_k = two_num("gdn-layer-device-intel.txt", ""), two_num("gdn-layer-device-kunpeng.txt", "")
s_i, s_k = two_num("gdn-split-sync-intel.txt", "total"), two_num("gdn-split-sync-kunpeng.txt", "total")
A(tw(["更接近真实情况的测法（48 层合计）", "x86 原做法 → 改后", "鲲鹏原做法 → 改后"], [
    ["边界表放在卡上，每层都要它", f"{d_i[0]:.0f} → {d_i[1]:.0f} 微秒（降 {red(*d_i):.1f}%）", f"{d_k[0]:.0f} → {d_k[1]:.0f} 微秒（降 {red(*d_k):.1f}%）"],
    ["每批先在主机上算一次，后面 47 层直接用", f"{s_i[0]:.0f} → {s_i[1]:.0f} 微秒", f"{s_k[0]:.0f} → {s_k[1]:.0f} 微秒"],
]))
A(pairbars("线性注意力块数：首字延迟（鲲鹏 4 档 + x86 重测 4 档）", bars("gdn", "k") + bars("gdn", "i")))
A(exp_table("gdn"))
A('<ul class="tight">'
  f'<li><b>结果：</b>鲲鹏 4 档都快了，降 {rng(gdn_k, 2)}；x86 降 {rng(gdn_i, 2)}，基本没变。'
  '每档鲲鹏都降得比 x86 多，倍数 4 档都缩小了，但缩得不多。两端、原版和改后的输出逐条一致。' + V + '</li>'
  f'<li><b>降幅对不上：</b>上表里鲲鹏每次省 {GM["鲲鹏"][("64", "reuse")] - GM["鲲鹏"][("64", "cpu_count")]:.0f} 微秒（表已经建好）到 {GM["鲲鹏"][("64", "fresh")] - GM["鲲鹏"][("64", "cpu_count")]:.0f} 微秒（表要新建）；按更接近真实情况的两种测法，48 层合计只省 '
  f'{d_k[0] - d_k[1]:.0f}～{s_k[0] - s_k[1]:.0f} 微秒，也就是不到 1.5 毫秒。'
  f'服务记录里的变化也很小：向卡要数的调用从 {trace(K + "/6-base")["ranges"]["aten::item"]["count"]} 次减到 {trace(K + "/5-gdn")["ranges"]["aten::item"]["count"]} 次，少了 1 次拼接和 2 次生成序列。'
  f'而服务首字延迟降了 {min(r["kb"]["ttft"] - r["kc"]["ttft"] for r in g):.1f}～{max(r["kb"]["ttft"] - r["kc"]["ttft"] for r in g):.1f} 毫秒，比这一项本身能省的多得多。' + V + E_ + '</li>'
  f'<li><b>所以更可能是什么：</b>鲲鹏上同样是原版的启动，单并发：{vary("鲲鹏", 1)}；四并发：{vary("鲲鹏", 4)}。'
  f'四档里有 {sum(v < 3 for v in gdn_k)} 档的降幅在 3% 以内，和启动之间的波动差不多大，分不清是真的变快还是波动。' + E_ + '</li>'
  '<li><b>判定：</b>是代码改动，输出一致。鲲鹏 4 档都下降，每一档都降得比 x86 多，x86 上基本不变，属于只对鲲鹏起作用的改动，按口径方向符合。'
  '但降幅落在鲲鹏两次启动之间的波动范围内，而且比这一项本身能省的时间大得多，所以还不能当作已经确认的收益。'
  '要确认需要多跑几对，并在每轮里同时记录这一项实际省了多少。' + Q + '</li>'
  '<li><b>社区里有没有人做过：</b>这一项还没有查。' + Q + '</li>'
  '</ul>')

# ---- 7 track
A('<h2 id="track">7. 线性注意力层：要更新状态的行号，复用已经算好的结果</h2>')
A('<div class="callout"><b>问题：</b>处理输入时，SGLang 要挑出“哪些请求需要更新线性注意力的状态”。调度器已经从主机上的数据里挑好了这些行。'
  '但昇腾后端没有用这个结果，而是拿一张卡上的标记表再找一遍“哪些位置被标记了”。这一步在鲲鹏上要让主机停下来等卡，一次约 12 毫秒。' + V + '</div>')
A('<p><b>改了什么：</b>同样只改 <code>ascend_gdn_backend.py</code> 里的 3 行：优先用已经算好的行号，拿不到时才回到原来的做法。</p>')
A(code("patches/gdn-prefill-track-rows.patch", "补丁（原样，去掉了 index 行）"))
def rc(s_, key):
    r = s_["ranges"].get(key)
    return f"{r['count']} 次 / {r['sum_us'] / 1000:.1f} ms" if r else "0 次"


rows = []
for nm, run in (("鲲鹏 原版（正序）", KT + "/1-base"), ("鲲鹏 改后（正序）", KT + "/2-gdn_track"),
                ("鲲鹏 原版（逆序）", KT + "/4-base"), ("鲲鹏 改后（逆序）", KT + "/3-gdn_track")):
    s_ = trace(run)
    rows.append([nm, f'{s_["duration_us"] / 1000:.1f} ms', rc(s_, "aten::nonzero"), rc(s_, "aten::item"), rc(s_, "npu::chunk_gated_delta_rule")])
for nm, tn in (("x86 原版", "intel-27b-pytorch-cpu-trace"), ("x86 改后", "intel-27b-gdn-track-cpu-trace")):
    s_ = step_summary(tn)
    rows.append([nm, f'{s_["duration_us"] / 1000:.1f} ms', rc(s_, "aten::nonzero"), rc(s_, "aten::item"), rc(s_, "npu::chunk_gated_delta_rule")])
A(tw(["记录（每个版本各一次，同一个 257 词请求）", "处理输入一步", "“找被标记的位置”（去掉的那一次）", "向卡要一个数", "线性注意力主算子"], rows))
A(pairbars("复用跟踪行：首字延迟（鲲鹏 4 档 + x86 4 档）", bars("track", "k") + bars("track", "i")))
A(exp_table("track"))
A('<ul class="tight">'
  f'<li><b>记录里看到的变化：</b>改后两端都少了一次“找被标记的位置”（鲲鹏原版这一步约 {trace(KT + "/1-base")["ranges"]["aten::nonzero"]["sum_us"] / 1000:.1f} ms），'
  f'但处理输入一步的总时长没有稳定下降：鲲鹏正序从 {trace(KT + "/1-base")["duration_us"] / 1000:.1f} 降到 {trace(KT + "/2-gdn_track")["duration_us"] / 1000:.1f} ms，'
  f'逆序反而从 {trace(KT + "/4-base")["duration_us"] / 1000:.1f} 升到 {trace(KT + "/3-gdn_track")["duration_us"] / 1000:.1f} ms。{V}</li>'
  f'<li><b>服务结果：</b>鲲鹏 3 档变快、1 档变慢（{rng(tr_k, 2)}，负数是变慢）；x86 4 档都变快（{rng(tr_i, 2)}）。'
  f'4 档里有 {sum(x["ired"] > x["kred"] for x in t)} 档 x86 降得比鲲鹏多，{sum(x["r1"] > x["r0"] for x in t)} 档倍数反而变大。输出全部一致。{V}</li>'
  '<li><b>判定：</b>是代码改动，输出正确；但鲲鹏 4 档里有 2 档是 x86 降得更多，另有 1 档鲲鹏变慢，也就是鲲鹏没有比 x86 多受益，不符合口径。'
  '这一步省下来的时间可能被同一步里别的等待盖住了（同一步里还有 90 次向卡要数，合计约 19 ms），原因没有查。' + Q + '</li>'
  '<li><b>社区里有没有人做过：</b>没有查。上游主干同一处的写法相同（核对过提交 3603a5f6），另备了一份可直接用到上游的补丁，没有在上游跑过。' + Q + '</li>'
  '</ul>')

# ---- 8 width
A('<h2 id="width">8. 全注意力层：块表的宽度改用主机上已有的长度</h2>')
A('<div class="callout"><b>问题：</b>处理输入时，全注意力层要按“这批请求里最长的一个有多长”来裁剪块表。原做法是让卡算出最大长度，再取回主机，'
  '主机在这里停下来等卡。x86 的记录里，最长的一次这样的等待约 13.4 ms。调度器在主机上本来就有同一份长度。' + V + '</div>')
A('<p><b>改了什么：</b>改了 <code>ascend_attention_backend.py</code> 里的一处分支：普通处理输入的批次改用主机上的长度，其他情况照旧。</p>')
A(code("patches/ascend-prefill-host-block-width.patch", "补丁（原样，去掉了 index 行）"))
A(pairbars("块表宽度用主机长度：x86 首字延迟（鲲鹏没测）", bars("width", "i")))
A(exp_table("width"))
A(f'<ul class="tight"><li><b>结果：</b>只在 x86 上测了。单并发慢 {abs(min(wd_i)):.1f}% 和 {abs(sorted(wd_i)[1]):.1f}%，四并发快 {abs(min(wd_i, key=abs)):.1f}% 和 {abs(max(wd_i)):.1f}%。输出一致。{V}</li>'
  f'<li><b>记录里看到的变化：</b>x86 原版的记录里，处理输入一步向卡要数共 {step_summary("intel-27b-pytorch-cpu-trace")["ranges"]["aten::item"]["count"]} 次、合计 '
  f'{step_summary("intel-27b-pytorch-cpu-trace")["ranges"]["aten::item"]["sum_us"] / 1000:.1f} ms，其中最长的一次约 13.4 ms 就在这一处；改后这一处约 0.04 ms。'
  '这两个数是 Codex 当时从记录里读出来的，这次重写没有重新定位，只复核了合计值。' + E_ + '</li>'
  '<li><b>判定：</b>是代码改动；鲲鹏没有数据，x86 上没有收益，目前没有继续的价值。' + Q + '</li>'
  '<li><b>社区里有没有人做过：</b>没有查。' + Q + '</li></ul>')

# ---- 9 w8a8
A('<h2 id="w8a8">9. 8 位量化层：把两次调用并成一次 C++ 调用</h2>')
A('<div class="callout"><b>问题：</b>27B 每个量化层要做两件事：把输入转成 8 位，再做 8 位矩阵乘。原来是 Python 里分别调用两次算子，每次都要经过 PyTorch 的参数检查。'
  '改法是写一个很小的 C++ 扩展，在 C++ 里连续发起这两次调用，Python 只调用一次。' + V + '</div>')
A('<p><b>改了什么：</b>SGLang 的量化线性层（<code>apply</code> 函数）加了一个分支，条件满足时改调 C++ 扩展；另有一个 C++ 扩展 <code>fastcall_real</code>。'
  '扩展的源码已从服务器取回，存在 <code>patches/w8a8-fastcall.cpp.txt</code>。' + V + '</p>')
rows = []
for tk in (1, 64, 256):
    rows.append([f"{tk} 个词"] + [f'{FZ[h][tk]["generic"]:.1f} → {FZ[h][tk]["native"]:.1f}（降 {red(FZ[h][tk]["generic"], FZ[h][tk]["native"]):.1f}%）' for h in ("鲲鹏", "x86")])
A(tw(["单层（5120 × 5120，权重格式和 27B 相同）", "鲲鹏：两次调用 → 一次调用（微秒）", "x86：两次调用 → 一次调用（微秒）"], rows))
A('<p class="note">主机发出调用所用的时间，100 次的中位数。结果和原做法逐个数字相同。' + V + '</p>')
A(pairbars("量化层合并调用：鲲鹏首字延迟（x86 不可靠，未画）", bars("w8a8", "k")))
A(exp_table("w8a8"))
A(f'<ul class="tight"><li><b>结果：</b>单独测一层，鲲鹏快约 {red(FZ["鲲鹏"][64]["generic"], FZ["鲲鹏"][64]["native"]):.0f}%，x86 快约 {red(FZ["x86"][64]["generic"], FZ["x86"][64]["native"]):.0f}%。'
  f'但放进整个服务后，鲲鹏 4 档里 {sum(v < 0 for v in w_k)} 档变慢（最慢一档慢 {abs(min(w_k)):.1f}%），只有四并发正序一档基本持平。输出一致。{V}</li>' 
  f'<li><b>为什么单独快、整体慢：</b>没有查清。服务里的记录显示，改后这两类算子在主机上的用时没有变短'
  f'（“输入转 8 位”304 次合计 {trace(K + "/6-base")["ranges"]["npu::npu_dynamic_quant"]["sum_us"] / 1000:.1f} ms → {trace(K + "/7-w8a8")["ranges"]["npu::npu_dynamic_quant"]["sum_us"] / 1000:.1f} ms），各只有一次记录。{E_}{Q}</li>'
  '<li><b>x86 的数据：</b>只有最早那一轮（旧客户端、期间被暂停）的数据，同样显示变慢，没有重测。' + Q + '</li>'
  '<li><b>判定：</b>是代码改动（而且下沉到了 C++），但结果是负的。这一版做法不应该采用。' + V + '</li>'
  '<li><b>社区里有没有人做过：</b>没有查。vLLM 那条线上类似的“C++ 直接调用”原型也没有查到重合的 PR，但那次检索不完整。' + Q + '</li></ul>')
A(code("patches/w8a8-native-dispatch-experiment.patch", "SGLang 一侧的补丁（原样，去掉了 index 行）"))

# ---- 量化层多级流水线
QN = {"kunpeng": "鲲鹏", "intel": "x86"}
A('<h2 id="pipe">10. 量化层多级流水线：卡在等哪一级</h2>')
A('<div class="callout"><b>问题：</b>处理输入时，27B 的 304 个量化层每个都要主机发两次调用：先把输入转成 8 位，再做 8 位矩阵乘。'
  '这一节把每次调用拆成主机两条线程和卡上的几个环节，看卡的空档出在哪个环节。'
  '<br><b>做法：</b>只读已有的主机和卡联合记录（同一个 257 词请求，两端各一份），不占卡。抓记录时两端都开着性能记录，开销条件相同。' + V + '</div>')

A('<h3>10.1 每次调用，主机的时间花在哪</h3>')
rows = []
for op, nm in (("quant", "输入转 8 位"), ("matmul", "8 位矩阵乘")):
    parts = (("s1_enter", "主线程进入算子库之前（Python 调用、参数检查、准备输出）"), ("s2_workspace_size", "算子库入口（按形状选实现、算工作空间大小）"),
             ("s5_enqueue", "主线程把这次调用交给另一条线程"), ("main_total", "主线程这次调用合计"), ("s9_device", "卡上执行"))
    vals = {}
    for h_ in ("kunpeng", "intel"):
        rs = QP[h_]["ops"][op]
        vals[h_] = {k: median(r[k] for r in rs) for k, _ in parts}
        vals[h_]["alloc"] = median(sum(v for n, v in r["children"].items() if "empty" in n) for r in rs)
        vals[h_]["thread"] = median(r["s6_dequeue"] + r["s7_launch_thread_body"] for r in rs)
    for label, a_, b_ in ([(f"{nm}：{lbl}", vals["kunpeng"][k], vals["intel"][k]) for k, lbl in parts[:1]]
                          + [(f"　其中：给输出结果和工作空间申请内存", vals["kunpeng"]["alloc"], vals["intel"]["alloc"])]
                          + [(f"{nm}：{lbl}", vals["kunpeng"][k], vals["intel"][k]) for k, lbl in parts[1:3]]
                          + [(f"{nm}：{lbl}", vals["kunpeng"][k], vals["intel"][k]) for k, lbl in parts[3:4]]
                          + [(f"{nm}：另一条线程（取出这次调用、组装参数、启动内核）", vals["kunpeng"]["thread"], vals["intel"]["thread"])]):
        rows.append([label, f"{a_:.1f}", f"{b_:.1f}", f"{a_ / b_:.1f} 倍"])
A(tw(["环节（每次调用，单位微秒）", "鲲鹏", "x86", "鲲鹏是 x86 的几倍"], rows))
A('<p class="note">304 次的中位数，单位微秒。主线程和另一条线程同时工作，谁慢谁限制速度。' + V + '</p>')
A('<ul class="tight">'
  f'<li><b>限制在主线程：</b>鲲鹏上主线程每次调用 {median(r["main_total"] for r in QP["kunpeng"]["ops"]["quant"]):.0f}～{median(r["main_total"] for r in QP["kunpeng"]["ops"]["matmul"]):.0f} 微秒，'
  f'比另一条线程的 {median(r["s6_dequeue"] + r["s7_launch_thread_body"] for r in QP["kunpeng"]["ops"]["quant"]):.0f}～'
  f'{median(r["s6_dequeue"] + r["s7_launch_thread_body"] for r in QP["kunpeng"]["ops"]["matmul"]):.0f} 微秒慢，所以要先降主线程。'
  f'x86 上主线程只要 {median(r["main_total"] for r in QP["intel"]["ops"]["quant"]):.0f}～{median(r["main_total"] for r in QP["intel"]["ops"]["matmul"]):.0f} 微秒。{V}</li>'
  f'<li><b>最大的一级是“进入算子库之前”：</b>鲲鹏 {median(r["s1_enter"] for r in QP["kunpeng"]["ops"]["quant"]):.0f}～{median(r["s1_enter"] for r in QP["kunpeng"]["ops"]["matmul"]):.0f} 微秒，'
  f'x86 {median(r["s1_enter"] for r in QP["intel"]["ops"]["quant"]):.0f}～{median(r["s1_enter"] for r in QP["intel"]["ops"]["matmul"]):.0f} 微秒。这一段是 PyTorch 自己的分发过程，记录里没有更细的划分。{V}</li>'
  '<li><b>和词数无关：</b>不开性能记录时，一层两次调用鲲鹏 84.2 微秒、x86 17.8 微秒；输入是 1、64、256、1024 个词时都是这个数。也就是说这是每次调用的固定开销，不是在算什么。'
  f'304 层合计鲲鹏 {(QP["kunpeng"]["step"]["quant"]["main_total"]["sum_us"] + QP["kunpeng"]["step"]["matmul"]["main_total"]["sum_us"]) / 1000:.1f} ms、'
  f'x86 {(QP["intel"]["step"]["quant"]["main_total"]["sum_us"] + QP["intel"]["step"]["matmul"]["main_total"]["sum_us"]) / 1000:.1f} ms。{V}</li>'
  f'<li><b>卡上的时间两端相同：</b>输入转 8 位约 {QP["kunpeng"]["step"]["quant"]["s9_device"]["median_us"]:.0f} 微秒、矩阵乘约 {QP["kunpeng"]["step"]["matmul"]["s9_device"]["median_us"]:.0f} 微秒，两端一样。{V}</li>'
  '</ul>')

A('<h3>10.2 卡的空档在哪里</h3>')
st_k, st_i = QP["kunpeng"]["step"]["step_us"], QP["intel"]["step"]["step_us"]
fwd_k = sum(r["wall_us"] for r in QP["kunpeng"]["regions"].values())
fwd_i = sum(r["wall_us"] for r in QP["intel"]["regions"].values())
A('<div class="grid">')
for h_ in ("kunpeng", "intel"):
    rg = QP[h_]["regions"]
    A(pie([("带注意力的层（64 段）", rg["attention"]["wall_us"] / 1000, PAL[0]), ("只有矩阵乘的层（240 段）", rg["matmul"]["wall_us"] / 1000, PAL[1]),
           ("模型前向以外的部分", (QP[h_]["step"]["step_us"] - rg["attention"]["wall_us"] - rg["matmul"]["wall_us"]) / 1000, PAL[5])],
          f"{QN[h_]}：处理输入一步 {QP[h_]['step']['step_us'] / 1000:.1f} ms，主机的时间花在哪"))
A('</div>')
A(tw(["主机走过的时间", "段数", "这些段里卡要算多久<br>鲲鹏 / x86", "鲲鹏主机用了多久", "x86 主机用了多久", "两端相差"], [
    ["带注意力的层"] + [str(QP["kunpeng"]["regions"]["attention"]["spans"])] +
    [f"{sum(QP['kunpeng']['spans'][l]['device_busy_us'] for l in QP['kunpeng']['regions']['attention']['layers']) / 1000:.1f} / "
     f"{sum(QP['intel']['spans'][l]['device_busy_us'] for l in QP['intel']['regions']['attention']['layers']) / 1000:.1f} ms"] +
    [f"{QP[h]['regions']['attention']['wall_us'] / 1000:.1f} ms" for h in ("kunpeng", "intel")] +
    [f"{(QP['kunpeng']['regions']['attention']['wall_us'] - QP['intel']['regions']['attention']['wall_us']) / 1000:.1f} ms"],
    ["只有矩阵乘的层"] + [str(QP["kunpeng"]["regions"]["matmul"]["spans"])] +
    [f"{sum(QP['kunpeng']['spans'][l]['device_busy_us'] for l in QP['kunpeng']['regions']['matmul']['layers']) / 1000:.1f} / "
     f"{sum(QP['intel']['spans'][l]['device_busy_us'] for l in QP['intel']['regions']['matmul']['layers']) / 1000:.1f} ms"] +
    [f"{QP[h]['regions']['matmul']['wall_us'] / 1000:.1f} ms" for h in ("kunpeng", "intel")] +
    [f"{(QP['kunpeng']['regions']['matmul']['wall_us'] - QP['intel']['regions']['matmul']['wall_us']) / 1000:.1f} ms"],
    ["模型前向合计", "304", f"{sum(r['device_busy_us'] for r in QP['kunpeng']['spans'].values()) / 1000:.1f} / {sum(r['device_busy_us'] for r in QP['intel']['spans'].values()) / 1000:.1f} ms",
     f"{fwd_k / 1000:.1f} ms", f"{fwd_i / 1000:.1f} ms", f"{(fwd_k - fwd_i) / 1000:.1f} ms"],
    ["这一步其余部分（模型前向以外）", "—", "—", f"{(st_k - fwd_k) / 1000:.1f} ms", f"{(st_i - fwd_i) / 1000:.1f} ms", f"{(st_k - fwd_k - st_i + fwd_i) / 1000:.1f} ms"],
    ["整步", "", "", f"{st_k / 1000:.1f} ms", f"{st_i / 1000:.1f} ms", f"{(st_k - st_i) / 1000:.1f} ms"],
]))
A('<p class="note">一段指从这一层的量化内核开始到下一层的量化内核开始。一段里出现注意力主算子，就算“带注意力的层”。主机时间按主机自己的时间线统计，'
  '“卡要算多久”按卡的时间线统计。x86 上主机比卡领先，所以“卡要算多久”在两类段之间的分法和主机时间对不上，看合计即可。' + V + '</p>')
idle_k = sum(r["device_idle_us"] for r in QP["kunpeng"]["spans"].values())
idle_i = sum(r["device_idle_us"] for r in QP["intel"]["spans"].values())
n_k = sum(1 for r in QP["kunpeng"]["spans"].values() if r["device_idle_us"] > 0.1 * r["wall_us"])
nx = [l for l, r in QP["intel"]["spans"].items() if r["device_idle_us"] <= 0.1 * r["wall_us"]]
nx_k = sum(1 for l in nx if QP["kunpeng"]["spans"][l]["device_idle_us"] > 0.1 * QP["kunpeng"]["spans"][l]["wall_us"])
item_k = QP["kunpeng"]["regions"]["attention"]["ops"]["aten::item"]["sum_us"] / 1000
item_i = QP["intel"]["regions"]["attention"]["ops"]["aten::item"]["sum_us"] / 1000
A('<ul class="tight">'
  f'<li><b>空档有多大：</b>模型前向里，鲲鹏卡空等 {idle_k / 1000:.0f} ms，x86 只空 {idle_i / 1000:.0f} ms。整步两端相差 {(st_k - st_i) / 1000:.0f} ms，其中 '
  f'{(QP["kunpeng"]["regions"]["attention"]["wall_us"] - QP["intel"]["regions"]["attention"]["wall_us"]) / 1000:.0f} ms（约三分之二）在带注意力的层，'
  f'{(QP["kunpeng"]["regions"]["matmul"]["wall_us"] - QP["intel"]["regions"]["matmul"]["wall_us"]) / 1000:.0f} ms（约三分之一）在只有矩阵乘的层。{V}</li>'
  f'<li><b>带注意力的层（64 层）：</b>卡只需要算 {sum(QP["kunpeng"]["spans"][l]["device_busy_us"] for l in QP["kunpeng"]["regions"]["attention"]["layers"]) / 1000:.0f} ms，'
  f'鲲鹏主机却用了 {QP["kunpeng"]["regions"]["attention"]["wall_us"] / 1000:.0f} ms；x86 主机用 {QP["intel"]["regions"]["attention"]["wall_us"] / 1000:.0f} ms，其中 {item_i:.0f} ms 是在等卡把结果算出来。{V}</li>'
  f'<li><b>只有矩阵乘的层（240 层）：</b>x86 主机 {QP["intel"]["regions"]["matmul"]["wall_us"] / 1000:.0f} ms 就把任务发完了，卡要算 '
  f'{sum(QP["intel"]["spans"][l]["device_busy_us"] for l in QP["intel"]["regions"]["matmul"]["layers"]) / 1000:.0f} ms，卡不用等主机；'
  f'鲲鹏主机要 {QP["kunpeng"]["regions"]["matmul"]["wall_us"] / 1000:.0f} ms，卡有差不多一半时间空着。{V}</li>'
  f'<li><b>每一层都是卡在等主机：</b>鲲鹏 304 段里有 {n_k} 段卡空等超过一成；x86 上卡基本不空的 {len(nx)} 段，在鲲鹏上有 {nx_k} 段空等超过一成。'
  f'鲲鹏上主机向卡要数的 {QP["kunpeng"]["regions"]["attention"]["ops"]["aten::item"]["count"]} 次调用合计只有 {item_k:.1f} ms，没有出现长时间等卡的情况。'
  '也就是说鲲鹏上没有“卡是瓶颈、主机有空闲”的地方。' + V + '</li>'
  '</ul>')

A('<h3>10.3 主机在这两类层里做什么</h3>')
VIEW = {"aten::reshape", "aten::view", "aten::select", "aten::slice", "aten::squeeze", "aten::movedim", "aten::unsqueeze", "aten::alias", "aten::flatten", "aten::split_with_sizes"}
NM = [("aten::index_put_", "按位置往缓存里写"), ("LayerNormFn", "归一化"), ("npu::chunk_gated_delta_rule", "线性注意力主算子"),
      ("aten::index", "按编号取数据"), ("aten::contiguous", "把数据整理成连续存放"), ("npu::causal_conv1d", "注意力里的卷积"),
      ("aten::scaled_dot_product_attention", "全注意力"), ("aten::item", "向卡要一个数（主机要等卡）")]
ok_, oi_ = QP["kunpeng"]["regions"]["attention"]["ops"], QP["intel"]["regions"]["attention"]["ops"]
rows = []
for key, nm in NM + [("view", "改形状、切片、换轴（不搬数据）")]:
    if key == "view":
        k_ = [sum(o["sum_us"] for n, o in ok_.items() if n in VIEW), sum(o["count"] for n, o in ok_.items() if n in VIEW)]
        i_ = sum(o["sum_us"] for n, o in oi_.items() if n in VIEW)
    else:
        k_ = [ok_[key]["sum_us"], ok_[key]["count"]]
        i_ = oi_[key]["sum_us"]
    rows.append([nm, str(k_[1]), f"{k_[0] / 1000:.1f}", f"{i_ / 1000:.1f}", "—" if key == "aten::item" else f"{k_[0] / i_:.1f} 倍"])
shown = {k for k, _ in NM}
kc = sum(o["sum_us"] for n, o in ok_.items() if n not in shown)
ic = sum(o["sum_us"] for n, o in oi_.items() if n not in shown)
rows.append(["其余算子", "", f"{kc / 1000:.1f}", f"{ic / 1000:.1f}", f"{kc / ic:.1f} 倍"])
cov_k, cov_i = sum(o["sum_us"] for o in ok_.values()), sum(o["sum_us"] for o in oi_.values())
rows.append(["算子之间，框架自己的代码（没有算子记录）", "", f"{(QP['kunpeng']['regions']['attention']['wall_us'] - cov_k) / 1000:.1f}",
             f"{(QP['intel']['regions']['attention']['wall_us'] - cov_i) / 1000:.1f}", f"{(QP['kunpeng']['regions']['attention']['wall_us'] - cov_k) / (QP['intel']['regions']['attention']['wall_us'] - cov_i):.1f} 倍"])
rows.append(["合计", "", f"{QP['kunpeng']['regions']['attention']['wall_us'] / 1000:.1f}", f"{QP['intel']['regions']['attention']['wall_us'] / 1000:.1f}",
             f"{QP['kunpeng']['regions']['attention']['wall_us'] / QP['intel']['regions']['attention']['wall_us']:.1f} 倍"])
A(tw(["带注意力的 64 层合计：主机在做什么", "调用次数（两端相同）", "鲲鹏", "x86", "鲲鹏是 x86 的几倍"], rows))
A('<p class="note">单位毫秒。一个算子的时间包含它里面的子算子，所以各行的和比合计大。' + V + '</p>')
mk, mi = QP["kunpeng"]["regions"]["matmul"], QP["intel"]["regions"]["matmul"]
pair_k = (mk["ops"]["npu::npu_quant_matmul"]["sum_us"] + mk["ops"]["npu::npu_dynamic_quant"]["sum_us"]) / 1000
pair_i = (mi["ops"]["npu::npu_quant_matmul"]["sum_us"] + mi["ops"]["npu::npu_dynamic_quant"]["sum_us"]) / 1000
act_k = mk["ops"]["npu::npu_add_rms_norm"]["sum_us"] / 1000 + mk["ops"]["npu::npu_swiglu"]["sum_us"] / 1000
act_i = mi["ops"]["npu::npu_add_rms_norm"]["sum_us"] / 1000 + mi["ops"]["npu::npu_swiglu"]["sum_us"] / 1000
A(tw(["只有矩阵乘的 240 层合计", "鲲鹏", "x86", "折合每层 鲲鹏 / x86"], [
    ["输入转 8 位、矩阵乘两次调用", f"{pair_k:.1f} ms", f"{pair_i:.1f} ms", f"{pair_k * 1000 / 240:.0f} / {pair_i * 1000 / 240:.0f} 微秒"],
    ["归一化、激活两个算子", f"{act_k:.1f} ms", f"{act_i:.1f} ms", f"{act_k * 1000 / 240:.0f} / {act_i * 1000 / 240:.0f} 微秒"],
    ["算子之间，框架自己的代码（没有算子记录）", f"{(mk['wall_us'] - pair_k * 1000 - act_k * 1000) / 1000:.1f} ms", f"{(mi['wall_us'] - pair_i * 1000 - act_i * 1000) / 1000:.1f} ms",
     f"{(mk['wall_us'] - pair_k * 1000 - act_k * 1000) / 240:.0f} / {(mi['wall_us'] - pair_i * 1000 - act_i * 1000) / 240:.0f} 微秒"],
    ["合计", f"{mk['wall_us'] / 1000:.1f} ms", f"{mi['wall_us'] / 1000:.1f} ms", f"{mk['wall_us'] / 240:.0f} / {mi['wall_us'] / 240:.0f} 微秒"],
    ["卡实际要算的时间", f"{sum(QP['kunpeng']['spans'][l]['device_busy_us'] for l in mk['layers']) / 1000:.1f} ms", f"{sum(QP['intel']['spans'][l]['device_busy_us'] for l in mi['layers']) / 1000:.1f} ms",
     f"{sum(QP['kunpeng']['spans'][l]['device_busy_us'] for l in mk['layers']) / 240:.0f} / {sum(QP['intel']['spans'][l]['device_busy_us'] for l in mi['layers']) / 240:.0f} 微秒"],
]))
idle_pair_k = (QP["kunpeng"]["step"]["quant"]["device_idle_before"]["sum_us"] + QP["kunpeng"]["step"]["matmul"]["device_idle_before"]["sum_us"]) / 1000
idle_pair_i = (QP["intel"]["step"]["quant"]["device_idle_before"]["sum_us"] + QP["intel"]["step"]["matmul"]["device_idle_before"]["sum_us"]) / 1000
own_k = sum(QP["kunpeng"]["step"][o][p]["sum_us"] for o in ("quant", "matmul") for p in ("path_main_op", "path_queue_wait", "path_launch_thread", "path_launch_done_to_device")) / 1000
A('<ul class="tight">'
  f'<li><b>带注意力的层：</b>每层主机上约 {QP["kunpeng"]["regions"]["attention"]["wall_us"] / 64:.0f} 微秒花在算子里，另有 {(QP["kunpeng"]["regions"]["attention"]["wall_us"] - cov_k) / 64:.0f} 微秒是算子之间框架自己的代码；'
  f'x86 上分别是 {(cov_i - item_i * 1000) / 64:.0f} 和 {(QP["intel"]["regions"]["attention"]["wall_us"] - cov_i) / 64:.0f} 微秒。'
  f'算子里最费时间的是往缓存里写、归一化和线性注意力主算子；只改形状、不搬数据的调用有 {sum(o["count"] for n, o in ok_.items() if n in VIEW)} 次，鲲鹏上用了 '
  f'{sum(o["sum_us"] for n, o in ok_.items() if n in VIEW) / 1000:.1f} ms。各类算子鲲鹏普遍是 x86 的 3～4 倍。{V}</li>'
  f'<li><b>只有矩阵乘的层：</b>两次调用只占鲲鹏主机时间的 {pair_k * 1000 / mk["wall_us"]:.0%}，最大的一块反而是算子之间框架自己的代码'
  f'（{(mk["wall_us"] - pair_k * 1000 - act_k * 1000) / 1000:.1f} ms，每层 {(mk["wall_us"] - pair_k * 1000 - act_k * 1000) / 240:.0f} 微秒）。'
  f'鲲鹏每层主机要 {mk["wall_us"] / 240:.0f} 微秒，卡每层只要算 {sum(QP["kunpeng"]["spans"][l]["device_busy_us"] for l in mk["layers"]) / 240:.0f} 微秒，所以卡每层都要空等。{V}</li>'
  f'<li><b>两次调用自己造成的空等：</b>量化、矩阵乘内核开始前，卡空等合计鲲鹏 {idle_pair_k:.1f} ms、x86 {idle_pair_i:.1f} ms。'
  f'其中鲲鹏约 {own_k:.1f} ms 是这两次调用自己造成的（主线程 {(QP["kunpeng"]["step"]["quant"]["path_main_op"]["sum_us"] + QP["kunpeng"]["step"]["matmul"]["path_main_op"]["sum_us"]) / 1000:.1f}、启动内核的线程 '
  f'{(QP["kunpeng"]["step"]["quant"]["path_launch_thread"]["sum_us"] + QP["kunpeng"]["step"]["matmul"]["path_launch_thread"]["sum_us"]) / 1000:.1f}、启动完到卡开始 '
  f'{(QP["kunpeng"]["step"]["quant"]["path_launch_done_to_device"]["sum_us"] + QP["kunpeng"]["step"]["matmul"]["path_launch_done_to_device"]["sum_us"]) / 1000:.1f}），'
  f'其余约 {idle_pair_k - own_k:.1f} ms 是同一层里排在前面的其他主机工作。这只覆盖矩阵乘内核前的空等；注意力部分的大空档不在这个数里。{V}</li>'
  '</ul>')

A('<h3>10.4 怎么减少空档，哪种办法对鲲鹏更有用</h3>')
mm_k = sum(QP["kunpeng"]["spans"][l]["device_busy_us"] for l in mk["layers"]) / 1000
q_k, q_i = QP["kunpeng"]["step"]["quant"], QP["intel"]["step"]["quant"]
two_k = (q_k["main_total"]["sum_us"] + QP["kunpeng"]["step"]["matmul"]["main_total"]["sum_us"]) / 1000
two_i = (q_i["main_total"]["sum_us"] + QP["intel"]["step"]["matmul"]["main_total"]["sum_us"]) / 1000
fwd_gap_a = (QP["kunpeng"]["regions"]["attention"]["wall_us"] - QP["intel"]["regions"]["attention"]["wall_us"]) / 1000
view_k = sum(o["sum_us"] for n, o in ok_.items() if n in VIEW) / 1000
A(tw(["办法", "改哪一层", "鲲鹏最多能省多少", "x86 能省多少", "现在的证据"], [
    ["把一段算子录成图，以后一次重放",
     "SGLang 的图模式（框架代码）；录图、重放的接口在 torch_npu",
     f"只有矩阵乘的层里卡空等 {mk['wall_us'] / 1000 - mm_k:.0f} ms，这是这类层的上限；注意力层里能录进图的部分另算。" + E_,
     f"卡一共只空 {idle_i / 1000:.0f} ms，最多也就这么多（约 {idle_i / st_i:.0%}）。" + E_,
     "单层实测：一层两次调用，录成图后重放一次鲲鹏 11.6 微秒（原来 84.2），x86 2.8 微秒（原来 17.8），输出相同。" + V + " 整个服务的两端对照见 <a href='#graph'>第 11 节</a>：鲲鹏降四成，x86 降一成左右。" + V],
    ["把量化和矩阵乘合成一个算子，每层少发一次调用",
     "算子库里现成的合一算子在 910B 上不能用（见右）。要用就得自己写算子（底层代码），再在 SGLang 的量化层里接上（框架代码）",
     f"每层少一次调用，304 次合计 {q_k['main_total']['sum_us'] / 1000:.1f} ms，另外还少一层调用之间的框架代码。卡上是更快还是更慢，取决于自己写的算子。" + E_,
     f"如果卡上的时间不变，x86 基本不变；如果新算子在卡上更快，x86 也会受益。" + E_,
     "现成的合一算子 <code>npu_quant_matmul_dequant</code>，在鲲鹏机的 910B2 上单层调用直接报错：“support for Ascend910B is not implemented”。" + V
     + " x86 机的 910B2C 上同一测试没有返回结果；自己写算子、接到整个服务里都没有做。" + Q],
    ["降低每次调用的固定开销（申请内存、进入算子库之前的检查）",
     "torch_npu、PyTorch（底层代码）",
     f"两次调用合计 {two_k:.1f} ms，x86 是 {two_i:.1f} ms；最多降到 x86 的水平，也就是约 {two_k - two_i:.1f} ms。" + E_,
     "很小。x86 主机在这些层里本来就有空闲。" + E_,
     f"每次调用里进入算子库之前鲲鹏要 {median(r['s1_enter'] for r in QP['kunpeng']['ops']['quant']):.0f} 微秒，其中申请内存约 {sum(v for n, v in q_k['children_mean_us'].items() if 'empty' in n):.0f} 微秒。" + V + " 具体能降多少没有测。" + Q],
    ["减少注意力层里主机做的动作（索引、改形状、每层重复的准备工作）",
     "SGLang 的线性注意力后端（框架代码）",
     f"这类层两端相差 {fwd_gap_a:.0f} ms，是最大的一块。其中框架自己的代码 {(QP['kunpeng']['regions']['attention']['wall_us'] - cov_k) / 1000:.0f} ms，只改形状、不搬数据的调用 {view_k:.1f} ms。" + E_,
     "很小。x86 在这类层里主要是在等卡。" + E_,
     "第 6、7 节的两个补丁属于这一类，各只省了几毫秒。" + V + " 还有哪些动作可以合并或提前做，没有逐项查。" + Q],
]))
A('<ul class="tight">'
  f'<li><b>为什么这些办法对鲲鹏更有用：</b>处理输入一步里，鲲鹏的卡空着 {idle_k / st_k:.0%} 的时间，x86 只空 {idle_i / st_i:.0%}。'
  '鲲鹏上主机每省 1 ms，这一步就大约快 1 ms；x86 上主机省下的时间多数换不成速度。所以同样一项减少主机开销的改动，鲲鹏的降幅会明显大于 x86，符合第 1 节的口径。' + E_ + '</li>'
  f'<li><b>主线程降下来以后：</b>鲲鹏上另一条线程每层要用约 '
  f'{median(r["s6_dequeue"] + r["s7_launch_thread_body"] for r in QP["kunpeng"]["ops"]["quant"]) + median(r["s6_dequeue"] + r["s7_launch_thread_body"] for r in QP["kunpeng"]["ops"]["matmul"]):.0f} 微秒。'
  '主线程每层降到这个数以下后，限制会转到另一条线程，到那时还要再降它。' + E_ + '</li>'
  '<li><b>不建议的方向：把卡上的计算挪到主机。</b>鲲鹏上每一层都是卡在等主机，主机每多做一点，卡就多等一点；'
  'x86 上卡才是瓶颈，把计算挪到主机反而更可能帮到 x86。所以“用量化查表、ARM 指令让主机多算一个环节”这类改法，和口径要的方向相反。'
  '前面已经核实主机并不做量化计算（每次调用的用时和词数无关），这类改法也没有现成的落点。' + V + E_ + '</li>'
  '</ul>')
A(code("tests/analyze_quant_pipeline.py", "流水线分析脚本（原样）"))

PS = {}
for r_ in jsonl("pipeline-states.jsonl"):
    PS[r_["trace"].split("-27b")[0] + ("-graph" if "graph" in r_["trace"] else "-base")] = r_
GS = {h_: json.loads((RES / f"graph-mode-step-{h_}.jsonl").read_text()) for h_ in ("kunpeng", "intel")}


def ps_row(name, f_):
    cells = []
    for k_ in ("kunpeng-base", "intel-base", "kunpeng-graph", "intel-graph"):
        v_ = f_(PS[k_])
        cells.append(f"{v_:.1f} ms（{v_ / (PS[k_]['stages']['模型前向（合计）']['wall_us'] / 1000) * 100:.0f}%）")
    return [name] + cells


FWDK = {"host_dispatch_us": "主机在下发任务", "host_python_us": "主机在跑没有算子记录的代码", "host_blocked_us": "主机停下来等卡",
        "card_busy_us": "卡在算", "card_idle_us": "卡空着"}
GCLIM = {h_: json.loads((RES / f"graph-capture-limit-{h_}.jsonl").read_text()) for h_ in ("intel", "kunpeng")}

A('<h2 id="graph">11. 处理输入分段图：只改一个启动参数，两端各快了多少</h2>')
A('<p>分段图是 SGLang 发布版 1.0.0 自带的功能，这一节没有改任何代码。打开后，每两层注意力之间的算子'
  '（量化、矩阵乘、归一化、激活）在启动时录成图，以后一次重放；注意力本身仍然由主机逐个调用。'
  '打开的办法是在启动参数里加上 <code>--cuda-graph-backend-prefill breakable</code>。' + V + '</p>')
A('<h3>11.1 两端对照</h3>')
A('<p>27B，原版和图模式交替各启动 3 次，每次 8 批。鲲鹏绑 145～152 号核，x86 绑 1～8 号核。下表是 3 次启动的中位数。' + V + '</p>')
g_rows = []
for c_ in (1, 4):
    kb_, kg_, ib_, ig_ = gmed("kunpeng", "base", c_), gmed("kunpeng", "graph", c_), gmed("intel", "base", c_), gmed("intel", "graph", c_)
    g_rows.append(["单并发" if c_ == 1 else "四并发", f"{kb_:.1f} ms", f"{kg_:.1f} ms", "<b>" + span(red(kb_, kg_)) + "</b>",
                   f"{ib_:.1f} ms", f"{ig_:.1f} ms", "<b>" + span(red(ib_, ig_)) + "</b>",
                   f"{kb_ / ib_:.2f} → {kg_ / ig_:.2f} 倍",
                   "一致" if all(GSAME[(h_, i_, c_)] for h_ in GDIR for i_ in (1, 3, 5)) else "有不同"])
A(tw(["并发", "鲲鹏原版", "鲲鹏图模式", "鲲鹏降了多少<br>（按鲲鹏自己的基线）", "x86 原版", "x86 图模式",
      "x86 降了多少<br>（按 x86 自己的基线）", "鲲鹏 ÷ x86", "输出"], g_rows))
A(pairbars("首字延迟：原版和图模式（3 次启动的中位数）", [("鲲鹏 · 单并发", gmed("kunpeng", "base", 1), gmed("kunpeng", "graph", 1)),
                                                 ("鲲鹏 · 四并发", gmed("kunpeng", "base", 4), gmed("kunpeng", "graph", 4)),
                                                 ("x86 · 单并发", gmed("intel", "base", 1), gmed("intel", "graph", 1)),
                                                 ("x86 · 四并发", gmed("intel", "base", 4), gmed("intel", "graph", 4))]))
A('<ul class="tight">'
  f'<li><b>逐对下降：</b>鲲鹏单并发 {grng("kunpeng", 1)}，四并发 {grng("kunpeng", 4)}；x86 单并发 {grng("intel", 1)}，四并发 {grng("intel", 4)}。每一对都是鲲鹏降得更多。{V}</li>'
  f'<li><b>输出一致：</b>两端图模式的输出都和各自的原版逐个相同；x86 的输出和鲲鹏的输出也逐个相同。{V}</li>'
  f'<li><b>x86 没有变差：</b>每个输出词之间的间隔前后基本不变（鲲鹏单并发 {G["kunpeng"]["base"][(1, 1)]["gap"]:.1f} → '
  f'{G["kunpeng"]["graph"][(2, 1)]["gap"]:.1f} ms，x86 {G["intel"]["base"][(1, 1)]["gap"]:.1f} → {G["intel"]["graph"][(2, 1)]["gap"]:.1f} ms），变快的只有处理输入这一步。{V}</li>'
  '<li><b>按第 1 节的口径：</b>鲲鹏下降、鲲鹏的降幅大于 x86、两档并发方向一致、输出一致、x86 没有变差、鲲鹏 ÷ x86 的倍数缩小，各条都满足。'
  '但它只改了启动参数，所以<b>算配置收益，不算代码贡献</b>。</li>'
  f'<li><b>两端配置有一处不同：</b>鲲鹏用默认的约 58 档录图；x86 机的驱动能同时保活的图有上限（见 11.5），减到了 20 档。'
  '这组请求只有 62 个词，两端用的都是 64 词那一档，这个差别应该不影响结果，但没有单独验证。' + V + Q + '</li>'
  '</ul>')

A('<h3>11.2 按阶段看三条线：主机在下发、没有记录、等卡，卡在算还是空着</h3>')
A('<p>把“处理输入一步”里主机主线程和卡放到同一条时间轴上。主机的时间分成三种：有算子记录的算“在下发任务”；'
  '向卡取数、等卡算完的调用算“停下来等卡”；其余时间没有记录，是框架自己的代码（也包括 Triton 内核启动前的准备等，记录里分不开）。'
  '“模型前向”这类框架自带的整段标记不算算子。' + V + '</p>')
A(tw(["模型前向里（257 词的请求）", "鲲鹏原版", "x86 原版", "鲲鹏图模式", "x86 图模式"],
     [["<b>前向总时间</b>"] + [f'{PS[k_]["stages"]["模型前向（合计）"]["wall_us"] / 1000:.1f} ms' for k_ in ("kunpeng-base", "intel-base", "kunpeng-graph", "intel-graph")]]
     + [ps_row(FWDK[k_], (lambda k: lambda s: s["stages"]["模型前向（合计）"][k] / 1000)(k_)) for k_ in FWDK]))
A('<ul class="tight">'
  f'<li><b>卡的活两端一样多：</b>原版下卡在算的时间是鲲鹏 {PS["kunpeng-base"]["stages"]["模型前向（合计）"]["card_busy_us"] / 1000:.1f} ms、'
  f'x86 {PS["intel-base"]["stages"]["模型前向（合计）"]["card_busy_us"] / 1000:.1f} ms。{V}</li>'
  f'<li><b>鲲鹏的主机几乎没有空着：</b>原版下只有 {PS["kunpeng-base"]["stages"]["模型前向（合计）"]["host_blocked_us"] / 1000:.1f} ms 在等卡，其余时间一直在干活，只是干得慢；'
  f'x86 的主机有 {PS["intel-base"]["stages"]["模型前向（合计）"]["host_blocked_us"] / PS["intel-base"]["stages"]["模型前向（合计）"]["wall_us"] * 100:.0f}% 的时间在等卡。'
  '所以鲲鹏上没有“主机空着可以先利用”的时间，问题是主机每个动作都慢。' + V + '</li>'
  f'<li><b>每个动作都慢：</b>两端前向里最外层算子都是 {PS["kunpeng-base"]["forward_op_call"]["count"]} 个。鲲鹏每次调用中位 '
  f'{PS["kunpeng-base"]["forward_op_call"]["median_us"]:.1f} 微秒、两个算子之间中位 {PS["kunpeng-base"]["forward_no_record_stretches"]["median_us"]:.1f} 微秒；'
  f'x86 是 {PS["intel-base"]["forward_op_call"]["median_us"]:.1f} 和 {PS["intel-base"]["forward_no_record_stretches"]["median_us"]:.1f} 微秒。{V}</li>'
  '<li><b>图模式减少了什么：</b>鲲鹏“在下发任务”的时间明显减少，卡空着的时间从约三分之二降到约一半。'
  '“没有算子记录的代码”这一栏在图模式下包含重放图的时间，记录里分不开，所以不能直接和原版比。' + V + Q + '</li>'
  '</ul>')

A('<h3>11.3 按层拆开，图模式下还剩什么</h3>')
seg_rows = []
for nm_, key_ in (("以线性注意力结尾的 48 段（每段含它前面的矩阵乘层）", "线性注意力层"), ("以全注意力结尾的 16 段", "全注意力层")):
    row_ = [nm_]
    for k_ in ("kunpeng-base", "intel-base", "kunpeng-graph", "intel-graph"):
        s_ = PS[k_]["stages"][key_]
        row_.append(f'合计 {s_["wall_us"] / 1000:.1f} ms<br>每段中位 {s_["wall_median_us"] / 1000:.2f} ms<br>卡空着 {s_["card_idle_us"] / 1000:.1f} ms')
    seg_rows.append(row_)
A(tw(["前向里的段", "鲲鹏原版", "x86 原版", "鲲鹏图模式", "x86 图模式"], seg_rows))
A('<p>图模式下，量化、矩阵乘已经录进图，主机上不再逐个调用；剩下的主机工作都在 64 处注意力里。'
  '下表是每处线性注意力断点里主机的动作，取 47 处的中位数。' + V + '</p>')
BREAK = (("npu::chunk_gated_delta_rule", "线性注意力主算子"), ("npu::causal_conv1d", "卷积"), ("aten::index_put_", "按位置写状态缓存（3 次）"),
         ("aten::item", "向卡取数（主机在等卡算完）"), ("aten::index", "按编号取数据"), ("aten::copy_", "拷贝"),
         ("aten::contiguous", "整理成连续存放"), ("aten::slice", "切片"), ("aten::view", "改形状"))
A(tw(["每处断点里主机的动作", "鲲鹏每处用时", "x86 每处用时", "鲲鹏是 x86 的几倍"],
     [[nm_, f'{GS["kunpeng"]["gdn_break_ops_per_break"][k_]["us_per_break"]:.0f} 微秒',
       f'{GS["intel"]["gdn_break_ops_per_break"][k_]["us_per_break"]:.0f} 微秒',
       f'{GS["kunpeng"]["gdn_break_ops_per_break"][k_]["us_per_break"] / GS["intel"]["gdn_break_ops_per_break"][k_]["us_per_break"]:.1f} 倍']
      for k_, nm_ in BREAK]))
A('<ul class="tight">'
  f'<li><b>每处断点：</b>鲲鹏主机要用 {GS["kunpeng"]["gdn_break_wall_median_us"] / 1000:.2f} ms，x86 {GS["intel"]["gdn_break_wall_median_us"] / 1000:.2f} ms。'
  f'48 处合计，鲲鹏约 {GS["kunpeng"]["gdn_break_wall_median_us"] * 48 / 1000:.0f} ms，是图模式下鲲鹏还落后 x86 的主要部分。{V}{E_}</li>'
  '<li><b>x86 上的“向卡取数”很长，不是主机慢：</b>那一项 x86 每处 1194 微秒，是因为 x86 的主机跑得快，到这里时卡还没算完，主机在等卡。'
  '鲲鹏上是主机落后于卡。' + V + '</li>'
  '<li><b>断点里还有“向卡取数”：</b>要把线性注意力也录进图，得先把它挪到重放图之前的准备阶段。' + V + '</li>'
  '</ul>')

A('<h3>11.4 原版下，主机没有算子记录的时间集中在哪里</h3>')
no_k, no_i = PS["kunpeng-base"]["forward_no_record_stretches"], PS["intel-base"]["forward_no_record_stretches"]
long_k = sum(v_["sum_us"] for k_, v_ in no_k["by_length_us"].items() if int(k_.split("-")[0]) >= 100)
long_i = sum(v_["sum_us"] for k_, v_ in no_i["by_length_us"].items() if int(k_.split("-")[0]) >= 100)
n_long_k = sum(v_["count"] for k_, v_ in no_k["by_length_us"].items() if int(k_.split("-")[0]) >= 100)
n_long_i = sum(v_["count"] for k_, v_ in no_i["by_length_us"].items() if int(k_.split("-")[0]) >= 100)
A(tw(["没有算子记录的时间（原版前向里）", "鲲鹏", "x86"],
     [["合计", f'{no_k["total_us"] / 1000:.1f} ms', f'{no_i["total_us"] / 1000:.1f} ms'],
      [f"其中超过 100 微秒的长段", f"{n_long_k} 段，{long_k / 1000:.1f} ms", f"{n_long_i} 段，{long_i / 1000:.1f} ms"],
      ["其余（零散的短间隔）", f'{(no_k["total_us"] - long_k) / 1000:.1f} ms', f'{(no_i["total_us"] - long_i) / 1000:.1f} ms']]))
A(tw(["鲲鹏上长段的位置", "处数", "合计", "x86 同一位置"],
     [["8 位矩阵乘之后", "128", "23.1 ms", "1 处，0.1 ms"],
      ["Triton 内核启动之前（归一化 96 处、门控 48 处、另两种各 16 处）", "176", "22.9 ms", "1 处，0.1 ms"],
      ["归一化之后、量化之前", "64", "7.7 ms", "0"],
      ["合计", "373", f"{long_k / 1000:.1f} ms", f"{n_long_i} 处，{long_i / 1000:.1f} ms"]]))
A('<ul class="tight">'
  f'<li>鲲鹏上这部分长段合计约 {long_k / 1000:.0f} ms，占原版前向的 {long_k / PS["kunpeng-base"]["stages"]["模型前向（合计）"]["wall_us"] * 100:.0f}%，位置集中；'
  f'其余约 {(no_k["total_us"] - long_k) / 1000:.0f} ms 零散分布在 {no_k["count"] - n_long_k} 个很短的间隔里，没有集中的位置。{V}</li>'
  '<li>这三处为什么会慢，还没有读对应的框架代码，原因不清楚。它们都在两层注意力之间，图模式下已经录进图。' + Q + '</li>'
  '<li>x86 上另有一处没有解释的现象：16 个全注意力层各有一处约 1 ms 的无记录时间，合计 17.2 ms，此时卡也空着；鲲鹏同一位置只有 1.5 ms。' + Q + '</li>'
  '</ul>')

A('<h3>11.5 x86 机上默认档数启动崩溃：驱动能保活的图有上限</h3>')
A('<p>x86 机上图模式第一次启动时，录到第 29 档（默认共 58 档）崩溃，报错是“申请流的队列失败”（错误码 207005）；原版启动不受影响。'
  '为了分清是内存不够还是数量有上限，写了一个小测试：在一个进程里不断录很小的图并全部保活，直到第一次失败。' + V + '</p>')
A(tw(["一个进程里同时保活的图", "x86 机", "鲲鹏机"],
     [["最多保活多少个", f'{GCLIM["intel"]["graphs_alive"]} 个（第 {GCLIM["intel"]["graphs_alive"] + 1} 个开始录图时报同一个错）',
       f'至少 {GCLIM["kunpeng"]["graphs_alive"]} 个（测到这个数为止，没有失败）'],
      ["驱动版本（npu-smi）", "25.3.rc1", "26.1.1"]]))
A('<ul class="tight">'
  '<li>两台机的驱动版本不同，这是鲲鹏能用默认档数、x86 不能的原因。每录好一段就多占一条流的队列资源，录好的图一直保活，档数一多就超限。' + V + E_ + '</li>'
  '<li>处理办法是把 x86 的录图档数减到 20（启动参数 <code>--cuda-graph-bs-prefill</code>），仍然是只改启动参数。' + V + '</li>'
  '<li>两台机的驱动版本不同这一点，之前的记录里没有写，已补进环境说明。' + V + '</li>'
  '</ul>')

A('<h3>11.6 代价、口径和下一步</h3>')
A(tw(["项目", "鲲鹏", "x86"], [
    ["启动多花的时间（录图）", "约 69 秒", "约 13 秒（只录 20 档）"],
    ["多占的显存", "约 2.9 GB", "没有单独记录"],
    ["录图的档数", "默认约 58 档", "20 档（驱动上限）"],
    ["算不算贡献", "不算：只改了启动参数", "同左"]]))
A('<ul class="tight">'
  f'<li><b>效果：</b>这是这一轮里效果最大的一项（鲲鹏单并发降 {red(gmed("kunpeng", "base", 1), gmed("kunpeng", "graph", 1)):.0f}%，四并发降 {red(gmed("kunpeng", "base", 4), gmed("kunpeng", "graph", 4)):.0f}%），'
  '鲲鹏 ÷ x86 的倍数从 3 倍左右降到 2 倍左右，但差距还在。' + V + '</li>'
  '<li><b>算代码贡献的方向：</b>把线性注意力那一段也录进图。上游的显卡后端已经支持（<code>gdn_prefill_graph.py</code>），昇腾后端还没有，'
  '社区里也没有找到有人做（见 <code>notes/00-community-overlap.md</code>）。第 11.3 节给出了每处断点还剩哪些主机动作。' + V + '</li>'
  '<li><b>上限：</b>卡本身要算约 99 ms，所以鲲鹏首字延迟最多再降到 110 ms 左右；这是推算，没有实测。' + E_ + '</li>'
  '</ul>')
A(code("tests/analyze_pipeline_states.py", "按阶段看三条线的分析脚本（原样）"))
A(code("tests/analyze_graph_mode_trace.py", "图模式下每处断点的分析脚本（原样）"))
A(code("tests/bench_graph_capture_limit.py", "一个进程里最多能保活多少个图的测试（原样）"))

# ---- 12 tsv110 + NUMA
A('<h2 id="cfg">12. 两项只改配置的尝试</h2>')
A('<h3>12.1 解释器再加鲲鹏专属的编译参数（-mtune=tsv110）</h3>')
A(pairbars("鲲鹏专属编译参数相对通用重编：鲲鹏首字延迟", bars("tsv", "k")))
A(exp_table("tsv"))
A(f'<ul class="tight"><li><b>结果：</b>和通用的重编相比，单并发一次慢 {abs(tsv_k[0]):.1f}%、一次快 {tsv_k[2]:.1f}%，四并发快 {tsv_k[1]:.2f}% 和 {tsv_k[3]:.2f}%。两个方向都有，分不出好坏。{V}</li>'
  '<li><b>判定：</b>只改了编译参数，不算改代码；也没有稳定收益，不必再试。vLLM 那条线之前试过同一类参数，同样没有收益。</li></ul>')
A('<h3>12.2 鲲鹏绑到加速卡旁边的核</h3>')
rows = []
for tk in (1, 64, 256):
    a, b = mean(x[tk] for x in NUMA["远离卡（4 号核）"]), mean(x[tk] for x in NUMA["卡旁（148 号核）"])
    rows.append([f"{tk} 个词", f"{a:.0f}", f"{b:.0f}", f"快 {red(a, b):.1f}%"])
A(tw(["单个量化层发出调用的时间（微秒）", "绑在远离卡的 4 号核", "绑在卡旁的 148 号核", "变化"], rows))
loc = jsonl("kunpeng-4b-locality/summary.jsonl")
lr = []
for d in loc:
    if d["candidate"].endswith("1-base") and d["base"].split("/")[0].endswith("-1-8"):
        lr.append((d["base"].split("/")[0], d["candidate"].split("/")[0], d["concurrency"], d["ttft_reduction_pct"]))
locd = {(d["base"].split("/")[0], d["candidate"].split("/")[0], d["concurrency"]): d for d in loc}
A(tw(["4B 小模型，整服务首字延迟", "第一对：远离卡 → 卡旁", "第二对：远离卡 → 卡旁"], [
    ["单并发"] + [f"{locd[(a_, b_, 1)]['baseline']['ttft_ms']:.1f} → {locd[(a_, b_, 1)]['experiment']['ttft_ms']:.1f} ms（快 {locd[(a_, b_, 1)]['ttft_reduction_pct']:.1f}%）" for a_, b_ in (("1-1-8", "2-145-152"), ("4-1-8", "3-145-152"))],
    ["四并发"] + [f"{locd[(a_, b_, 4)]['baseline']['ttft_ms']:.1f} → {locd[(a_, b_, 4)]['experiment']['ttft_ms']:.1f} ms（快 {locd[(a_, b_, 4)]['ttft_reduction_pct']:.1f}%）" for a_, b_ in (("1-1-8", "2-145-152"), ("4-1-8", "3-145-152"))],
]))
A('<ul class="tight">'
  f'<li><b>结果：</b>单个算子快约 {min(red(mean(x[tk] for x in NUMA["远离卡（4 号核）"]), mean(x[tk] for x in NUMA["卡旁（148 号核）"])) for tk in (1, 64, 256)):.0f}%～'
  f'{max(red(mean(x[tk] for x in NUMA["远离卡（4 号核）"]), mean(x[tk] for x in NUMA["卡旁（148 号核）"])) for tk in (1, 64, 256)):.0f}%；'
  f'4B 小模型整服务的首字延迟，换到卡旁后两组都快了：单并发 {lr[0][3]:.1f}% 和 {lr[2][3]:.1f}%，四并发 {lr[1][3]:.1f}% 和 {lr[3][3]:.1f}%。{V}</li>'
  '<li><b>要注意：</b>4B 这组用的是另一种发请求的方式，同一种绑法重复两次，四并发的结果自己就相差 5%～7%，所以这个百分比只能当参考。' + V + '</li>'
  '<li><b>判定：</b>改的是启动时的绑核方式，不算改代码。这一轮所有 27B 正式实验在鲲鹏上都已经绑在卡旁边的 145～152 号核，所以第 4 节的基线里已经包含了这一项的好处。</li></ul>')

# ---- 补丁 0009
A('<h2 id="p0009">13. 12-10 白天的补丁 0009（另一个环境，供对照）</h2>')
A('<p>这不是本轮双机实验的内容，但它是这条线上目前最符合口径的代码改动，放在这里一起看。'
  '当时鲲鹏机用的是 CANN 9.2.1、Python 3.12，绑 1～8 号核，没有 x86 对照。</p>')
A(tw(["项目", "内容"], [
    ["问题", "处理输入前要清空线性注意力状态的缓存槽。原写法（<code>index_fill_</code>）在昇腾上卡要算 15.0 ms，主机停下来等它。"],
    ["改了什么", "改 SGLang 的 <code>memory_pool.py</code>：一次清的槽不超过 16 个时，改用昇腾自带的按位置写入（<code>npu_scatter_nd_update_</code>），卡上 0.11 ms。"],
    ["鲲鹏结果（已核实）", "单并发 6 对全部下降，首字延迟中位数 286.4 → 273.5 ms（降 4.5%）；四并发前 2 对降 6.1%、7.4%。输出一致。"],
    ["还缺什么", "x86 上是否变慢没有测；四并发只完成了 2 对；没有在本轮的双机环境里重跑；社区查重只看了搜索摘要。"],
]))
A('<p class="note">原始记录：<code>e2e-0009-v1.0.0-siteplus-27B-910B2-ababab-v1.txt</code>、<code>…-bababa-v1.txt</code>、<code>…-c4-abab-v1.txt</code>；'
  '补丁：<code>patches/0009-npu-clear-mamba-slots-by-position.patch</code>；过程见 <code>notes/00-progress-log.md</code> 12-10 19:04～20:36 各条。</p>')

# ---- 正确性
A('<h2 id="correct">14. 正确性</h2>')
A(tw(["检查了什么", "结果", "证据"], [
    ["同一个补丁，原版和改后的输出是否一致", "重编解释器、块数、跟踪行三项：两端、正反序共 8 组，每组单并发 8 条、四并发 32 条，输出全部一致。" + V,
     "本报告各分项表的“输出是否一致”一列，由原始记录重新比较"],
    ["两台机器之间输出是否一致", "上面三项，原版对原版、改后对改后，跨机也全部一致。" + V, "同上"],
    ["8 位量化、鲲鹏专属编译参数", "鲲鹏上原版和改后一致。" + V, "同上"],
    ["输出内容本身对不对", "没有和高精度的参照答案比较过。这里说的“一致”只表示改动没有改变输出。" + Q, "—"],
    ["之前“输出像在复述输入”的问题", "原因是旧脚本把流式返回的片段重复相加，读错了。现在的输出是接着输入往下写（例如输入第 3 段，输出以“Passage number 4.”开头），两端逐条相同。" + V,
     "<code>notes/00-progress-log.md</code> 12-10 22:15、22:50 两条"],
]))
A('<p class="note">补丁 0009 那边有一处遗留：12-10 晚受控重测中，补丁版 93 个请求里有 1 个和原版不同，重测后没有再出现，原因没有查清（见进度日志 22:50 一条）。</p>')

# ---- 边界
A('<h2 id="limits">15. 这份结论的边界和没解决的问题</h2>')
A(tw(["问题", "说明"], [
    ["样本少", f"每个配置只有 4 次启动（正反序各 2 次），每次 8 个或 32 个请求。鲲鹏原版各次启动之间，单并发：{vary('鲲鹏', 1)}；四并发：{vary('鲲鹏', 4)}，所以 3% 以内的差别分不清真假。" + V],
    ["x86 最早一轮数据不可靠", "旧客户端，而且容器被暂停过。解释器和块数已重测；8 位量化没有重测。" + V],
    ["记录只有一条请求", "所有“卡在等主机”“这一步多少毫秒”的说法都来自单次抓取的 257 词请求，不是统计结果。" + V],
    ["两张卡型号不同", "鲲鹏机是 910B2，x86 机是 910B2C。卡在计算的时间几乎相同，但严格说跨机比较包含卡型的差别。" + V],
    ["流水线分析只有一份记录", "第 10 节的所有数字来自两端各一份带性能记录的 257 词请求。性能记录本身有开销（两端条件相同，比较两端可靠），绝对值比不开记录时偏大；也没有换请求长度验证。" + V],
    ["减少空档的几项办法都只有上限估算", "第 10.4 节的“最多能省多少”是从记录里推出来的上限，不是实测收益。图模式已在整个服务上测过（第 11 节），降低调用开销还没有在 27B 整个服务上测；合一算子只有“现成算子不能用”这一条结果。" + Q],
    ["社区查重有缺口", "块数、跟踪行、块表宽度、量化层合并调用和分段图方向都查过（见 <code>notes/00-community-overlap.md</code>）：跟踪行的思路已在一个未合并的 PR 里，块数和块表宽度与它部分重合，其余没有找到。没有查 Gitee 上的 issue。" + V],
    ["总报告和解释器专题里的口径要改", "之前写的是“只有改 vllm-ascend 代码才算贡献”，口径记窄了，应按本报告第 1 节的说法改正。" + Q],
    ["鲲鹏卡不是独占的", "12-10 晚出现过显存被别人占满导致加载失败。这一轮的实验没有再遇到，但以后可能影响结果。" + V],
]))

# ---- 证据
A('<h2 id="files">16. 证据索引</h2>')
A(tw(["内容", "文件"], [
    ["每个实验每次启动的原始记录（c1.jsonl、c4.jsonl）", "<code>tests/results/kunpeng-27b-paired/</code>、<code>intel-27b-pgo-recheck/</code>、<code>intel-27b-gdn-count-recheck/</code>、<code>kunpeng-27b-gdn-track-paired/</code>、<code>intel-27b-gdn-track-paired/</code>、<code>kunpeng-27b-pgo-tsv110/</code>、<code>intel-27b-host-width-paired/</code>、<code>intel-27b-paired/</code>"],
    ["分段图两端对照的原始记录", "<code>kunpeng-27b-graph-paired/</code>、<code>intel-27b-graph-paired/</code>"],
    ["按阶段看三条线、图模式下每处断点的结果", "<code>pipeline-states.jsonl</code>、<code>graph-mode-step-kunpeng.jsonl</code>、<code>graph-mode-step-intel.jsonl</code>（由 <code>tests/analyze_pipeline_states.py</code>、<code>tests/analyze_graph_mode_trace.py</code> 从主机和卡联合记录算出）"],
    ["一个进程里最多能保活多少个图", "<code>graph-capture-limit-intel.jsonl</code>、<code>graph-capture-limit-kunpeng.jsonl</code>"],
    ["基线跨机对比", "<code>tests/results/27b-baseline-cross-host.json</code>"],
    ["卡和主机的时间记录摘要", "<code>intel-27b-cpu-device-summary.jsonl</code>、<code>kunpeng-27b-cpu-device-summary.jsonl</code>"],
    ["每次启动的处理输入一步摘要", "各轮目录下的 <code>trace-summary.jsonl</code>"],
    ["线性注意力块数的微基准", "<code>gdn-paired-intel.txt</code>、<code>gdn-paired-kunpeng.txt</code>、<code>gdn-layer-device-*.txt</code>、<code>gdn-split-sync-*.txt</code>"],
    ["量化层合并调用的微基准", "<code>quant-fastcall-nz-intel.jsonl</code>、<code>quant-fastcall-nz-kunpeng.jsonl</code>"],
    ["量化层每次调用的主机用时、录图重放", "<code>w8a8-host-cost-kunpeng.jsonl</code>、<code>w8a8-host-cost-intel.jsonl</code>"],
    ["现成合一算子的真卡测试", "<code>w8a8-fused-op-kunpeng.jsonl</code>（910B2 上不支持）"],
    ["PyTorch 基本动作在两端各用多久", "<code>host-dispatch-breakdown-kunpeng.jsonl</code>、<code>host-dispatch-breakdown-intel.jsonl</code>"],
    ["量化层流水线逐算子、逐层的拆分结果", "<code>quant-pipeline-kunpeng.jsonl</code>、<code>quant-pipeline-intel.jsonl</code>（由 <code>tests/analyze_quant_pipeline.py</code> 从主机和卡联合记录算出）"],
    ["绑核微基准和 4B 对照", "<code>kunpeng-numa-dispatch/</code>、<code>kunpeng-4b-locality/summary.jsonl</code>"],
    ["补丁", "<code>patches/gdn-prefill-host-length.patch</code>、<code>gdn-prefill-track-rows.patch</code>、<code>ascend-prefill-host-block-width.patch</code>、<code>w8a8-native-dispatch-experiment.patch</code>、<code>0009-npu-clear-mamba-slots-by-position.patch</code>"],
    ["脚本", "<code>tests/run_27b_service_ab.sh</code>、<code>e2e_client.py</code>、<code>summarize_27b_service_ab.py</code>、<code>build_cpython_pgo.sh</code>、<code>bench_gdn_paired_cpu.py</code>、<code>bench_w8a8_native_dispatch.py</code>、<code>bench_w8a8_host_cost.py</code>、<code>bench_host_dispatch_breakdown.py</code>、<code>bench_w8a8_fused_op.py</code>、<code>analyze_quant_pipeline.py</code>"],
    ["环境与社区查重的说明", "<code>notes/00-machine-quota.md</code>、<code>notes/00-community-overlap.md</code>"],
    ["Codex 的原始报告", "<code>notes/27b-host-runtime.html</code>、<code>notes/gdn-host-chunk-count.html</code>"],
    ["本报告的生成脚本", "<code>tools/report_20261211.py</code>"],
]))
A("</main></body></html>")
OUT.write_text("\n".join(P), encoding="utf-8")
print("wrote", OUT, len("\n".join(P)), "bytes")
