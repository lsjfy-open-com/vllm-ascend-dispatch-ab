#!/usr/bin/env python3
"""解析内网带回的《文字汇报 v1》（intranet/report_text.py 生成的那块文字），和 CI 参照数字对比，给出结论草稿。

    python3 tools/compare_text_report.py <文字文件>            # 文件里可以只有那块文字，也可以是聊天记录整段
    python3 tools/compare_text_report.py - < 文字文件          # 同上
    python3 tools/compare_text_report.py <文字文件> --json out.json

只依赖标准库。参照数字取自仓库 ci-results/<arch>/openeuler_openeuler_24.03-lts/report.json（aarch64 = Neoverse-N2，
x86_64 = EPYC），按同一个夹具（FIA / PA，36 层 / 8 请求）的 A / B / B+ 整步 µs 比值。
结论部分只陈述数字和预判规则（dispatch_ab_mock/NUMA测试设计.md §4）命中的那一条，不替人下判断。
"""
import argparse
import json
import re
import statistics
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
CI = {"N2(aarch64 CI)": ROOT / "ci-results/aarch64/openeuler_openeuler_24.03-lts/report.json",
      "EPYC(x86_64 CI)": ROOT / "ci-results/x86_64/openeuler_openeuler_24.03-lts/report.json"}


def extract(text):
    m = re.search(r"<<<鲲鹏图下发主机侧测试 文字汇报 v1>>>(.*?)<<<结束>>>", text, re.S)
    return m.group(1) if m else text


def parse(text):
    d = {"kv": {}, "r": [], "p": [], "nr": [], "nk": [], "perf": []}
    for line in extract(text).splitlines():
        line = line.strip().lstrip("\ufeff")
        if not line or line.startswith("#") or line.startswith("<<<"):
            continue
        if "|" in line and line.split("|", 1)[0] in ("r", "p", "nr", "nk", "perf"):
            tag, rest = line.split("|", 1)
            parts = rest.split("|")
            item = {"label": parts[0]}
            for kv in parts[1:]:
                if "=" in kv:
                    k, v = kv.split("=", 1)
                    item[k.strip()] = v.strip()
            d[tag].append(item)
        elif "=" in line:
            # 一行里可能有多个 key=value（空格分开）；不带 = 的词属于前一个值（例如 cpu=Kunpeng 920）
            last = None
            for tok in line.split():
                if "=" in tok:
                    k, v = tok.split("=", 1)
                    last = k.strip()
                    d["kv"][last] = v.strip()
                elif last:
                    d["kv"][last] += " " + tok
    return d


def num(v):
    try:
        return float(str(v).rstrip("%"))
    except (TypeError, ValueError):
        return None


def ci_fx(path, op):
    try:
        r = json.loads(Path(path).read_text(encoding="utf-8"))
        fx = next(f for f in r["cpus"][0]["fixtures"] if f["op"] == op and f["layers"] == 36 and f["batch"] == 8 and f["spec"] == 0)
        return {k.split("/")[0]: v for k, v in fx["median_us"].items() if k.endswith("/step")}
    except (OSError, ValueError, KeyError, IndexError, StopIteration):
        return {}


def ratio(a, b):
    return f"{a / b:.2f}×" if a and b else "—"


def analyze(d):
    out = {"env": d["kv"], "warnings": [], "verdicts": []}
    W, V = out["warnings"], out["verdicts"]
    kv = d["kv"]
    if kv.get("devmode") == "1":
        W.append("开发模式（devmode=1）：数字不可汇报，只能看趋势。")
    if kv.get("sha_ok") != "1":
        W.append("sha_ok 不是 1：源码校验没通过或没记录。")
    corr = (kv.get("correct") or "").split("/")
    if len(corr) == 3 and all(x.isdigit() for x in corr):
        if any(int(x) == 0 for x in corr):
            W.append(f"正确性核对有 0：{kv['correct']}")
    else:
        W.append(f"correct 字段不完整：{kv.get('correct')}")
    for r in d["r"] + d["p"]:
        j = num(r.get("jitter"))
        if j and j >= 1.5:
            W.append(f"{r['label']}（{'FIA' if r in d['r'] else 'PA'}）抖动 p75/p25={j:.2f} ≥ 1.5：机器可能不空闲，这一行降级参考。")
    out["tables"] = {}
    for tag, op, name in (("r", "fia", "FIA 36 层 / 8 请求"), ("p", "pa", "PA 36 层 / 8 请求")):
        rows = []
        ci = {k: ci_fx(p, op) for k, p in CI.items()}
        for r in d[tag]:
            A, B, BP = num(r.get("A")), num(r.get("B")), num(r.get("BP"))
            row = {"label": r["label"], "A": A, "B": B, "BP": BP, "jitter": num(r.get("jitter")), "vs": {}}
            for k, c in ci.items():
                row["vs"][k] = {"A": ratio(A, c.get("A")), "B": ratio(B, c.get("B"))}
            rows.append(row)
        out["tables"][name] = rows
    # NUMA
    nr, nk = d["nr"], d["nk"]
    locals_ = [x for x in nr if str(x.get("label", "")).endswith("local") and num(x.get("A"))]
    out["numa"] = {"rows": nr, "by_kind": nk}
    for x in nr:
        if num(x.get("ver")) is not None and num(x.get("ver")) < 100 and any(k in x.get("label", "") for k in ("local", "same_socket", "cross_socket")):
            W.append(f"NUMA 方案 {x['label']} 的内存绑定验证只有 {x['ver']}%：这一行不要当数字用。")
    if not nr or (len(nr) == 1 and nr[0].get("label") == "NA"):
        V.append("没有 NUMA 结果：S1 的依据只能来自 run_all 的几个核。")
        return out
    best_local = min((num(x["A"]) for x in locals_), default=None)
    auto = next((x for x in nr if "auto" in x.get("label", "")), None)
    if best_local and auto and num(auto.get("A")):
        pen = 100 * (num(auto["A"]) / best_local - 1)
        V.append(f"现状（auto）比最优本地{pen:+.1f}%（{num(auto['A']):.1f} 对 {best_local:.1f} µs/步）。这就是「绑核 + 绑内存」在这段主机代码上的上限。")
    if len(locals_) >= 2:
        vals = [num(x["A"]) for x in locals_]
        V.append(f"各节点本地基线 {min(vals):.1f}–{max(vals):.1f} µs/步（相差 {100 * (max(vals) / min(vals) - 1):.1f}%）："
                 + ("节点间基本对称。" if max(vals) / min(vals) < 1.03 else "节点间不对称，慢的节点上可能有别的负载，看 loadavg 和 agent 的说明。"))
    for kind in ("same_socket", "cross_socket", "cpu_only"):
        k = next((x for x in nk if x.get("label") == kind), None)
        if k and num(k.get("pen")) is not None:
            V.append(f"{kind}：A 平均相对最优本地 {num(k['pen']):+.1f}%（{k.get('n')} 个方案）。")
    pens = [num(k.get("pen")) for k in nk if k.get("label") in ("same_socket", "cross_socket") and num(k.get("pen")) is not None]
    if pens:
        mx = max(pens)
        if mx >= 5:
            V.append("预判规则命中：跨节点 ≥ 5% → 这段代码对工作集位置敏感，真机 S1 必须同时绑核和绑内存，且绑到 NPU 所在节点。")
        elif mx < 2:
            V.append("预判规则命中：跨节点 < 2% → 工作集基本在缓存里，NUMA 访存延迟不是这段代码的瓶颈；S1 的收益不应只用「访存本地化」解释。")
        else:
            V.append(f"预判规则之间（2%–5%，最大 {mx:+.1f}%）：跨节点有小代价，记下来，等真机数据。")
    saves = [100 * (1 - num(x["B"]) / num(x["A"])) for x in nr if num(x.get("A")) and num(x.get("B"))]
    if saves:
        V.append(f"B 的节省在各放置方案间是 {min(saves):.0f}%–{max(saves):.0f}%："
                 + ("与放置无关，B 的收益来自少做事。" if max(saves) - min(saves) < 3 else "随放置变化，逐行看表。"))
    if len(locals_) == 1 and not any(k.get("label") in ("same_socket", "cross_socket") for k in nk):
        W.append("只有 1 个本地方案、没有跨节点方案：容器 cpuset 可能限到了一个节点。建议在宿主机上重跑 run_numa.sh。")
    return out


def render(out):
    kv = out["env"]
    L = ["# 鲲鹏测试机结果 vs CI 参照", "", f"机器：{kv.get('cpu', 'NA')}；{kv.get('sockets', 'NA')} 路 / {kv.get('numa_nodes', 'NA')} 个 NUMA 节点 / {kv.get('cpus_total', 'NA')} 核；"
         f"Python {kv.get('python', 'NA')}；源码 {kv.get('source', 'NA')}；rounds={kv.get('rounds', 'NA')} loops={kv.get('loops', 'NA')} matrix={kv.get('matrix', 'NA')}", ""]
    for name, rows in out["tables"].items():
        if not rows:
            continue
        L += [f"## {name}（整步主机 µs）", "", "| 放置 | A | B | B+ | B 省 | 抖动 p75/p25 | 鲲鹏/N2（A） | 鲲鹏/N2（B） | 鲲鹏/EPYC（A） | 鲲鹏/EPYC（B） |",
              "|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|"]
        for r in rows:
            save = f"{100 * (1 - r['B'] / r['A']):.0f}%" if r["A"] and r["B"] else "—"
            vs = r["vs"]
            L.append(f"| {r['label']} | {r['A'] or '—'} | {r['B'] or '—'} | {r['BP'] or '—'} | {save} | {r['jitter'] or '—'} | "
                     f"{vs['N2(aarch64 CI)']['A']} | {vs['N2(aarch64 CI)']['B']} | {vs['EPYC(x86_64 CI)']['A']} | {vs['EPYC(x86_64 CI)']['B']} |")
        L.append("")
    nr = out["numa"]["rows"]
    if nr and not (len(nr) == 1 and nr[0].get("label") == "NA"):
        L += ["## NUMA 放置方案", "", "| 放置 | 内存验证 | A | B | B+ | B 省 | 相对最优本地 |", "|---|---:|---:|---:|---:|---:|---:|"]
        locals_ = [num(x["A"]) for x in nr if str(x.get("label", "")).endswith("local") and num(x.get("A"))]
        bl = min(locals_, default=None)
        for x in nr:
            A, B = num(x.get("A")), num(x.get("B"))
            rel = f"{100 * (A / bl - 1):+.1f}%" if bl and A else "—"
            L.append(f"| {x['label']} | {x.get('ver', 'NA') if x.get('ver') not in (None, 'None') else 'NA'} | {A or '—'} | {B or '—'} | {x.get('BP', 'NA')} | {f'{100 * (1 - B / A):.0f}%' if A and B else '—'} | {rel} |")
        L.append("")
    if out["warnings"]:
        L += ["## 先看这些", ""] + [f"- ⚠ {w}" for w in out["warnings"]] + [""]
    L += ["## 结论草稿（只陈述命中的规则）", ""] + [f"- {v}" for v in out["verdicts"]]
    return "\n".join(L) + "\n"


def _selftest():
    text = """<<<鲲鹏图下发主机侧测试 文字汇报 v1>>>
host=kp920 arch=aarch64 python=3.11.6 docker=0
cpu=Kunpeng 920
sockets=2 numa_nodes=8 cpus_total=128 cpus_allowed=128 mems_allowed=0-7
governor=performance loadavg=0.12 0.10 0.09
source=28e99314da8b sha_ok=1 devmode=0
rounds=15 loops=200 matrix=full variants=A+B+B+
correct=210/42/7
r|c0@n0/只绑核|A=420.1|B=250.2|BP=210.0|jitter=1.05
p|c0@n0/只绑核|A=425.0|B=196.0|BP=160.0|jitter=1.2
perf|NA
nr|auto|ver=NA|A=480.0|B=300.0|BP=260.0
nr|c0@n0/m0 local|ver=100|A=420.0|B=250.0|BP=210.0
nr|c96@n6/m6 local|ver=100|A=430.0|B=255.0|BP=215.0
nr|c0@n0/m3 same_socket|ver=100|A=423.0|B=251.0|BP=211.0
nr|c0@n0/m4 cross_socket|ver=60|A=470.0|B=270.0|BP=230.0
nk|local|n=8|A=425.0|B=252.0|pen=0.0
nk|same_socket|n=2|A=424.0|B=251.0|pen=1.0
nk|cross_socket|n=2|A=470.0|B=270.0|pen=10.0
commit=28e99314da8b
anomaly=无
<<<结束>>>
这是一段聊天记录里的其他内容，应该被忽略。
"""
    # CI 的 job 开头会 rm -rf ci-results，所以自检不能依赖仓库里的参照文件：用临时目录里的一份合成参照
    import tempfile
    global CI
    saved = CI
    tmp = tempfile.TemporaryDirectory()
    def ref(a, b):
        return {"cpus": [{"fixtures": [{"op": op, "layers": 36, "batch": 8, "spec": 0,
                                         "median_us": {"A/step": a, "B/step": b, "B+/step": 1.0}} for op in ("fia", "pa")]}]}
    Path(tmp.name, "n2.json").write_text(json.dumps(ref(268.4, 158.3)), encoding="utf-8")
    Path(tmp.name, "epyc.json").write_text(json.dumps(ref(229.2, 136.9)), encoding="utf-8")
    CI = {"N2(aarch64 CI)": Path(tmp.name) / "n2.json", "EPYC(x86_64 CI)": Path(tmp.name) / "epyc.json"}
    try:
        return _selftest_checks(text)
    finally:
        CI = saved
        tmp.cleanup()


def _selftest_checks(text):
    out = analyze(parse(text))
    ok = True

    def check(name, cond):
        nonlocal ok
        print(f"{'通过' if cond else '不通过'}  {name}")
        ok = ok and bool(cond)
    counts = (len(out["tables"]["FIA 36 层 / 8 请求"]), len(out["tables"]["PA 36 层 / 8 请求"]), len(out["numa"]["rows"]), len(out["numa"]["by_kind"]))
    check(f"解析出 1 行 FIA、1 行 PA、5 行 NUMA 方案、3 行类型（实际 {counts}）", counts == (1, 1, 5, 3))
    row = out["tables"]["FIA 36 层 / 8 请求"][0]
    vs = row["vs"]
    check(f"和 CI 的比值算出来了（鲲鹏/N2 A={vs['N2(aarch64 CI)']['A']}，鲲鹏/EPYC A={vs['EPYC(x86_64 CI)']['A']}）",
          vs["N2(aarch64 CI)"]["A"] == "1.57×" and vs["EPYC(x86_64 CI)"]["A"] == "1.83×" and vs["N2(aarch64 CI)"]["B"] == "1.58×")
    v = " ".join(out["verdicts"])
    check("auto 惩罚 = 480/420 → +14.3%", "+14.3%" in v)
    check("跨路 10% 命中 ≥5% 规则（取最大者）", "跨节点 ≥ 5%" in v)
    check("跨节点类型写进了结论（+10.0%）", "cross_socket：A 平均相对最优本地 +10.0%" in v)
    check("B 节省范围 38%–43%", "38%–43%" in v)
    w = " ".join(out["warnings"])
    check("验证 60% 的方案被标警告", "只有 60%" in w)
    check("无抖动 / 开发模式警告", "抖动" not in w and "开发模式" not in w)
    check("没有「只有 1 个本地」的警告", "cpuset" not in w)
    md = render(out)
    check("渲染出的表含比值列", "| 鲲鹏/N2（A） |" in md and "c0@n0/m4 cross_socket | 60 |" in md)
    print("compare_text_report.py 自检：" + ("通过" if ok else "不通过"))
    return 0 if ok else 1


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("text", nargs="?", help="文字文件；- 表示 stdin")
    ap.add_argument("--json", help="解析与分析结果另存")
    ap.add_argument("--selftest", action="store_true")
    a = ap.parse_args()
    if a.selftest:
        return _selftest()
    if not a.text:
        ap.error("要给一个文字文件（或 -）")
    raw = sys.stdin.read() if a.text == "-" else Path(a.text).read_text(encoding="utf-8", errors="replace")
    if "<<<" not in raw:
        sys.exit("没找到 `<<<鲲鹏图下发主机侧测试 文字汇报 v1>>>` 开头标记：确认是 intranet/report_text.sh 生成的那块文字")
    out = analyze(parse(raw))
    if a.json:
        Path(a.json).write_text(json.dumps(out, ensure_ascii=False, indent=2), encoding="utf-8")
    print(render(out))
    return 0


if __name__ == "__main__":
    sys.exit(main())
