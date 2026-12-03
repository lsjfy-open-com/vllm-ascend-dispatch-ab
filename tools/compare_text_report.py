#!/usr/bin/env python3
"""解析内网带回的《文字汇报 v1》（intranet/report_text.py 生成的那块文字），和 CI 参照数字对比，给出结论草稿。

    python3 tools/compare_text_report.py <文字文件>            # 文件里可以只有那块文字，也可以是聊天记录整段
    python3 tools/compare_text_report.py - < 文字文件          # 同上
    python3 tools/compare_text_report.py <文字文件> --json out.json

只依赖标准库。参照数字取自仓库 ci-results/<arch>/openeuler_openeuler_24.03-lts/report.json（aarch64 = Neoverse-N2，
x86_64 = EPYC），按同一个夹具（FIA / PA，36 层 / 8 请求）的 A / B / B+ 整步 µs 比值。
结论部分只陈述数字和预判规则（dispatch_ab_mock/NUMA测试设计.md §4）命中的那一条，不替人下判断。

`aclp|` 行（可选，来自有卡的鲲鹏 920 跑 acl/run_acl.sh）是 mock=acl-h2d 口径：跨界调用真实发到 ACL 运行时。
把它和同机 count-only 的 r| / p| 行对比，给出 B 节省的"真实占比"和每次跨界调用的驱动入口成本；没有 aclp| 行时只说明口径。
"""
import argparse
import json
import re
import statistics
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
NA = "NA"


def repo_release():
    """仓库当前版本（根目录 VERSION，经 tools/repo_version.py）。没有时返回 None。"""
    try:
        import repo_version
        return repo_version.get().get("release")
    except Exception:  # noqa: BLE001
        return None


def version_note(d):
    """ver| 行（r3 起有）和仓库当前 VERSION 的对照。返回 (给 render 的版本说明, 警告或 None)。
    旧的 v1 文字没有 ver| 行：只说明"未标版本"，不提醒。"""
    v = (d.get("ver") or [None])[0]
    cur = repo_release()
    if v is None:
        return "汇报未标版本（r3 之前的文字汇报没有 ver| 行）", None
    rel = v.get("label") or NA
    shown = f"汇报版本 {rel}（{v.get('date', NA)}）" + (f"，仓库当前 {cur}" if cur else "")
    if cur and rel != cur:
        return shown, f"这份汇报来自其他版本（{rel}），仓库当前是 {cur}：结论草稿按当前版本的规则解析，数字只代表 {rel} 那一版的脚本和补丁。"
    return shown, None
CI = {"N2(aarch64 CI)": ROOT / "ci-results/aarch64/openeuler_openeuler_24.03-lts/report.json",
      "EPYC(x86_64 CI)": ROOT / "ci-results/x86_64/openeuler_openeuler_24.03-lts/report.json"}


def extract(text):
    m = re.search(r"<<<鲲鹏图下发主机侧测试 文字汇报 v1>>>(.*?)<<<结束>>>", text, re.S)
    return m.group(1) if m else text


def parse(text):
    d = {"kv": {}, "r": [], "p": [], "nr": [], "nk": [], "perf": [], "aclp": [], "r023": [], "ver": []}
    for line in extract(text).splitlines():
        line = line.strip().lstrip("\ufeff")
        if not line or line.startswith("#") or line.startswith("<<<"):
            continue
        if "|" in line and line.split("|", 1)[0] in ("r", "p", "nr", "nk", "perf", "aclp", "r023", "ver"):
            tag, rest = line.split("|", 1)
            parts = rest.split("|")
            item = {"label": parts[0]}
            for kv in parts[1:]:
                if "=" in kv:
                    k, v = kv.split("=", 1)
                    item[k.strip()] = v.strip()
            if tag == "ver":  # ver|<版本>|<日期>：没有 key=value，日期在第 3 段
                item["date"] = parts[1] if len(parts) > 1 else NA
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


CROSSINGS_PER_STEP = 144  # 36 层 × 每层 4 次跨界调用（begin / 算子 / end / record），三者相同


def analyze_acl(d, tables):
    """aclp| 行：有卡的鲲鹏 920 上，跨界调用真实发到 ACL 运行时（mode=acl-h2d）。

    三种口径逐步相减，每一差只含一种成本：
      count-only（r| / p|，NPU 调用只计数）→ acl-fake（同机，只多注入逻辑的 Python 开销）→ acl-h2d（再加真实驱动入口）
    所以 驱动入口成本 = A(acl-h2d) − A(acl-fake)；没有 acl-fake 行时退而用 A(acl-h2d) − A(count-only)（含注入开销，偏大）。
    "真实占比" = acl-h2d 口径下 B 相对 A 的节省比例。
    """
    out = {"probe": None, "rows": [], "verdicts": [], "warnings": []}
    rows = [x for x in d["aclp"] if x.get("label") not in (None, "NA", "probe")]
    probe = next((x for x in d["aclp"] if x.get("label") == "probe"), None)
    out["probe"] = probe
    if not rows and not probe:
        out["verdicts"].append("没有 ACL 结果（aclp|NA）：全部数字是 count-only 口径，不含任何驱动成本；真实占比要等有卡的鲲鹏 920 跑 acl/run_acl.sh。")
        return out
    W, V = out["warnings"], out["verdicts"]
    if probe is not None and probe.get("ok") != "1":
        if probe.get("failed") in (None, "NA"):
            W.append("没有探测文件（results/acl_capabilities.json）：acl-fake 行只能验证注入逻辑；要真实占比请先跑 acl/run_acl.sh 的探测步骤。")
        else:
            W.append("ACL 探测没有通过（failed={}）：acl-h2d 的数字不应存在，核对是不是旧文件。".format(probe.get("failed")))
    if probe is None:
        W.append("缺少 aclp|probe 行：无法用探测单价交叉核对整步多出的驱动成本。")
    mode = d["kv"].get("acl")
    real = [x for x in rows if x.get("mode", "acl-h2d") == "acl-h2d"]
    fake = [x for x in rows if x.get("mode") == "acl-fake"]
    if real and mode in (None, "count-only"):
        W.append("acl= 字段是 count-only 但有 acl-h2d 行：字段与表格不一致，抄写时可能抄错。")
    if not real and mode == "acl-h2d":
        W.append("acl=acl-h2d 但没有 acl-h2d 的整步行：ACL 后端的 run_ab 结果缺失。")
    if real and not fake:
        W.append("没有 acl-fake 行：驱动入口成本只能按 A(acl-h2d) − A(count-only) 估，里面含注入逻辑的开销，偏大。")
    prices = {k: num((probe or {}).get(k)) for k in ("h2d64", "rec", "sync")}
    for x in real:
        op = str(x.get("op", "fia"))
        name = "FIA" if op == "fia" else "PA"
        A, B, BP = num(x.get("A")), num(x.get("B")), num(x.get("BP"))
        sav = num(x.get("sav")) if x.get("sav") not in (None, "NA") else (100 * (1 - B / A) if A and B else None)
        row = {"label": x["label"], "op": op, "A": A, "B": B, "BP": BP, "sav": sav, "jitter": num(x.get("jitter")),
               "mock": None, "fake": None, "driver_us_per_step": None, "driver_us_per_crossing": None, "basis": None}
        # 同机 count-only 行：优先同名放置，否则用该算子的第一行
        table = tables.get(f"{name} 36 层 / 8 请求")
        same = next((r for r in table if r["label"] == x["label"] and r["A"]), None) if table else None
        if same is None and table:
            same = table[0]
            W.append(f"ACL 行 {x['label']}（{name}）在同机 count-only 表里没有同名放置，用 {table[0]['label']} 代替对比。")
        if same:
            row["mock"] = {"label": same["label"], "A": same["A"], "sav": 100 * (1 - same["B"] / same["A"]) if same["B"] else None}
        fk = next((f for f in fake if f.get("op") == op and f.get("label") == x["label"] and num(f.get("A"))), None)
        base, basis = (num(fk["A"]), "acl-fake") if fk else ((same or {}).get("A"), "count-only")
        if fk:
            row["fake"] = {"A": base, "sav": 100 * (1 - num(fk["B"]) / base) if num(fk.get("B")) else None,
                           "inject_us_per_step": (base - same["A"]) if same and base > same["A"] else None}
        if A and base and A > base:
            row["driver_us_per_step"] = A - base
            row["driver_us_per_crossing"] = (A - base) / CROSSINGS_PER_STEP
            row["basis"] = basis
            pct = f"{sav:.0f}%" if sav is not None else "NA"
            V.append(f"真实占比（{x['label']}，{name}）：真实驱动入口下 A {A:.1f} / B {B:.1f} µs，B 节省 {pct}"
                     + (f"（count-only 口径 {row['mock']['sav']:.0f}%）" if row["mock"] and row["mock"]["sav"] is not None else "（没有同机 count-only 行）")
                     + f"；驱动入口让 A 每步多 {row['driver_us_per_step']:.1f} µs ≈ 每次跨界调用 {row['driver_us_per_crossing']:.2f} µs（相对 {basis}）。")
        else:
            V.append(f"真实占比（{x['label']}，{name}）：A {A or 0:.1f} / B {B or 0:.1f} µs，B 节省 {sav if sav is None else f'{sav:.0f}%'}（找不到可比的基线行）。")
        if x.get("jitter") and num(x["jitter"]) >= 1.5:
            W.append(f"ACL 行 {x['label']}（{name}）抖动 p75/p25={num(x['jitter']):.2f} ≥ 1.5：这一行降级参考。")
        if row["driver_us_per_step"] is not None and all(prices.values()):
            expect = 36 * (prices["h2d64"] + 3 * prices["rec"]) + prices["sync"]
            row["driver_expected_us"] = expect
            if not (0.5 * expect <= row["driver_us_per_step"] <= 2 * expect):
                W.append(f"ACL 行 {x['label']}（{name}）：整步多出 {row['driver_us_per_step']:.1f} µs，与探测单价折算的 {expect:.1f} µs 相差超过 2 倍，先看探测单价和负载。")
        if row["fake"] and row["fake"]["inject_us_per_step"] is not None:
            row["inject_us_per_crossing"] = row["fake"]["inject_us_per_step"] / CROSSINGS_PER_STEP
        out["rows"].append(row)
    if fake and not real:
        W.append("只有 acl-fake 行、没有 acl-h2d 行：假后端只验证注入逻辑，不能当真实占比。")
    return out


def analyze(d):
    out = {"env": d["kv"], "warnings": [], "verdicts": []}
    W, V = out["warnings"], out["verdicts"]
    out["version"], ver_warn = version_note(d)
    out["ver"] = d.get("ver") or []
    if ver_warn:
        W.append(ver_warn)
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
    # 0.23 ⑤ 老路径（r023| 行）：可选；A / B / blank 三份 json 的中位数，只陈述数字，不与 main 的 CI 参照比
    out["r023"] = d["r023"]
    for x in d["r023"]:
        A, B, Bl = num(x.get("A_step")), num(x.get("B_step")), num(x.get("blank_step"))
        if A and Bl and abs(Bl / A - 1) >= 0.05:
            W.append(f"0.23 {x['label']}（{x.get('op')} b{x.get('batch')}）：空白对照 blank 的整步 {Bl:.1f} µs 与 A {A:.1f} µs 相差 {100 * (Bl / A - 1):+.1f}%，"
                     "拷贝 + 打补丁 + 加载的流程本身引入了差异，B 的数字先不要用。")
        if A and B:
            pset = x.get("set") or "all"  # 没有 set= 的旧汇报：按"全部补丁"理解
            tag = "" if pset == "all" else f"，set={pset}"  # 旧汇报的文字保持原样，只在有集合名时多写一段
            V.append(f"0.23 ⑤ 老路径（{x['label']}，{str(x.get('op')).upper()} b{x.get('batch')}{tag}）：⑤ update A {num(x.get('A_update')) or 0:.1f} / B {num(x.get('B_update')) or 0:.1f} µs"
                     f"（B 省 {x.get('upd_save')}%）；整步 A {A:.1f} / B {B:.1f} µs（B 省 {x.get('step_save')}%）；一步跨界 A/B = {x.get('cross_a', 'NA')} / {x.get('cross_b', 'NA')}。"
                     + (f"每步堆块净增量 A/B = {x.get('allocA', NA)} / {x.get('allocB', NA)}，调用算子时 ⑤ 持有的字节数 A/B = {x.get('tmpA', NA)} / {x.get('tmpB', NA)}（只报告）。"
                        if x.get("allocA") is not None else ""))
    # ACL：有卡的鲲鹏 920 上跨界调用真实发到 ACL 运行时（mode=acl-h2d）。同一夹具下和 count-only 的 r| / p| 行对比，得到"真实占比"
    out["acl"] = analyze_acl(d, out["tables"])
    V.extend(out["acl"]["verdicts"])
    W.extend(out["acl"]["warnings"])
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
    L = ["# 鲲鹏测试机结果 vs CI 参照", "", f"{out.get('version') or '汇报未标版本'}；机器：{kv.get('cpu', 'NA')}；{kv.get('sockets', 'NA')} 路 / {kv.get('numa_nodes', 'NA')} 个 NUMA 节点 / {kv.get('cpus_total', 'NA')} 核；"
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
    r023 = out.get("r023") or []
    if r023:
        has_set = any(x.get("set") for x in r023)  # r3 之后：set= 补丁集合、allocA/B、tmpA/B；旧汇报没有这几项时表头不带上它们
        L += ["## vllm-ascend 0.23.0 ⑤ 图参数更新老路径（µs；blank = 空白对照，应与 A 相同）", ""]
        if has_set:
            L += ["| 放置 | 算子 | 批 | 补丁集合 | ⑤ update A | ⑤ update B | B 省 | 整步 A | 整步 B | B 省 | 整步 blank | 抖动 p75/p25 | 堆块净增量 A / B | 调用时持有字节 A / B |",
                  "|---|---|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|"]
            for x in r023:
                L.append(f"| {x['label']} | {str(x.get('op')).upper()} | {x.get('batch')} | {x.get('set') or 'all'} | {x.get('A_update', NA)} | {x.get('B_update', NA)} | {x.get('upd_save', NA)}% | "
                         f"{x.get('A_step', NA)} | {x.get('B_step', NA)} | {x.get('step_save', NA)}% | {x.get('blank_step', NA)} | {x.get('jitter', NA)} | "
                         f"{x.get('allocA', NA)} / {x.get('allocB', NA)} | {x.get('tmpA', NA)} / {x.get('tmpB', NA)} |")
        else:
            L += ["| 放置 | 算子 | 批 | ⑤ update A | ⑤ update B | B 省 | 整步 A | 整步 B | B 省 | 整步 blank | 抖动 p75/p25 |",
                  "|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|"]
            for x in r023:
                L.append(f"| {x['label']} | {str(x.get('op')).upper()} | {x.get('batch')} | {x.get('A_update', NA)} | {x.get('B_update', NA)} | {x.get('upd_save', NA)}% | "
                         f"{x.get('A_step', NA)} | {x.get('B_step', NA)} | {x.get('step_save', NA)}% | {x.get('blank_step', NA)} | {x.get('jitter', NA)} |")
        L.append("")
    acl = out.get("acl") or {}
    if acl.get("rows"):
        p = acl.get("probe") or {}
        L += [f"## ACL 后端（mode=acl-h2d：跨界调用真实发到 ACL 运行时；探测单价 µs：h2d64 {p.get('h2d64', 'NA')}，record {p.get('rec', 'NA')}，synchronize {p.get('sync', 'NA')}）", "",
              "| 放置 | 算子 | A | B | B+ | B 省（真实占比） | B 省（count-only） | A（acl-fake） | 注入开销 µs/步 | 驱动入口 µs/步 | 每次跨界 µs | 抖动 p75/p25 |",
              "|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|"]
        for r in acl["rows"]:
            m, f = r["mock"] or {}, r["fake"] or {}
            sav = f"{r['sav']:.0f}%" if r["sav"] is not None else "—"
            sav_m = f"{m['sav']:.0f}%" if m.get("sav") is not None else "—"
            af = f"{f['A']:.1f}" if f.get("A") else "—"
            inj = f"{f['inject_us_per_step']:.1f}" if f.get("inject_us_per_step") is not None else "—"
            dstep = f"{r['driver_us_per_step']:.1f}" if r["driver_us_per_step"] is not None else "—"
            dx = f"{r['driver_us_per_crossing']:.2f}" if r["driver_us_per_crossing"] is not None else "—"
            L.append(f"| {r['label']} | {'FIA' if r['op'] == 'fia' else 'PA'} | {r['A'] or '—'} | {r['B'] or '—'} | {r['BP'] or '—'} | {sav} | {sav_m} | {af} | {inj} | {dstep} | {dx} | {r['jitter'] or '—'} |")
        L.append("")
        L.append("真实占比 = 加上真实驱动入口成本后 B 的节省比例；count-only 列是同机不带 ACL 后端的同夹具比例。注入开销 = A(acl-fake) − A(count-only)，是包装函数本身的 Python 成本；驱动入口 = A(acl-h2d) − A(acl-fake)。")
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
acl=acl-h2d acl_dev=1
r|c0@n0/只绑核|A=420.1|B=250.2|BP=210.0|jitter=1.05
p|c0@n0/只绑核|A=425.0|B=196.0|BP=160.0|jitter=1.2
aclp|probe|ok=1|failed=NA|dev=1|lib=/usr/local/Ascend/ascend-toolkit/latest/lib64/libacl_rt.so|layout=h2d=1,d2h=2|h2d64=0.8|rec=0.5|sync=2.0|rt64=6.0
aclp|c0@n0/只绑核|mode=acl-h2d|op=fia|A=520.0|B=408.0|BP=390.0|sav=21.5|jitter=1.1
aclp|c0@n0/只绑核|mode=acl-fake|op=fia|A=450.0|B=280.0|BP=260.0|sav=37.8|jitter=1.0
aclp|c0@n0/只绑核|mode=acl-h2d|op=pa|A=525.0|B=354.0|BP=320.0|sav=32.6|jitter=1.2
r023|c0@n0/只绑核|op=fia|batch=8|layers=36|A_update=74.5|B_update=73.6|A_step=230.0|B_step=220.0|blank_step=231.0|upd_save=1.2|step_save=4.3|jitter=1.05
r023|c0@n0/只绑核|op=pa|batch=8|layers=36|A_update=87.8|B_update=48.3|A_step=240.0|B_step=200.0|blank_step=255.0|upd_save=45.0|step_save=16.7|jitter=1.10
r023|c0@n0/只绑核|op=fia|batch=8|layers=36|set=210|A_update=74.5|B_update=60.0|A_step=230.0|B_step=215.0|blank_step=231.0|upd_save=19.5|step_save=6.5|jitter=1.05|n=2|allocA=1|allocB=0|tmpA=2064|tmpB=2100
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
    # 0.23 ⑤ 老路径（r023| 行）：v1 向后兼容 —— 没有 r023| 行时一切照旧
    check(f"解析出 3 行 r023（FIA / PA 各 1 行没有 set=，另 1 行 set=210；实际 {len(out['r023'])}）", len(out["r023"]) == 3 and out["r023"][1]["B_update"] == "48.3" and "set" not in out["r023"][0])
    v = " ".join(out["verdicts"])
    check("0.23 结论：PA ⑤ update B 省 45.0%", "0.23 ⑤ 老路径（c0@n0/只绑核，PA b8）" in v and "B 省 45.0%" in v)
    w = " ".join(out["warnings"])
    check("PA 的 blank 整步 255 对 A 240 相差 +6.2% ≥ 5% → 警告；FIA 的 231 对 230 不警告",
          "+6.2%" in w and "（pa b8）" in w and "（fia b8）" not in w)
    x210 = next((x for x in out["r023"] if x.get("set") == "210"), None)
    check("带 set= 的 r023 行（r3 之后）：解析出集合名和行尾的 allocA / allocB / tmpA / tmpB",
          x210 is not None and x210.get("B_update") == "60.0" and (x210.get("allocA"), x210.get("allocB"), x210.get("tmpA"), x210.get("tmpB")) == ("1", "0", "2064", "2100"))
    check("set=210 的结论行写明集合名和两个分配口径；没有 set= 的两行文字不变",
          "0.23 ⑤ 老路径（c0@n0/只绑核，FIA b8，set=210）" in v and "每步堆块净增量 A/B = 1 / 0" in v and v.count("只报告") == 1 and "，set=all" not in v)
    check("没有 set= 的行在表里记 all；有 set= 的行照实写", "| c0@n0/只绑核 | FIA | 8 | all | 74.5 | 73.6 |" in md and "| c0@n0/只绑核 | FIA | 8 | 210 | 74.5 | 60.0 |" in md and "| 1 / 0 | 2064 / 2100 |" in md)
    check("渲染出 0.23 表", "## vllm-ascend 0.23.0 ⑤ 图参数更新老路径" in md and "| FIA | 8 | all | 74.5 | 73.6 | 1.2% | 230.0 | 220.0 | 4.3% | 231.0 | 1.05 | NA / NA | NA / NA |" in md)
    # ver| 行（r3 起）：没有这一行的旧 v1 文字仍能解析；有而和仓库当前版本不同时提醒
    cur = repo_release()
    check("旧文字（没有 ver| 行）：不提醒、头部写明未标版本", not out["ver"] and not [x for x in out["warnings"] if "其他版本" in x] and "汇报未标版本" in md)
    out_v = analyze(parse(text.replace("<<<鲲鹏图下发主机侧测试 文字汇报 v1>>>\n", "<<<鲲鹏图下发主机侧测试 文字汇报 v1>>>\nver|r0|2026-01-01\n", 1)))
    wv = [x for x in out_v["warnings"] if "其他版本" in x]
    check("ver|r0|2026-01-01 和仓库当前版本不同：提醒「这份汇报来自其他版本」", len(out_v["ver"]) == 1 and len(wv) == 1 and f"仓库当前是 {cur}" in wv[0] and "汇报版本 r0（2026-01-01）" in render(out_v))
    if cur:
        out_s = analyze(parse(text.replace("<<<鲲鹏图下发主机侧测试 文字汇报 v1>>>\n", f"<<<鲲鹏图下发主机侧测试 文字汇报 v1>>>\nver|{cur}|2026-12-03\n", 1)))
        check(f"ver|{cur}|… 和仓库当前版本相同：不提醒", not [x for x in out_s["warnings"] if "其他版本" in x])
    out3 = analyze(parse(re.sub(r"^r023\|.*\n", "", text, flags=re.M)))  # 去掉 r023| 行 = 旧版 v1 文字
    check("没有 r023| 行（v1 文字）：无 0.23 表、无 0.23 结论与警告，其余结论不变",
          not out3["r023"] and "0.23" not in render(out3) and "+14.3%" in " ".join(out3["verdicts"]) and not [x for x in out3["warnings"] if "0.23" in x])
    # ACL（aclp| 行）：真实占比、驱动入口成本、与探测单价的交叉核对
    acl = out["acl"]
    check(f"解析出 1 行探测 + 2 行 acl-h2d（acl-fake 行只作基线，不进表；实际 {len(acl['rows'])} 行）", len(acl["rows"]) == 2 and (acl["probe"] or {}).get("h2d64") == "0.8")
    v = " ".join(acl["verdicts"])
    check("真实占比：FIA 加驱动入口后 B 节省 22%，count-only 口径 40%", "真实占比（c0@n0/只绑核，FIA）" in v and "B 节省 22%（count-only 口径 40%）" in v)
    check("驱动入口成本按 acl-fake 基线：A 每步多 70.0 µs ≈ 每次跨界 0.49 µs（相对 acl-fake）", "每步多 70.0 µs" in v and "每次跨界调用 0.49 µs（相对 acl-fake）" in v)
    check("注入开销 = A(acl-fake) − A(count-only) = 29.9 µs/步", acl["rows"][0]["fake"]["inject_us_per_step"] == 29.899999999999977 or abs(acl["rows"][0]["fake"]["inject_us_per_step"] - 29.9) < 1e-6)
    check("PA 行（没有 acl-fake 基线）退回 count-only：33%，驱动入口 100.0 µs（相对 count-only）",
          "PA）：真实驱动入口下 A 525.0 / B 354.0 µs，B 节省 33%（count-only 口径 54%）；驱动入口让 A 每步多 100.0 µs" in v and "（相对 count-only）" in v)
    w = " ".join(acl["warnings"])
    check("探测单价交叉核对在 2 倍以内，无警告；字段与表格一致", "相差超过 2 倍" not in w and "不一致" not in w and "不比" not in w)
    check("渲染出 ACL 表，含真实占比、count-only、acl-fake 基线、注入开销、驱动入口各列",
          "## ACL 后端" in md and "| c0@n0/只绑核 | FIA | 520.0 | 408.0 | 390.0 | 22% | 40% | 450.0 | 29.9 | 70.0 | 0.49 | 1.1 |" in md)
    # 没有 ACL 结果的文字（950 无卡机）：只有一句说明，没有警告
    out2 = analyze(parse(text.replace("acl=acl-h2d acl_dev=1\n", "").split("aclp|probe")[0] + "perf|NA\n" + text.split("perf|NA", 1)[1]))
    check("没有 aclp| 行：结论里说明是 count-only 口径，且无 ACL 相关警告",
          "没有 ACL 结果" in " ".join(out2["verdicts"]) and not out2["acl"]["warnings"] and not out2["acl"]["rows"])
    check("原有结论（auto 惩罚、跨节点规则、B 节省范围）不受 ACL 段影响",
          "+14.3%" in " ".join(out["verdicts"]) and "跨节点 ≥ 5%" in " ".join(out["verdicts"]) and "38%–43%" in " ".join(out["verdicts"]))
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
