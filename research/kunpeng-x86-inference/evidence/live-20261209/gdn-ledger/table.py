"""Render the two-host ledger as a markdown table.

Usage: python3 table.py ARM_MARK_US X86_MARK_US   (per-mark probe cost, microseconds, from clk.py)
Raw values come from arm.json / x86.json produced by analyze.py.
"""
import json
import statistics as st
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
LABEL = {"wait_connector": "等上一层的读写栅栏", "conv": "因果卷积", "gating": "门控计算", "gather_state": "取出上一轮状态",
         "l2norm_q": "查询向量归一化", "l2norm_k": "键向量归一化", "v_contig": "值向量拷贝", "g_cast_contig": "门控转单精度拷贝",
         "beta_contig": "β 拷贝", "state_contig": "状态拷贝", "q_bnsd_contig": "查询向量换布局拷贝",
         "k_bnsd_contig": "键向量换布局拷贝", "v_bnsd_contig": "值向量换布局拷贝",
         "state_transpose_contig": "状态转置拷贝", "state_gather_contig": "状态转置拷贝", "fused_fwd": "分块注意力主计算",
         "final_fill_contig": "结果状态拷贝", "final_transpose_contig": "结果状态转置拷贝", "scatter_state": "写回状态"}


def host(name):
    d = json.loads((HERE / f"{name}.json").read_text())
    steps = {}
    for t in d["trials"].values():
        for k, v in t["serial"]["steps"].items():
            steps.setdefault(k, {"wall": [], "cpu": [], "n": v["count"]})
            steps[k]["wall"].append(v["wall"])
            steps[k]["cpu"].append(v["cpu"])
    out = {k: dict(wall=st.median(v["wall"]), cpu=st.median(v["cpu"]), n=v["n"]) for k, v in steps.items()}
    spans = [t["serial"]["span"] for t in d["trials"].values()]
    ttft = {kind: st.median([x["ttft"] for x in d[kind]["serial"]]) for kind in ("plain", "probe") if d[kind]["serial"]}
    return out, st.median(spans), ttft, len(d["trials"]), len(d["plain"]["serial"])


if __name__ == "__main__":
    arm_mark, x86_mark = float(sys.argv[1]), float(sys.argv[2])
    arm, arm_span, arm_ttft, arm_n, arm_plain_n = host("arm")
    x86, x86_span, x86_ttft, x86_n, x86_plain_n = host("x86")
    print("| 步骤 | 每次调用次数 | 鲲鹏 过了多久 | 鲲鹏 CPU 实际在跑 | x86 过了多久 | x86 CPU 实际在跑 | 鲲鹏÷x86 |")
    print("|---|---|---|---|---|---|---|")
    tot = [0.0] * 4
    for k in arm:
        a, x = arm[k], x86.get(k)
        if x is None:
            continue
        aw, ac = a["wall"] - a["n"] * arm_mark / 1e3, a["cpu"] - a["n"] * arm_mark / 1e3
        xw, xc = x["wall"] - x["n"] * x86_mark / 1e3, x["cpu"] - x["n"] * x86_mark / 1e3
        tot = [tot[0] + aw, tot[1] + ac, tot[2] + xw, tot[3] + xc]
        print(f"| {LABEL.get(k, k)} | {a['n']} | {aw:.2f} ms | {ac:.2f} ms | {xw:.2f} ms | {xc:.2f} ms | {aw / xw:.1f} 倍 |")
    print(f"| **合计** | | **{tot[0]:.1f} ms** | **{tot[1]:.1f} ms** | **{tot[2]:.1f} ms** | **{tot[3]:.1f} ms** | **{tot[0] / tot[2]:.1f} 倍** |")
    print()
    print(f"探针试次数 鲲鹏 {arm_n} / x86 {x86_n}；无探针对照片数 鲲鹏 {arm_plain_n} / x86 {x86_plain_n}")
    for name, tt, span in (("鲲鹏", arm_ttft, arm_span), ("x86", x86_ttft, x86_span)):
        print(f"{name}: 无探针首字延迟 {tt['plain']:.2f} ms，带探针 {tt['probe']:.2f} ms，计时器拖慢 {tt['probe'] - tt['plain']:+.2f} ms；"
              f"带探针时 24 层合计占 {span:.1f} ms")
