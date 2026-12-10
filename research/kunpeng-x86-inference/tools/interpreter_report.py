#!/usr/bin/env python3
"""生成“重编解释器（PGO + 跨文件合并 + 解除符号插入）”专题报告。

数据直接读 evidence/live-20261208 下的逐次 service-metrics.json；
代码段直接读当时的构建 / 启动 / 测量脚本，原样展示。
运行：python3 tools/interpreter_report.py → docs/interpreter-pgo.html
"""
import glob
import html
import json
import os
import statistics as st
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
EV = ROOT / "evidence" / "live-20261208"
OUT = ROOT / "docs" / "interpreter-pgo.html"
SRC = EV / "isa"
DEC = EV / "isa-decomp"


def esc(s):
    return html.escape(s, quote=False)


def med(xs):
    return st.median(xs)


def load(d):
    """返回 {臂: {轮次: 指标}}"""
    out = {}
    for f in sorted(glob.glob(str(d / "*" / "service-metrics.json"))):
        m = json.load(open(f))
        arm, rep = os.path.basename(os.path.dirname(f)).split("-")
        out.setdefault(arm, {})[int(rep)] = dict(
            ttft=med(m["ttft_ms"]), tpot=med(m["tpot_ms"]),
            cpu=m["cpu_s"] / m["output_tokens"] * 1000, ready=m["ready_s"],
            digest=m["correctness_digest"][:8], toks=m["output_tokens"])
    return out


A33 = load(EV / "isa-ab" / "results")
ATTR = load(DEC / "results-attr")
PROD = load(DEC / "results-prod")


def arm(d, name, key="ttft"):
    rs = sorted(d[name])
    return [d[name][r][key] for r in rs]


def pct(a, b):
    return (b - a) / a * 100


def sign(v, d=1):
    return ("+" if v > 0 else "−" if v < 0 else "") + f"{abs(v):.{d}f}%"


def code(path, start=None, end=None, note=""):
    """原样展示脚本片段。start/end 为 1 起的行号区间。"""
    lines = Path(path).read_text().splitlines()
    if start:
        lines = lines[start - 1:end]
    body = "\n".join(lines)
    return (f'<div class="code"><div class="codehd"><code>{esc(str(Path(path).relative_to(ROOT)))}</code>'
            f'{f"<span>{esc(note)}</span>" if note else ""}</div><pre>{esc(body)}</pre></div>')


def faster(d, a, b, key="ttft"):
    """同轮配对：b 比 a 快的轮数"""
    rs = sorted(d[a])
    return sum(1 for r in rs if d[b][r][key] < d[a][r][key]), len(rs)


def paired(d, a, b, key="ttft"):
    """同轮配对：b 相对 a 的百分比变化（各轮配对的中位数，与 docs 口径一致）；
    节省量（原单位）用两组中位数之差，和表格里展示的两列一致。"""
    rs = sorted(d[a])
    rel = [(d[b][r][key] - d[a][r][key]) / d[a][r][key] * 100 for r in rs]
    return med(rel), med(arm(d, b, key)) - med(arm(d, a, key))


# ---------- 图 ----------
PAL = {"system": "#9aa3ad", "base": "#2d6cdf", "sem": "#f29b3a", "pgoonly": "#8d6bd1",
       "pgo": "#39a86b", "tuned": "#d95555"}
NAME = {"system": "现网原版", "base": "普通构建（仅 -O3）", "sem": "+ 解除符号插入",
        "pgoonly": "+ 按运行数据优化", "pgo": "+ 跨文件合并（全套）", "tuned": "全套 + 鲲鹏专用 -mtune"}


def bars(d, order, title, note="", xref=None):
    vals = {a: med(arm(d, a)) for a in order}
    mx = max(vals.values())
    rows = []
    for a in order:
        v = vals[a]
        lo, hi = min(arm(d, a)), max(arm(d, a))
        extra = ""
        if xref:
            extra = (f'<span class="cmp">比 x86 {xref:.1f} ms 快 {sign(pct(xref, v))}，'
                     f'差 {v - xref:.1f} ms</span>')
        rows.append(
            f'<div class="brow"><div class="bname"><i style="background:{PAL[a]}"></i>{NAME[a]}</div>'
            f'<div class="btrack"><div class="bar" style="width:{v / mx * 100:.1f}%;background:{PAL[a]}"></div>'
            f'<span class="bval">{v:.1f} ms</span></div>'
            f'<div class="brange">{lo:.1f} ～ {hi:.1f}</div>{extra}</div>')
    return (f'<figure class="chart"><figcaption>{title}</figcaption>{"".join(rows)}'
            f'{f"<p class=note>{note}</p>" if note else ""}</figure>')


def rounds(d, order, title, note=""):
    W, H, L, R, T, B = 860, 300, 46, 150, 24, 36
    xs = [sorted(d[a]) for a in order]
    reps = sorted(set(r for a in order for r in d[a]))
    allv = [d[a][r]["ttft"] for a in order for r in d[a]]
    lo, hi = min(allv) - 2, max(allv) + 2
    raw = (hi - lo) / 4
    step = next(x for x in (1, 2, 2.5, 5, 10, 20, 25, 50) if x >= raw)  # 取整的刻度
    import math
    lo = math.floor(lo / step) * step
    hi = math.ceil(hi / step) * step
    ticks = int(round((hi - lo) / step))
    def X(r):
        return L + (r - 1) / (len(reps) - 1) * (W - L - R)
    def Y(v):
        return T + (hi - v) / (hi - lo) * (H - T - B)
    g = []
    for k in range(ticks + 1):
        v = lo + step * k
        g.append(f'<line x1="{L}" y1="{Y(v):.1f}" x2="{W - R}" y2="{Y(v):.1f}" stroke="#e8e8e8"/>'
                 f'<text x="{L - 6}" y="{Y(v) + 4:.1f}" font-size="10" text-anchor="end" fill="#888">{v:g}</text>')
    for r in reps:
        g.append(f'<text x="{X(r):.1f}" y="{H - 14}" font-size="10" text-anchor="middle" fill="#888">第 {r} 轮</text>')
    for a, yy in [(a, None) for a in order]:
        rs = sorted(d[a])
        pts = " ".join(f"{X(r):.1f},{Y(d[a][r]['ttft']):.1f}" for r in rs)
        g.append(f'<polyline points="{pts}" fill="none" stroke="{PAL[a]}" stroke-width="2"/>')
        for r in rs:
            g.append(f'<circle cx="{X(r):.1f}" cy="{Y(d[a][r]["ttft"]):.1f}" r="4" fill="{PAL[a]}"/>')
    leg = "".join(f'<li><i style="background:{PAL[a]}"></i>{NAME[a]}</li>' for a in order)
    return (f'<figure class="chart"><figcaption>{title}</figcaption>'
            f'<svg viewBox="0 0 {W} {H}" role="img" aria-label="{esc(title)}">{"".join(g)}</svg>'
            f'<ul class="legend h">{leg}</ul>{f"<p class=note>{note}</p>" if note else ""}</figure>')


def pie(items, title, note=""):
    import math
    total = sum(v for _, v, _ in items)
    cx = cy = 120
    r, ri = 108, 60
    ang = -math.pi / 2
    parts, leg = [], []
    for label, v, c in items:
        a0 = ang
        ang += v / total * 2 * math.pi
        def pt(rad, a):
            return cx + rad * math.cos(a), cy + rad * math.sin(a)
        x0, y0 = pt(r, a0)
        x1, y1 = pt(r, ang)
        x2, y2 = pt(ri, ang)
        x3, y3 = pt(ri, a0)
        large = 1 if ang - a0 > math.pi else 0
        parts.append(f'<path d="M{x0:.2f} {y0:.2f}A{r} {r} 0 {large} 1 {x1:.2f} {y1:.2f}'
                     f'L{x2:.2f} {y2:.2f}A{ri} {ri} 0 {large} 0 {x3:.2f} {y3:.2f}Z" fill="{c}"/>')
        leg.append(f'<li><i style="background:{c}"></i><b>{esc(label)}</b><span>{v:.1f} ms · {v / total * 100:.0f}%</span></li>')
    return (f'<figure class="chart"><figcaption>{title}</figcaption><div class="piewrap">'
            f'<svg viewBox="0 0 240 240">{"".join(parts)}'
            f'<text x="120" y="117" text-anchor="middle" font-size="20" font-weight="600" fill="#1b1b1b">{total:.1f} ms</text>'
            f'<text x="120" y="135" text-anchor="middle" font-size="11" fill="#666">合计</text></svg>'
            f'<ul class="legend">{"".join(leg)}</ul></div>{f"<p class=note>{note}</p>" if note else ""}</figure>')


# ---------- 数字 ----------
b, s, po, p = (med(arm(ATTR, a)) for a in ("base", "sem", "pgoonly", "pgo"))
pb, pp = med(arm(PROD, "base")), med(arm(PROD, "pgo"))
X86 = {"system": 34.675, "base": 35.231, "pgo": 33.734}  # evidence/live-20261208/isa/medians.csv

CSS = """
:root{color-scheme:light dark}
*{box-sizing:border-box}
body{margin:0;background:#fafafa;color:#1b1b1b;font:14px/1.65 -apple-system,BlinkMacSystemFont,"Segoe UI","PingFang SC","Noto Sans CJK SC",sans-serif}
main{max-width:1080px;margin:0 auto;padding:28px 20px 80px}
h1{font-size:24px;margin:0 0 6px;font-weight:600}
h2{font-size:18px;margin:40px 0 10px;padding-top:12px;border-top:1px solid #e4e4e4}
h3{font-size:15px;margin:24px 0 8px}
p{margin:8px 0}
.sub,.note,.brange{color:#666;font-size:12.5px}
.top{display:flex;gap:10px;flex-wrap:wrap;margin:0 0 16px}.top a{font-size:13px}
.tw{overflow-x:auto}
table{border-collapse:collapse;width:100%;background:#fff;font-size:13px;margin:8px 0 14px}
th,td{border-bottom:1px solid #e6e6e6;padding:7px 10px;text-align:left;vertical-align:top}
th{background:#f4f4f4;font-weight:600;white-space:nowrap}
td.n{text-align:right;font-numeric:tabular-nums;white-space:nowrap}
tr.total td{font-weight:600;background:#fbfbf7}
code{background:#f1f1f1;border-radius:4px;padding:1px 4px;font-size:12px}
.ok{color:#1b6b3f;font-weight:600}.bad{color:#a33;font-weight:600}
.tag{display:inline-block;font-size:11px;padding:0 6px;border-radius:9px;white-space:nowrap;font-weight:500;background:#dff3e6;color:#1b6b3f}
.tag.e{background:#fdebd2;color:#8a5a12}.tag.c{background:#e2ecfb;color:#2456a6}.tag.p{background:#f8dcdc;color:#8d2626}
.callout{background:#fff;border-left:4px solid #2d6cdf;padding:12px 16px;margin:12px 0;border-radius:0 8px 8px 0}
.callout.warn{border-color:#d95555}
.grid{display:grid;grid-template-columns:1fr 1fr;gap:16px}
figure.chart{margin:12px 0 18px;background:#fff;border:1px solid #e4e4e4;border-radius:10px;padding:14px 16px 8px}
figure.chart figcaption{font-weight:600;font-size:13.5px;margin-bottom:8px}
figure.chart svg{display:block;width:100%;height:auto}
ul.legend{list-style:none;margin:6px 0 0;padding:0;font-size:12.5px;display:flex;gap:8px 18px;flex-wrap:wrap}
ul.legend li{display:flex;align-items:center;gap:6px}
ul.legend li i{width:12px;height:12px;border-radius:2px;display:inline-block}
.piewrap{display:flex;gap:18px;align-items:center;flex-wrap:wrap}
.piewrap svg{width:220px;height:220px;flex:0 0 220px}
.piewrap ul.legend{flex:1;min-width:240px;display:block}
.piewrap ul.legend li{padding:3px 0}.piewrap ul.legend li b{flex:1;font-weight:500}.piewrap ul.legend li span{font-numeric:tabular-nums;white-space:nowrap}
.brow{display:grid;grid-template-columns:210px 1fr 110px;gap:12px;align-items:center;margin:7px 0}
.bname{display:flex;align-items:center;gap:8px;font-size:12.5px}.bname i{width:12px;height:12px;border-radius:2px;flex:0 0 12px}
.btrack{position:relative;height:22px;background:#f1f1f1;border-radius:4px;overflow:visible}
.bar{height:22px;border-radius:4px;min-width:2px}
.bval{position:absolute;right:8px;top:2px;font-size:12px;font-weight:600;color:#333}
.cmp{grid-column:3;font-size:11.5px;color:#444}
.code{margin:10px 0 18px;border:1px solid #e4e4e4;border-radius:8px;background:#fff;overflow:hidden}
.codehd{display:flex;justify-content:space-between;gap:12px;padding:7px 12px;background:#f4f4f4;font-size:12px;border-bottom:1px solid #e6e6e6}
.codehd span{color:#666}
pre{margin:0;padding:12px 14px;font:12px/1.5 "SFMono-Regular",Menlo,Consolas,monospace;overflow-x:auto;white-space:pre}
.steps{counter-reset:s;list-style:none;margin:8px 0;padding:0}
.steps li{counter-increment:s;position:relative;padding:6px 0 6px 44px;border-left:2px solid #dde5f5;margin-left:14px}
.steps li:before{content:counter(s);position:absolute;left:-15px;top:8px;width:28px;height:28px;border-radius:50%;background:#2d6cdf;color:#fff;font-size:13px;font-weight:600;display:flex;align-items:center;justify-content:center}
.steps li:last-child{border-left-color:transparent}
.steps b{display:block}
ul.tight{margin:6px 0;padding-left:1.3em}ul.tight li{margin:4px 0}
@media(max-width:800px){.grid{grid-template-columns:1fr}.brow{grid-template-columns:1fr}}
@media(prefers-color-scheme:dark){body{background:#141414;color:#e8e8e8}h2{border-color:#333}
figure.chart,table,.code,.callout{background:#1d1d1d;border-color:#333}th,.codehd{background:#252525}th,td{border-color:#333}
code,pre{background:#2a2a2a}.btrack{background:#2a2a2a}.bval{color:#ddd}.sub,.note,.brange,.codehd span{color:#aaa}
.tag{background:#1f4a33;color:#9fe0bb}.tag.e{background:#4a3415;color:#f3cf96}.tag.c{background:#1f3556;color:#a8c8f5}.tag.p{background:#4d1f1f;color:#f3a9a9}
.ok{color:#7fd6a4}.bad{color:#f0a0a0}.steps li{border-color:#2a3a55}}
"""

P = []
A = P.append
A('<!doctype html>\n<html lang="zh-CN"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">')
A("<title>重编 Python 解释器：PGO + 跨文件合并 + 解除符号插入（专题报告）</title>")
A(f"<style>{CSS}</style></head><body><main>")
A("<h1>重编 Python 解释器：PGO + 跨文件合并 + 解除符号插入</h1>")
A('<p class="sub">专题报告 · 2026-12-08 · 鲲鹏 920 + 910B2 对 Xeon 8462Y+ + 910B2C · Qwen3.5-4B · 单卡 · 64 token 输入 / 16 token 输出。'
  '数据来自 evidence/live-20261208/isa 与 isa-decomp 下 69 次独立启动的逐次记录；代码段原样取自当时的脚本。</p>')
A('<p class="top"><a href="#why">为什么做</a><a href="#what">三个开关是什么</a><a href="#flow">具体流程</a>'
  '<a href="#code">改动的代码</a><a href="#rigor">怎么保证测得对</a><a href="#result">结果</a>'
  '<a href="#whyworks">为什么有效</a><a href="#limits">边界</a><a href="#reuse">怎么复用</a></p>')

# ---- 结论
A('<div class="callout"><b>一句话：</b>把服务用的 Python 解释器换成“带优化重新编译”的版本，不改 vLLM 任何代码。'
  f'结果是鲲鹏首字延迟在诊断配置下从 {b:.1f} ms 降到 {p:.1f} ms（{sign(paired(ATTR, "base", "pgo")[0])}），'
  f'在接近线上的配置下从 {pb:.1f} ms 降到 {pp:.1f} ms（{sign(paired(PROD, "base", "pgo")[0])}，省 {abs(paired(PROD, "base", "pgo")[1]):.1f} ms）。'
  '三件事里，按运行数据优化和跨文件合并各贡献一半，“解除符号插入”单独加等于没加。</div>')
A('<ul class="tight">'
  f'<li><b>做了什么：</b>用 CPython 3.12.16 官方源码，在两台服务器上共编了 7 个解释器（鲲鹏 5 个、x86 2 个），装在私有目录；'
  '服务启动脚本只改一行（用哪个 python），其余全部不变。</li>'
  f'<li><b>怎么拆的：</b>逐级加开关——普通构建 {b:.1f} → 加解除符号插入 {s:.1f} → 加按运行数据优化 {po:.1f} → 再加跨文件合并 {p:.1f} ms。'
  '相邻两级相减，就是每个开关单独的贡献。</li>'
  f'<li><b>结论：</b>按运行数据优化省 {abs(paired(ATTR, "sem", "pgoonly")[1]):.1f} ms，跨文件合并再省 {abs(paired(ATTR, "pgoonly", "pgo")[1]):.1f} ms，'
  f'解除符号插入那一步反而慢了 {abs(paired(ATTR, "base", "sem")[1]):.1f} ms；'
  '收益分散在上百个函数里，没有单点。</li>'
  '<li><b>算不算贡献：</b>不算。这是 GCC 的通用编译选项，社区早就知道，x86 上做同样的事也能快约 4%。</li>'
  '</ul>')

# ---- 为什么
A('<h2 id="why">1. 为什么要重编解释器</h2>')
A('<p>前面已经量出来：鲲鹏处理一条 64-token 请求，主机要忙将近 100 ms，而 x86 只要 30 ms 左右；'
  '同一时间 NPU 真正在算的只有约 23 ms，剩下都在等主机把算子一个一个发下来。主机这 100 ms 里，'
  '有一部分是 Python 解释器自己在执行字节码（循环、函数调用、对象分配），另一部分是 torch、torch_npu 的 C/C++ 代码。</p>')
A('<table><tr><th>事实</th><th>依据</th></tr>'
  '<tr><td>现网镜像是 CPython 3.12.16，共享库形式（libpython3.12.so），构建时<b>没有</b>打开任何优化选项</td>'
  '<td>服务器上读到的解释器配置参数 <span class="tag">已核实</span></td></tr>'
  '<tr><td>一次 prefill 的主机时间（cProfile）里，Python 层函数约占 55%，C 层约占 45%</td>'
  f'<td>67.5 / 123.9 ms，各臂 3 份 profile 聚合 <span class="tag">已核实</span></td></tr>'
  '<tr><td>所以解释器自身最多只能动到那一半多一点；C 层那一半它碰不到</td>'
  '<td>这是这项优化的上限 <span class="tag e">推算</span></td></tr>'
  '</table>')
A('<p>想法很简单：既然 Python 层有一百多毫秒的零头，而现网解释器是“没优化”编出来的，'
  '那么用编译器自带的优化选项重编一遍，不改编译器、不改 Python 代码、不改 vLLM，能白拿多少？</p>')

# ---- 三个开关
A('<h2 id="what">2. 三个开关分别是什么（人话版）</h2>')
A('<div class="tw"><table><tr><th>开关</th><th>编译器参数</th><th>它做了什么</th><th>打个比方</th></tr>'
  '<tr><td><b>解除符号插入</b></td><td><code>-fno-semantic-interposition</code></td>'
  '<td>默认情况下，解释器这个库里的函数互相调用，也要先查一遍“有没有别人替换了这个函数”。'
  '这个参数告诉编译器：没人替换，直接调用，也允许把小函数直接展开进调用者。</td>'
  '<td>同一家公司里两个同事说话，默认还要先打总机转接；现在改成直接走过去说。</td></tr>'
  '<tr><td><b>按运行数据优化</b><br>（PGO）</td><td><code>-fprofile-generate</code> → 跑一遍 → <code>-fprofile-use</code></td>'
  '<td>编两遍。第一遍带上“计数器”，拿去跑一遍程序，记下每个 if 的两条路各走了多少次、'
  '每个函数被调了多少次。第二遍带着这份记录重编：常走的路排在前面、展开成直线，不走的路挪到远处。</td>'
  '<td>先看一个月的车流量，再决定哪条路修宽、哪个红绿灯时间长。</td></tr>'
  '<tr><td><b>跨文件合并</b><br>（LTO）</td><td><code>-flto -flto-partition=none</code></td>'
  '<td>正常情况下每个 .c 文件各自编译，编译器只看得见本文件。打开后，所有文件先翻译成中间码，'
  '到最后链接时再当成“一个大文件”一起优化：A 文件可以展开 B 文件的函数，没人调用的函数直接删掉。</td>'
  '<td>原来是 20 个人各自写各自的一章再拼起来；现在是坐在一起通稿，发现重复的就合并。</td></tr>'
  '</table></div>')
A('<div class="callout"><b>为什么要拆：</b>CPython 的 <code>--enable-optimizations</code> 一个选项会同时打开“按运行数据优化”和“解除符号插入”，'
  '<code>--with-lto</code> 再加上跨文件合并。所以只比“开”和“关”只知道总共快了多少，不知道是谁的功劳。'
  '实验里多编了两个中间版本（只加解除符号插入、加到按运行数据优化为止），就能把三份功劳分开算。</div>')

# ---- 流程
A('<h2 id="flow">3. 具体流程：从源码到量出结果</h2>')
A('<ol class="steps">'
  '<li><b>拿到源码</b>官方 CPython 3.12.16 源码包，SHA-256 以 710c3e75 开头；解压到服务器 /data/kp1207/isa1208。</li>'
  '<li><b>配置并编译</b>每种版本建一个独立目录，configure 时决定开哪些优化；make 编译，再装到各自的私有目录 py-xxx。'
  '编出来的只是解释器本体，不带任何第三方包。</li>'
  '<li><b>让它复用现网的包</b>新解释器的目录里没有 torch、vLLM。办法是在它的 site-packages 里放一个 .pth 文件，'
  '启动时自动把现网解释器的包目录加进搜索路径。于是 torch、torch_npu、vLLM 用的还是原来那一份，只有解释器换了。</li>'
  '<li><b>启动服务</b>启动脚本里把“用哪个 python”做成变量 TEST_PY。服务命令行一个字都不改。</li>'
  '<li><b>核验真的换成功了</b>每次测量结束后，读服务每个进程的 /proc：可执行文件和 libpython3.12.so 都必须来自新目录，'
  '否则这次测量作废。</li>'
  '<li><b>测量</b>发 8 个固定请求（64 进 16 出，温度 0），记首字延迟、每字间隔、服务进程树的 CPU 时间；'
  '每次启动前把进程树锁在 8 个固定的核上。</li>'
  '<li><b>轮换</b>几种解释器在同一时间窗口里轮流启动：第 1、3、5 轮正序，第 2、4、6 轮倒序，避免“后面测的碰上机器更闲”。</li>'
  '</ol>')

# ---- 代码
A('<h2 id="code">4. 改动的代码</h2>')
A('<p><b>没有改任何 vLLM、vllm-ascend、torch 的代码。</b>改动全部是实验脚本：怎么编、怎么启动、怎么核验、怎么测。下面按流程顺序原样列出，每段前面有一句人话说明。</p>')

A('<h3>4.1 编译：三种解释器（第一轮）</h3>')
A('<p>对 base 不加任何优化；对 pgo 加 <code>--enable-optimizations --with-lto</code>；tuned 在 pgo 基础上多加鲲鹏专属的 <code>-mtune=tsv110</code>（后来证明没用）。</p>')
A(code(SRC / "build.sh", note="第一轮：base / pgo / tuned"))

A('<h3>4.2 编译：为了拆分功劳多编的两种（第二轮）</h3>')
A('<p>sem 只加“解除符号插入”这一个参数；pgoonly 只开 <code>--enable-optimizations</code>、不开 LTO。'
  '脚本最后有一段“体检”：数一遍编译日志里三类参数各出现多少次，和这个版本应有的不一致就直接报错退出，不进入测量。</p>')
A(code(DEC / "build-arms.sh", note="第二轮：sem / pgoonly + 编译参数体检"))

A('<h3>4.3 让新解释器用上现网的 torch / vLLM</h3>')
A('<p>新目录里没装第三方包。这行命令往新解释器的 site-packages 写一个 <code>stock-extensions.pth</code> 文件，'
  '内容是“启动时把现网解释器的 site-packages 和 lib-dynload 加进搜索路径”。'
  '两个版本编完后各执行一次。</p>')
A(code(SRC / "series.sh", 32, 35, note="series.sh 第 32–35 行：写 .pth 文件"))

A('<h3>4.4 启动服务：只换 python，其余不变</h3>')
A('<p>第一行算出新解释器的安装目录，第二行让系统去那里找 libpython，第三行用新 python 启动 vLLM。'
  '后面的参数是诊断配置：关异步调度，decode 走完整图、prefill 逐算子下发——这样主机开销最大，最容易看出解释器的影响。</p>')
A(code(SRC / "serve.sh", note="诊断配置"))
A('<p>第三轮换成接近线上的配置再测一遍：prefill 也进图、异步调度保持默认打开。解释器同样由 TEST_PY 决定。</p>')
A(code(DEC / "serve-default.sh", note="生产配置"))

A('<h3>4.5 核验服务真的在用新解释器</h3>')
A('<p>正常测完之后，遍历服务进程树里每个 python 进程：读它的可执行文件路径，再读内存映射里加载的 libpython3.12.so 路径。'
  '断言要求可执行文件在新目录下、加载的 libpython 也全部在新目录下——任何一条不满足就报错。</p>')
A(code(SRC / "measured.py", 9, 22, note="measured.py 第 9–22 行"))

A('<h3>4.6 测量与轮换</h3>')
A('<p>每轮按“正序 / 倒序”交替启动四个版本；<code>lock_cpu_budget 144 8</code> 表示从 144 号核起锁 8 个核；'
  '<code>ISA_PROFILE=0</code> 表示正式测量时不带性能分析器。已有 completed 标记的轮次自动跳过，脚本可以安全重跑。</p>')
A(code(DEC / "series-arms.sh", 23, 34, note="series-arms.sh 第 23–34 行：单次启动"))
A(code(DEC / "series-arms.sh", 47, 51, note="series-arms.sh 第 47–51 行：正序倒序轮换"))

A('<h3>4.7 防止两组实验互相干扰</h3>')
A('<p>共享机上如果同时有另一组实验在跑，CPU 时间会被抢，数据没法比。每次启动前先检查，发现别的系列在跑就停下来记一笔。</p>')
A(code(DEC / "series-arms.sh", 15, 21, note="series-arms.sh 第 15–21 行：竞争护栏"))

A('<h3>4.8 文件清单</h3><div class="tw"><table><tr><th>文件</th><th>作用</th></tr>')
for f, d in [("evidence/live-20261208/isa/build.sh", "编 base / pgo / tuned"),
             ("evidence/live-20261208/isa/build-tuned-overlap.sh", "tuned 单独并行编（LTO 链接阶段长期只占一个核）"),
             ("evidence/live-20261208/isa/series.sh · extend.sh", "第一轮轮换（33 次启动）与扩展 6 对"),
             ("evidence/live-20261208/isa/serve.sh · measured.py", "启动服务、核验加载的库"),
             ("evidence/live-20261208/isa/mapped.py", "反汇编已加载的库，数原子指令"),
             ("evidence/live-20261208/isa/sha.py", "SHA-256 是否走硬件指令"),
             ("evidence/live-20261208/isa/startup.py · summarize.py · verify.py", "从日志抽编译时间、汇总、校验原始归档"),
             ("evidence/live-20261208/isa-decomp/build-arms.sh", "编 sem / pgoonly 并体检编译参数"),
             ("evidence/live-20261208/isa-decomp/series-arms.sh · series-default.sh", "四臂轮换（24 次）、生产配置轮换（12 次）"),
             ("evidence/live-20261208/isa-decomp/serve-default.sh", "生产配置启动命令"),
             ("evidence/live-20261208/isa-decomp/run-all.sh · chain-default.sh", "两组实验前后衔接"),
             ("evidence/live-20261208/isa-decomp/build-train.sh · train-workload.py · series-train.sh", "训练集实验（已写好，尚未跑）")]:
    A(f"<tr><td><code>{f}</code></td><td>{d}</td></tr>")
A("</table></div>")

# ---- 严谨性
A('<h2 id="rigor">5. 怎么保证测出来的差异是真的</h2><div class="tw"><table>')
A("<tr><th>风险</th><th>做法</th></tr>")
for r in [("换掉的其实不是解释器", "每次测量后读 /proc，确认可执行文件和 libpython3.12.so 都来自新目录（4.5 节）"),
          ("编译参数没生效", "数编译日志里三类参数的出现次数，不匹配就不测（4.2 节）"),
          ("torch、模型、请求和原来不一样", "新解释器通过 .pth 复用现网的同一份包；模型权重校验值一致；请求是固定种子生成的 8 条，每次完全相同"),
          ("机器是共享的，邻居负载在变", "同一轮内相邻启动、正序倒序交替；每次启动记录负载和 npu-smi；发现别的系列在跑就停"),
          ("CPU 核数不一样", "启动前把进程树锁在卡近端的 8 个物理核上（鲲鹏 144–151，x86 0–7）"),
          ("只跑一两次，是运气", "每个版本 6～12 次独立启动；判读要求 6 轮里至少 5 轮同向，且差异超过 4%（同版本自身的波动是 1.5～2.8%）"),
          ("结果变了是因为输出变了", "69 次启动的输出校验值全部相同（4ad8851a…），即每个版本生成的 token 一模一样"),
          ("客户端自己变快了", "发请求的客户端始终用现网解释器，只有服务端换"),
          ("x86 那边没做同样的事", "x86 也编了普通构建和优化构建各 6 次做对照，用来区分“通用编译优化”和“鲲鹏特有”")]:
    A(f"<tr><td><b>{r[0]}</b></td><td>{r[1]}</td></tr>")
A("</table></div>")

# ---- 结果
A('<h2 id="result">6. 结果</h2>')

A('<h3>6.1 三份功劳各是多少（四种解释器逐级加开关，各 6 次启动）</h3>')
A(bars(ATTR, ["base", "sem", "pgoonly", "pgo"], "首字延迟（每次启动内 8 个请求取中位，再对 6 次启动取中位）",
      "右边的区间是 6 次启动里的最小～最大值。"))
A(rounds(ATTR, ["base", "sem", "pgoonly", "pgo"], "6 轮逐轮对比：同一轮里四个版本相邻启动",
      "每条线是一个版本；同一根竖线上下的点就是同一轮的配对。"))
A('<div class="tw"><table><tr><th>加的东西</th><th>鲲鹏首字 ms</th><th>这一步的变化</th><th>同轮更快</th>'
  '<th>每字间隔 ms</th><th>每字主机 CPU ms</th><th>冷启动 s</th><th>读法</th></tr>')
for a, label in [("base", "起点：普通构建（仅 -O3）"), ("sem", "+ 解除符号插入"),
                 ("pgoonly", "+ 按运行数据优化"), ("pgo", "+ 跨文件合并（全套）")]:
    rs = sorted(ATTR[a])
    cells = (f'<td class=n>{med(arm(ATTR, a)):.1f}</td>')
    if a == "base":
        cells += "<td class=n>—</td><td class=n>—</td>"
        read = "基线"
    else:
        prev = {"sem": "base", "pgoonly": "sem", "pgo": "pgoonly"}[a]
        f, n = faster(ATTR, prev, a)
        v, dm = paired(ATTR, prev, a)
        cls = "ok" if v < -0.5 else "bad"
        word = "省" if dm < 0 else "慢"
        cells += (f'<td class=n><span class={cls}>{sign(v)}</span>（{word} {abs(dm):.1f} ms）</td><td class=n>{f}/{n}</td>')
        read = {"sem": "等于没变化", "pgoonly": "开始见效，但 6 轮里只有 4 轮更快，没到“至少 5 轮”的判读线",
                "pgo": "再见效一截"}[a]
    cells += f'<td class=n>{med(arm(ATTR, a, "tpot")):.2f}</td><td class=n>{med(arm(ATTR, a, "cpu")):.1f}</td><td class=n>{med(arm(ATTR, a, "ready")):.1f}</td>'
    A(f'<tr><td><b>{label}</b></td>{cells}<td>{read}</td></tr>')
A(f'<tr class=total><td>合计：普通构建 → 全套</td><td class=n>{p:.1f}</td>'
  f'<td class=n><span class=ok>{sign(paired(ATTR, "base", "pgo")[0])}</span>（省 {abs(paired(ATTR, "base", "pgo")[1]):.1f} ms）</td><td class=n>{faster(ATTR, "base", "pgo")[0]}/6</td>'
  f'<td class=n>{med(arm(ATTR, "pgo", "tpot")):.2f}</td><td class=n>{med(arm(ATTR, "pgo", "cpu")):.1f}</td>'
  f'<td class=n>{med(arm(ATTR, "pgo", "ready")):.1f}</td><td>—</td></tr>')
A("</table></div>")
A('<div class="grid">')
_lto_ms = abs(paired(ATTR, "pgoonly", "pgo")[1])
_pgo_ms = abs(paired(ATTR, "sem", "pgoonly")[1])
A(pie([("跨文件合并", _lto_ms, PAL["pgo"]),
       ("按运行数据优化", _pgo_ms, PAL["pgoonly"])],
      "省下的时间是怎么分的（两种解释器的中位数之差）",
      f"两段合计 {_lto_ms + _pgo_ms:.1f} ms；解除符号插入那一步实际慢了 {abs(paired(ATTR, 'base', 'sem')[0]):.1f}%，饼图里不占份额。"))

A('<h3>6.2 第一轮 33 次启动：和现网解释器、和 x86 比</h3>')
A(bars(A33, ["system", "base", "pgo", "tuned"], "鲲鹏：四种解释器的首字延迟（现网 3 次，普通构建 6 次，优化构建 12 次，再加鲲鹏专用参数 12 次）",
      "“现网原版”与“普通构建”差 3%，只有 2/3 轮更快，样本太少，不作为结论。"))
A('<div class="tw"><table><tr><th>解释器</th><th>次数</th><th>鲲鹏首字 ms</th><th>鲲鹏自身降幅</th><th>x86 首字 ms</th>'
  '<th>x86 自身降幅</th><th>差距 ms</th><th>差距缩小</th><th>缩小量÷x86 基线</th></tr>')
for a, lbl in [("system", "现网原版"), ("base", "普通构建"), ("pgo", "优化构建（PGO + 跨文件 + 解除符号插入）"), ("tuned", "优化构建 + 鲲鹏专用 -mtune")]:
    k = med(arm(A33, a))
    if a in X86:
        x, xself = X86[a], (sign(pct(X86["base"], X86[a])) if a in ("pgo",) else "—")
    else:
        x, xself = "—", "—"
    kself = "—" if a == "system" else sign(pct(med(arm(A33, "system")), k))
    g0 = med(arm(A33, "system")) - X86["system"]
    g = k - x if a in X86 else None
    gs = f'{(g0 - g) / g0 * 100:.1f}%' if g is not None and a != "system" else "—"
    ofx = f'{(g0 - g) / X86["system"] * 100:.1f}%' if g is not None and a != "system" else "—"
    A(f'<tr><td><b>{lbl}</b></td><td class=n>{len(A33[a])}</td><td class=n>{k:.1f}</td><td class=n>{kself}</td>'
      f'<td class=n>{x}</td><td class=n>{xself}</td><td class=n>{f"{g:.1f}" if g is not None else "—"}</td>'
      f'<td class=n>{gs}</td><td class=n>{ofx}</td></tr>')
A("</table></div>")
A('<p class="note">差距 = 鲲鹏 − x86；差距缩小按 x86 不动来算。tuned 比 pgo 慢 0.5%（12 轮里 6 轮更快），'
  f'所以鲲鹏专用的 <code>-mtune=tsv110</code> 没有收益。x86 做同样的优化，首字延迟降 {abs(pct(X86["base"], X86["pgo"])):.1f}%（6/6 轮），说明这不是鲲鹏特有的效果。</p>')

A('<h3>6.3 换到接近线上的配置：收益还剩多少</h3>')
A('<p>诊断配置是故意让主机忙不过来。线上默认会把 prefill 也捕获进图、并打开异步调度，这时 Python 代码少得多。'
  '所以用同样的两个解释器在生产配置下再测 6 轮。</p>')
A(bars(PROD, ["base", "pgo"], "生产配置：首字延迟（各 6 次启动）", ""))
A(rounds(PROD, ["base", "pgo"], "生产配置逐轮对比", "第 3 轮优化构建略慢（76.1 对 75.8 ms），其余 5 轮都快。"))
A('<div class="tw"><table><tr><th>指标</th><th>普通构建</th><th>优化构建</th><th>变化</th><th>说明</th></tr>')
for k, lbl, d, note in [("ttft", "首字延迟 ms", 1, "6 轮里 5 轮更快"),
                        ("tpot", "每字间隔 ms", 2, "基本不变：生成阶段走图回放，Python 代码本来就少"),
                        ("cpu", "每字主机 CPU ms", 1, "6/6 轮都降"),
                        ("ready", "冷启动 s", 1, "6/6 轮都降；导入库的阶段全是主机代码")]:
    v0, v1 = med(arm(PROD, "base", k)), med(arm(PROD, "pgo", k))
    v, dm = paired(PROD, "base", "pgo", k)
    word = "省" if dm < 0 else "慢"
    A(f'<tr><td><b>{lbl}</b></td><td class=n>{v0:.{d}f}</td><td class=n>{v1:.{d}f}</td>'
      f'<td class=n><span class="{"ok" if dm < 0 else "bad"}">{sign(v)}</span>（{word} {abs(dm):.{d}f}）</td><td>{note}</td></tr>')
A("</table></div>")
A('<p class="note">表里“变化”的百分比按同一轮配对计算（同一轮的两个版本先算百分比，再对 6 轮取中位数），和 docs/isa-attribution-20261208.md 的口径一致，所以和中位数直接相除会略有出入；括号里的毫秒数是两列中位数之差。</p>')
A(f'<p>生产配置下首字延迟省 {abs(paired(PROD, "base", "pgo")[1]):.1f} ms。之前根据“Python 层占比”推算能省 4～7 ms，实测落在区间内。'
  f'按 x86 首字 27.0 ms 算，差距从 {pb - 27.0:.1f} ms 缩到 {pp - 27.0:.1f} ms（缩小 {round(abs(paired(PROD, "base", "pgo")[1]), 1) / (pb - 27.0) * 100:.1f}%）。'
  '注意 x86 的 27.0 ms 来自另一轮实验，捕获档位没有核实，这个“差距”只能当参考。</p>')

# ---- 为什么有效
A('<h2 id="whyworks">7. 为什么有效，以及为什么只有这么多</h2>')
A('<ul class="tight">'
  '<li><b>省的是 Python 层。</b>对比优化前后各 3 份性能分析：Python 函数那一层从 67.5 ms 降到 53.5 ms（−20.8%），'
  '而 C 函数那一层从 56.2 到 53.1 ms（−5.4%，和同版本自身的波动差不多）。符合预期：解释器优化只应该影响 Python 层。</li>'
  '<li><b>省得很分散。</b>节省最大的单个函数（torch <code>_ops.py</code> 第 501 行）也只有 2.42 ms，前 16 个函数加起来 11.6 ms，占全部节省的 68%。'
  '没有哪个函数“一改就好”，这也解释了为什么只能靠整体重编来拿。</li>'
  '<li><b>冷启动降得更多（−12% 到 −20%）。</b>服务启动时要导入几百个 Python 模块，这一段几乎全是解释器在执行字节码，所以受益更直接。</li>'
  '<li><b>上限就在那里。</b>一次 prefill 里 C 层那约 56 ms 它动不了；而每次进入 torch/torch_npu 的固定成本，鲲鹏约 93 µs、x86 约 24 µs，'
  '这个差距也不是解释器造成的。所以重编之后，鲲鹏和 x86 仍然差 45 ms 左右。</li>'
  '<li><b>“解除符号插入”为什么没效果。</b>两种可能：一是热路径大部分在 torch、torch_npu 这些扩展里，不在解释器库里；'
  '二是后面的跨文件合并已经包含了类似的展开效果。这两条都还没有单独验证 <span class="tag e">推算</span>。</li>'
  '</ul>')

# ---- 边界
A('<h2 id="limits">8. 这项结论的边界</h2><div class="tw"><table><tr><th>边界</th><th>说明</th></tr>')
for r in [("不算贡献", "GCC 的标准选项，社区已知做法；按项目口径只记工程收益"),
          ("没有在生产环境验收", "测的是单卡、单并发、64 进 16 出的固定请求；真实并发、长输入、尾延迟都没测"),
          ("只换了服务端解释器", "vLLM 的 worker 子进程也用新解释器（已核验）；客户端仍是现网解释器"),
          ("x86 基线口径未对齐", "生产配置下 x86 的 27.0 ms 来自另一轮，捕获档位未核实"),
          ("鲲鹏默认配置基线有两个数", "72.6 ms（早先一轮）和 77.4 ms（这一轮），相差 6.6%，来自捕获档位和负载口径不同"),
          ("训练集没用业务负载", "按运行数据优化用的是 CPython 自带的测试集（43 个模块的回归测试），和 vLLM 服务完全不重叠。换成业务负载还能不能再多拿一点，脚本已写好、尚未跑（见第 9 节）"),
          ("编译要花时间", "优化构建要编两遍（先带计数器、再带数据重编），比普通构建慢；具体编译耗时没有留档")]:
    A(f"<tr><td><b>{r[0]}</b></td><td>{r[1]}</td></tr>")
A("</table></div>")

# ---- 复用
A('<h2 id="reuse">9. 怎么复用，以及还没做的一步</h2>')
A('<div class="tw"><table><tr><th>步骤</th><th>命令</th></tr>'
  '<tr><td>编译三种解释器</td><td><code>bash /data/kp1207/isa1208/build.sh</code></td></tr>'
  '<tr><td>第一轮 33 次启动</td><td><code>bash /data/kp1207/isa1208/series.sh arm</code>（已完成的轮次自动跳过）</td></tr>'
  '<tr><td>四臂 24 次启动</td><td><code>bash /data/kp1207/isa-jl/run-all.sh</code></td></tr>'
  '<tr><td>生产配置 12 次启动</td><td><code>bash /data/kp1207/isa-jl/series-default.sh 6</code></td></tr>'
  '<tr><td>本地重算</td><td><code>python3 tools/report_20261208.py</code> · <code>python3 tools/interpreter_report.py</code></td></tr>'
  '</table></div>')
A('<p><b>还没做的一步：把训练集换成业务负载。</b>现在的“按运行数据优化”是用 CPython 自带的回归测试训练的。'
  '一个自然的想法是：如果让它看着 vLLM 真实服务跑一遍来学习，会不会更贴合？'
  '脚本 <code>build-train.sh</code> 和 <code>train-workload.py</code> 已经写好：先编一个带计数器的版本，'
  '用它导入 torch / vLLM 并跑两次离线生成，然后再编第二遍。计划比三种训练集（自带测试集 / 只导入 / 导入加推理），各 6 轮。'
  '判定线：比自带测试集快 4% 以上且 6 轮至少 5 轮同向才算有效；如果不到 2%，说明默认训练集已经够用，解释器这一层可以彻底关掉。</p>')
A(code(DEC / "train-workload.py", 22, 50, note="训练时跑什么：导入 + 离线生成"))
A('<p class="sub">相关文档：docs/isa-20261208.md（第一轮）· docs/isa-attribution-20261208.md（四臂拆分与差距账）· '
  'docs/plan-20261209.md（训练集实验方案）· docs/pipeline-sync.html（流水线图）· '
  '<a href="report-20261208.html">report-20261208.html</a>（总报告）</p>')
A("</main></body></html>")

OUT.write_text("".join(P), encoding="utf-8")
print(f"wrote {OUT} ({OUT.stat().st_size} bytes)")
