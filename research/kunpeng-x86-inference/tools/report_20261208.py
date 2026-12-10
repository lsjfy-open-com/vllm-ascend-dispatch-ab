#!/usr/bin/env python3
"""生成 12-03 ~ 12-08 两个会话的总报告（HTML）。

- 数据来自 research/kunpeng-x86-inference/docs/*.md 与 evidence/*/README.md（已蒸馏的结果）。
- profiling 多级流水线图从 docs/pipeline-sync.html 原样复制 <figure>，不重画。
- 运行：python3 tools/report_20261208.py  → docs/report-20261208.html
"""
import html
import math
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DOCS = ROOT / "docs"
OUT = DOCS / "report-20261208.html"

PALETTE = ["#2d6cdf", "#f29b3a", "#39a86b", "#d95555", "#8d6bd1", "#9aa3ad", "#c78e50"]


# ---------- 小工具 ----------
def n(x, d=1):
    return f"{x:.{d}f}"


def chg(a, b):
    """b 相对 a 的变化，负数=更快/更少。"""
    return (b - a) / a * 100


def signed(v, d=1):
    return ("+" if v > 0 else "") + f"{v:.{d}f}%"


def span(v, d=1, good_negative=True):
    cls = ""
    if abs(v) >= 0.05:
        if (v < 0) == good_negative:
            cls = "ok"
        else:
            cls = "bad"
    return f'<span class="{cls}">{signed(v, d)}</span>'


def esc(s):
    return html.escape(s, quote=False)


def tag(kind):
    cls = {"已核实": "v", "社区报告": "c", "推算": "e", "待验证": "p"}.get(kind, "e")
    return f'<span class="tag {cls}">{kind}</span>'


# ---------- 饼图 ----------
def pie(items, title, size=300, note=""):
    """items: [(label, value, color?)] -> inline SVG donut + legend."""
    total = sum(v for _, v, *_ in items)
    cx = cy = size / 2
    r = size / 2 - 12
    ri = r * 0.55
    ang = -math.pi / 2
    parts = []
    legend = []
    for i, it in enumerate(items):
        label, v = it[0], it[1]
        color = it[2] if len(it) > 2 else PALETTE[i % len(PALETTE)]
        frac = v / total if total else 0
        a0, a1 = ang, ang + frac * 2 * math.pi
        ang = a1
        if frac >= 0.9999:
            path = (f'<circle cx="{cx}" cy="{cy}" r="{(r + ri) / 2}" fill="none" '
                    f'stroke="{color}" stroke-width="{r - ri}"/>')
        elif frac > 0:
            def pt(rad, a):
                return cx + rad * math.cos(a), cy + rad * math.sin(a)
            x0, y0 = pt(r, a0)
            x1, y1 = pt(r, a1)
            x2, y2 = pt(ri, a1)
            x3, y3 = pt(ri, a0)
            large = 1 if (a1 - a0) > math.pi else 0
            path = (f'<path d="M{x0:.2f} {y0:.2f}A{r} {r} 0 {large} 1 {x1:.2f} {y1:.2f}'
                    f'L{x2:.2f} {y2:.2f}A{ri} {ri} 0 {large} 0 {x3:.2f} {y3:.2f}Z" fill="{color}"/>')
        else:
            path = ""
        parts.append(path)
        legend.append(
            f'<li><i style="background:{color}"></i><b>{esc(label)}</b>'
            f'<span>{n(v)} ms · {frac * 100:.1f}%</span></li>')
    return f'''<figure class="pie"><figcaption>{title}</figcaption>
<div class="piewrap"><svg viewBox="0 0 {size} {size}" role="img" aria-label="{esc(title)}">{"".join(parts)}
<text x="{cx}" y="{cy - 4}" text-anchor="middle" font-size="22" font-weight="600" fill="#1b1b1b">{n(total)} ms</text>
<text x="{cx}" y="{cy + 16}" text-anchor="middle" font-size="11" fill="#666">合计</text></svg>
<ul class="legend">{"".join(legend)}</ul></div>{f'<p class="note">{note}</p>' if note else ''}</figure>'''


def stacked(items, title, note=""):
    """水平堆叠条：items: [(机器名, [(label, value)])]"""
    total_max = max(sum(v for _, v in row) for _, row in items)
    rows = []
    colors = {}
    k = 0
    for _, row in items:
        for label, _ in row:
            if label not in colors:
                colors[label] = PALETTE[k % len(PALETTE)]
                k += 1
    for name, row in items:
        tot = sum(v for _, v in row)
        segs = ""
        for label, v in row:
            w = v / total_max * 100
            txt = f'<span class="seglabel">{n(v)}</span>' if w > 8 else ""
            segs += (f'<div class="seg" style="width:{w:.2f}%;background:{colors[label]}" '
                     f'title="{esc(label)} {n(v)} ms">{txt}</div>')
        rows.append(f'<div class="srow"><div class="sname">{esc(name)}</div>'
                    f'<div class="sbar">{segs}</div><div class="stotal">{n(tot)} ms</div></div>')
    legend = "".join(f'<li><i style="background:{c}"></i>{esc(l)}</li>' for l, c in colors.items())
    return (f'<figure class="pie"><figcaption>{title}</figcaption><div class="stack">{"".join(rows)}</div>'
            f'<ul class="legend h">{legend}</ul>{f"<p class=note>{note}</p>" if note else ""}</figure>')


# ---------- 原样复制流水线图 ----------
src = (DOCS / "pipeline-sync.html").read_text(encoding="utf-8")
figures = re.findall(r"<figure>.*?</figure>", src, flags=re.S)
assert len(figures) == 3, f"pipeline-sync.html 里应有 3 个 figure，实际 {len(figures)}"
PIPE_A, PIPE_B, PIPE_C = figures

# ---------- 差距账 ----------
def gap_row(name, ka, kb, xa, xb, kind, ev, note="", unit="ms", ka_s=None, kb_s=None):
    g0, g1 = ka - xa, kb - xb
    shrink = g0 - g1
    rows = {
        "name": name,
        "ka": n(ka) if ka_s is None else ka_s,
        "kb": n(kb) if kb_s is None else kb_s,
        "xa": n(xa),
        "xb": n(xb),
        "self": span(chg(ka, kb)),
        "xs": span(chg(xa, xb)),
        "g0": n(g0),
        "g1": n(g1),
        "ratio0": f"{ka / xa:.2f}×",
        "ratio1": f"{kb / xb:.2f}×",
        "shrink": n(shrink),
        "shrink_pct": f"{shrink / g0 * 100:.1f}%",
        "of_x86": f"{shrink / xa * 100:.1f}%",
        "kind": kind,
        "ev": ev,
        "note": note,
        "unit": unit,
    }
    return rows


def gap_table(rows, metric="首字延迟"):
    head = (f"<tr><th>做了什么</th><th>类型</th><th>鲲鹏 {metric}<br>之前 → 之后</th>"
            f"<th>x86 {metric}<br>之前 → 之后</th><th>鲲鹏自身降幅</th><th>x86 自身变化</th>"
            f"<th>差距（鲲鹏−x86）<br>之前 → 之后</th><th>差距缩小</th><th>倍数<br>之前 → 之后</th>"
            f"<th>缩小量÷x86 基线</th><th>证据</th></tr>")
    body = []
    for r in rows:
        body.append(
            f"<tr><td class=name><b>{r['name']}</b>{'<div class=sub>' + r['note'] + '</div>' if r['note'] else ''}</td>"
            f"<td>{r['kind']}</td>"
            f"<td class=n>{r['ka']} → <b>{r['kb']}</b></td><td class=n>{r['xa']} → {r['xb']}</td>"
            f"<td class=n>{r['self']}</td><td class=n>{r['xs']}</td>"
            f"<td class=n>{r['g0']} → <b>{r['g1']}</b> {r['unit']}</td>"
            f"<td class=n>{r['shrink']} {r['unit']}<br><span class=ok>−{r['shrink_pct']}</span></td>"
            f"<td class=n>{r['ratio0']} → {r['ratio1']}</td><td class=n>{r['of_x86']}</td>"
            f"<td>{r['ev']}</td></tr>")
    return f'<div class="tw gap"><table>{head}{"".join(body)}</table></div>'


GAP_TTFT = [
    gap_row("暖启动：带门 RMSNorm 改成具名算子（补丁）", 130.29, 84.53, 50.92, 37.41,
            "代码补丁", tag("已核实"),
            "服务启动到就绪。两端都是第二次启动（有缓存）。稳态每字间隔不变。",
            unit="s"),
    gap_row("分段图：prefill 也进图（live21）", 115.30, 72.57, 32.30, 27.02, "配置项",
            tag("已核实"), "单并发 64 token。全量启用有 3/60 请求输出和原版不一样。"),
    gap_row("分段图：只对恰好 64 token 的请求启用（live26）", 123.51, 75.10, 32.73, 27.39,
            "配置项", tag("已核实"), "108/108 请求逐字一致；其他长度反而慢 6–10 ms。"),
    gap_row("重编解释器：按运行数据优化 + 跨文件合并（生产配置）", 77.4, 71.9, 27.0, 27.0,
            "社区已知方案", tag("已核实"), "各 6 次启动，5/6 轮同向。x86 的 27.0 来自另一轮，档位未核实。"),
    gap_row("重编解释器：按运行数据优化 + 跨文件合并（诊断配置）", 127.3, 110.9, 34.7, 34.7,
            "社区已知方案", tag("已核实"), "逐算子下发、关异步，只为看清主机开销，不是线上配置。"),
    gap_row("线性注意力层：两次归一化并成一次（补丁）", 71.64, 66.55, 25.42, 25.82, "代码补丁",
            tag("已核实"), "同一服务内交错开关。上游新版已有类似写法。"),
    gap_row("线性注意力层：少做两次转置拷贝（布局补丁）", 76.56, 73.16, 27.85, 25.06, "代码补丁",
            tag("已核实"), "两端都省时间，鲲鹏并没有省得更多。"),
]

# ---------- 实验总表 ----------
EXPS = [
    # 日期, 实验, 怎么做的, 鲲鹏结果, x86 结果, 类型, 结论, 证据
    ("12-03", "鲲鹏 920 微架构摸底",
     "小程序量核间往返、睡眠唤醒、邻居干扰；真实服务里对比不绑核 / 默认绑核 / 按簇绑核",
     "簇内往返 85 ns，跨簇 203 ns，跨 die 400 ns；睡眠唤醒中位 2.5 µs；邻居在同一个 die 上忙等，本核延迟 29→37–39 ns；三种绑核每步 10.3–10.6 ms",
     "—", "基础测量", "绑核方式对真实服务没有可见影响；容器里默认绑核会静默失效（社区已知 #20049）",
     tag("已核实")),
    ("12-04", "冷启动基线",
     "两端各从空缓存启动一次服务", "就绪 202.19 s，其中编译 45.85 s", "就绪 78.07 s，编译 14.83 s",
     "基线", "慢 124 s，编译只占 31 s", tag("已核实")),
    ("12-04", "暖启动（第二次启动）",
     "复用上一次的缓存再启动", "就绪 127.83 s，编译 39.88 s（缓存其实没命中）", "就绪 51.04 s，编译 13.12 s",
     "基线", "缓存目录在，但图没恢复，照样重编", tag("已核实")),
    ("12-04", "主机回放夹具：把每步都要重算的计划提前算好",
     "纯 CPU 回放 FIA 36 层 batch 8 的下发准备", "500.1 → 265.4 µs", "246.1 → 138.5 µs",
     "代码补丁（夹具）", "两端都快了约 45%，鲲鹏/x86 倍数只从 2.03 到 1.92", tag("已核实")),
    ("12-04", "小拷贝合并（69 → 23 → 0）",
     "每步 3 份小元数据常驻设备，不再反复拷", "该段 CPU 占比 0.82%，全局 CPU −1.8%，生成墙钟 +1.0%",
     "同协议", "代码补丁", "省的量太小，降为对照项", tag("已核实")),
    ("12-04~07", "暖启动：带门 RMSNorm 改成具名算子",
     "改 vllm_ascend/ops/layernorm.py，让编译缓存能保存、下次直接加载（6 次双机）",
     "就绪 130.29 → 84.53 s（−45.76 s）；编译 39.51 → 3.19 s", "就绪 50.92 → 37.41 s（−13.51 s）",
     "代码补丁", "有效，机制是“缓存能命中”，不是算子变快；稳态每字间隔不变", tag("已核实")),
    ("12-04", "开异步调度",
     "调度和上一步计算重叠（vLLM 自带开关）",
     "并发 1 吞吐 45.92 → 60.09 token/s（+30.9%）；并发 4 +20.6%；每字间隔 15.44 → 9.73 ms",
     "+11.2% / +8.6%；每字间隔 11.40 → 9.91 ms", "配置项", "有效，社区已有能力", tag("已核实")),
    ("12-04", "限核数",
     "启动前只给 1/2/4/8 个核", "1 核 31.46、2 核 44.83、4 核 45.56、8 核 45.45 token/s",
     "1 核 67.21、2 核 76.34、4 核 77.12、8 核 77.08", "配置项",
     "鲲鹏 2 核后就饱和；x86 1 核就接近鲲鹏 8 核的 1.5 倍", tag("已核实")),
    ("12-04", "每步主机在干什么（函数分段）",
     "给真实 worker 的各函数打点", "attention metadata 构造 2.400 ms，输入准备 1.611 ms，采样 0.207 ms；同步间隔内已标记 4.40 ms、未标记 5.65 ms",
     "0.573 / 0.462 / 0.062 ms；已标记 1.17 ms、未标记 1.88 ms", "测量",
     "鲲鹏每一步主机代码约是 x86 的 3–4 倍", tag("已核实")),
    ("12-04", "prefill 分段图（六个档位）",
     "把 prefill 也捕获进图（vLLM 自带配置）", "64 token 首字 115.30 → 72.57 ms；257 token 回退到逐算子 128.55 ms",
     "32.30 → 27.02 ms；39.61 ms", "配置项", "有效但 3/60 请求输出偏离原版", tag("已核实")),
    ("12-04", "prefill 分段图（加 128、512 两档）",
     "再加两个档位", "257 token 128.55 → 77.04 ms", "39.61 → 45.03 ms（变慢）", "配置项",
     "档位要按机器、按长度分别选；仍有 3/60 输出偏离", tag("已核实")),
    ("12-04", "只对恰好 64 token 的请求用分段图",
     "私有 runner 限制回放范围，两个种子", "首字 123.51 → 75.10 ms", "32.73 → 27.39 ms", "配置项（实验开关）",
     "108/108 逐字一致；其他长度慢 6.32–10.20 ms", tag("已核实")),
    ("12-04", "分块预填充分析",
     "读调度器代码，算代价", "5 次 64-token 块约 275–345 ms vs 一张 512 档 77 ms", "—", "分析",
     "分块在调度器做，图不会自动切；精度等价但不是逐位相同", tag("已核实")),
    ("12-07", "给位置准备加一个辅助线程",
     "改 _prepare_inputs，让常驻线程算索引", "单并发 70.81 → 70.78 token/s", "同协议无变化", "代码补丁",
     "无效，结束", tag("已核实")),
    ("12-07", "最大并发提到 32",
     "同一服务里测并发 4/16/32", "吞吐 187.5 / 505.2 / 682.3 token/s", "并发 32 约 1015 token/s", "配置项",
     "吞提高来自排队变多，不是多用了核", tag("已核实")),
    ("12-07", "修 NUMA 拓扑识别（角色绑核）",
     "补丁让引擎线程、下发线程放到卡的近端核", "单并发 70.59 → 70.90 token/s", "未测", "代码补丁",
     "线程放对了地方，但吞吐没涨", tag("已核实")),
    ("12-07", "状态索引补丁",
     "状态读写时跳过多余的一次视图构造", "单并发 +0.11%", "−0.01%", "代码补丁", "无效，结束", tag("已核实")),
    ("12-07", "线性注意力层：少做两次转置拷贝（布局补丁）",
     "改 A2/A3 适配器，Q/K 直接按头优先布局做归一化", "单并发首字 76.56 → 73.16 ms；并发四 170.90 → 163.10 ms",
     "27.85 → 25.06 ms；62.18 → 56.55 ms", "代码补丁", "有效但两端差不多，差距只缩 0.61 ms", tag("已核实")),
    ("12-07", "线性注意力层：两次归一化并成一次（联合 Q/K）",
     "在布局补丁上，Q 和 K 连在一起只调一次归一化算子",
     "同一服务内：首字 71.64 → 66.55 ms（−7.1%），吞吐 +2.2%；并发四 160.78 → 153.43 ms；归一化调用 48 → 24 次",
     "25.42 → 25.82 ms（基本不变）", "代码补丁", "目前唯一“鲲鹏明显受益”的代码改动；上游新版已合入类似写法",
     tag("已核实")),
    ("12-08", "257 token 精确路由到 257 档",
     "源码开关，只放行单请求 257 token 的首次 prefill", "返回 1 个 token 128.00 → 66.52 ms（−48.0%）",
     "38.46 → 38.67 ms", "代码补丁（诊断开关）", "257 只是越界探针，没有业务频率依据，撤回单独建档建议",
     tag("已核实")),
    ("12-08", "GDN 只读元数据预计算",
     "初始化时用另一线程生成 6 份分块索引，运行时只读取", "六个档位每个请求省 1.0–1.8 ms",
     "五档省 0.14–0.35 ms，一档回退 0.01 ms", "代码补丁", "有效但量小，只有单进程", tag("已核实")),
    ("12-08", "把短索引任务交给旁边的核",
     "两个线程各绑一个相邻物理核，测交接成本", "直接算 1.20 µs，交给线程要 6.32 µs，等结果 25.07 µs",
     "0.53 / 4.10 / 17.61 µs", "测量", "提交比算完还贵，淘汰", tag("已核实")),
    ("12-08", "重编解释器：PGO + 跨文件合并 + 解除符号插入（33 次）",
     "三种解释器轮换启动，逐算子配置", "首字 127.3 → 110.9 ms（−12.9%）；每字间隔 15.56 → 14.86；冷启动 128.2 → 101.2 s",
     "34.7 ms 不变", "社区已知方案", "有效；收益分散在几百个函数，没有单点", tag("已核实")),
    ("12-08", "鲲鹏专属编译选项 -mtune=tsv110（12 对）",
     "和 PGO 版逐对比较", "+0.5%（6/12 轮更快）", "—", "社区已知方案", "无效，冻结", tag("已核实")),
    ("12-08", "拆开 --enable-optimizations 里三件事（24 次）",
     "base / sem / pgoonly / pgo 四臂", "122.1 → 123.5 → 118.0 → 112.2 ms", "—", "社区已知方案",
     "解除符号插入 ≈ 0；PGO −5.0%；跨文件 −4.9%", tag("已核实")),
    ("12-08", "重编解释器：生产配置下复测（12 次）",
     "分段图 + 异步全开", "首字 77.4 → 71.9 ms（−7.7%，−5.5 ms）；每字间隔不变；冷启动 116.7 → 104.1 s",
     "—", "社区已知方案", "图捕获之后仍有 5.5 ms 收益", tag("已核实")),
    ("12-08", "SHA-256 是否走硬件指令",
     "单核对照，屏蔽 OpenSSL 的 ARM 加速", "1606 vs 317 MiB/s（5.1×）", "—", "测量",
     "已是硬件路径；本负载关了 prefix cache，用不上", tag("已核实")),
    ("12-08", "原子指令清点（LSE vs LL/SC）",
     "反汇编已加载的库", "libpython 0 条 LSE；libtorch_npu 12 条 LSE、24 条 LL/SC；libhccl 5608 条 LL/SC", "—",
     "测量", "解释器里没有可替换的原子路径；单卡也用不到 HCCL", tag("已核实")),
    ("12-08", "离线模型文件（OM）加载",
     "ATC 编一个 SiLU 子图，测首次和后续装载", "首次 886–889 ms，后续 7.56–7.94 ms", "首次 537–540 ms，后续 4.71–4.93 ms",
     "测量", "常用子图应在服务就绪前加载", tag("已核实")),
    ("12-08", "多核编译作业池",
     "同样的总核数，拆给 1 个或 2 个编译进程", "八核：38.90 → 25.46 s（−34.6%）", "四核：24.66 → 19.50 s（−20.9%）",
     "代码补丁（离线脚本）", "编译期能并行；不改变在线延迟", tag("已核实")),
    ("12-08", "原生 C++ 一次提交 16 个任务",
     "Python 逐次 vs C++ 循环 vs 加 -mcpu=native", "提交 83.12 → 66.21 → 66.12 µs", "34.04 → 28.68 → 29.40 µs",
     "代码补丁（微基准）", "少跨几次 Python/C 边界有用；鲲鹏专属编译选项没用", tag("已核实")),
    ("12-08", "torch_npu 任务队列开关",
     "真实转置拷贝，深度 16", "每次提交 22.18 → 14.90 µs", "15.34 → 3.80 µs", "配置项（诊断）",
     "队列能减少提交成本；是社区已有开关", tag("已核实")),
    ("12-08", "环形队列读写索引分到两个缓存行",
     "独立 C++ 夹具", "每项 59.69 → 53.69 ns", "29.78 → 28.74 ns", "代码补丁（夹具）",
     "几纳秒量级，优先级低；真实插件改布局涉及 ABI", tag("已核实")),
    ("12-08", "等待时加 AArch64 YIELD 指令",
     "独立 C++ 夹具，双核", "53.1 → 51.5 ns/项", "—", "指令层", "夹具里有效，真实队列未定位到同类自旋",
     tag("已核实")),
    ("12-08", "拷贝前先连续化一次再复用",
     "真实 torch_npu 复制探针", "全部回退，16 次复用 273.17 → 495.63 µs", "201.81 → 134.85 µs", "代码补丁（探针）",
     "鲲鹏上不成立，停止", tag("已核实")),
    ("12-08", "torch 算子入口改成纯位置参数",
     "改 torch/_ops.py 三个入口，各两个进程", "add 22.30/21.38 → 20.63/22.47 µs（噪声内）", "5.73/5.64 → 5.48/5.56 µs",
     "代码补丁", "无效，停止", tag("已核实")),
    ("12-08", "卷积输入提前打包成连续行（row-packing）",
     "改 FLA 原生库适配层，独立服务 A/B/A/B",
     "单请求首字 73.28/73.23 → 72.21/69.15 ms；并发四吞吐无一致改善", "单请求约 28 ms 不变；并发四略降",
     "代码补丁", "首字有改善迹象，吞吐不支持；未默认启用", tag("已核实")),
    ("12-08", "FLA 原生库：去掉一次 shape/stride 复制（通用 C++）",
     "改 flash-linear-attention-npu 适配层", "并发四 193.74/196.10 → 197.90/195.53 token/s", "也在原版波动范围内",
     "代码补丁", "没有稳定收益；11/11 调度一致、41/41 逐字一致", tag("已核实")),
    ("12-08", "FLA 原生库：鲲鹏 NEON 比较 shape/stride",
     "同上，用两个 64 位 NEON lane", "单请求首字 72.54/76.19 → 72.12/71.36 ms；并发四吞吐 198.18/195.22 → 195.92/193.99",
     "—", "代码补丁（鲲鹏专属）", "首字略降、吞吐略降，数据不足以部署；保留原版", tag("已核实")),
    ("12-08", "27B w8a8 双机对照",
     "同一份权重，25 个文件校验一致，各跑 3 次", "首字 118.3 ms；四并发 276.0 ms；每字 28.23 ms；就绪约 164 s",
     "61.7 ms；146.0 ms；28.57 ms；约 92 s", "基线", "首字差 56.6 ms（1.9×）；每字间隔一样（同一张卡）",
     tag("已核实")),
    ("12-08", "换成上游新版的线性注意力代码",
     "两台各跑 3 次", "推算约省 12 ms（归一化并入核内）+ 3–4 ms（省拷贝）", "同样会省", "社区已有方案",
     "结果待回填", tag("待验证")),
]


def exp_table():
    out = []
    for d, name, how, k, x, kind, concl, ev in EXPS:
        out.append(f"<tr><td class=n>{d}</td><td><b>{esc(name)}</b><div class=sub>{esc(how)}</div></td>"
                   f"<td>{esc(k)}</td><td>{esc(x)}</td><td>{kind}</td><td>{concl}</td><td>{ev}</td></tr>")
    return ("<div class=tw><table><tr><th>日期</th><th>实验 / 怎么做的</th><th>鲲鹏结果</th><th>x86 结果</th>"
            f"<th>类型</th><th>结论</th><th>证据</th></tr>{''.join(out)}</table></div>")


# ---------- 首字延迟拆解 ----------
PIE_KP = pie([("24 层线性注意力主体（卷积、门控、状态读写、主算子）", 60),
              ("24 层带门 RMSNorm 具名算子", 15.0),
              ("8 层普通注意力（FIA）", 2.1),
              ("其余（152 次线性层、440 次连续化、152 次 Triton 启动等）", 19.3),
              ("未归类", 2.1)],
             "鲲鹏：一次 64-token prefill 的主机时间 98.5 ms", 300,
             "cProfile，逐算子下发、关异步；带探针会放大 10–15%。墙钟 99.82 ms ≈ 线程 CPU 99.58 ms，说明主机一直在干活、不是在等设备。")
_k = 31.8 / 32.0
PIE_X86 = pie([("24 层线性注意力主体", 20 * _k),
               ("24 层带门 RMSNorm 具名算子", 5.3 * _k),
               ("8 层普通注意力（FIA）", 0.7 * _k),
               ("其余", 6.0 * _k)],
              "x86：同一段代码 31.8 ms", 300,
              "原文数字有四舍五入（主体“约 20”），饼图按比例归一到 31.8 ms。同一份 Python 在两台机器上差 3.1 倍，差在每次调用的固定成本上。")

# 子项表直接手写，避免过度抽象
SUBTABLE = """
<div class="tw"><table>
<tr><th>主机侧动作</th><th>每次 prefill 调用次数</th><th>鲲鹏耗时 ms</th><th>x86 耗时 ms</th><th>鲲鹏÷x86</th><th>说明</th></tr>
<tr><td>张量连续化（contiguous）</td><td class=n>440</td><td class=n>7.01</td><td class=n>1.54</td><td class=n>4.6×</td><td>多数是空操作，但仍要走一遍 Python/C 边界</td></tr>
<tr><td>线性层（aten linear）</td><td class=n>152</td><td class=n>7.23</td><td class=n>—</td><td class=n>—</td><td>普通线性层每个只发 1 次调用</td></tr>
<tr><td>Triton 算子启动（jit.run）</td><td class=n>152</td><td class=n>3.90</td><td class=n>—</td><td class=n>—</td><td>全部穿过 Python 包装层</td></tr>
<tr><td>分配空张量（empty）</td><td class=n>128</td><td class=n>2.34</td><td class=n>—</td><td class=n>—</td><td>—</td></tr>
<tr><td>参数校验（_validate）</td><td class=n>48</td><td class=n>1.58</td><td class=n>—</td><td class=n>—</td><td>—</td></tr>
<tr><td>torch.ops 调用总数</td><td class=n>946</td><td colspan=3>每次进入 torch/torch_npu 的固定成本：鲲鹏约 93 µs，x86 约 24 µs（同一份 Python 骨架）</td><td>差距的大头在这里，PGO 动不到</td></tr>
</table></div>"""

TRACE = """
<div class="tw"><table>
<tr><th>一条 64-token 请求（开着 profiler）</th><th>鲲鹏</th><th>x86</th><th>读法</th></tr>
<tr><td>prefill 窗口（首个图提交 → 首个 decode 图提交）</td><td class=n>71.50 ms</td><td class=n>27.68 ms</td><td>两端卡相同，差的是主机</td></tr>
<tr><td>窗口里设备真在干活的时间</td><td class=n>23.45 ms</td><td class=n>23.01 ms</td><td>设备时间一样</td></tr>
<tr><td>窗口里设备没活干的时间</td><td class=n>48.05 ms</td><td class=n>4.67 ms</td><td>鲲鹏多出来的 43 ms 全在这里</td></tr>
<tr><td>主机忙</td><td class=n>64.39 ms</td><td class=n>20.29 ms</td><td>主机一直在跑，不是在睡</td></tr>
<tr><td>24 次线性注意力层主机下发</td><td class=n>54.54 ms（2.27/次）</td><td class=n>17.12 ms（0.71/次）</td><td>占窗口大头</td></tr>
<tr><td>33 次分段图回放</td><td class=n>1.93 ms</td><td class=n>0.79 ms</td><td>图回放本身很便宜</td></tr>
<tr><td>单层线性注意力：主机 / 设备</td><td class=n>2.4 / 0.78 ms</td><td class=n>0.8 / 0.73 ms</td><td>鲲鹏主机是设备的 3 倍</td></tr>
<tr><td>线性注意力内部 copy_（230 次）</td><td class=n>4.14 ms</td><td class=n>0.92 ms</td><td>—</td></tr>
<tr><td>线性注意力内部 empty_tensor（508 次）</td><td class=n>3.31 ms</td><td class=n>0.67 ms</td><td>—</td></tr>
<tr><td>线性注意力内部 conv1d</td><td class=n>3.09 ms</td><td class=n>1.51 ms</td><td>里面含 aclnnContiguous 72.84 / 28.86 µs、切片 tiling 12.96 / 2.47 µs</td></tr>
<tr><td>as_strided（584 次）</td><td class=n>2.23 ms</td><td class=n>0.61 ms</td><td>—</td></tr>
<tr><td>gated delta rule 主算子</td><td class=n>1.82 ms</td><td class=n>0.89 ms</td><td>—</td></tr>
</table></div>"""

SEG = stacked([("鲲鹏", [("请求到首个图提交", 10.88), ("33 段图执行窗口", 62.65), ("最后一个图完成到收到首字", 13.94)]),
               ("x86", [("请求到首个图提交", 5.34), ("33 段图执行窗口", 22.79), ("最后一个图完成到收到首字", 3.98)])],
              "首字延迟三段拆分（生产配置，开着 profiler，单请求 64→16）",
              "24 个线性注意力层边界贡献约 39.01 ms 的跨机差。首尾两段里含框架、运行时和传输，尚未拆开排队和采样。")

SPLIT = None  # 收益拆分饼图在“重编解释器”一节直接生成

# ---------- 组装 ----------
CSS = """
:root{color-scheme:light dark}
*{box-sizing:border-box}
body{margin:0;background:#fafafa;color:#1b1b1b;font:14px/1.6 -apple-system,BlinkMacSystemFont,"Segoe UI","PingFang SC","Noto Sans CJK SC",sans-serif}
main{max-width:1240px;margin:0 auto;padding:28px 20px 80px}
h1{font-size:24px;margin:0 0 6px;font-weight:600}
h2{font-size:18px;margin:38px 0 10px;padding-top:10px;border-top:1px solid #e4e4e4}
h3{font-size:15px;margin:22px 0 8px}
.sub,.note{color:#666;font-size:12.5px}
p{margin:8px 0}
.top{display:flex;gap:10px;flex-wrap:wrap;margin:0 0 16px}
.top a{font-size:13px}
.tw{overflow-x:auto}
.gap table{font-size:12px}
.gap td.name{min-width:250px}
.gap td.n{white-space:normal;min-width:84px}
.gap th{white-space:normal}
.gap td:nth-child(2){white-space:nowrap}
.gap td:first-child{white-space:normal}
table{border-collapse:collapse;width:100%;background:#fff;font-size:12.5px;margin:8px 0 14px}
th,td{border-bottom:1px solid #e6e6e6;padding:7px 9px;text-align:left;vertical-align:top}
th{background:#f4f4f4;font-weight:600;white-space:nowrap}
td.n{text-align:right;font-numeric:tabular-nums;white-space:nowrap}
td.sub,div.sub{color:#666;font-size:12px;margin-top:3px}
code{background:#f1f1f1;border-radius:4px;padding:1px 4px;font-size:12px}
.ok{color:#1b6b3f;font-weight:600}
.bad{color:#a33;font-weight:600}
.tag{display:inline-block;font-size:11px;padding:0 6px;border-radius:9px;white-space:nowrap;font-weight:500}
.tag.v{background:#dff3e6;color:#1b6b3f}.tag.c{background:#e2ecfb;color:#2456a6}
.tag.e{background:#fdebd2;color:#8a5a12}.tag.p{background:#f8dcdc;color:#8d2626}
.grid{display:grid;grid-template-columns:1fr 1fr;gap:16px}
figure.pie{margin:12px 0 18px;background:#fff;border:1px solid #e4e4e4;border-radius:10px;padding:14px 14px 8px}
figure.pie figcaption{font-weight:600;font-size:13.5px;margin-bottom:8px}
.piewrap{display:flex;gap:18px;align-items:center;flex-wrap:wrap}
.piewrap svg{width:230px;height:230px;flex:0 0 230px}
ul.legend{list-style:none;margin:0;padding:0;font-size:12.5px;flex:1;min-width:260px}
ul.legend li{display:flex;align-items:center;gap:8px;padding:3px 0}
ul.legend li i{width:12px;height:12px;border-radius:2px;flex:0 0 12px}
ul.legend li b{flex:1;font-weight:500}
ul.legend li span{font-numeric:tabular-nums;white-space:nowrap;color:#444}
ul.legend.h{display:flex;gap:14px;flex-wrap:wrap;margin:8px 0}
.stack{margin:6px 0}
.srow{display:grid;grid-template-columns:60px 1fr 70px;gap:10px;align-items:center;margin:6px 0}
.sname{font-weight:600;font-size:12.5px}
.sbar{display:flex;height:26px;border-radius:4px;overflow:hidden;background:#eee}
.seg{display:flex;align-items:center;justify-content:center;color:#fff;font-size:11px;font-weight:600;min-width:2px}
.stotal{text-align:right;font-numeric:tabular-nums;font-size:12.5px}
figure.pl{margin:0 0 26px;background:#fff;border:1px solid #e4e4e4;border-radius:10px;padding:14px 10px 8px;overflow-x:auto}
figure.pl svg{display:block;width:100%;min-width:760px;height:auto}
figure.pl figcaption{color:#666;font-size:12px;padding:6px 8px 2px}
.callout{background:#fff;border-left:4px solid #2d6cdf;padding:12px 16px;margin:12px 0;border-radius:0 8px 8px 0}
.callout.warn{border-color:#d95555}
ul.tight{margin:6px 0;padding-left:1.3em}ul.tight li{margin:3px 0}
@media(max-width:800px){.grid{grid-template-columns:1fr}}
@media(prefers-color-scheme:dark){body{background:#141414;color:#e8e8e8}h2{border-color:#333}
figure.pie,figure.pl,table,.callout{background:#1d1d1d;border-color:#333}th{background:#252525}th,td{border-color:#333}
code{background:#2a2a2a}.sub,.note,figure.pl figcaption{color:#aaa}.sbar{background:#2a2a2a}
.ok{color:#7fd6a4}.bad{color:#f0a0a0}.tag.v{background:#1f4a33;color:#9fe0bb}.tag.c{background:#1f3556;color:#a8c8f5}
.tag.e{background:#4a3415;color:#f3cf96}.tag.p{background:#4d1f1f;color:#f3a9a9}}
"""

parts = []
A = parts.append
A('<!doctype html>\n<html lang="zh-CN"><head><meta charset="utf-8">')
A('<meta name="viewport" content="width=device-width,initial-scale=1">')
A('<title>鲲鹏 920 × vLLM-Ascend 主机侧优化：实验与结果总报告（12-03 ~ 12-09）</title>')
A(f"<style>{CSS}</style></head><body><main>")
A("<h1>鲲鹏 920 × vLLM-Ascend：主机侧优化实验与结果总报告</h1>")
A('<p class="sub">覆盖 2026-12-03 ～ 12-09 两个研究会话（“鲲鹏 CPU 图编译优化”与“_model_forward 107 ms 耗时分析”）；12-09 补充综合分析。'
  '模型 Qwen3.5-4B，单卡 TP1；鲲鹏 920 + 910B2 对 Xeon 8462Y+ + 910B2C；两端权重逐字节一致。'
  '所有数字来自 research/kunpeng-x86-inference/docs 与 evidence 下已归档的结果。</p>')
A('<p class="top"><a href="#tldr">一页结论</a><a href="#synthesis">综合分析</a><a href="#env">环境</a><a href="#exps">实验总表</a>'
  '<a href="#f107">107 ms 拆解</a><a href="#pipe">流水线图</a><a href="#detail">分项详表</a>'
  '<a href="#codex">Codex 分析与改动</a><a href="#contrib">贡献判定</a><a href="#gap">差距缩小了多少</a>'
  '<a href="#open">未解决</a><a href="#next">后续计划</a><a href="#files">证据索引</a></p>')
A('<p class="top"><a href="#hostcall">12-08 下午新增：单算子主机耗时 / 27B 对照 / 底层方案</a></p>')
# ---- 一页结论
A('<h2 id="tldr">一页结论</h2>')
A("""<div class="callout"><b>一句话：</b>鲲鹏慢在“主机把算子一个个发给 NPU”这一步，不是 NPU 算得慢。
一周下来，能把鲲鹏和 x86 差距缩小的手段都找到了，但按“必须改 vllm-ascend 代码才算贡献”的口径，
目前只有一项代码改动稳定生效（线性注意力层两次归一化并成一次，首字再省约 5 ms），其余收益来自配置项和社区已知的编译选项。</div>""")
A('<ul class="tight">'
  '<li><b>差距有多大：</b>生产配置下单请求首字延迟鲲鹏 72.6 ms、x86 27.0 ms，差 45.6 ms（2.69×）。'
  '两端每字间隔基本一样（同一款卡），所以差距只在“处理输入那一下”。</li>'
  '<li><b>慢在哪：</b>一次 64-token prefill，鲲鹏主机要跑 98.5 ms，x86 31.8 ms。同一份 Python，'
  '每次进 torch/torch_npu 的固定成本鲲鹏约 93 µs、x86 约 24 µs。prefill 窗口里鲲鹏设备空等 48 ms，x86 只空 4.7 ms。</li>'
  '<li><b>什么有效（配置项，不算贡献）：</b>分段图 −37%（首字 115.3 → 72.6 ms）；异步调度吞吐 +31%；'
  '但分段图全量启用有 3/60 请求输出偏离，限定 64 token 后 108/108 一致。</li>'
  '<li><b>什么有效（社区已知，不算贡献）：</b>重编 CPython（PGO + 跨文件合并）生产配置首字 −7.7%（−5.5 ms），'
  '诊断配置 −12.9%；冷启动 −12% 到 −20%。鲲鹏专属编译选项（-mtune=tsv110、LSE、YIELD）全部无效。</li>'
  '<li><b>什么有效（代码改动）：</b>暖启动具名算子补丁，服务就绪 130 → 85 s（两端都省，鲲鹏省 45.8 s）；'
  '线性注意力层联合 Q/K 归一化，鲲鹏首字 71.6 → 66.6 ms，x86 不变，差距缩 5.5 ms。'
  'Codex 的原生 C++ 补丁（去复制、NEON）正确但吞吐没有一致收益，决定保留原版。</li>'
  '<li><b>还差多少：</b>把所有中性预估的代码改动都做完，首字也只能到约 65 ms（差距 38 ms，2.4×）。'
  '追平 x86 不现实，剩下的大头在 torch/torch_npu 内部。</li>'
  '<li><b>27B w8a8 双机对照（12-08 新增）：</b>单请求首字延迟鲲鹏 118.3 ms、x86 61.7 ms（各 3 次），差 56.6 ms（1.9 倍）；'
  '两端 25 个权重文件校验一致，单请求输出一致。规律与 4B 相同：慢在首字。</li>'
  '<li><b>单算子主机耗时（12-08 新增）：</b>一个量化线性层的主机调用鲲鹏 201 µs、x86 47 µs。'
  '关掉 torch_npu 任务队列后单算子变快，但端到端首字反而慢 7～14 ms，判负。</li>'
  '</ul>')

# ---- 综合分析（12-09）
A('<h2 id="synthesis">综合分析（12-09，两台服务器释放后整理）</h2>')
A('<div class="callout"><b>三句话：</b>① 两台机器的卡算得一样快，鲲鹏慢的是“主机把算子发给卡”这一步。'
  '② 配置和编译选项能拿的已经拿完，代码改动拿到了约 5 ms，鲲鹏首字从 115 ms 降到约 67 ms，与 x86 的差距缩小约一半。'
  '③ 剩下的差距分散在 torch、昇腾插件、昇腾算子库三处，各占约四分之一，没有单点能解决；底层方案 6 步都还没开始。</div>')
A('<h3>1. 差距是什么，还剩多少（4B，生产配置，单请求 64 字输入）</h3><div class="tw"><table>')
A("<tr><th>项目</th><th>鲲鹏</th><th>x86</th><th>说明</th><th>证据</th></tr>")
for r in [("单请求首字延迟", "72.6 ms", "27.0 ms", "差 45.6 ms，鲲鹏是 x86 的 2.69 倍", "已核实"),
          ("处理这 64 个字期间主机在忙的时间", "98.5 ms", "31.8 ms", "同一份 Python 代码，鲲鹏跑得慢", "已核实"),
          ("卡真正在算的时间", "23.45 ms", "23.01 ms", "两端基本相同", "已核实（各一条带 profiler 的观测）"),
          ("卡空等主机的时间", "48.05 ms", "4.67 ms", "两端相差 43.4 ms", "已核实（各一条带 profiler 的观测）"),
          ("差距的构成", "—", "—", "45.6 ms 的差距里约 43 ms 来自“卡空等主机”", "推算")]:
    A(f"<tr><td><b>{r[0]}</b></td><td class=n>{r[1]}</td><td class=n>{r[2]}</td><td>{r[3]}</td><td>{tag(r[4])}</td></tr>")
A("</table></div>")
A('<h3>2. 所有手段的效果（按各自基线）</h3><div class="tw"><table>')
A("<tr><th>手段</th><th>鲲鹏效果</th><th>x86 效果</th><th>归类</th><th>状态</th></tr>")
for r in [("分段图（让处理输入那一段也进图）", "首字 115.3 → 72.6 ms（−37%）", "首字 −16%", "配置项", "已用上；全量启用时有 3/60 个请求输出不同，待解决"),
          ("异步调度", "吞吐 +31%", "吞吐 +11%", "配置项", "已用上"),
          ("重新编译 Python 解释器（按运行数据优化 + 跨文件合并）", "首字 −5.5 ms（约 −7%）；冷启动 −12% 到 −20%", "约 −4%", "社区已知方案", "已用上；换成按真实负载数据训练是否还有收益未测"),
          ("鲲鹏专属的指令选项（按鲲鹏核心调优、原子指令等）", "0", "—", "判负", "不再试"),
          ("暖启动补丁（让编译缓存能保存）", "就绪时间 130.3 → 84.5 s（−35%）", "50.9 → 37.4 s（−26%）", "代码贡献", "已核实"),
          ("线性注意力层两次归一化并成一次", "首字 71.6 → 66.6 ms（−7.1%）", "不变", "代码贡献候选", "已核实；上游新版已有类似写法，需查重"),
          ("线性注意力层少做两次转置拷贝", "首字 −3.40 ms（−4.4%）", "−2.79 ms（−10%）", "代码改动", "鲲鹏没有比 x86 多省"),
          ("只读元数据预计算", "每请求 −1.0 到 −1.8 ms", "−0.14 到 −0.35 ms", "代码贡献候选", "只测过一次，待复测"),
          ("关掉昇腾插件的任务队列", "首字慢 7～14 ms（+10% 到 +20%）", "不变", "判负", "不再试"),
          ("提前完成动态库符号绑定", "0", "0", "判负", "不再试")]:
    A(f"<tr><td><b>{r[0]}</b></td><td>{r[1]}</td><td>{r[2]}</td><td>{r[3]}</td><td>{r[4]}</td></tr>")
A("</table></div>")
A('<p>合计：鲲鹏首字 115.3 → 72.6 ms（分段图），再叠加重新编译解释器和合并归一化后约为 67 ms，'
  '比起点低约 42%，与 x86 的差距从约 83 ms 缩到约 41 ms（缩小约一半）。后两项的收益能否叠加没有实测，这个合计是推算。'
  f'{tag("推算")}</p>')
A('<h3>3. 换到 27B（8 位权重量化模型），规律还成立吗</h3><div class="tw"><table>')
A("<tr><th>指标</th><th>4B（16 位权重）</th><th>27B w8a8（8 位权重，64 层）</th><th>证据</th></tr>")
for r in [("单请求首字延迟 鲲鹏 / x86", "71.6 / 27.9 ms", "118.3 / 61.7 ms", "已核实"),
          ("差距（鲲鹏 − x86）", "约 44 ms", "56.6 ms", "已核实"),
          ("鲲鹏是 x86 的几倍", "2.6 倍", "1.9 倍", "已核实"),
          ("服务启动到就绪 鲲鹏 / x86", "84.5 / 37.4 s（有补丁）", "约 164 / 约 92 s", "已核实")]:
    A(f"<tr><td><b>{r[0]}</b></td><td class=n>{r[1]}</td><td class=n>{r[2]}</td><td>{tag(r[3])}</td></tr>")
A("</table></div>")
A('<p>27B 的层数比 4B 多，每个量化后的线性层还多一次主机调用，但鲲鹏相对 x86 的倍数反而从 2.6 倍降到 1.9 倍。'
  '一种解释是模型变大后卡真正计算的时间占比上升，主机慢的影响被稀释；这个解释还没有验证。'
  '两端各只跑了 3～4 次，也只测了一种输入长度。' + tag("待验证") + '</p>')
A('<h3>4. 单个算子调用：慢在每次调用的公共路径</h3>')
A('<p>连最简单的数据搬运，鲲鹏主机也要花 86 µs，x86 是 20 µs（见下文“单算子主机耗时”一节）。'
  '所以不是哪个算子有问题，而是每次调用都要走的固定路径在鲲鹏上慢。把这条路径拆开，时间停在：</p>')
A('<div class="tw"><table><tr><th>代码所在</th><th>占单次调用</th><th>对应底层方案</th><th>这一块全部消除时，主机时间最多降</th></tr>')
for r in [("昇腾插件 torch_npu", "约 26%", "L2", "约 26%"),
          ("torch 的参数解析与分发", "约 22%", "L3", "约 22%"),
          ("昇腾算子库在主机侧的部分", "约 25%", "L4", "约 25%"),
          ("系统库与动态链接器", "约 15%", "不在方案内", "—")]:
    A(f"<tr><td><b>{r[0]}</b></td><td class=n>{r[1]}</td><td class=n>{r[2]}</td><td class=n>{r[3]} {tag('推算')}</td></tr>")
A("</table></div>")
A('<p class="note">“最多降”是上限，实际一定更小：这份数据只有鲲鹏一端，是在关掉任务队列、只循环调一个算子的条件下采的，'
  '真实服务里主机的一部分工作和卡的计算是重叠的。三块各占约四分之一，意味着只改其中一块，最好也只能拿到四分之一左右，'
  '这是 L2～L4 设“单块不到 10% 就不立项”这一门槛的原因。</p>')
A('<h3>5. 还没做的</h3><div class="tw"><table>')
A("<tr><th>类别</th><th>项目</th><th>现状</th><th>接着做需要什么</th></tr>")
for r in [("底层方案", "L1 补量（MoE 专家分组矩阵乘、大形状 8 位矩阵乘、27B 各种线性层形状）", "未开始；前两项的调用方式没对上", "挂上卡的鲲鹏机器"),
           ("底层方案", "L2 昇腾插件拆到函数级", "已用取回的采样文件离线分析：正则表达式只占 2～3%，不到门槛；插件不带函数名，已装版本又没有公开源码，没法再往下拆", "改用昇腾插件自带的性能分析工具试一次，要挂卡"),
           ("底层方案", "L3 绕过 torch 参数解析", "无卡原型已完成：参数逐项相同，单层主机开销 24.0 → 4.7 µs；还没做端到端", "挂卡的鲲鹏机器跑端到端 6 轮"),
           ("底层方案", "L4 查算子库缓存、L6 写补丁并实测", "未开始", "挂卡的鲲鹏机器"),
          ("MoE", "L5 找一个 910 能跑的 MoE 模型并重复整套测量", "没有可用模型，4B 和 27B 都不是 MoE", "确定模型后两端下载、逐文件校验"),
          ("8 位量化路径", "量化层多出的那一次调用，在 27B 端到端首字里占多少", "未量", "新的鲲鹏机器"),
          ("原有队列", "E0 对齐 x86 基线（27.0 ms 是哪组参数）", "未做", "x86 机器"),
          ("原有队列", "E3 / E4 三处代码候选查重、写补丁", "未开始；实验分支上没有任何改动", "上游仓库（只读）+ 两台机器"),
          ("原有队列", "E1 解释器按真实负载数据重新训练", "未测", "两台机器，约 90 分钟"),
          ("已有候选", "对照上游新版的线性注意力预填充函数", "因文件打包错误，两端各 3 次全部秒退，没有结果", "两台机器"),
          ("质量", "分段图全量启用时 3/60 个请求输出不同", "未解决", "两台机器"),
          ("质量", "四个请求同时发时输出校验值每次不同", "原因未查；判定一致性只能用单请求", "两台机器"),
          ("测量方法", "x86 上的函数级时间分布", "容器没有采样权限", "带采样权限的容器")]:
    A(f"<tr><td>{r[0]}</td><td><b>{r[1]}</b></td><td>{r[2]}</td><td>{r[3]}</td></tr>")
A("</table></div>")
A('<h3>6. 12-09 服务器现场：哪些留下了、哪些丢了</h3><div class="tw"><table>')
A("<tr><th>类别</th><th>内容</th></tr>")
for r in [("留在本地（<code>evidence/live-20261209/</code>）", "单算子耗时的原始结果、任务队列开关对比、鲲鹏采样的汇总表、27B 两端权重校验值、4B 计时探针的汇总数据、全部实验脚本"),
           ("留在本地（<code>docs/</code>）", "基线、各轮实验记录、本报告、底层方案"),
           ("12-09 从鲲鹏取回本地（<code>recovered-1209/</code>、<code>compiled-27b/</code>）", "27B 在鲲鹏上的逐请求明细和服务日志；鲲鹏采样的原始栈文件；4B 计时探针的全部试次；27B 编译后的计算图"),
           ("鲲鹏机器（现在没有卡）", "还是原来那台虚拟机：软件栈、4B 与 27B 权重、重新编译的解释器、编译缓存都还在"),
           ("确实丢了", "x86 机器上的全部内容，包括 27B 在 x86 上的逐请求明细和服务日志"),
           ("重新开始要准备的", "给鲲鹏机器挂上卡；另开一台 x86 + 910B，装同一套软件（CANN 9.2.1、torch_npu 2.10.0.post7、vllm-ascend c09d3e20），下载 27B 权重并两端逐文件校验")]:
    A(f"<tr><td><b>{r[0]}</b></td><td>{r[1]}</td></tr>")
A("</table></div>")
A('<h3>7. 12-09 上午（没有卡）：让量化层少走一遍参数解析</h3>')
A('<p>卡没修好，这段时间只在主机上做不依赖卡的测量。做法：给“输入量化成 8 位”和“8 位矩阵乘”两个算子各做一个空壳（接口完全相同、什么都不算），'
  '这样每次调用花掉的时间就只剩“主机把调用转给算子”这一段。然后在 vllm-ascend 里加一个小的 C++ 扩展，提前取好两个算子的调用句柄，'
  '一个量化层的两次调用合并成一次 Python → C++ 的进入。</p>')
A('<div class="tw"><table><tr><th>一个 8 位量化线性层的主机开销（鲲鹏，空壳算子，单位 µs）</th><th>现在</th><th>改成 C++ 扩展后</th><th>说明</th></tr>')
for r in [("不进入推理模式时", "23.8", "19.1", "这种状态下算子还要多走一遍与梯度有关的处理，C++ 扩展也省不掉"),
           ("进入推理模式时（服务的实际状态）", "24.0", "4.7", "省 19 µs，约八成；vLLM-Ascend 执行模型时处于推理模式")]:
    A(f"<tr><td>{r[0]}</td><td class=n>{r[1]}</td><td class=n>{r[2]}</td><td>{r[3]}</td></tr>")
A("</table></div>")
A('<p>三项核对都已通过（不依赖卡）：两种调用方式传给算子的参数逐项相同，包括输入张量、缩放系数、偏置、数据类型编号和所有可选项 ' + tag("已核实") + '；'
  '把扩展编译成“指向机器上真实的昇腾插件算子”的版本，两个算子的接口能对上 ' + tag("已核实") + '；'
  '把改动放进 vllm-ascend 的量化层代码后，离开推理模式会自动退回原来的调用方式 ' + tag("已核实") + '。</p>')
A('<div class="callout"><b>这一项现在能说到的程度：</b>单层省 19 µs 是已核实的，但它对首字延迟有多少用还没有测，而且适用范围比原先想的窄。</div>')
A('<ul class="tight">')
A('<li><b>27B 每次前向有 304 个量化线性层</b>（从机器上取回的编译后计算图里数出来的）' + tag("已核实") + '。'
  '如果这些调用都在图外逐个执行，一层省 19 µs，合计约 5.8 ms，相当于鲲鹏 27B 首字延迟 118 ms 的 5%。这是推算，不是实测。' + tag("推算") + '</li>')
A('<li><b>但在默认配置下，这些调用不在图外逐个执行。</b>27B 的启动日志显示：处理输入的阶段用分段图、生成的阶段用整张图，'
  '分段图里的算子是整段回放的，不逐个走参数解析。所以默认配置下这项改动对首字延迟的作用可能远小于 5%，要等挂卡后实测。' + tag("推算") + '</li>')
A('<li><b>差距集中在处理输入的第一个前向。</b>4B 生产配置下每字间隔鲲鹏 9.86 ms、x86 9.97 ms，基本相同；'
  '首字延迟却相差约 44 ms。之前的测量把这部分主要归到图外执行的线性注意力层（鲲鹏每层 2.27 ms，x86 0.71 ms，开着性能分析工具的单次观测）。' + tag("已核实") + '</li>')
A('<li><b>所以无卡期间的下一步：</b>去查线性注意力层在图外执行的主机代码，它比量化层的参数解析更可能是差距的主要来源。</li>')
A("</ul>")

# ---- 环境
A('<h2 id="env">实验环境</h2><div class="tw"><table>')
A("<tr><th>项目</th><th>鲲鹏机</th><th>x86 机</th></tr>")
for k, a, b in [
    ("CPU", "鲲鹏 920，4 路 × 48 核；共享机，容器配额约 12 核，可用核在 1～24 核间波动", "Xeon Platinum 8462Y+，容器配额约 8 核"),
    ("NPU", "Ascend 910B2 64 GB，驱动 26.1.1", "Ascend 910B2C 64 GB，驱动 26.0.rc1"),
    ("软件栈", "CANN 9.2.1 · torch 2.10.0 · torch_npu 2.10.0.post7 · vLLM ced6857a · vLLM-Ascend c09d3e20（0.30.0）· Python 3.12.16", "相同"),
    ("模型", "Qwen3.5-4B（27B w8a8 另测），两端权重 SHA-256 一致", "相同"),
    ("负载", "64 token 输入 → 16 token 输出，单卡 TP1，并发 1 或 4；关 prefix cache", "相同"),
    ("测量方法", "同一轮内相邻启动、顺序交替（ABAB）；每臂 ≥6 次；先取每次启动内的中位数，再跨启动比较；输出逐 token 比对", "相同"),
    ("噪声", "同臂首字延迟波动 1.5–2.8%，每字间隔 0.9–1.2%；判读门限 4% 且 6 轮至少 5 轮同向", "—"),
]:
    A(f"<tr><td><b>{k}</b></td><td>{a}</td><td>{b}</td></tr>")
A("</table></div>")
A('<p class="sub">证据标签：<span class="tag v">已核实</span> 有双机实测；'
  '<span class="tag c">社区报告</span> 来自社区文档或 issue；'
  '<span class="tag e">推算</span> 由实测数据换算，未直接测；'
  '<span class="tag p">待验证</span> 尚未有结果。</p>')

# ---- 实验总表
A('<h2 id="exps">实验总表（按时间）</h2>')
A('<p class="sub">“类型”一列决定算不算贡献：配置项和社区已知方案只记工程收益，不算贡献；只有需要改 vllm-ascend / torch 侧代码的才算。</p>')
A(exp_table())

# ---- 107 ms
A('<h2 id="f107">首字延迟慢在哪：_model_forward 107 ms 拆解</h2>')
A("<p>入口函数 <code>_model_forward</code> 本身只有几十行，却测到约 100 ms。展开后是 32 层、946 次 <code>torch.ops</code> 调用、152 次 Triton 启动。"
  "证据里最高实测 103.4 ms，107 ms 是会话里的口头值。墙钟和线程 CPU 几乎相等（99.82 / 99.58 ms），说明主机一直在执行，不是在等设备。</p>")
A(f'<div class="grid">{PIE_KP}{PIE_X86}</div>')
A(SUBTABLE)
A("<h3>逐层时间线：一条请求里设备和主机各在干什么</h3>")
A(TRACE)
A(SEG)

# ---- 流水线
A('<h2 id="pipe">Profiling 多级流水线图（原图，未重画）</h2>')
A('<p class="sub">以下三张图原样取自 <a href="pipeline-sync.html">pipeline-sync.html</a>，'
  '由 <code>tools/pipeline_sync_figure.py</code> 从 33 次试验的 cProfile 与 12-04 trace 生成。逐请求时间线见 <a href="timeline.html">timeline.html</a>。</p>')
A(f'<div class="pl">{PIPE_A}</div>'.replace('<figure>', '<figure class="pl">'))
A(f'<div class="pl">{PIPE_B}</div>'.replace('<figure>', '<figure class="pl">'))
A(f'<div class="pl">{PIPE_C}</div>'.replace('<figure>', '<figure class="pl">'))

# ---- 分项详表
A('<h2 id="detail">分项详表</h2>')

A('<h3>1. 冷启动与暖启动</h3><div class="tw"><table>')
A("<tr><th>启动方式</th><th>鲲鹏就绪 s</th><th>x86 就绪 s</th><th>鲲鹏编译 s</th><th>x86 编译 s</th><th>说明</th><th>证据</th></tr>")
for r in [("冷启动（空缓存）", "202.19", "78.07", "45.85", "14.83", "两端各一次", "已核实"),
          ("第二次启动，复用缓存（原版）", "127.83 / 132.75", "51.04 / 50.80", "39.88 / 39.14", "13.12 / 13.00", "缓存目录在，但带 Triton 的子图被跳过保存，照样重编（后端 miss 2 次）", "已核实"),
          ("第二次启动，带具名算子补丁", "83.37 / 85.69", "37.28 / 37.54", "3.19 / 3.18", "1.19 / 1.19", "后端 miss 0 次，直接加载编译图", "已核实"),
          ("重编解释器（PGO）冷启动", "128.2 → 101.2 s", "56.8（不变）", "38.9 → 31.8 s", "14.9 → 14.6 s", "导入期全是主机代码，所以解释器加速直接体现", "已核实")]:
    A(f"<tr><td><b>{r[0]}</b></td><td class=n>{r[1]}</td><td class=n>{r[2]}</td><td class=n>{r[3]}</td><td class=n>{r[4]}</td><td>{r[5]}</td><td>{tag(r[6])}</td></tr>")
A("</table></div>")
A('<p class="note">补丁只改 <code>vllm_ascend/ops/layernorm.py</code>：把带门 RMSNorm 包成固定名字的自定义算子（<code>mutates_args=()</code>，<code>register_fake</code> 描述输出），'
  '内部仍调原来的 LayerNormFn；20 项守卫不满足就回原路径。9 种输入里 8 种不满足守卫的都正确回退。'
  '就绪时间省下的 45.76 s 不全是这个补丁的功劳，里面还有模型加载等固定成本。稳态每字间隔 15.28/15.13 → 15.40/15.41 ms，属同量级。</p>')

A('<h3>2. 异步调度、核数、绑核</h3><div class="tw"><table>')
A("<tr><th>实验</th><th>条件</th><th>鲲鹏</th><th>x86</th><th>类型</th><th>结论</th></tr>")
for r in [("异步调度", "并发 1 吞吐 token/s", "45.92 → 60.09（+30.9%）", "79.31 → 88.22（+11.2%）", "配置项", "有效"),
          ("异步调度", "并发 4 吞吐 token/s", "125.83 → 151.72（+20.6%）", "245.58 → 266.67（+8.6%）", "配置项", "有效"),
          ("异步调度", "并发 1 每字间隔 ms", "15.44 → 9.73", "11.40 → 9.91", "配置项", "有效"),
          ("限核", "1 核 token/s", "31.46", "67.21", "配置项", "x86 1 核 > 鲲鹏 2 核"),
          ("限核", "2 核", "44.83", "76.34", "配置项", "鲲鹏这里饱和"),
          ("限核", "4 核 / 8 核", "45.56 / 45.45", "77.12 / 77.08", "配置项", "再加核没用"),
          ("绑核", "不绑 / 默认 / 按簇对齐，每步解码 ms", "10.3–10.6（差异 <3%）", "—", "配置项", "无可见影响"),
          ("绑核修复", "NUMA 拓扑识别补丁，单并发 token/s", "70.59 → 70.90", "未测", "代码补丁", "线程放对了，吞吐没涨"),
          ("角色线程", "位置准备交给辅助线程，单并发 token/s", "70.81 → 70.78", "无变化", "代码补丁", "无效"),
          ("并发上限 32", "并发 4 / 16 / 32 吞吐", "187.5 / 505.2 / 682.3", "并发 32 约 1015", "配置项", "涨的是排队量")]:
    A(f"<tr><td><b>{r[0]}</b></td><td>{r[1]}</td><td class=n>{r[2]}</td><td class=n>{r[3]}</td><td>{r[4]}</td><td>{r[5]}</td></tr>")
A("</table></div>")
A('<p class="note">12-03 微架构摸底的附带发现：容器里 NPU 卡号被重映射后，默认绑核代码查不到亲和范围，只打一行告警就跳过（社区已知 #20049，修复 #20081/#20511 未合入，v0.30.0 仍带此问题）；'
  '绑核池把两个 die 并成一个 48 核池，下发线程被放到另一个 die 上。这些是部署层问题，对当前负载的每步耗时没有可见影响。</p>')

A('<h3>3. prefill 分段图（配置项）</h3><div class="tw"><table>')
A("<tr><th>实验</th><th>请求</th><th>鲲鹏首字 ms（原版 → 分段图）</th><th>x86 首字 ms</th><th>正确性</th><th>结论</th></tr>")
for r in [("live21 六档", "单并发 64 token", "115.30 → 72.57（−37.1%）", "32.30 → 27.02", "60 个请求中 3 个输出偏离", "有效，但正确性未过"),
          ("live23 反转启动顺序", "单并发 64 token", "119.10 → 71.63", "31.95 → 27.67", "该格一致", "复现"),
          ("六档", "257 token（超过最大档 256）", "128.55（回退到逐算子）", "39.61", "—", "越界就回退"),
          ("加 128/512 两档", "257 token", "128.55 → 77.04", "39.61 → 45.03（变慢）", "仍有 3/60 偏离", "档位要按机器选"),
          ("只对恰好 64 token 启用（live26）", "单并发 64 token，两个种子", "123.51 → 75.10", "32.73 → 27.39", "108/108 逐字一致", "可用的实验开关"),
          ("同上", "63 / 65 token", "125.28 → 132.06 / 123.05 → 131.15（变慢）", "33.06 → 35.57 / 32.12 → 35.88", "—", "其他形状慢 6–10 ms"),
          ("同上", "并发 4，64 token", "261.85 → 219.67", "67.14 → 60.03", "—", "有效"),
          ("257 精确路由（源码开关）", "单请求 257 token 首次 prefill", "128.00 → 66.52（−48.0%）", "38.46 → 38.67", "8/8 一致；补到 272 时 2/8 种子偏离", "257 只是越界探针，撤回单独建档")]:
    A(f"<tr><td><b>{r[0]}</b></td><td>{r[1]}</td><td class=n>{r[2]}</td><td class=n>{r[3]}</td><td>{r[4]}</td><td>{r[5]}</td></tr>")
A("</table></div>")
A('<p class="note">分块预填充（chunked prefill）是调度器层的事（<code>scheduler.py:1035-1080</code>），图侧不会自动切分（<code>cudagraph_dispatcher.py:272-281</code> 越界返回 NONE）。'
  '精确算术下等价但不是逐位相同；代价不等式 (m−1)h > e−h；5 次 64-token 块约 275–345 ms，不如一张 512 档的 77 ms。'
  '如果要用：按热长度加档（257 用 272/288）、budget ≤ 捕获上限、模式含 PIECEWISE。</p>')

A('<h3>4. 重编解释器（PGO + 跨文件合并 + 解除符号插入）</h3>')
A('<p class="sub">这一项单独写了一份专题报告，含具体流程、逻辑和当时的脚本原文：'
  '<a href="interpreter-pgo.html">interpreter-pgo.html</a>。</p>')
A('<div class="grid">' + pie([("按运行数据优化（PGO）", 5.5), ("跨文件合并优化（LTO）", 5.8)],
                              "省下的 9.9 ms 怎么分（诊断配置，各 6 次）", 260,
                              "四臂：仅 -O3 122.1 → 加“解除符号插入限制”123.5 → 加 PGO 118.0 → 再加跨文件 112.2 ms。单独加那个 flag 反而慢 0.9%，等于无效。")
  + pie([("Python 层（155 个 .py 帧）", 67.5), ("内建 / C 层（84 个）", 56.2)],
        "重编前一次 prefill 的 123.9 ms 分两层", 260,
        "重编后 Python 层 53.5 ms（−20.8%），C 层 53.1 ms（−5.4%，可视为噪声）。节省分散在前 16 个函数里（占 68%），没有单点。") + '</div>')
A('<div class="tw"><table><tr><th>配置</th><th>解释器</th><th>次数</th><th>鲲鹏首字 ms</th><th>自身降幅</th><th>每字间隔 ms</th><th>每字主机 CPU ms</th><th>冷启动 s</th><th>x86 首字 ms</th><th>差距 ms</th><th>差距降幅</th></tr>')
for r in [("诊断（逐算子、关异步）", "现网原版", 3, "127.3", "—", "15.56", "21.4", "128.2", "34.7", "92.6", "—"),
          ("诊断", "自编译 -O3", 6, "123.1", "−3.3%", "15.36", "21.6", "124.7", "34.7", "88.4", "−4.5%"),
          ("诊断", "PGO + 跨文件 + 解除符号插入", 12, "110.9", "−12.9%", "14.86", "20.4", "101.2", "34.7", "76.2", "−17.7%"),
          ("诊断", "同上 + -mtune=tsv110", 12, "111.6", "−12.3%", "14.87", "20.3", "100.7", "34.7", "76.9", "−17.0%"),
          ("生产（分段图 + 异步）", "自编译 -O3", 6, "77.4", "—", "9.86", "16.2", "116.7", "27.0", "50.4", "—"),
          ("生产", "PGO + 跨文件 + 解除符号插入", 6, "71.9", "−7.7%", "9.87", "15.1", "104.1", "27.0", "44.9", "−10.9%")]:
    A(f"<tr><td>{r[0]}</td><td><b>{r[1]}</b></td><td class=n>{r[2]}</td><td class=n>{r[3]}</td><td class=n>{r[4]}</td>"
      f"<td class=n>{r[5]}</td><td class=n>{r[6]}</td><td class=n>{r[7]}</td><td class=n>{r[8]}</td><td class=n>{r[9]}</td><td class=n>{r[10]}</td></tr>")
A("</table></div>")
A('<p class="note">生产配置下 x86 的 27.0 ms 来自另一轮（live21），捕获档位未核实，口径可能不一致；两套配置的差距不能相减。'
  '差距降幅按“x86 不动”算；如果两端都重编，降幅等于鲲鹏自身降幅。33 次试验的输出校验全部一致（<code>4ad8851a857de2e7</code>）。</p>')

A('<h3>5. 底层运行时与指令层（Codex 执行）</h3><div class="tw"><table>')
A("<tr><th>实验</th><th>怎么做的</th><th>鲲鹏</th><th>x86</th><th>结论</th></tr>")
for r in [("torch_npu 任务队列开关", "真实转置拷贝，深度 16，每次提交 µs", "22.18 → 14.90", "15.34 → 3.80", "队列能省提交成本，是社区已有开关"),
          ("环形队列读写索引分到两个缓存行", "独立 C++ 夹具，ns/项", "59.69 → 53.69", "29.78 → 28.74", "量太小，且改真实插件涉及 ABI"),
          ("等待时加 AArch64 YIELD", "独立 C++ 夹具，ns/项", "53.1 → 51.5", "—", "夹具有效，真实队列未找到同类自旋"),
          ("拷贝前先连续化再复用", "真实 torch_npu 探针，16 次复用 µs", "273.17 → 495.63（回退）", "201.81 → 134.85", "鲲鹏上不成立"),
          ("SHA-256 硬件加速", "屏蔽 OpenSSL ARM 能力", "1606 vs 317 MiB/s", "—", "已走硬件；本负载用不上"),
          ("原子指令清点", "反汇编 libpython / libtorch_npu / libhccl", "0 条 LSE；12 LSE + 24 LL/SC；5608 LL/SC", "—", "解释器里没有可替换的原子路径"),
          ("-mtune=tsv110 单独加", "12 对配对", "+0.5%（6/12）", "—", "无效"),
          ("离线模型文件加载", "ATC 编 SiLU 子图，首次 / 后续 ms", "886–889 / 7.56–7.94", "537–540 / 4.71–4.93", "常用子图应在就绪前加载"),
          ("多核编译作业池", "同样总核数，1 → 2 个编译进程，s", "38.90 → 25.46（−34.6%）", "24.66 → 19.50（−20.9%）", "编译期可并行"),
          ("原生 C++ 一次提交 16 个任务", "Python 逐次 → C++ 循环 → 加 -mcpu=native，µs", "83.12 → 66.21 → 66.12", "34.04 → 28.68 → 29.40", "少跨语言边界有用；鲲鹏专属选项没用")]:
    A(f"<tr><td><b>{r[0]}</b></td><td>{r[1]}</td><td class=n>{r[2]}</td><td class=n>{r[3]}</td><td>{r[4]}</td></tr>")
A("</table></div>")

A('<h3>6. 改 vllm-ascend / 原生库代码的尝试</h3><div class="tw"><table>')
A("<tr><th>改动</th><th>改了什么</th><th>鲲鹏结果</th><th>x86 结果</th><th>正确性</th><th>判定</th></tr>")
for r in [("暖启动具名算子", "ops/layernorm.py，带门 RMSNorm 包成具名自定义算子", "就绪 130.29 → 84.53 s", "50.92 → 37.41 s", "守卫 9 组逐元素相同；六次双机输出一致", "<span class=ok>保留</span>"),
          ("线性注意力层布局补丁", "A2/A3 适配器：Q/K 直接按头优先布局归一化，V 直出", "单并发首字 76.56 → 73.16 ms；contiguous 416 → 296 次", "27.85 → 25.06 ms", "单并发 32/32 一致；并发四 7/128 不同", "保留为候选"),
          ("线性注意力层联合 Q/K 归一化", "在布局补丁上 Q、K 只调一次归一化", "71.64 → 66.55 ms（−7.1%）；归一化调用 48 → 24", "25.42 → 25.82 ms", "固定调度下 11/11 组、41/41 条一致；在线并发仍有波动", "<span class=ok>优先保留</span>；上游新版已有"),
          ("状态索引补丁", "状态读写校验时复用行大小", "+0.11%", "−0.01%", "12 项通过", "结束"),
          ("位置准备辅助线程", "_prepare_inputs 用常驻线程算索引", "70.81 → 70.78 token/s", "无变化", "16 组数值对照通过", "结束"),
          ("NUMA 拓扑识别修复", "bind-topology.patch，让引擎线程落到近端核", "70.59 → 70.90 token/s", "未测", "并发四 3/64 不同（在线）", "修复有效，吞吐无收益"),
          ("torch 算子入口纯位置参数", "torch/_ops.py 三个入口", "22.30/21.38 → 20.63/22.47 µs", "5.73/5.64 → 5.48/5.56 µs", "输出验证通过", "停止"),
          ("卷积输入提前打包成连续行", "FLA 适配层 row-packing.patch", "单请求首字 73.28/73.23 → 72.21/69.15 ms；并发四吞吐无一致改善", "约 28 ms 不变；并发四略降", "单请求逐字一致", "不默认启用"),
          ("FLA 原生库通用去复制", "optional-meta.patch，构造 ACL 张量描述符时少一次 shape/stride 复制", "并发四 193.74/196.10 → 197.90/195.53 token/s", "也在原版波动范围内", "11/11 调度一致、41/41 逐字一致", "保留原版"),
          ("FLA 原生库鲲鹏 NEON 比较", "neon.patch，两个 64 位 lane 比较 shape/stride", "单请求首字 72.54/76.19 → 72.12/71.36 ms；并发四吞吐 198.18/195.22 → 195.92/193.99", "—", "11/11、41/41 一致；1050 种布局组合谓词一致", "保留原版"),
          ("GDN 只读元数据预计算", "初始化时另一线程生成 6 份分块索引", "每个请求省 1.0–1.8 ms", "五档省 0.14–0.35 ms", "两端各 7 条 16-token 序列一致", "量小，单进程"),
          ("多核编译作业池", "build_pool.py，离线 ATC 编译拆给多个核", "38.90 → 25.46 s", "24.66 → 19.50 s", "产物逐个加载验证", "离线脚本可用")]:
    A(f"<tr><td><b>{r[0]}</b></td><td>{r[1]}</td><td>{r[2]}</td><td>{r[3]}</td><td>{r[4]}</td><td>{r[5]}</td></tr>")
A("</table></div>")

A('<h3>7. 27B（w8a8 量化）双机对照</h3><div class="tw"><table>')
A("<tr><th>指标（3 次取中位）</th><th>鲲鹏</th><th>x86</th><th>鲲鹏慢多少</th></tr>")
for r in [("单请求首字延迟", "118.3 ms（117.6 / 118.3 / 122.3）", "61.7 ms（61.5 / 61.7 / 61.8）", "56.6 ms，1.9×"),
          ("四并发首字延迟", "276.0 ms", "146.0 ms", "约 1.9×"),
          ("每字间隔", "28.23 ms", "28.57 ms", "基本相同（同一款卡）"),
          ("服务启动到就绪", "约 164 s", "约 92 s", "慢 72 s"),
          ("权重 / 缓存显存", "27.6 GiB / 24.1 GiB", "相同", "相同"),
          ("输出", "单请求 6 次校验值两端相同", "—", "四并发每次都不一样，不能用来判一致性")]:
    A(f"<tr><td><b>{r[0]}</b></td><td class=n>{r[1]}</td><td class=n>{r[2]}</td><td class=n>{r[3]}</td></tr>")
A("</table></div>")

# ---- Codex
A('<h2 id="codex">Codex 的分析与重点改动</h2>')
A('<p class="sub">Codex 是在两台服务器上执行实验的代理；下面的分析结论和代码改动都出自它的归档（evidence/live-2026120x/*/README.md 与 docs/*.md）。'
  'OpenCode 会话负责读结果、画流水线图、做差距归因和排后续实验。</p>')
A("<h3>Codex 的关键分析</h3><ul class=tight>")
for s in [
    "<b>差距的来源是主机而不是设备。</b>12-04 同步调度时间线里，两端 decode 设备任务并集中位数都是 9.96 ms，步长却差 5.12 ms；鲲鹏 prefill 窗口记录到 1,076 次主机下发。",
    "<b>缓存文件在、缓存恢复成功、运行时重放是三件独立的事。</b>第二次启动 ready 更快不等于 AOT 命中：两端都找到了 AOT 文件，但恢复 Triton wrapper 失败后重编重捕获。这就是暖启动补丁的切入点。",
    "<b>缓存边界才是暖启动收益的所在。</b>带门 RMSNorm 连同内部 Triton 调用被编进外层图，后端因进程内 kernel 索引跳过保存；改成具名算子后才能保存和恢复。",
    "<b>首 token 变慢集中在 24 个线性注意力层边界。</b>三段拆分 10.88 / 62.65 / 13.94 ms（x86 5.34 / 22.79 / 3.98），24 个含 causal_conv1d 的边界贡献约 39.01 ms 的跨机差。",
    "<b>卷积内部贵在连续化和切片 tiling。</b>CausalConv1d 消费线程事件 119.95 / 57.88 µs，其中 aclnnContiguous 72.84 / 28.86 µs、Slice_Tiling 12.96 / 2.47 µs，而真正下发 aclrtLaunchKernelWithHostArgs 两端都是约 17 µs。",
    "<b>短任务交给旁边的核不划算。</b>单条 64-token 请求，本线程直接构造索引 1.20 µs，提交给工作线程 6.32 µs，等结果 25.07 µs。",
    "<b>固定批次复核才能判断正确性。</b>在线并发四有个别输出差异；把请求预入队、固定每步调度后，原版对各补丁 11/11 组调度一致、41/41 条逐 token 一致。分歧只在在线条件下复现，尚不能定因。",
    "<b>257 只是越界探针。</b>基线最大档 256，257 是越界的第一个整数，没有业务频率依据；精确路由收益大（−48%）但撤回单独建档建议。",
    "<b>部署决定保留原版。</b>通用 C++ 去复制和鲲鹏 NEON 分支都没有验证出能稳定缩小差距。",
]:
    A(f"<li>{s}</li>")
A("</ul>")
A("<h3>Codex 改动的文件</h3><div class=tw><table><tr><th>补丁 / 文件</th><th>位置</th><th>状态</th></tr>")
for r in [("qwen35-gated-aot-v2.patch", "evidence/live-20261204/candidates/ · 私仓 warm-start/", "保留，已推到 vllm-ascend-dispatch-ab（610f515）"),
          ("gdn-layout.patch", "evidence/live-20261207/", "候选"),
          ("packed.patch + packed-a5-signature.patch（联合 Q/K）", "evidence/live-20261207/screen/", "优先保留"),
          ("state-index.patch", "evidence/live-20261204/candidates/", "结束"),
          ("positions.patch（位置准备辅助线程）", "evidence/live-20261207/screen/", "结束"),
          ("bind-topology.patch（NUMA 识别修复）", "evidence/live-20261207/screen/", "修复有效，无吞吐收益"),
          ("guarded-prefill.patch（257 路由开关）", "evidence/live-20261208/subgraphs/", "诊断用"),
          ("gdn-host-plans.patch（只读元数据预计算）", "evidence/live-20261208/subgraphs/", "量小"),
          ("build_pool.py / submits.cpp / om_load.cpp", "evidence/live-20261208/subgraphs/", "离线脚本 / 微基准"),
          ("positional.patch（torch/_ops.py）", "evidence/live-20261208/dispatch/", "停止"),
          ("row-packing.patch（卷积输入打包）", "evidence/live-20261208/conv-inputs/", "不默认启用"),
          ("optional-meta.patch / rank2.patch / neon.patch（FLA 原生库）", "evidence/live-20261208/native-fla/", "保留原版"),
          ("queue_probe.py / ring_probe.cc / contiguous_reuse.py / arm_wait_probe.cc", "evidence/live-20261208/runtime/", "测量脚本"),
          ("build.sh / series.sh / train-workload.py（CPython 重编）", "evidence/live-20261208/isa/ · isa-decomp/", "工程实施"),
          ("baselines.html / baselines.md（基线索引）", "docs/", "入口文档")]:
    A(f"<tr><td><code>{r[0]}</code></td><td>{r[1]}</td><td>{r[2]}</td></tr>")
A("</table></div>")

# ---- 贡献判定
A('<h2 id="contrib">贡献判定</h2>')
A('<p class="sub">口径：分段图、捕获档位、异步调度是配置项；PGO + 跨文件合并是社区已知的通用方案；只有需要改 vllm-ascend / torch 侧代码的才算贡献。</p>')
A('<div class="tw"><table><tr><th>项</th><th>鲲鹏收益</th><th>x86 收益</th><th>归类</th><th>说明</th></tr>')
for r in [("分段图 / 捕获档位 / 异步调度", "首字 −37%；吞吐 +31%", "首字 −16%；吞吐 +11%", "配置项，不算贡献", "社区能力；分段图还有 3/60 输出偏离未闭合"),
          ("重编 CPython（PGO + 跨文件 + 解除符号插入）", "首字 −7.7%（生产）/ −12.9%（诊断）；冷启动 −12% ～ −20%", "约 −4%", "社区已知，不算贡献", "标准构建选项；按运行数据训练集定制是否还有收益待测（E1）"),
          ("-mtune=tsv110 / LSE / NEON / YIELD", "0", "—", "负面结论", "鲲鹏专属指令层已冻结"),
          ("暖启动具名算子补丁", "就绪 −45.76 s", "−13.51 s", "<b>代码贡献</b>（需改 vllm_ascend）", "两端都受益；机制是让编译缓存可保存"),
          ("线性注意力层联合 Q/K 归一化", "首字 −5.09 ms（−7.1%）", "不变", "<b>代码贡献候选</b>（需改 vllm_ascend）", "鲲鹏独享收益；上游新版已有类似写法，需查重"),
          ("线性注意力层布局补丁", "首字 −3.40 ms", "−2.79 ms", "代码改动，鲲鹏无额外优势", "差距只缩 0.61 ms"),
          ("GDN 只读元数据预计算", "每请求 −1.0 ～ −1.8 ms", "−0.14 ～ −0.35 ms", "代码贡献候选", "单进程，待复测"),
          ("NUMA 拓扑识别修复", "线程放对位置", "未测", "代码修复，无性能收益", "单卡容器场景有效"),
          ("FLA 原生库去复制 / NEON", "吞吐无一致变化", "无变化", "代码改动，判负", "保留原版"),
          ("位置准备辅助线程 / 状态索引 / 位置参数 / 连续化预打包", "0 或回退", "—", "判负", "已结束")]:
    A(f"<tr><td><b>{r[0]}</b></td><td>{r[1]}</td><td>{r[2]}</td><td>{r[3]}</td><td>{r[4]}</td></tr>")
A("</table></div>")
A('<div class="callout"><b>按口径统计：</b>能算贡献的代码改动 2 项（暖启动补丁、联合 Q/K 归一化），另有 2 项候选待复测（元数据预计算、布局补丁的鲲鹏增量）。'
  '其余全部是配置项、社区已知方案或判负项。</div>')

# ---- 差距
A('<h2 id="gap">差距缩小了多少（按各自基线）</h2>')
A('<p class="sub">“差距”= 鲲鹏 − x86。“差距缩小”=（之前差距 − 之后差距）÷ 之前差距。“缩小量÷x86 基线”= 缩小的毫秒数 ÷ x86 之前的首字延迟。'
  '每行只变一个手段，各行之间不能相加。</p>')
A(gap_table(GAP_TTFT))
A('<div class="grid">')
A(stacked([("原版", [("x86 首字", 27.0), ("差距", 45.6)]),
           ("重编解释器后", [("x86 首字", 27.0), ("差距", 44.9)]),
           ("再加联合 Q/K（按比例推算）", [("x86 首字", 25.8), ("差距", 40.9)])],
          "生产配置首字延迟：鲲鹏 = x86 + 差距",
          "第三行是把联合 Q/K 的 −5.09 ms 套到重编后的 71.9 ms 上（71.9 − 5.09 = 66.8，减 x86 25.8），两项收益能否叠加尚未实测。"))
A(pie([("设备真在算", 23.45), ("设备空等（主机在发）", 48.05)], "鲲鹏 prefill 窗口 71.5 ms", 240,
      "x86 同窗口 27.7 ms，其中设备 23.0 ms、空等 4.7 ms。"))
A(pie([("设备真在算", 23.01), ("设备空等（主机在发）", 4.67)], "x86 同一窗口 27.7 ms", 240, "设备时间两端几乎相同。"))
A('</div>')
A('<h3>预估：代码层还能缩多少</h3><div class="tw"><table>')
A("<tr><th>情形</th><th>再降 ms</th><th>剩余鲲鹏首字 ms</th><th>与 x86 27.0 的差距 ms</th><th>倍数</th><th>证据</th></tr>")
for r in [("今天之前（配置基线）", "—", "72.6", "45.6", "2.69×", "已核实"),
          ("重编解释器后", "—", "71.9", "44.9", "2.66×", "已核实"),
          ("悲观：只有算子融合低端落地", "4–5", "约 67", "约 40", "2.48×", "推算"),
          ("中性：各项按置信度加权", "约 6.9", "约 65.0", "约 38.0", "2.41×", "推算"),
          ("乐观：布局、融合、分发全中，多流可用", "12–15", "57–60", "30–33", "2.1–2.2×", "推算")]:
    A(f"<tr><td><b>{r[0]}</b></td><td class=n>{r[1]}</td><td class=n>{r[2]}</td><td class=n>{r[3]}</td><td class=n>{r[4]}</td><td>{tag(r[5])}</td></tr>")
A("</table></div>")
A('<p class="note">候选池（全部为推算）：GDN 布局 2.3 ms、融合相邻逐元素算子 6.0 ms、linear 直调预绑定句柄 1.4 ms、'
  '缓存 pytree 展开规格 3.0 ms、decode 每步合并回读 2.3 ms、对齐 1.5 ms、线性注意力分支独立流 5.5 ms、分配器参数 1.0 ms、PGO 训练集定制 1.0 ms。'
  '优先级 = 预估 × 置信 ÷ 成本，由 <code>tools/kp_evolve.py</code> 排序。</p>')

# ---- 单算子主机耗时 / 27B（12-08 下午）
A('<h2 id="hostcall">12-08 下午新增：单算子主机耗时、27B 双机对照</h2>')
A('<p class="sub">8 位量化这条路径单独写了一份专题报告（主机做了什么、实测主机耗时、原型的代码、上限估算、还缺什么）：'
  '<a href="quant-precision.html">quant-precision.html</a>。</p>')
A('<p class="sub">来源：<code>evidence/live-20261209/hostcall/README.md</code>（单算子）、<code>evidence/live-20261209/boot/</code>（27B）。'
  '单位微秒；每个算子连续调用 2000 次、中间不同步，得到的是主机发一次调用的时间。</p>')
A('<h3>单个算子调用在主机上的耗时</h3><div class="tw"><table>')
A("<tr><th>算子</th><th>用途</th><th>鲲鹏</th><th>x86</th><th>鲲鹏÷x86</th><th>证据</th></tr>")
for r in [("输入现场量化成 8 位", "8 位量化线性层第 1 步", "79.1", "11.0", "7.2"),
          ("8 位矩阵乘（5120→5120）", "8 位量化线性层第 2 步", "114.5", "41.8", "2.7"),
          ("量化线性层两步合计", "一个量化后的线性层", "201.1", "47.2", "4.3"),
          ("16 位矩阵乘", "对照：不量化的线性层", "56.6", "24.8", "2.3"),
          ("MoE 路由（softmax + topk）", "MoE 每层第 1 步", "158.2", "60.6", "2.6"),
          ("转置后拷贝", "对照：普通数据搬运", "85.8", "20.1", "4.3")]:
    A(f"<tr><td><b>{r[0]}</b></td><td>{r[1]}</td><td class=n>{r[2]}</td><td class=n>{r[3]}</td><td class=n>{r[4]} 倍</td><td>{tag('已核实')}</td></tr>")
A("</table></div>")
A('<p>量化后的线性层比不量化的多一次调用，鲲鹏每次调用又比 x86 慢，所以量化模型在鲲鹏上吃亏更多。'
  '连最简单的数据搬运鲲鹏也要 86 µs（x86 20 µs）：问题不在某个算子，而在每次调用的公共路径。'
  '还没量到：MoE 的专家分组矩阵乘（参数格式没对上）、5120→17408 的 8 位矩阵乘（当前环境报形状错误）。</p>')
A('<h3>鲲鹏上一次调用的时间花在哪（关掉任务队列，调用线程自己完成发射）</h3><div class="tw"><table>')
A("<tr><th>代码所在</th><th>输入量化成 8 位</th><th>8 位矩阵乘</th><th>说明</th></tr>")
for r in [("昇腾插件 torch_npu", "28%", "25%", "把 torch 的调用翻译成昇腾算子库的调用"),
          ("torch 的参数解析与分发", "19%", "24%", "PyTorch 自身的 C++ 代码"),
          ("昇腾算子库在主机侧的部分", "21%", "26%", "选算子实现、算分块、检查参数"),
          ("系统库", "11%", "10%", "内存分配、锁、系统调用"),
          ("动态链接器", "5%", "4%", "函数调用时的地址查找")]:
    A(f"<tr><td><b>{r[0]}</b></td><td class=n>{r[1]}</td><td class=n>{r[2]}</td><td>{r[3]}</td></tr>")
A("</table></div>")
A('<p>没有哪一处占大头，三处各约四分之一，所以之前量到每一步都是 x86 的 3～5 倍。'
  '这份分布只有鲲鹏一端：x86 容器没有采样权限。采样时被测循环会变慢约 4 倍，比例可参考，绝对值不可。</p>')
A('<h3>端到端验证：关掉 torch_npu 任务队列（判负）</h3><div class="tw"><table>')
A("<tr><th>机器</th><th>单请求首字延迟（默认）</th><th>单请求首字延迟（关队列）</th><th>结论</th></tr>")
for r in [("鲲鹏", "70.9～72.3 ms（4 次）", "78.3～86.3 ms（3 次）", "慢 7～14 ms"),
          ("x86", "27.7～28.2 ms（4 次）", "27.9～28.1 ms（3 次）", "不变")]:
    A(f"<tr><td><b>{r[0]}</b></td><td>{r[1]}</td><td>{r[2]}</td><td>{r[3]}</td></tr>")
A("</table></div>")
A('<p>单算子循环里关队列能省 30～48 µs/次，但真实服务里主线程把发射交给另一个线程后可以继续做后面的工作，所以队列是帮忙的。'
  '输出校验值与默认一致。另：提前完成动态库符号绑定（<code>LD_BIND_NOW=1</code>）两端单算子耗时都不变，判负。</p>')
A('<h3>27B w8a8 双机对照（各 3 次，取中位数）</h3><div class="tw"><table>')
A("<tr><th>指标</th><th>鲲鹏</th><th>x86</th><th>说明</th></tr>")
for r in [("单请求首字延迟", "118.3 ms", "61.7 ms", "差 56.6 ms，鲲鹏是 x86 的 1.9 倍"),
          ("四并发首字延迟", "276.0 ms", "146.0 ms", "约 1.9 倍"),
          ("服务启动到就绪", "约 164 s", "约 92 s", "鲲鹏慢 72 s"),
          ("权重占用显存 / 缓存可用显存", "27.6 GiB / 24.1 GiB", "相同", "上下文 8192")]:
    A(f"<tr><td><b>{r[0]}</b></td><td class=n>{r[1]}</td><td class=n>{r[2]}</td><td>{r[3]}</td></tr>")
A("</table></div>")
A('<p>权重：模型库 Eco-Tech/Qwen3.8-27B-w8a8，两端 25 个文件 SHA-256 全部相同（已核实）。'
  '单请求输出校验值 6 次全部相同（<code>d13bc74e</code>，已核实）。'
  '四并发的输出校验值每次都不同，同一台机器连续 3 次也不同，不能用于一致性判定（原因未查）。'
  '该模型是 64 层稠密模型，不是 MoE。</p>')

# ---- 未解决
A('<h2 id="open">还没解决的问题（含 12-08 晚提出的四点）</h2><div class="tw"><table>')
A("<tr><th>问题</th><th>现状</th><th>下一步</th></tr>")
for r in [("NPU 经常空着", "实验空档多：反复查“计时器为什么拖慢”时没有把大实验排上去", "按 framework-20261209.md 的批次表排队，机器空闲时自动启动（kp-autostart.sh）"),
          ("两机都是 910B，比每字间隔多余", "同意。每字间隔由设备决定，两端只差零点几毫秒；以后只比首字延迟和主机 CPU", "后续表格去掉每字间隔的跨机对比"),
          ("说了往底层探索，却又在上层做实验", "重编解释器、配置项占了 12-08 大半时间；底层（队列、环形缓冲、原子指令）只做了夹具级", "候选池已转向 L2/L3：算子融合、布局、分发、图外提交；每条先写淘汰条件"),
          ("8→16→8 位精度转换在 CPU 参与部分的空间", "已核实：8 位动态量化线性层在主机侧多一次调用（输入现场量化 + 8 位矩阵乘）；芯片内 8→16 位是社区报告，无法从代码核实", "用 27B w8a8 量出每次调用多出的那一步在鲲鹏上占多少；MoE 需另找模型"),
          ("分段图 3/60 输出偏离", "只在在线、动态调度下复现；固定调度 11/11、41/41 一致", "按长度、并发、混批分布留出未参与开发的组合验收"),
          ("x86 基线口径", "生产配置下 x86 的 27.0 ms 捕获档位未核实；鲲鹏默认配置有 72.6 和 77.4 两个数", "读 x86 server.log 对齐参数（E0）"),
          ("计时器本身让鲲鹏首字多 5.6 ms", "去掉计时副本后还剩约 4.5 ms 没解释；逐步计时让线性注意力层看起来慢一倍（38 ms vs 整段 18 ms）", "只用整段计时，不拆步"),
           ("关 torch_npu 任务队列", "单算子快 30～48 µs/次，端到端首字慢 7～14 ms", "已判负，不再试"),
           ("x86 上没有函数级采样数据", "容器没有采样权限（三种启动方式都失败）", "申请带采样权限的容器，或改用 torch 自带的算子级计时做两端对照"),
           ("MoE 专家分组矩阵乘、大形状 8 位矩阵乘没量到", "参数格式 / 形状约束没对上", "按底层方案 L1 补量"),
           ("四并发输出校验值不稳定", "27B 两端、4B x86 各出现过与同组不同的值", "查是否由请求分组不同引起；判定一致性只用单请求"),
          ("MoE 主机侧开销", "27B 和 4B 都不是 MoE", "需要一个 910 能跑的 MoE 模型")]:
    A(f"<tr><td><b>{r[0]}</b></td><td>{r[1]}</td><td>{r[2]}</td></tr>")
A("</table></div>")

# ---- 后续
A('<h2 id="next">后续计划</h2>')
A('<h3>底层方案（12-08 晚更新，详见 <code>docs/plan-lowlevel-20261208.md</code>）</h3>')
A('<p class="sub">方向：不改上层模型代码，从 8 位量化（权重 8→16→8 位）和 MoE 两条路径出发，查单次算子调用在 torch、torch_npu、'
  '昇腾算子库主机侧的耗时，找出鲲鹏上每次调用重复做的无用功。进贡献账的条件：需要改 torch_npu / vllm-ascend 代码，'
  '鲲鹏首字延迟降 4% 以上、6 轮至少 5 轮同向、x86 不变差、输出一致。</p>')
A('<div class="tw"><table><tr><th>编号</th><th>做什么</th><th>机器时间</th><th>产出 / 淘汰条件</th></tr>')
for r in [("L1", "补量：MoE 专家分组矩阵乘、5120→17408 的 8 位矩阵乘、27B 全部量化线性层形状；每个算子给出两端每次调用耗时", "40 min", "两张路径的“每层调用次数 × 每次耗时”表"),
          ("L2", "torch_npu 函数级拆解（鲲鹏采样）：每次调用里的正则表达式、内存搬运、任务队列通知各占多少", "30 min + 离线分析", "单项 ≥ 单次调用 10% 才立项，否则结束"),
          ("L3", "绕过 torch 参数解析：预绑定算子句柄直调、从 C++ 侧调用，各量单次耗时并做端到端 6 轮", "40 min", "单次省 &lt;5% 或端到端 &lt;4% 即淘汰"),
          ("L4", "昇腾算子库主机侧：选实现和算分块是否按形状缓存、同形状重复调用是否重复计算", "30 min", "已有缓存且命中即结束"),
          ("L5", "找 910 能跑的 MoE 模型，两端同权重校验后加载，重复 L1～L4", "下载时间不定", "MoE 主机侧每层调用表"),
          ("L6", "通过 L2～L4 的项目写补丁，两端各 6 轮配对实测", "2 h/项", "满足进贡献账条件才算贡献")]:
    A(f"<tr><td><b>{r[0]}</b></td><td>{r[1]}</td><td class=n>{r[2]}</td><td>{r[3]}</td></tr>")
A("</table></div>")
A('<h3>原有队列（保留）</h3>')
A('<div class="tw"><table><tr><th>编号</th><th>做什么</th><th>机器时间</th><th>产出 / 判定</th></tr>')
for r in [("E0", "对齐 x86 基线口径，回填差距表", "20 min", "统一用 77.4 / 27.x 或明确标注口径不一致"),
          ("E3", "三处代码候选上游查重（Triton 启动链、GDN contiguous、unquantized_gemm）", "40 min（只读）", "已修则放弃"),
          ("E1", "PGO 训练集换成 vLLM 负载（三臂 18 次）", "90 min", "≥4% 且 5/6 同向才继续；<2% 则解释器层永久冻结"),
          ("E2", "跨架构 profile 复用可行性", "20 min", "忽略率 >90% 即判不可行"),
          ("E4", "通过查重的候选写补丁并配对实测", "2 h/项", "唯一能进贡献账的部分"),
          ("B2–B4", "打包组：布局（C2+C3）、分发/融合（C4+C5+C6）、decode 同步（C7）", "约 55 min 机器 + 16 h 写码", "按组合预估决定轮数，命中后再拆分"),
          ("E5", "关机", "5 min", "确认原始件、私仓、报告都已回填")]:
    A(f"<tr><td><b>{r[0]}</b></td><td>{r[1]}</td><td class=n>{r[2]}</td><td>{r[3]}</td></tr>")
A("</table></div>")
A('<p class="note">当前两台服务器在 12-08 23:0x 后都拒绝密码登录，E2 和 x86 核实被阻塞；今晚数据已全部落在本地 <code>evidence/live-20261208/isa-decomp/</code>。</p>')

# ---- 文件
A('<h2 id="files">证据索引</h2><div class="tw"><table><tr><th>主题</th><th>文件</th></tr>')
for r in [("实验总览与基线", "docs/baselines.md · docs/baselines.html · docs/experiments.md"),
          ("首字延迟 / 分段图", "docs/live-prefill.md · docs/prefill-decision-20261208.md · prefill-piecewise.html"),
          ("暖启动 / 异步 / 核数 / 绑核", "docs/live-optimization.md · result-01-warm-compile.html"),
          ("12-04 / 12-07 双机实测", "docs/live-20261204.md · docs/live-20261207.md · docs/screen-20261207.md"),
          ("重编解释器", "docs/isa-20261208.md · docs/isa-attribution-20261208.md · docs/pipeline-sync.html"),
          ("子图 / 离线模型 / 编译池", "docs/subgraphs-20261208.md"),
          ("torch_npu 队列与 CANN 下发", "docs/torch-npu-runtime-20261208.md"),
          ("后续框架与计划", "docs/framework-20261209.md · docs/plan-20261209.md · framework/backlog.json"),
           ("底层方案（12-08 晚）", "docs/plan-lowlevel-20261208.md"),
           ("单算子主机耗时", "evidence/live-20261209/hostcall/README.md"),
           ("27B 加载与两端权重校验", "evidence/live-20261209/boot/（serve27b.sh · 27b-sha-arm.txt · 27b-sha-x86.txt）"),
           ("线性注意力层计时探针（逐步计时的绝对值作废）", "evidence/live-20261209/gdn-ledger/"),
          ("原生库补丁与固定批次复核", "evidence/live-20261208/native-fla/README.md"),
          ("卷积输入布局", "evidence/live-20261208/conv-inputs/README.md"),
          ("算子入口初筛", "evidence/live-20261208/dispatch/README.md"),
          ("流水线图与时间线", "docs/pipeline-sync.html · tools/pipeline_sync_figure.py · docs/timeline.html")]:
    A(f"<tr><td><b>{r[0]}</b></td><td>{r[1]}</td></tr>")
A("</table></div>")
A('<p class="sub">生成：tools/report_20261208.py · 流水线图三张原样复制自 pipeline-sync.html。</p>')
A("</main></body></html>")

OUT.write_text("".join(parts), encoding="utf-8")
print(f"wrote {OUT} ({OUT.stat().st_size} bytes)")
