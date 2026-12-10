#!/usr/bin/env python3
"""生成“量化模型的精度转换”专题报告。

数据直接读 evidence/live-20261209/hostcall 下的原始记录和 27B 编译后的计算图；
代码段直接读当时的脚本和补丁，原样展示。
运行：python3 tools/quant_report.py → docs/quant-precision.html
"""
import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
EV = ROOT / "evidence" / "live-20261209"
HC = EV / "hostcall"
FC = HC / "fastcall"
OUT = ROOT / "docs" / "quant-precision.html"

# 样式与解释器专题报告保持一致（直接复用那份的 CSS 文本）
_css_src = (ROOT / "tools" / "interpreter_report.py").read_text(encoding="utf-8")
CSS = re.search(r'CSS = """(.*?)"""', _css_src, re.S).group(1)
CSS += """
.brow.two{grid-template-columns:230px 1fr 110px}
.brow.two .cmp{grid-column:2 / 4}
"""


def esc(s):
    return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")


def tag(kind="ok"):
    cls, txt = {"ok": ("", "已核实"), "est": ("e", "推算"), "soc": ("c", "社区报告"), "todo": ("p", "待验证")}[kind]
    return f'<span class="tag {cls}">{txt}</span>'


def code(path, start=None, end=None, note="", marks=()):
    """原样展示脚本片段。marks 是需要高亮的行号（1 起，相对整份文件）。"""
    lines = Path(path).read_text(encoding="utf-8").splitlines()
    lo = start or 1
    body = lines[lo - 1:end]
    out = []
    for i, line in enumerate(body):
        cls = ' class="hl"' if (lo + i) in marks else ""
        out.append(f'<span{cls}>{esc(line) or " "}</span>')
    joined = "\n".join(out)
    return (f'<div class="code"><div class="codehd"><code>{esc(str(Path(path).relative_to(ROOT)))}</code>'
            f'{f"<span>{esc(note)}</span>" if note else ""}</div><pre>{joined}</pre></div>')


def find(path, needle, nth=0):
    """返回 needle 所在的行号（1 起）。"""
    lines = Path(path).read_text(encoding="utf-8").splitlines()
    hits = [i + 1 for i, l in enumerate(lines) if needle in l]
    return hits[nth]


def jsonl(path):
    out = []
    for line in Path(path).read_text(encoding="utf-8").splitlines():
        try:
            d = json.loads(line, strict=False)
        except ValueError:
            continue
        out.append(d)
    return out


def us(v):
    return f"{v:.1f} µs"


# ---------- 读数据 ----------
ARM = {d["op"]: d for d in jsonl(HC / "bench-ARM.jsonl")}
X86 = {d["op"]: d for d in jsonl(HC / "bench-X86.jsonl")}

TQ = {}
for host, fname in (("鲲鹏", "tq-ARM.txt"), ("x86", "tq-X86.txt")):
    for m in re.finditer(r"TASK_QUEUE_ENABLE=(\S+) (\w+) calls \d+ us_per_call ([\d.]+)", (HC / fname).read_text()):
        setting = "默认" if m.group(1) == "default" else ("开" if m.group(1) == "1" else "关")
        TQ[(host, m.group(2), setting)] = float(m.group(3))

SPY = {}
_cur = None
for _line in (HC / "spy-tq0-ARM.txt").read_text().splitlines():
    _m = re.match(r"== (\w+) calls \d+ us_per_call [\d.]+", _line)
    if _m:
        _cur = _m.group(1)
        SPY[_cur] = {}
        continue
    _m = re.match(r"^(.+?)\s+(\d+\.\d)%\s+\|", _line)
    if _m and _cur and _cur != "transpose_contiguous":
        SPY[_cur][_m.group(1).strip()] = float(_m.group(2))

MODES = {}
for d in jsonl(HC / "l3" / "bench-ARM-modes.jsonl"):
    MODES.setdefault(d["tag"], {})[d["arm"]] = d["us_median"]
INF, GRAD = MODES["ARM-inference"], MODES["ARM-gradmode"]
VERIFY = {d["arm"]: d["us_median"] for d in jsonl(FC / "results-ARM.jsonl") if "arm" in d}

GRAPH = EV / "compiled-27b" / "51aec9820a" / "computation_graph.py"
_g = GRAPH.read_text(encoding="utf-8")
N_QUANT = len(re.findall(r"= torch\.ops\.[\w.]*npu_quant_matmul\(", _g))
N_DQ = len(re.findall(r"= torch\.ops\.[\w.]*npu_dynamic_quant\(", _g))
SHAPES = {}
for shape in re.findall(r'weight_: "(i8\[[0-9, ]+\])"', _g):
    SHAPES[shape] = SHAPES.get(shape, 0) + 1


def spy_groups(op):
    """把按库统计的百分比并成大白话的几类。"""
    s = SPY[op]
    g = {"昇腾插件 torch_npu": 0.0, "torch 自己的参数解析与分发": 0.0, "昇腾算子库和运行库在主机上的部分": 0.0,
         "系统库（内存分配、锁等）": 0.0, "动态链接器": 0.0, "被测循环脚本自身及其他": 0.0}
    for name, p in s.items():
        if "torch_npu" in name:
            g["昇腾插件 torch_npu"] += p
        elif "torch" in name or "Python" in name:
            g["torch 自己的参数解析与分发"] += p
        elif "CANN" in name or "libnnopbase" in name or "libunified" in name:
            g["昇腾算子库和运行库在主机上的部分"] += p
        elif "系统库" in name:
            g["系统库（内存分配、锁等）"] += p
        elif "动态链接器" in name:
            g["动态链接器"] += p
        else:
            g["被测循环脚本自身及其他"] += p
    return g


# ---------- 图 ----------
C_ARM, C_X86 = "#2d6cdf", "#f29b3a"
C_KUNPENG, C_X86_HOST = "#2d6cdf", "#f29b3a"


def bars(rows, title, note="", unit="µs"):
    """rows: [(名称, 鲲鹏值, x86 值)]，横向对比条。"""
    mx = max(max(a, b) for _, a, b in rows)
    out = []
    for name, a, b in rows:
        out.append(
            f'<div class="brow two"><div class="bname">{name}</div>'
            f'<div class="btrack"><div class="bar" style="width:{a / mx * 100:.1f}%;background:{C_KUNPENG}"></div>'
            f'<span class="bval">{a:.1f} {unit}</span></div><div></div>'
            f'<div class="bname" style="color:#666;font-size:12px">x86</div>'
            f'<div class="btrack"><div class="bar" style="width:{b / mx * 100:.1f}%;background:{C_X86_HOST}"></div>'
            f'<span class="bval">{b:.1f} {unit}</span></div>'
            f'<div class="brange" style="text-align:right">鲲鹏是它的 {a / b:.1f} 倍</div></div>')
    leg = (f'<ul class="legend h"><li><i style="background:{C_KUNPENG}"></i>鲲鹏 920 主机</li>'
           f'<li><i style="background:{C_X86_HOST}"></i>x86 主机</li></ul>')
    return (f'<figure class="chart"><figcaption>{title}</figcaption>{leg}{"".join(out)}'
            f'{f"<p class=note>{note}</p>" if note else ""}</figure>')


def ladder(rows, title, note=""):
    mx = max(v for _, v, _ in rows)
    out = []
    for name, v, c in rows:
        out.append(f'<div class="brow"><div class="bname">{name}</div>'
                   f'<div class="btrack"><div class="bar" style="width:{v / mx * 100:.1f}%;background:{c}"></div>'
                   f'<span class="bval">{v:.1f} µs</span></div><div></div></div>')
    return f'<figure class="chart"><figcaption>{title}</figcaption>{"".join(out)}{f"<p class=note>{note}</p>" if note else ""}</figure>'


def pie(items, title, note="", center=""):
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
        leg.append(f'<li><i style="background:{c}"></i><b>{label}</b><span>{v:.0f}%</span></li>')
    return (f'<figure class="chart"><figcaption>{title}</figcaption><div class="piewrap">'
            f'<svg viewBox="0 0 240 240">{"".join(parts)}'
            f'<text x="120" y="117" text-anchor="middle" font-size="16" font-weight="600" fill="#1b1b1b">{esc(center)}</text>'
            f'<text x="120" y="137" text-anchor="middle" font-size="11" fill="#666">一次调用的主机时间</text></svg>'
            f'<ul class="legend">{"".join(leg)}</ul></div>{f"<p class=note>{note}</p>" if note else ""}</figure>')


PIE_COLORS = ["#2d6cdf", "#f29b3a", "#39a86b", "#d95555", "#8d6bd1", "#9aa3ad"]


def spy_pie(op, title):
    g = spy_groups(op)
    return pie([(k, v, PIE_COLORS[i]) for i, (k, v) in enumerate(g.items())], title,
               "按采样停在哪些代码里统计；采样会让被测循环变慢约 4 倍，所以只看比例。", "占比")


# ---------- 数字 ----------
dq_arm, dq_x86 = ARM["dynamic_quant_x64"]["async_us"], X86["dynamic_quant_x64"]["async_us"]
qm_arm, qm_x86 = ARM["quant_matmul_x64"]["async_us"], X86["quant_matmul_x64"]["async_us"]
pair_arm, pair_x86 = ARM["w8a8_linear_pair_x64"]["async_us"], X86["w8a8_linear_pair_x64"]["async_us"]
bf_arm, bf_x86 = ARM["bf16_matmul_x64"]["async_us"], X86["bf16_matmul_x64"]["async_us"]
T27_ARM, T27_X86 = 118.3, 61.7
est = lambda n, v: n * v / 1000  # noqa: E731  次数 × 微秒 → 毫秒

P = []
A = P.append
A('<!doctype html>\n<html lang="zh-CN"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">')
A("<title>量化模型的精度转换：卡上做什么、主机做什么、鲲鹏差在哪</title>")
A(f"<style>{CSS}\npre span{{display:block}}pre span.hl{{background:#fff3d6;border-left:3px solid #f29b3a;padding-left:9px;margin-left:-12px}}"
  "@media(prefers-color-scheme:dark){{pre span.hl{{background:#3a2f14}}}}</style></head><body><main>")
A("<h1>量化模型的精度转换：卡上做什么、主机做什么、鲲鹏差在哪</h1>")
A('<p class="sub">专题报告 · 2026-12-10 · 鲲鹏 920 + 910B2 对 x86 + 910B2C · Qwen3.8-27B（权重 8 位、输入动态量化）· 单卡。'
  '数据来自 evidence/live-20261209/hostcall 下的原始记录，以及取回的 27B 编译后计算图；代码段原样取自当时的脚本和补丁。</p>')
A('<p class="top"><a href="#tldr">一页结论</a><a href="#bg">模型是怎么量化的</a><a href="#what">主机做了什么</a>'
  '<a href="#code">代码怎么走的</a><a href="#cost">实测主机耗时</a><a href="#where">时间花在哪</a>'
  '<a href="#try">试过的三条路</a><a href="#proto">原型细节</a><a href="#model">放到整个模型上</a>'
  '<a href="#gaps">还缺什么</a><a href="#files">文件</a></p>')

# ---- 一页结论
A('<h2 id="tldr">一页结论</h2><div class="callout"><b>一句话：</b>从代码能核实的部分看，精度的数值转换（输入 16 位转 8 位、8 位矩阵乘、结果还原成 16 位）'
  '都是卡上的算子在算，主机从头到尾不碰数据。主机参与的是“把这两次调用发出去”，'
  f'而发一次调用鲲鹏比 x86 慢：输入量化 {dq_arm:.0f} 对 {dq_x86:.0f} µs，8 位矩阵乘 {qm_arm:.0f} 对 {qm_x86:.0f} µs。'
  '所以精度转换在主机侧的空间，不在“帮卡算”，而在“少发、快发”。</div>')
A('<ul class="tight">')
A(f'<li><b>量化让调用翻倍：</b>不量化的线性层主机只发 1 次调用；量化后要发 2 次（先把输入转成 8 位，再做 8 位矩阵乘）。'
  f'一个量化线性层合计鲲鹏 {pair_arm:.0f} µs、x86 {pair_x86:.0f} µs，是 x86 的 {pair_arm / pair_x86:.1f} 倍。 {tag()}</li>')
A(f'<li><b>时间花在哪：</b>鲲鹏上一次调用的主机时间，分散在昇腾插件、torch 的参数解析、昇腾算子库主机侧三处，各占四分之一左右，没有单点。 {tag()}</li>')
A(f'<li><b>能省的部分：</b>其中 torch 参数解析这一段，用“提前取好算子句柄、从 C++ 直接调用”的原型，'
  f'把一个量化线性层的这段开销从 {VERIFY["layer_generic"]:.1f} 降到 {VERIFY["layer_fast"]:.1f} µs（无卡测试）。 {tag()}</li>')
A(f'<li><b>放到模型上（上限估算）：</b>27B 每次前向有 {N_QUANT} 个量化线性层。如果它们都要主机逐个下发，'
  f'光发调用鲲鹏就要约 {est(N_QUANT, pair_arm):.0f} ms、x86 约 {est(N_QUANT, pair_x86):.0f} ms；'
  f'比不量化的情况分别多出约 {est(N_QUANT, pair_arm - bf_arm):.0f} ms 和 {est(N_QUANT, pair_x86 - bf_x86):.0f} ms。'
  f'但 27B 实测时这些调用都在图里整段回放，所以这只是上限，不是实测值。 {tag("est")}</li>')
A(f'<li><b>没能核实的：</b>“芯片内部先把 8 位权重还原成 16 位再乘、乘完再转回去”是社区说法。'
  f'这部分在昇腾算子库的闭源二进制里，从 vllm-ascend 和 torch_npu 的调用代码看不到。 {tag("soc")}</li>')
A("</ul>")

# ---- 背景
A('<h2 id="bg">1. 这个模型是怎么量化的</h2>')
A('<p>实验用的 27B 是“权重 8 位、输入动态量化”（w8a8 dynamic）：权重在模型文件里就是 8 位整数；'
  '输入（上一层的输出，16 位）在每一层现场转成 8 位整数，和 8 位权重做矩阵乘，结果直接以 16 位输出。</p>')
A('<div class="tw"><table><tr><th>步骤</th><th>做什么</th><th>数据类型怎么变</th><th>在哪做</th><th>依据</th></tr>')
for r in [("① 权重加载", "读入 8 位权重和每个输出通道一个的缩放系数；转置、排成芯片喜欢的排列格式。只在启动时做一次，不在每次请求里",
           "8 位整数 → 8 位整数（只换排列）", "启动时做一次，不在每次请求里；在主机还是卡上执行没有核实", "vllm-ascend 代码 w8a8_dynamic.py 第 136–140 行"),
          ("② 输入现场量化", "把这一层的输入从 16 位转成 8 位整数，并给每个 token 算一个缩放系数",
           "16 位浮点 → 8 位整数 + 缩放系数", "卡上（npu_dynamic_quant 算子）", "代码第 117 行；主机只发调用，输入输出都是卡上的张量"),
          ("③ 8 位矩阵乘", "8 位输入 × 8 位权重，乘上缩放系数，直接输出 16 位结果",
           "8 位整数 × 8 位整数 → 16 位浮点", "卡上（npu_quant_matmul 算子）", "代码第 124 行"),
          ("④ 芯片内部是否先把权重还原成 16 位", "社区说法：910B 是先把 8 位还原成 16 位再做乘法",
           "8 位 → 16 位（芯片内部）", "卡上（算子内部）", "社区报告；算子库是闭源二进制，代码里看不到")]:
    A(f'<tr><td><b>{r[0]}</b></td><td>{r[1]}</td><td>{r[2]}</td><td>{r[3]}</td><td>{r[4]} {tag("soc") if "社区" in r[4] else tag()}</td></tr>')
A("</table></div>")
A('<p><b>为什么用 8 位而不是更新的 8 位浮点（FP8）：</b>12-08 的加载实验里，原版 27B 的 FP8 权重在两台机器上都加载失败，'
  '原因是 910B 没有 FP8 的类型转换算子（错误码 561103）；同一个转换放到主机上做只要 0.1 秒。'
  '所以 910B 上要用量化模型，只能用工具离线转成 w8a8 再加载。'
  '这一条来自当时的会话记录和服务器上的最小复现脚本，脚本没有取回本地。 ' + tag("ok") + '</p>')

# ---- 回答“是不是全在卡上”
A('<h2 id="what">2. 主机在一次精度转换里到底做了什么</h2>')
A('<p>你 12-08 问的是：“精度转换要在 CPU 参与的部分看空间，不可能全部在卡上完成吧？”把一次量化线性层拆开，主机和卡各做的部分如下。</p>')
A('<div class="tw"><table><tr><th>事情</th><th>谁做</th><th>怎么确认的</th><th>证据</th></tr>')
for r in [("输入 16 位转 8 位的数值计算、算缩放系数", "卡", "主机只是调用 npu_dynamic_quant，传入和拿回的都是卡上的张量，代码里没有任何把数据搬到主机的操作", "已读代码"),
          ("8 位矩阵乘和结果还原成 16 位", "卡", "同上，调用 npu_quant_matmul，输出的类型参数直接指定为 16 位", "已读代码"),
          ("芯片内部 8 位→16 位→8 位的细节", "卡（算子内部）", "无法确认。这部分在昇腾算子库里，安装的版本没有源码", "社区报告"),
          ("检查参数、选算子实现、算分块、申请工作空间、交给驱动", "主机", "每个算子调用都要走一遍；这就是实测的“主机发一次调用的耗时”", "已实测"),
          ("把两次调用排进任务队列、通知发射线程", "主机", "关掉任务队列后单次调用从 79 µs 降到 40 µs，说明这段在主机上", "已实测")]:
    A(f'<tr><td><b>{r[0]}</b></td><td>{r[1]}</td><td>{r[2]}</td><td>{tag("soc") if "社区" in r[3] else tag()}</td></tr>')
A("</table></div>")
A('<div class="callout"><b>结论：</b>数值转换本身，能从代码核实的部分都在卡上；'
  '主机确实参与，但参与的是“调度”——每一层发两次调用。这部分在鲲鹏上明显更慢，而且量化把调用次数翻了一倍。'
  '“主机能不能替卡分担一部分转换”这个方向，目前没有任何数据支持，也没有做过实验。</div>')

# ---- 代码
A('<h2 id="code">3. 代码怎么走的</h2>')
A('<p>这是 vllm-ascend 里一个量化线性层的原始代码（未改动的版本）。标黄的三行是关键：第一处把输入转成 8 位，第二处做 8 位矩阵乘。'
  '函数里没有任何读取张量数值的语句，主机只是在“叫卡做事”。</p>')
_before = FC / "patch" / "before" / "w8a8_dynamic.py"
a0, a1 = find(_before, "    def apply("), find(_before, "        return output")
A(code(_before, a0, a1, f"vllm-ascend 原版 w8a8_dynamic.py 第 {a0}–{a1} 行",
       marks=(find(_before, "quantized_x, pertoken_scale = torch_npu.npu_dynamic_quant(x, dst_type"),
              find(_before, "output = torch_npu.npu_quant_matmul("))))
A('<p>这段代码在 27B 编译后的计算图里出现了 '
  f'{N_DQ} 次输入量化和 {N_QUANT} 次 8 位矩阵乘（从取回的计算图文件里数出来的 {tag()}）。</p>')

# ---- 实测
A('<h2 id="cost">4. 实测：发一次调用，主机各花多久</h2>')
A('<p>测法：同一个算子连续调用 2000 次、中间不等卡算完，总时间除以 2000，就是主机发一次调用的时间。'
  '形状是 64 个 token、5120→5120，两台机器用同一份脚本。</p>')
OPS = [("输入现场量化成 8 位", "dynamic_quant_x64", "8 位量化线性层第 1 步：16 位 → 8 位"),
       ("8 位矩阵乘", "quant_matmul_x64", "8 位量化线性层第 2 步：8 位 × 8 位 → 16 位"),
       ("量化线性层两步合计", "w8a8_linear_pair_x64", "上面两步加起来，相当于一个量化后的线性层"),
       ("16 位矩阵乘（对照）", "bf16_matmul_x64", "不量化的线性层，只有 1 次调用")]
A(bars([(n, ARM[k]["async_us"], X86[k]["async_us"]) for n, k, _ in OPS],
      "主机发一次调用的时间（微秒，越小越好）",
      "4B 模型没有量化，所以这张图只来自 27B 这条路径的单独测试，不是在模型里测的。"))
A('<div class="tw"><table><tr><th>算子</th><th>用途</th><th>鲲鹏</th><th>x86</th><th>鲲鹏是 x86 的几倍</th><th>证据</th></tr>')
for n, k, use in OPS:
    a, b = ARM[k]["async_us"], X86[k]["async_us"]
    A(f'<tr{" class=total" if "合计" in n else ""}><td><b>{n}</b></td><td>{use}</td><td class=n>{a:.1f} µs</td>'
      f'<td class=n>{b:.1f} µs</td><td class=n>{a / b:.1f} 倍</td><td>{tag()}</td></tr>')
A("</table></div>")
A('<ul class="tight">'
  f'<li><b>量化多出来的那一步最吃亏：</b>输入量化只是一次类型转换，主机却要花 {dq_arm:.0f} µs，是 x86 的 {dq_arm / dq_x86:.1f} 倍，'
  f'比 8 位矩阵乘本身的差距（{qm_arm / qm_x86:.1f} 倍）还大。</li>'
  f'<li><b>和不量化比：</b>一个量化线性层主机要发 {pair_arm / bf_arm:.1f} 倍于不量化线性层的时间（鲲鹏），x86 是 {pair_x86 / bf_x86:.1f} 倍。'
  '差距一部分来自“多一次调用”，一部分来自“每次调用都更慢”。</li>'
  '<li><b>形状影响不大：</b>同一个算子换成 1 个 token，鲲鹏 76.5 / 112.5 µs，和 64 个 token 时几乎一样，说明这是每次调用的固定开销，和数据量关系不大。</li>'
  '</ul>')
A('<h3>没量到的</h3><div class="tw"><table><tr><th>项目</th><th>情况</th></tr>')
for r in [("27B 真实用到的 6 种形状", "只测了 5120→5120 这一种，它不是 27B 里的形状。试了 down 投影那种形状，报错 161002，没跑通"),
          ("专家分组矩阵乘（MoE 用）", "参数格式没对上，报错，没跑通"),
          ("卡上算这些算子各花多久", "没有设备侧的计时数据。现有记录里“每次等卡算完再发下一次”的耗时混进了主机的等待开销，两台机器对不上，不能当卡上耗时用"),
          ("x86 上主机时间花在哪", "x86 容器没有采样权限，只有鲲鹏一端的分布")]:
    A(f'<tr><td><b>{r[0]}</b></td><td>{r[1]}</td></tr>')
A("</table></div>")

# ---- 时间花在哪
A('<h2 id="where">5. 鲲鹏上一次调用的主机时间花在哪</h2>')
A('<p>用采样工具看主机线程停在哪些代码里。为了看清调用线程自己要做的事，采样时关掉了任务队列。只有鲲鹏一端的数据。</p>')
A('<div class="grid">')
A(spy_pie("dynamic_quant", "输入现场量化成 8 位：一次调用的主机时间分布"))
A(spy_pie("quant_matmul", "8 位矩阵乘：一次调用的主机时间分布"))
A("</div>")
A('<div class="tw"><table><tr><th>代码所在</th><th>它做的事</th><th>输入量化</th><th>8 位矩阵乘</th></tr>')
DESC = {"昇腾插件 torch_npu": "把 torch 的调用翻译成昇腾算子库的调用", "torch 自己的参数解析与分发": "看传进来几个参数、各是什么类型，再决定调哪个算子",
        "昇腾算子库和运行库在主机上的部分": "检查参数、选算子实现、算分块、申请工作空间、交给驱动",
        "系统库（内存分配、锁等）": "内存分配、加锁、系统调用", "动态链接器": "函数第一次被调用时查找地址",
        "被测循环脚本自身及其他": "测试脚本自己的循环，以及没归类的部分"}
ga, gb = spy_groups("dynamic_quant"), spy_groups("quant_matmul")
for k in ga:
    A(f'<tr><td><b>{k}</b></td><td>{DESC[k]}</td><td class=n>{ga[k]:.0f}%</td><td class=n>{gb[k]:.0f}%</td></tr>')
A("</table></div>")
A('<ul class="tight">'
  '<li><b>没有单点。</b>三处各占四分之一左右，所以不管换哪个算子，鲲鹏的一次调用都是 x86 的 2～7 倍。'
  '这和之前量到的“最简单的数据搬运鲲鹏也要 86 µs、x86 20 µs”是同一个现象。</li>'
  '<li><b>默认设置下还有一项：</b>任务队列开着时，35% 的采样停在“写通知”这个系统调用上（主线程通知另一个线程去发射）。</li>'
  '<li><b>这份比例的局限：</b>采样让被测循环从每次约 79 µs 变慢到约 310 µs，比例可参考，绝对值不可用；'
  '采样按墙钟时间取，分不清“CPU 在算”和“被调度出去”。</li>'
  '</ul>')

# ---- 试过的三条路
A('<h2 id="try">6. 针对主机侧试过的三条路</h2>')
A('<div class="tw"><table><tr><th>做法</th><th>想法</th><th>单算子上的结果</th><th>真实服务里的结果</th><th>结论</th></tr>')
for r in [("少走一遍参数解析", "提前取好算子的调用句柄，一个量化线性层的两次调用合并成一次进入 C++", f"一个量化线性层 {VERIFY['layer_generic']:.1f} → {VERIFY['layer_fast']:.1f} µs（无卡测试）", "没测，要等有卡", "原型已做，待验证"),
          ("关掉 torch_npu 任务队列", "省掉“排队列、写通知”这一段", f"输入量化 {TQ[('鲲鹏', 'dynamic_quant', '默认')]:.0f} → {TQ[('鲲鹏', 'dynamic_quant', '关')]:.0f} µs，8 位矩阵乘 {TQ[('鲲鹏', 'quant_matmul', '默认')]:.0f} → {TQ[('鲲鹏', 'quant_matmul', '关')]:.0f} µs", "鲲鹏首字延迟 70.9～72.3 ms → 78.3～86.3 ms，反而慢 7～14 ms；x86 不变", "判负"),
          ("提前完成动态库的地址查找", "省掉动态链接器那一小段（约 4%）", "两端单算子耗时都不变", "没做", "判负")]:
    A(f'<tr><td><b>{r[0]}</b></td><td>{r[1]}</td><td>{r[2]}</td><td>{r[3]}</td><td><span class="{"bad" if "判负" in r[4] else "ok"}">{r[4]}</span></td></tr>')
A("</table></div>")
A('<p><b>关队列为什么在真实服务里更慢：</b>在只反复调用一个算子的循环里，主线程没有别的事可做，自己直接发射当然更快。'
  '真实服务里主线程把发射交给另一个线程后，可以接着准备后面的算子，所以队列是在帮忙。'
  '这条说明：单算子测试里看到的收益，必须放到真实服务里再测一次才算数。</p>')

# ---- 原型
A('<h2 id="proto">7. 原型细节：让一个量化线性层少走一遍参数解析</h2>')
A('<p><b>现在的问题：</b>每次调用 <code>torch_npu.npu_dynamic_quant(...)</code>，torch 都要先把“这个算子叫什么、收哪几个参数、每个参数是什么类型”重新解析一遍，'
  '再把参数一个个装进它的通用格式。算子是同一个、参数类型每次都一样，这些工作是重复的。</p>')
A('<p><b>原型的做法：</b>启动时把两个算子的调用句柄一次性取好；调用时用 C++ 按固定格式直接把参数递给算子。'
  '算子本身、传给算子的参数都没有变。</p>')
A('<div class="grid">')
A(ladder([("现在的调用方式（一个量化线性层）", INF["layer_today"], "#d95555"),
          ("只提前取好句柄，仍从 Python 调用", INF["layer_prebound"], "#f29b3a"),
          ("两次调用合并，从 C++ 普通方式调用", INF["layer_cpp_pair_direct"], "#8d6bd1"),
          ("合并 + 直接递参数（原型）", INF["layer_cpp_pair_fastcall"], "#39a86b")],
      "一个量化线性层的主机开销：四种调用方式", "空壳算子（不做任何计算），进入推理模式，鲲鹏。只含“把调用递到算子门口”这一段。"))
A(ladder([("输入量化：现在", INF["dq_packet_kwargs"], "#d95555"),
          ("输入量化：原型", INF["dq_cpp_fastcall"], "#39a86b"),
          ("8 位矩阵乘：现在", INF["qmm_packet_kwargs"], "#d95555"),
          ("8 位矩阵乘：原型", INF["qmm_cpp_fastcall"], "#39a86b")],
      "拆开看两个算子各剩多少", "同上。"))
A("</div>")
A('<p>用另一份脚本（verify_fastcall.py）单独核对并计时，结果是 '
  f'{VERIFY["layer_generic"]:.1f} → {VERIFY["layer_fast"]:.1f} µs，和上图一致。'
  f'如果不在推理模式下，原型只能降到 {GRAD["layer_cpp_pair_fastcall"]:.1f} µs，因为算子还要经过一遍和梯度有关的处理，这一步原型没有绕过。</p>')
A('<h3>改动的代码</h3>')
A('<p><b>对 vllm-ascend 的改动只有一处</b>：量化线性层的 apply 函数开头加一个分支——推理模式下走原型，其余情况走原来的代码。'
  '用环境变量 <code>VLLM_ASCEND_W8A8_FASTCALL=1</code> 打开，默认关闭。</p>')
A(code(FC / "patch" / "w8a8_dynamic.diff", note="w8a8_dynamic.diff：对 vllm-ascend 的改动", marks=(6, 7, 8, 9)))
A('<p><b>原型扩展里实际调用算子的两个函数</b>（C++）。句柄在启动时取好，这里只是按固定格式把参数递过去：</p>')
_fc = FC / "fastcall.cpp"
A(code(_fc, find(_fc, "std::tuple<Tensor, Tensor> dynamic_quant(const Tensor"), find(_fc, "std::nullopt, std::nullopt, std::nullopt, std::nullopt, std::nullopt);") + 1,
       note="fastcall.cpp：两个算子的直接调用"))
A('<h3>怎么确认原型没有改变算子的行为</h3><div class="tw"><table><tr><th>核对项</th><th>做法</th><th>结果</th></tr>')
for r in [("传给算子的参数是否相同", "用空壳算子替身，把两种方式传进来的每个参数都记下来逐项比较（二维输入、三维输入、提前量化后再相乘三种情况）", "逐项相同"),
          ("能不能对上真实算子的接口", "再编译一份指向真实昇腾算子的版本，只检查句柄能否解析", "能；对不上时 Python 侧自动退回原方式"),
          ("放进 vllm-ascend 后走哪条路", "把改动放进 vllm-ascend 的一份拷贝里跑改过的量化层", "推理模式下走原型；离开推理模式走原方式"),
          ("输出数值是否一致", "空壳算子不做计算", "没核对，要等有卡"),
          ("真实首字延迟降多少", "需要 6 轮配对实测", "没测，要等有卡")]:
    A(f'<tr><td><b>{r[0]}</b></td><td>{r[1]}</td><td>{r[2]}</td></tr>')
A("</table></div>")

# ---- 放到模型上
A('<h2 id="model">8. 放到整个模型上：能省多少（上限估算）</h2>')
A(f'<p>27B 每次前向有 {N_QUANT} 个量化线性层，每个 2 次调用。用上面实测的“每次调用主机耗时”乘上次数，'
  '可以估出“如果这些调用都要主机逐个下发”的情况。这是上限，原因见下。</p>')
A('<div class="tw"><table><tr><th>27B 一次前向，主机发调用的时间</th><th>鲲鹏</th><th>x86</th><th>怎么算的</th></tr>')
for r in [("量化线性层（实际）", est(N_QUANT, pair_arm), est(N_QUANT, pair_x86), f"{N_QUANT} 层 × 两步合计"),
          ("同样层数不量化的线性层（假设）", est(N_QUANT, bf_arm), est(N_QUANT, bf_x86), f"{N_QUANT} 层 × 16 位矩阵乘"),
          ("量化多出来的部分", est(N_QUANT, pair_arm - bf_arm), est(N_QUANT, pair_x86 - bf_x86), "上面两行之差")]:
    A(f'<tr{" class=total" if "多出来" in r[0] else ""}><td><b>{r[0]}</b></td><td class=n>{r[1]:.1f} ms</td><td class=n>{r[2]:.1f} ms</td>'
      f'<td>{r[3]}</td></tr>')
A(f'<tr class=total><td>原型能省的部分（参数解析）</td><td class=n>{est(N_QUANT, VERIFY["layer_generic"] - VERIFY["layer_fast"]):.1f} ms</td>'
  f'<td class=n>—</td><td>{N_QUANT} 层 × 每层省 {(VERIFY["layer_generic"] - VERIFY["layer_fast"]):.1f} µs；原型没在 x86 上测</td></tr>')
A("</table></div>")
A(f'<p class="note">参考：27B 实测单请求首字延迟鲲鹏 {T27_ARM:.1f} ms、x86 {T27_X86:.1f} ms，差 {T27_ARM - T27_X86:.1f} ms。 {tag("est")}</p>')
A('<p><b>为什么只是上限：</b>27B 实测时用的是默认配置（处理输入的阶段也抓进图），而取回的计算图显示，'
  f'{N_QUANT} 个输入量化和 {N_QUANT} 个 8 位矩阵乘全部在图的分段里面，没有一个在分段外面 {tag()}。'
  '分段被抓住后是整段回放，主机不需要逐个发这些调用，上面估的时间大部分不会发生。'
  '只有当某个形状没有被抓进图、这一段退回逐个下发时，这些调用才真的压到主机上。</p>')
A('<p><b>所以这个原型在默认配置下有没有用，现在不能下结论</b>，要等有卡后测三件事：</p>')
A('<ol class="steps">'
  '<li><b>先确认实际走哪条路</b>用默认配置跑 64 个 token 的请求，在原型里数一下实际被调用了多少次。如果是 0 次，说明全在图里回放，原型对首字延迟没有作用。</li>'
  '<li><b>再测没抓进图的形状</b>找一个不在捕获列表里的输入长度，看这时主机是否逐个下发、首字延迟差多少。</li>'
  '<li><b>最后做 6 轮配对实测</b>满足“首字延迟降 4% 以上、6 轮至少 5 轮同向、x86 不变差、输出一致”才算数。</li>'
  '</ol>')

# ---- 缺口
A('<h2 id="gaps">9. 还缺什么，以及下一步怎么补</h2><div class="tw"><table><tr><th>缺口</th><th>现在的情况</th><th>怎么补</th></tr>')
for r in [("芯片内部 8 位 → 16 位 → 8 位到底怎么做的", "只有社区说法，没法从代码核实", "有卡后对一次 8 位矩阵乘抓算子级的性能数据：看它拆成几个内核、每个内核在设备上花多久，再和 16 位矩阵乘对比"),
          ("卡上做量化和转换各花多久", "没有设备侧计时", "同上，用算子级性能数据取每个算子的设备耗时"),
          ("主机到底逐个发了多少次量化调用", "没数过", "在原型分支里加计数，默认配置和未捕获形状各跑一次"),
          ("27B 真实用的 6 种形状的主机耗时", "只测了一种，另一种报错", "按下面的形状表逐个量，两端各一列"),
          ("27B 里有几次调用在图外", "知道全在分段里面，但没抓进图的形状下会怎样没测", "用未捕获的输入长度跑一次并抓性能数据"),
          ("x86 上的主机时间分布", "容器没有采样权限", "申请带采样权限的容器，或改用 torch 自带的算子级计时"),
          ("MoE 路径上的量化", "专家分组矩阵乘没跑通；现在的 27B 和 4B 都不是 MoE", "先修正参数格式，再找一个 910 能跑的 MoE 模型")]:
    A(f'<tr><td><b>{r[0]}</b></td><td>{r[1]}</td><td>{r[2]}</td></tr>')
A("</table></div>")
A('<h3>27B 里量化权重的 6 种形状</h3><p class="sub">取自 27B 编译后的计算图参数表，按方括号里的数字原样列出。</p>')
A('<div class="tw"><table><tr><th>8 位权重的形状</th><th>按数字读出来</th><th>主机单次耗时</th></tr>')
for shape, dims in (("i8[5120, 16384]", "输出 16384、输入 5120"), ("i8[5120, 96]", "输出 96、输入 5120"), ("i8[6144, 5120]", "输出 6144、输入 5120"),
                    ("i8[5120, 14336]", "输出 14336、输入 5120"), ("i8[5120, 34816]", "输出 34816、输入 5120"), ("i8[17408, 5120]", "输出 17408、输入 5120")):
    done = shape == "i8[17408, 5120]"
    A(f'<tr><td><code>{shape}</code></td><td>{dims}</td><td>{"试过一次，报错 161002，没跑通" if done else "没测"} {tag("todo")}</td></tr>')
A("</table></div>")
A('<p class="note">每种形状对应模型里的哪些层，没有逐一对照模型代码。'
  f'计算图里输入量化和 8 位矩阵乘各有 {N_QUANT} 处调用。 {tag("est")}</p>')

# ---- 文件
A('<h2 id="files">10. 文件索引</h2><div class="tw"><table><tr><th>文件</th><th>作用</th></tr>')
for f, d in [("evidence/live-20261209/hostcall/bench_ops.py · bench-ARM.jsonl · bench-X86.jsonl", "单算子主机耗时的测试脚本和两端原始结果"),
             ("evidence/live-20261209/hostcall/taskqueue_ab.sh · tq-ARM.txt · tq-X86.txt", "任务队列开 / 关的单算子对比"),
             ("evidence/live-20261209/hostcall/spy_run2.sh · spy-tq0-ARM.txt · spy_breakdown.py", "鲲鹏上的主机栈采样和归类脚本"),
             ("evidence/live-20261209/hostcall/fastcall/fastcall.cpp", "原型扩展：两个算子的直接调用"),
             ("evidence/live-20261209/hostcall/fastcall/patch/", "对 vllm-ascend 的改动，以及改动前后的文件"),
             ("evidence/live-20261209/hostcall/fastcall/verify_fastcall.py · test_patch.py · results-ARM.jsonl", "核对参数、计时"),
             ("evidence/live-20261209/hostcall/l3/bench_l3.py · l3ext.cpp · bench-ARM-modes.jsonl", "更细的调用方式拆分"),
             ("evidence/live-20261209/hostcall/fastcall/count_layers.py", "数模型代码里每层有几个线性层"),
             ("evidence/live-20261209/compiled-27b/", "27B 编译后的计算图，用来数量化调用次数和形状"),
             ("evidence/live-20261209/load27b/serve27b.sh · boot/", "27B 的启动命令、两端权重校验值"),
             ("docs/plan-lowlevel-20261208.md", "这条路径的实验计划 L1–L6 和现场状态")]:
    A(f'<tr><td><code>{f}</code></td><td>{d}</td></tr>')
A("</table></div>")
A('<p class="sub">相关文档：<a href="report-20261208.html">总报告</a> · <a href="interpreter-pgo.html">重编解释器专题报告</a></p>')
A("</main></body></html>")

OUT.write_text("".join(P), encoding="utf-8")
print(f"wrote {OUT} ({OUT.stat().st_size} bytes)")
