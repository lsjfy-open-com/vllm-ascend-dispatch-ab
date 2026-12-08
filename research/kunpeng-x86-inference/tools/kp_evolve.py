#!/usr/bin/env python3
"""Recompute the optimization queue from framework/backlog.json.

The framework is self-evolving in one narrow sense: the numbers that decide what
runs next live in a machine-readable file, so a new measurement changes the plan
by rewriting a field, not by re-arguing in prose.

Usage:
  python3 tools/kp_evolve.py                     # print table + write next-queue.md
  python3 tools/kp_evolve.py --mark C2=2.1       # record observed production ms
  python3 tools/kp_evolve.py --json              # machine-readable dump
"""
import argparse
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
BACKLOG = ROOT / "framework" / "backlog.json"
OUT = ROOT / "framework" / "next-queue.md"

RUNNABLE = {"queued", "candidate", "probe-first", "parked", "config"}
DONE = {"measured", "closed", "validated", "killed"}


def mid(rng):
    return sum(rng) / 2.0


def prod_ms(item, scale):
    """Production-config estimate. Class A is eaten by graph capture, B and C are not."""
    return mid(item["est_eager_ms"]) * scale[item.get("class", "C")]


def score(item, scale, cfg):
    """Expected production ms per machine-minute. Dependencies are priced in."""
    gain = prod_ms(item, scale) * item["conf"]
    cost = item["cost_min"] or 1
    deps = len(item.get("depends", []))
    return gain / (cost * (1 + 0.5 * deps))


def gate(items, cfg):
    """Anything below the 4% end-to-end gate cannot be judged alone; bundle it."""
    limit = cfg["prod_ttft_ms"] * cfg["min_effect_pct"] / 100.0
    small = [i["id"] for i in items
             if i["status"] in RUNNABLE and prod_ms(i, cfg["scale"]) < limit]
    return limit, small


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--mark", action="append", default=[], metavar="ID=MS")
    ap.add_argument("--json", action="store_true")
    args = ap.parse_args()

    doc = json.loads(BACKLOG.read_text())
    cfg = doc["constraints"]
    scale = cfg["scale"]
    items = {i["id"]: i for i in doc["items"]}

    for spec in args.mark:
        key, val = spec.split("=")
        item = items[key.strip()]
        obs = float(val)
        gate_ms = cfg["prod_ttft_ms"] * cfg["min_effect_pct"] / 100.0
        item["observed_prod_ms"] = [obs, obs]
        if obs >= gate_ms:
            item["status"] = "validated"
        elif obs < gate_ms / 2:
            item["status"] = "killed"
        else:
            item["status"] = "needs-rerun"
        item["note"] = item.get("note", "") + f" [实测 {obs:+.1f} ms，门限 {gate_ms:.1f}]"
    if args.mark:
        BACKLOG.write_text(json.dumps(doc, ensure_ascii=False, indent=2) + "\n")

    limit, small = gate(doc["items"], cfg)
    rows = []
    for i in doc["items"]:
        est = prod_ms(i, scale)
        rows.append((i["id"], i["layer"], i["title"], i["class"], mid(i["est_eager_ms"]),
                     est, i["conf"], i["cost_min"], i["status"],
                     score(i, scale, cfg) if i["status"] in RUNNABLE else 0.0))
    rows.sort(key=lambda r: -r[-1])

    if args.json:
        print(json.dumps([dict(zip(
            ("id", "layer", "title", "class", "eager_ms", "prod_ms", "conf",
             "cost_min", "status", "score"), r)) for r in rows], ensure_ascii=False, indent=2))
        return

    print(f"端到端 4% 门限 = {limit:.1f} ms（生产配置首字 {cfg['prod_ttft_ms']} ms）")
    print(f"低于门限、只能打包测的项：{', '.join(small) if small else '无'}\n")
    hdr = f"{'id':<5}{'层':<10}{'逐算子':>7}{'生产估':>8}{'置信':>6}{'分钟':>6}{'状态':>12}{'分/分钟':>9}  title"
    print(hdr)
    for r in rows:
        print(f"{r[0]:<5}{r[1]:<10}{r[4]:>6.1f}{r[5]:>8.2f}{r[6]:>6.2f}{r[7]:>6}{r[8]:>12}{r[9]:>9.3f}  {r[2][:38]}")

    queue = [r for r in rows if r[8] in ("queued", "candidate", "config")]
    parked = [r for r in rows if r[8] in ("parked", "probe-first")]
    done = [r for r in rows if r[8] in DONE or r[8] == "needs-rerun"]

    # Bundles: single items cannot clear the 4% gate, so the unit of scheduling is
    # a code-area bundle.  >=2x gate -> 6 reps, 1-2x -> 8 reps, <gate -> not yet.
    groups = {}
    for i in doc["items"]:
        if i["status"] not in RUNNABLE:
            continue
        g = groups.setdefault(i.get("bundle", "misc"), {"ids": [], "ms": 0.0, "min": 0, "score": 0.0,
                                                        "exempt": False})
        g["ids"].append(i["id"])
        g["ms"] += prod_ms(i, scale)
        g["min"] += i["cost_min"]
        g["score"] += score(i, scale, cfg)
        g["exempt"] = g["exempt"] or bool(i.get("gate_exempt"))

    def reps_for(g):
        if g["exempt"]:
            return "6（决策型）"
        if g["ms"] >= 2 * limit:
            return "6"
        if g["ms"] >= limit:
            return "8"
        if g["ms"] >= 0.8 * limit:
            return "10"
        return "不排期"

    lines = ["# 下一批队列（由 tools/kp_evolve.py 生成）", "",
             f"端到端 4% 门限 = **{limit:.1f} ms**。单项普遍低于门限，调度单位是**代码区域打包组**。", "",
             "轮数规则：≥2×门限 6 轮；1–2× 8 轮；0.8–1× 10 轮；<0.8× 不排期；决策型不受门限限制。", "",
             "## 打包组（先跑这个）", "",
             "| 组 | 成员 | 合计预估 | 合计成本 | 轮数 | 可排期 |", "|---|---|---|---|---|---|"]
    for name, g in sorted(groups.items(), key=lambda kv: -kv[1]["score"]):
        ok = g["exempt"] or g["ms"] >= 0.8 * limit
        lines.append(f"| {name} | {'+'.join(g['ids'])} | {g['ms']:.1f} ms | {g['min']} min | {reps_for(g)} | "
                     f"{'是' if ok else '否'} |")
    lines += ["", "## 组内明细（拆分定位只在组命中后做）", "",
              "| id | 层 | 生产口径预估 | 置信 | 成本(min) | 机制 |", "|---|---|---|---|---|---|"]
    for r in queue:
        lines.append(f"| {r[0]} | {r[1]} | {r[5]:.1f} ms | {r[6]:.2f} | {r[7]} | {r[2]} |")
    lines += ["", "## 需要先做探针", "", "| id | 淘汰条件 |", "|---|---|"]
    for r in parked:
        item = items[r[0]]
        lines.append(f"| {r[0]} | {item.get('kill_if', '见 backlog.json')} |")
    lines += ["", "## 已结案", "", "| id | 结论 |", "|---|---|"]
    for r in done:
        lines.append(f"| {r[0]} | {items[r[0]].get('note', '')} |")
    OUT.write_text("\n".join(lines) + "\n")
    print("\n打包组：")
    for name, g in sorted(groups.items(), key=lambda kv: -kv[1]["score"]):
        print(f"  {name:<9} {'+'.join(g['ids']):<14} {g['ms']:>5.1f} ms  {g['min']:>4} min  {reps_for(g)}")
    print(f"\nwritten {OUT.relative_to(ROOT)}")


if __name__ == "__main__":
    main()
