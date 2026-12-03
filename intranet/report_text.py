#!/usr/bin/env python3
"""把测试结果压成一块纯文字汇报（约 40 行，只有数字），内网 agent 打印出来、人工抄出内网。

    bash intranet/report_text.sh            # = python3 intranet/report_text.py > dispatch_ab_mock/results/report_text.txt
    python3 intranet/report_text.py          # 打印到 stdout

为什么要它：内网的文件带不出来时，这块文字就是全部交付物。格式固定（v1），外网用
`python3 tools/compare_text_report.py <文字>` 解析并和 CI 数字对比。一行一个字段，`key=value`；
表格行以 `r|` `p|` `nr|` `nk|` `perf|` `aclp|` `r023|` 开头，r3 起另有一行 `ver|<版本>|<日期>`（来自仓库根目录 VERSION）。抄写时保持一行一项、不要改数字、不要删行；某项没有就写 NA。

读取：results/ab_*.json（run_all.sh，只绑核）、results/ab023_*.json（acl/run_023.sh：vllm-ascend 0.23.0 的 ⑤ 老路径 A/B，有结果才多出 r023| 行）、results/numa_runs/ab_*.json 与 numa_*.json（run_numa.sh）、
results/acl_capabilities.json 与 results/acl_runs/ab_*.json（acl/run_acl.sh：有卡的鲲鹏 920 上跨界调用真实发到 ACL 运行时；没跑就写 aclp|NA）、
check_env.txt / host_env.txt（CPU 型号、节点数）、perf_*.csv、agent_report.md（commit、异常）。
`acl=` 字段：count-only（默认，NPU 调用只计数）或 acl-h2d（真实 ACL 调用）。
"""
import glob
import json
import os
import re
import statistics
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
RESULTS = Path(os.environ["AB_RESULTS"]) if os.environ.get("AB_RESULTS") else ROOT / "dispatch_ab_mock" / "results"  # AB_RESULTS：换个结果目录（CI 容器）
NA = "NA"
sys.path.insert(0, str(ROOT / "tools"))  # 仓库版本号（VERSION）在 tools/repo_version.py


def repo_version_info():
    """读根目录 VERSION（tools/repo_version.py）。文件或脚本不在时返回空字典：汇报照常生成，ver| 行写 NA。"""
    try:
        import repo_version
        return repo_version.get()
    except Exception:  # noqa: BLE001
        return {}


def version_lines():
    """ver|<release>|<date>：这份汇报来自哪一版仓库（r3 起有；旧的 v1 文字没有这一行，外网仍能解析）。

    同时检查结果目录里 ab023_*.json / ab_*.json 的 repo_release 是否一致：混进了别的版本写出的结果时，多一行警告列出各版本的文件数。
    没有 repo_release 的旧 json 只计数、不算一个版本（它们和任何版本都不冲突）。
    """
    info = repo_version_info()
    L = [f"ver|{info.get('release') or NA}|{info.get('date') or NA}"]
    tally, unmarked = {}, 0
    for pattern in ("ab023_*.json", "ab_*.json"):
        for p in sorted(glob.glob(str(RESULTS / pattern))):
            r = load_json(p)
            if not r or not r.get("cpus"):
                continue
            rel = r.get("repo_release")
            if rel:
                tally[rel] = tally.get(rel, 0) + 1
            else:
                unmarked += 1
    if len(tally) > 1:
        detail = "，".join(f"{k} × {v} 份" for k, v in sorted(tally.items()))
        L.append(f"# 警告：结果目录里 json 的 repo_release 不一致（{detail}" + (f"；另有 {unmarked} 份没有 repo_release" if unmarked else "")
                 + "）。混进了别的版本写出的结果：把旧的 ab023_*.json / ab_*.json 移走再重新生成汇报")
    return L


def _read(p):
    try:
        return Path(p).read_text(encoding="utf-8", errors="replace")
    except OSError:
        return ""


def latest(pattern):
    fs = sorted(glob.glob(str(RESULTS / pattern)))
    return Path(fs[-1]) if fs else None


def load_json(p):
    try:
        return json.loads(Path(p).read_text(encoding="utf-8"))
    except (OSError, ValueError):
        return None


def fx_of(sec, op, batch=8):
    return next((f for f in sec.get("fixtures", []) if f["op"] == op and f["layers"] == 36 and f["batch"] == batch and f["spec"] == 0), None)


def f1(v):
    return f"{v:.1f}" if isinstance(v, (int, float)) else NA


def jitter(fx):
    st = (fx or {}).get("stats") or {}
    p25, p75 = st.get("A/step", {}).get("p25_us"), st.get("A/step", {}).get("p75_us")
    return f"{p75 / p25:.3f}" if p25 and p75 else NA


def lscpu_field(text, name):
    m = re.search(rf"^{re.escape(name)}:\s*(.+)$", text or "", re.M)
    return m.group(1).strip() if m else None


def env_lines(reports):
    env = next((r["env"] for r in reports if r and r.get("env")), {})
    src = next((r["source"] for r in reports if r and r.get("source")), {})
    params = next((r["params"] for r in reports if r and r.get("params")), {})
    corr = next((r.get("correctness") for r in reports if r and r.get("correctness")), {})
    dev = any(r.get("dev_mode") for r in reports if r)
    host = _read(RESULTS / "host_env.txt")
    lscpu = env.get("lscpu") or ""
    text = host or lscpu
    model = lscpu_field(text, "Model name") or lscpu_field(text, "BIOS Model name") or NA
    bio = lscpu_field(text, "BIOS Model name")
    if bio and bio != model:
        model = f"{model} / {bio}"
    affinity = env.get("affinity") or []
    L = []
    L.append(f"host={env.get('hostname', NA)} arch={env.get('machine', NA)} python={env.get('python', NA)} docker={1 if env.get('in_docker') else 0}")
    L.append(f"cpu={model}")
    L.append(f"sockets={lscpu_field(text, 'Socket(s)') or NA} numa_nodes={lscpu_field(text, 'NUMA node(s)') or NA} cpus_total={lscpu_field(text, 'CPU(s)') or NA} "
             f"cpus_allowed={len(affinity) or NA} mems_allowed={_mems(env)}")
    gov = env.get("scaling_governor")
    gov = ",".join(sorted(set(gov))) if isinstance(gov, list) else (gov or NA)
    load = NA
    m = re.search(r"loadavg[: ]+([\d. ]+\d)", _read(RESULTS / "check_env.txt"))
    if m:
        load = m.group(1).strip()
    L.append(f"governor={gov} loadavg={load}")
    L.append(f"source={str(src.get('head_commit', NA))[:12]} sha_ok={1 if src.get('head_commit') else 0} devmode={1 if dev else 0}")
    L.append(f"rounds={params.get('rounds', NA)} loops={params.get('loops', NA)} matrix={params.get('matrix', NA)} variants={'+'.join(params.get('variants', [])) or NA}")
    L.append(f"correct={corr.get('equivalence_checks', NA)}/{corr.get('trace_checks', NA)}/{corr.get('fallback_checks', NA)}")
    acl, acl_cap = acl_status(reports)
    L.append(f"acl={acl} acl_dev={acl_cap.get('device_count', NA) if acl_cap else NA}")
    return L


def acl_status(reports):
    """acl= 字段：count-only（没跑 ACL 后端）或 acl-h2d / acl-fake（最近一份 ab_*.json 的 mock.mode）。
    同时返回探测文件（results/acl_capabilities.json），没有就 None。"""
    modes = [str((r.get("mock") or {}).get("mode") or "count-only") for r in reports if r]
    for m in ("acl-h2d", "acl-fake"):  # 真实 ACL 优先于假后端
        if m in modes:
            return m, load_json(RESULTS / "acl_capabilities.json")
    return "count-only", load_json(RESULTS / "acl_capabilities.json")


def acl_lines():
    """acl 段：有卡的鲲鹏 920 上，跨界调用真实发到 ACL 运行时（run_ab.py --acl-backend）。

    aclp|probe|…      探测摘要与单价
    aclp|<放置>|mode=acl-h2d|…  真实 ACL：整步 µs，与 r| / nr| 同一夹具口径（36 层 / 8 请求）
    aclp|<放置>|mode=acl-fake|…  假后端（同机）：只多出注入逻辑本身的 Python 开销，是算"驱动入口成本"时的扣除基线
    """
    cap = load_json(RESULTS / "acl_capabilities.json")
    runs = [load_json(p) for p in sorted(glob.glob(str(RESULTS / "acl_runs" / "ab_*.json")) + glob.glob(str(RESULTS / "acl_numa_runs" / "ab_*.json")))]
    runs = [r for r in runs if r and str((r.get("mock") or {}).get("mode")) != "count-only"]
    if not cap and not runs:
        return ["# acl：没有结果（这台机器没有卡或没跑 --acl-backend；见 acl/AGENT_TASK.md）", "aclp|NA"], cap
    L = ["# acl：mode=acl-h2d 跨界调用真实发到 ACL 运行时；mode=acl-fake 假后端（只有注入逻辑的开销）。单价 µs=h2d64（异步 H2D 64 B 入队）rec（record_event）"
         "sync（空闲 synchronize_stream）rt64（64 B 异步 H2D+同步）；整步 µs；sav=B 相对 A 的节省 %"]
    if cap:
        pr = cap.get("prices_us") or {}

        def pk(k):
            v = pr.get(k)
            return f"{v:.2f}" if isinstance(v, (int, float)) else NA
        L.append(f"aclp|probe|ok={1 if cap.get('ok') else 0}|failed={cap.get('failed_at') or NA}|dev={cap.get('device_count', NA)}|lib={cap.get('library', {}).get('resolved_path') or cap.get('library', {}).get('path') or NA}"
                 f"|layout={cap.get('memcpy_kind_layout') or NA}|h2d64={pk('h2d_async_pinned_64B')}|rec={pk('record_event')}|sync={pk('synchronize_stream_idle')}|rt64={pk('h2d_async_pinned_plus_sync_64B')}")
    else:
        L.append("aclp|probe|ok=0|failed=NA")
    for r in runs:
        mode = str((r.get("mock") or {}).get("mode") or "acl-h2d")
        for sec in r.get("cpus", []):
            for tag, op in (("r", "fia"), ("p", "pa")):
                fx = fx_of(sec, op)
                m = (fx or {}).get("median_us", {})
                A, B = m.get("A/step"), m.get("B/step")
                sav = f"{100 * (1 - B / A):.1f}" if A and B else NA
                L.append(f"aclp|{sec.get('label') or sec.get('cpu')}|mode={mode}|op={op}|A={f1(A)}|B={f1(B)}|BP={f1(m.get('B+/step'))}|sav={sav}|jitter={jitter(fx)}")
    return L, cap


def _mems(env):
    m = env.get("mems_effective") or ""
    return m.strip() if isinstance(m, str) and m.strip() else NA


def run_all_lines():
    p = latest("ab_*.json")
    r = load_json(p) if p else None
    if not r or not r.get("cpus"):
        return ["# run_all：没有结果（NA）"], None
    L = ["# run_all（只绑核）。整步 µs：A=main B=优化 B+=进阶；jitter=A step 的 p75/p25。r=FIA p=PA，36 层/8 请求"]
    for sec in r["cpus"]:
        for tag, op in (("r", "fia"), ("p", "pa")):
            fx = fx_of(sec, op)
            m = (fx or {}).get("median_us", {})
            L.append(f"{tag}|{sec.get('label') or sec.get('cpu')}|A={f1(m.get('A/step'))}|B={f1(m.get('B/step'))}|BP={f1(m.get('B+/step'))}|jitter={jitter(fx)}")
    return L, r


def perf_lines():
    L = ["# perf：每步硬件计数器（perf 不可用则 NA）"]
    ps = sorted(glob.glob(str(RESULTS / "perf_*.csv")))
    if not ps:
        L.append("perf|NA")
        return L
    import csv
    for p in ps:
        try:
            for row in csv.DictReader(open(p, encoding="utf-8")):
                cells = [f"{k}={v}" for k, v in row.items() if k and v]
                L.append("perf|" + "|".join(cells)[:300])
        except OSError:
            pass
    return L[:12]


def numa_lines():
    nj = latest("numa_*.json")
    n = load_json(nj) if nj else None
    if not n:
        return ["# numa：没有结果（NA）", "nr|NA"], None
    L = ["# numa 放置方案表。整步 µs；ver=新分配大块内存落在目标节点的百分比（local/same_socket/cross_socket 应为 100%）"]
    for x in n.get("rows", []):
        ver = x.get("ver")
        ver = f"{ver:.0f}%" if isinstance(ver, (int, float)) else NA
        L.append(f"nr|{x.get('label')}|ver={ver}|A={f1(x.get('A'))}|B={f1(x.get('B'))}|BP={f1(x.get('BP'))}")
    L.append("# numa 按类型。n=方案数 A/B=平均整步 µs pen=A 相对最优本地的百分比")
    for kind, d in n.get("by_kind", {}).items():
        pen = d.get("A_penalty_pct")
        L.append(f"nk|{kind}|n={d.get('n', NA)}|A={f1(d.get('A_mean_us'))}|B={f1(d.get('B_mean_us'))}|pen={f1(pen) if pen is not None else NA}")
    return L, n


def other_lines():
    rep = _read(RESULTS / "agent_report.md")
    commit = NA
    m = re.search(r"仓库 commit[:：]\s*([0-9a-f]{7,40})", rep)
    if m:
        commit = m.group(1)[:12]
    else:
        for p in glob.glob(str(RESULTS / "check_env.txt")):
            m = re.search(r"commit[:： ]+([0-9a-f]{7,40})", _read(p))
            if m:
                commit = m.group(1)[:12]
    anomaly = NA
    m = re.search(r"异常[:：]\s*(.+)", rep)
    if m:
        anomaly = re.sub(r"\s+", " ", m.group(1))[:200]
    return [f"commit={commit}", f"anomaly={anomaly}"]


def ab023_lines():
    """0.23 ⑤ 老路径的 A/B（acl/run_023_ab.py → results/ab023_*.json）。没有结果时不输出任何行，v1 文字汇报保持原样。

    r023|<放置>|op=fia|batch=8|layers=36|set=<补丁集合>|A_update=…|B_update=…|A_step=…|B_step=…|blank_step=…|upd_save=…|step_save=…|jitter=…|n=…|allocA=…|allocB=…|tmpA=…|tmpB=…
    A / B / blank 各来自一份 json（params.label），按 放置 + 算子 + 批大小 + 层数 + 补丁集合（params.patch_set，没有的旧 json 记作 all）对齐；缺的那项写 NA。
    sav = B 相对 A 的节省 %。allocA / allocB = 每步的 Python 堆块净增量（中位数），tmpA / tmpB = 调用算子时 ⑤ 仍持有的字节数：都只报告、不下结论，旧 json 没有就写 NA。
    """
    reps = [r for r in (load_json(p) for p in sorted(glob.glob(str(RESULTS / "ab023_*.json")))) if r and r.get("cpus")]
    if not reps:
        return []
    L = ["# 0.23 ⑤ 老路径（vllm-ascend 0.23.0，acl/run_023_ab.py）。µs：update=⑤ update_graph_params step=build+synchronize+replay+update；"
         "A=原样 B=patches/v0.23.0 的某个补丁集合（set=）blank=空白对照（补丁目录为空）；sav=B 相对 A 的节省 %；"
         "allocA/allocB=每步 Python 堆块净增量，tmpA/tmpB=调用算子时 ⑤ 仍持有的字节数（都只报告、不下结论）"]
    # groups[(放置, 算子, 批, 层数)][变体] = [同一变体的多份结果（A/B 交替几轮就各有几份）]
    groups = {}
    for r in reps:
        for sec in r["cpus"]:
            for fx in sec.get("fixtures", []):
                key = (sec.get("label") or sec.get("cpu"), fx["op"], fx["batch"], fx.get("layers", 36), r.get("params", {}).get("patch_set") or "all")
                if (fx.get("variant") or "A") == "blank":
                    key = key[:4] + ("blank",)   # 空白对照是空集合，各补丁集合共用同一份：按 放置 + 算子 + 批 + 层数 对齐，不按集合
                groups.setdefault(key, {}).setdefault(fx.get("variant") or "A", []).append(fx)
    for key, by_v in list(groups.items()):        # 没有自带空白对照的集合，借用同一 放置 / 算子 / 批 / 层数 的空集合空白对照（旧结果里 blank 带着集合名的照常可用）
        if "blank" not in by_v:
            by_v["blank"] = groups.get(key[:4] + ("blank",), {}).get("blank", [])

    def med(fxs, v, seg):
        """同一变体多份结果取中位数的中位数；没有返回 None。"""
        vals = [((fx.get("median_us") or {}).get(f"{v}/{seg}")) for fx in fxs or []]
        vals = [x for x in vals if isinstance(x, (int, float))]
        return statistics.median(vals) if vals else None

    def jitter_of(fxs):
        st = ((fxs or [{}])[0].get("stats") or {}).get("A/step") or {}
        p25, p75 = st.get("p25_us"), st.get("p75_us")
        return f"{p75 / p25:.3f}" if p25 and p75 else NA

    def alloc(fxs, v, part):
        """每步堆块净增量（step）或调用算子时 ⑤ 持有的字节数（tmp）：同一变体多份结果取中位数；旧 json 没有这项返回 None。"""
        vals = []
        for fx in fxs or []:
            a = fx.get("alloc_per_step") or {}
            x = a.get("step_median") if part == "step" else (a.get("tmp_bytes") or {}).get("median")
            if isinstance(x, (int, float)):
                vals.append(x)
        if not vals:
            return None
        m = statistics.median(vals)
        return str(int(m)) if float(m).is_integer() else f"{m:.1f}"

    for (label, op, batch, layers, pset), by_v in sorted(groups.items(), key=lambda kv: (kv[0][1], kv[0][2], kv[0][4], str(kv[0][0]))):
        if pset == "blank" and not (by_v.get("A") or by_v.get("B")):
            continue   # 只有空白对照的空集合行不输出：blank_step 已经写进各补丁集合的 r023| 行
        def save(seg):
            a, b = med(by_v.get("A"), "A", seg), med(by_v.get("B"), "B", seg)
            return f"{100 * (1 - b / a):.1f}" if a and b else NA
        L.append(f"r023|{label}|op={op}|batch={batch}|layers={layers}|set={pset}|A_update={f1(med(by_v.get('A'), 'A', 'update'))}|B_update={f1(med(by_v.get('B'), 'B', 'update'))}"
                 f"|A_step={f1(med(by_v.get('A'), 'A', 'step'))}|B_step={f1(med(by_v.get('B'), 'B', 'step'))}|blank_step={f1(med(by_v.get('blank'), 'blank', 'step'))}"
                 f"|upd_save={save('update')}|step_save={save('step')}|jitter={jitter_of(by_v.get('A'))}|n={len(by_v.get('A') or [])}"
                 f"|allocA={alloc(by_v.get('A'), 'A', 'step') or NA}|allocB={alloc(by_v.get('B'), 'B', 'step') or NA}"
                 f"|tmpA={alloc(by_v.get('A'), 'A', 'tmp') or NA}|tmpB={alloc(by_v.get('B'), 'B', 'tmp') or NA}")
    return L


def build():
    top = [load_json(p) for p in sorted(glob.glob(str(RESULTS / "ab_*.json")))]
    numa = [load_json(p) for p in sorted(glob.glob(str(RESULTS / "numa_runs" / "ab_*.json")))]
    acl = [load_json(p) for p in sorted(glob.glob(str(RESULTS / "acl_runs" / "ab_*.json")) + glob.glob(str(RESULTS / "acl_numa_runs" / "ab_*.json")))]
    reports = [r for r in top + numa + acl if r]
    L = ["<<<鲲鹏图下发主机侧测试 文字汇报 v1>>>", "格式=一行一项 key=value；NA=没有；抄写时不要改数字、不要删行"]
    L += version_lines()  # ver|r3|2026-12-03：这份汇报来自哪一版仓库（r3 起；repo_release 不一致时后面多一行 # 警告）
    L += env_lines(reports) if reports else ["host=NA（results/ 下没有 ab_*.json）"]
    ra, _ = run_all_lines()
    L += ra
    L += perf_lines()
    nl, _ = numa_lines()
    L += nl
    L += ab023_lines()  # 0.23 ⑤ 老路径的 A/B：没有 ab023_*.json 时不加任何行，v1 文字汇报保持原样
    al, _ = acl_lines()
    L += al
    L.append("# 其他")
    L += other_lines()
    L.append("<<<结束>>>")
    return "\n".join(L)


if __name__ == "__main__":
    print(build())
