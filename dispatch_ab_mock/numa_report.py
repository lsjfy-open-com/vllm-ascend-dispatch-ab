#!/usr/bin/env python3
"""把 intranet/run_numa.sh 跑出的多份 run_ab.py JSON 合成一份 NUMA 对比报告。

    python3 numa_report.py <结果目录> [--plan numa_plan.txt] [--json out.json] [--op fia] [--batch 8]

每个放置方案一个独立进程、一份 ab_*.json。这里按 FIA 36 层 / 8 请求（可用 --op/--batch 换）出：
  1. 拓扑
  2. 放置方案表：每个方案的 A / B / B+ 整步 µs，相对最优本地的惩罚，B 的节省，内存绑定实测验证
  3. 按类型汇总：同路跨节点 / 跨路 / 只绑核 / auto 相对本地平均贵多少
  4. 自动得出的几条观察（只陈述数字，不下结论）
"""
import argparse
import glob
import json
import statistics
import sys
from pathlib import Path

KINDS = {"auto": "不绑（现状）", "local": "本地", "cpu_only": "只绑核", "same_socket": "同路跨节点", "cross_socket": "跨路"}


def load(d):
    runs = []
    for f in sorted(glob.glob(str(Path(d) / "ab_*.json"))):
        r = json.load(open(f, encoding="utf-8"))
        for sec in r["cpus"]:
            runs.append({"file": Path(f).name, "kind": sec.get("placement_kind") or "", "label": sec.get("label") or str(sec["cpu"]),
                         "cpu": sec["cpu"], "mem": sec.get("membind"), "numa": (r["env"] or {}).get("numa"), "fixtures": sec["fixtures"], "report": r})
    return runs


def pick(run, op, batch):
    return next((f for f in run["fixtures"] if f["op"] == op and f["layers"] == 36 and f["batch"] == batch and f["spec"] == 0), None)


def f1(v):
    return f"{v:.1f}" if v else "—"


def med(fx, key):
    m = fx["median_us"].get(key)
    return m if m is not None else None


def verified_pct(info):
    """新分配大块内存落在目标节点的百分比（None = 没绑或验证失败）。"""
    v = (info or {}).get("verified")
    target = (info.get("early_bind") or {}).get("requested") if info else None
    if not v or "error" in v or target is None:
        return None
    lp = v["large_pages"]
    return round(100 * lp.get(int(target), lp.get(target, 0)) / max(1, sum(lp.values())))


def verified_text(info):
    v = (info or {}).get("verified")
    if not v:
        return "未绑" if (info or {}).get("membind") is None else "未验证"
    if "error" in v:
        return "验证失败"
    target = str((info.get("early_bind") or {}).get("requested"))
    lp = v["large_pages"]
    pct = 100 * lp.get(int(target), lp.get(target, 0)) / max(1, sum(lp.values()))
    return f"大块 {pct:.0f}% 在节点 {target}"


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("dir", nargs="?")
    ap.add_argument("--plan", help="numa_plan.py 写的方案文件（原文附在报告末尾）")
    ap.add_argument("--json", help="汇总另存 JSON")
    ap.add_argument("--op", default="fia")
    ap.add_argument("--batch", type=int, default=8)
    ap.add_argument("--selftest", action="store_true", help="用合成的 ab_*.json 自检，不依赖机器")
    args = ap.parse_args()
    if args.selftest:
        return _selftest(args.batch)
    runs = load(args.dir)
    if not runs:
        sys.exit(f"{args.dir} 下没有 ab_*.json")
    runs.sort(key=lambda r: (list(KINDS).index(r["kind"]) if r["kind"] in KINDS else 9, str(r["cpu"]), r["mem"] if r["mem"] is not None else -1))

    topo = next((r["numa"]["topology"] for r in runs if r["numa"] and r["numa"].get("topology")), None)
    src = runs[0]["report"]["source"]
    L = [f"# NUMA 放置方案对比 — {args.op.upper()} 36 层 / {args.batch} 请求", "",
         f"源码 vllm-ascend main `{src['head_commit'][:12]}`；{len(runs)} 个方案，每个方案独立进程；"
         f"每轮均值的中位数，单位 µs/步。B+ 若未跑显示 —。", ""]
    if topo:
        L += ["## 拓扑", "", f"节点 {len(topo['nodes'])} 个；允许的内存节点 {topo.get('allowed_mems')}；kernel.numa_balancing = {topo.get('numa_balancing')}", "",
              "| 节点 | CPU | MemTotal MB | 到各节点距离 |", "|---:|---|---:|---|"]
        for n, d in sorted(topo["nodes"].items(), key=lambda kv: int(kv[0])):
            cpus = d["cpus"]
            rng = f"{cpus[0]}–{cpus[-1]}" if cpus and len(cpus) == cpus[-1] - cpus[0] + 1 else f"{len(cpus)} 个"
            L.append(f"| {n} | {rng} | {d['mem_total_mb']} | {' '.join(map(str, d['distance']))} |")
        L.append("")

    rows = []
    for r in runs:
        fx = pick(r, args.op, args.batch)
        if fx is None:
            continue
        rows.append({**{k: r[k] for k in ("kind", "label", "cpu", "mem", "numa")}, "ver": verified_pct(r["numa"]), "A": med(fx, "A/step"), "B": med(fx, "B/step"), "BP": med(fx, "B+/step"),
                     "Ares": med(fx, "A/resolve"), "Aupd": med(fx, "A/update"), "Bres": med(fx, "B/resolve"), "Bupd": med(fx, "B/update"), "build": med(fx, "build")})
    locals_ = [x for x in rows if x["kind"] == "local"] or []
    best_local = min((x["A"] for x in locals_), default=None)
    best_local_B = min((x["B"] for x in locals_ if x["B"]), default=None)
    L += ["## 放置方案表", "",
          "| 类型 | 放置（核 / 内存） | 内存验证 | A 整步 | B 整步 | B+ 整步 | A 相对最优本地 | B 相对最优本地 | B 节省 | A resolve | A update |",
          "|---|---|---|---:|---:|---:|---:|---:|---:|---:|---:|"]
    for x in rows:
        rel = lambda v, base: f"{100 * (v / base - 1):+.1f}%" if base and v else "—"
        L.append(f"| {KINDS.get(x['kind'], x['kind'])} | {x['label']} | {verified_text(x['numa'])} | {x['A']:.1f} | {x['B']:.1f} | "
                 f"{f1(x['BP'])} | {rel(x['A'], best_local)} | {rel(x['B'], best_local_B)} | {100 * (x['A'] - x['B']) / x['A']:.0f}% | {x['Ares']:.1f} | {x['Aupd']:.1f} |")
    L.append("")

    if len(locals_) > 1:
        L += ["## 每个节点的本地基线（看节点间是否对称）", "", "| 节点 | A 整步 | B 整步 | 相对最快节点 |", "|---:|---:|---:|---:|"]
        fastest = min(x["A"] for x in locals_)
        for x in sorted(locals_, key=lambda x: x["mem"]):
            L.append(f"| {x['mem']} | {x['A']:.1f} | {x['B']:.1f} | +{100 * (x['A'] / fastest - 1):.1f}% |")
        L.append("")

    L += ["## 按类型汇总（相对最优本地）", "", "| 类型 | 方案数 | A 平均 | B 平均 | B+ 平均 | A 惩罚 | B 惩罚 |", "|---|---:|---:|---:|---:|---:|---:|"]
    summary = {}
    for kind in KINDS:
        xs = [x for x in rows if x["kind"] == kind]
        if not xs:
            continue
        a, b = statistics.mean(x["A"] for x in xs), statistics.mean(x["B"] for x in xs)
        bps = [x["BP"] for x in xs if x["BP"]]
        pa = f"{100 * (a / best_local - 1):+.1f}%" if best_local else "—"
        pb = f"{100 * (b / best_local_B - 1):+.1f}%" if best_local_B else "—"
        L.append(f"| {KINDS[kind]} | {len(xs)} | {a:.1f} | {b:.1f} | {f'{statistics.mean(bps):.1f}' if bps else '—'} | {pa} | {pb} |")
        summary[kind] = {"n": len(xs), "A_mean_us": round(a, 2), "B_mean_us": round(b, 2), "A_penalty_pct": round(100 * (a / best_local - 1), 2) if best_local else None}
    L.append("")

    L.append("## 观察（只陈述数字）")
    L.append("")
    if rows:
        best = min(rows, key=lambda x: x["A"])
        L.append(f"- 最快的放置是 {best['label']}（{KINDS.get(best['kind'], best['kind'])}）：A {best['A']:.1f} µs/步。")
    auto = next((x for x in rows if x["kind"] == "auto"), None)
    if auto and best_local:
        L.append(f"- 什么都不绑（现状）比最优本地慢 {auto['A'] - best_local:.1f} µs/步（{100 * (auto['A'] / best_local - 1):+.1f}%）。这就是 S1\"绑核 + 绑内存\"在这段主机代码的上限。")
    saves = [100 * (x["A"] - x["B"]) / x["A"] for x in rows]
    L.append(f"- B 的节省在 {len(saves)} 个方案里是 {min(saves):.0f}%–{max(saves):.0f}%："
             + ("与放置方案基本无关，B 的收益不依赖 NUMA。" if max(saves) - min(saves) < 3 else "随放置方案变化，值得看上表逐项对比。"))
    for kind in ("same_socket", "cross_socket"):
        if kind in summary and best_local:
            L.append(f"- {KINDS[kind]}：A 平均比最优本地{ summary[kind]['A_penalty_pct']:+.1f}%（{summary[kind]['n']} 个方案）。")
    if topo and len(topo["nodes"]) == 1:
        L.append("- 这台机器只有 1 个 NUMA 节点：没有跨节点可测，表里的差别只是运行间抖动。")
    L.append("- 口径提醒：这里量的是主机 Python 这一段，工作集小、大部分在缓存里；跨节点差多少以实测为准，小（<2%）也是一个结论。真机上还有 H2D 锁页内存与 NPU 所在节点，不在此建模。")
    if args.plan and Path(args.plan).exists():
        L += ["", "<details><summary>放置方案生成依据</summary>", "", "```", Path(args.plan).read_text(encoding="utf-8").rstrip(), "```", "</details>"]
    text = "\n".join(L) + "\n"
    print(text)
    if args.json:
        Path(args.json).write_text(json.dumps({"op": args.op, "batch": args.batch, "rows": [{k: v for k, v in x.items() if k != "numa"} for x in rows],
                                               "by_kind": summary, "best_local_us": best_local, "topology": topo}, ensure_ascii=False, indent=2), encoding="utf-8")


def _selftest(batch):
    """合成 6 个放置方案的 ab_*.json（A 整步 270 / 268 / 271 / 275 / 300 / 380；B = A − 110），检查报告里的相对值和符号。"""
    import tempfile
    cases = [("auto", 380), ("local", 270), ("local", 268), ("cpu_only", 275), ("same_socket", 300), ("cross_socket", 380)]
    with tempfile.TemporaryDirectory() as d:
        for kind, a in cases:
            fx = {"op": "fia", "layers": 36, "batch": batch, "spec": 0, "median_us": {"A/step": a, "B/step": a - 110, "build": 12.0, "A/resolve": 147.0, "A/update": 104.0, "B/resolve": 40.0, "B/update": 102.0}}
            numa = {"membind": 0 if kind != "auto" else None, "early_bind": {"requested": 0 if kind != "auto" else None},
                    "verified": {"large_pages": {0: 8192}, "small_pages": {0: 1200}} if kind != "auto" else None, "topology": None}
            rep = {"cpus": [{"cpu": 0, "label": f"c0/m0 {kind}", "membind": 0 if kind != "auto" else None, "placement_kind": kind, "fixtures": [fx]}],
                   "env": {"numa": numa}, "source": {"head_commit": "0" * 40}}
            Path(d, f"ab_x_{kind}_{a}.json").write_text(json.dumps(rep), encoding="utf-8")
        text = subprocess_run([sys.executable, __file__, d, "--batch", str(batch)])
    ok = True
    check = lambda name, cond: (print(f"{'通过' if cond else '不通过'}  {name}"), cond)
    r1 = check("最优本地 A=268，B 相对最优本地 B（158）而不是相对 A", "| 本地 | c0/m0 local | 大块 100% 在节点 0 | 270.0 | 160.0 | — | +0.7% | +1.3% |" in text)
    r2 = check("auto 行：A +41.8%，B +70.9%", "| 不绑（现状） | c0/m0 auto | 未绑 | 380.0 | 270.0 | — | +41.8% | +70.9% |" in text)
    r3 = check("同路跨节点 / 跨路 各一个方案", "| 同路跨节点 | 1 |" in text and "| 跨路 | 1 |" in text)
    r4 = check("观察里写了 auto 与最优本地的差", "比最优本地慢 112.0 µs/步（+41.8%）" in text)
    ok = all([r1, r2, r3, r4])
    print("numa_report.py 自检：" + ("通过" if ok else "不通过"))
    return 0 if ok else 1


def subprocess_run(cmd):
    import subprocess
    r = subprocess.run(cmd, capture_output=True, text=True)
    if r.returncode != 0:
        print(r.stderr[-2000:])
    return r.stdout


if __name__ == "__main__":
    sys.exit(main())
