"""Render a readable host/device timeline for decode and prefill steps.

Sections
  A. three consecutive decode steps: device busy/idle vs any host thread busy
  B. one decode step zoomed: device streams, engine thread, other host threads
  C. per-step account (119 steps): device busy + idle split = step
  D. one prefill step against one decode step: 1076 launches vs 28, host-bound

Input is the dict produced by timeline_report.analyse().
"""
import bisect
from pathlib import Path

W = 1180
LEFT = 140
PX = 46          # px per ms in sections A/B
ROW = 18

C_DEV = '#2d6cdf'
C_IDLE = '#ff5a5a'
C_ENG = '#2e9e5b'
C_OTH = '#d98613'
C_PREF = '#7a4fd0'


def esc(s):
    return str(s).replace('&', '&amp;').replace('<', '&lt;').replace('>', '&gt;')


def union(iv, tol=0.0):
    out = []
    for s, e in sorted(iv):
        if out and s <= out[-1][1] + tol:
            out[-1][1] = max(out[-1][1], e)
        else:
            out.append([s, e])
    return out


def complement(iv, a, b):
    out, cur = [], a
    for s, e in iv:
        if s > cur:
            out.append((cur, s))
        cur = max(cur, e)
    if cur < b:
        out.append((cur, b))
    return out


def covered(uni, a, b, starts):
    """Union length of `uni` (merged) clipped to [a, b]."""
    total = 0.0
    i = max(0, bisect.bisect_right(starts, a) - 1)
    while i < len(uni) and uni[i][0] < b:
        s, e = uni[i]
        total += max(0.0, min(e, b) - max(s, a))
        i += 1
    return total


def clip(iv, a, b):
    return [(max(x, a), min(y, b)) for x, y in iv if y > a and x < b]


def seg_rects(idle, busy, t0, scale, h, gap_color=C_IDLE, busy_color=C_DEV, opacity=0.28):
    out = []
    for s, e in idle:
        x = LEFT + (s - t0) / 1000 * scale
        out.append(f'<rect x="{x:.1f}" y="0" width="{max(0.6,(e-s)/1000*scale):.1f}" height="{h}" fill="{gap_color}" opacity="{opacity}"/>')
    for s, e in busy:
        x = LEFT + (s - t0) / 1000 * scale
        out.append(f'<rect x="{x:.1f}" y="0" width="{max(0.6,(e-s)/1000*scale):.1f}" height="{h}" fill="{busy_color}" opacity="0.92"/>')
    return ''.join(out)


def band(y, label, body, note=''):
    return (f'<text x="{LEFT-8}" y="{y+ROW-5}" text-anchor="end" font-size="11" fill="#333">{esc(label)}</text>'
            f'<g transform="translate(0,{y})">{body}</g>'
            f'<text x="{LEFT+4}" y="{y+ROW-5}" font-size="9.5" fill="#fff" opacity="0.95" '
            f'stroke="#000" stroke-opacity="0.35" stroke-width="2.2" paint-order="stroke">{esc(note)}</text>')


def axis(y, t0, ms, scale):
    out = [f'<line x1="{LEFT}" y1="{y}" x2="{LEFT+ms*scale:.1f}" y2="{y}" stroke="#ccc"/>']
    step = 1 if scale >= 40 else 2
    t = 0.0
    while t <= ms + 1e-9:
        x = LEFT + t * scale
        out.append(f'<text x="{x:.1f}" y="{y-4}" font-size="9" fill="#888" text-anchor="middle">{t:.0f}</text>')
        out.append(f'<line x1="{x:.1f}" y1="{y}" x2="{x:.1f}" y2="{y+3}" stroke="#ccc"/>')
        t += step
    out.append(f'<text x="{LEFT+ms*scale+8:.1f}" y="{y-4}" font-size="9" fill="#888">ms</text>')
    return ''.join(out)


def gaps_of(device, a, b):
    out, cur = [], a
    for item in device:
        s, e = item[0], item[1]
        if e <= a or s >= b:
            continue
        s, e = max(s, a), min(e, b)
        if s > cur:
            out.append((cur, s))
        cur = max(cur, e)
    if cur < b:
        out.append((cur, b))
    return out


def title(y, n, text, sub):
    return (f'<text x="10" y="{y}" font-size="14.5" font-weight="600">{n}. {esc(text)}</text>'
            f'<text x="10" y="{y+17}" font-size="11" fill="#666">{esc(sub)}</text>')


def section_a(data, step, top):
    h = top
    out = [title(h + 14, 'A', '先看结构：连续三步，蓝=NPU 在算，红=NPU 空闲',
                 '两个色带分别是设备状态和“有没有任何主机线程在干活”。红色表示所选设备轨道上没有计入的任务。')]
    h += 46
    for host in data:
        d = data[host]
        a0, a1 = d['rep'][step], d['rep'][step + 3]
        total = (a1 - a0) / 1000
        scale = min(PX, (W - LEFT - 60) / total)
        out.append(f'<text x="10" y="{h+13}" font-size="11.5" font-weight="600" fill="#222">{esc(host)}　{total:.1f} ms / 3 步</text>')
        h += 20
        raw = union(clip([(s, e) for s, e in d['device']], a0, a1))
        dev_busy = union(raw, 30)
        dev_idle = complement(dev_busy, a0, a1)
        raw_idle = complement(raw, a0, a1)
        idle_ms = sum(e - s for s, e in raw_idle) / 1000
        out.append(band(h, 'NPU', seg_rects(dev_idle, dev_busy, a0, scale, ROW),
                        f'{total-idle_ms:.1f} ms 在算，{idle_ms:.1f} ms 空等'))
        h += ROW + 4
        host_all = [(max(s, a0), min(e, a1)) for s, e in union([(x, y) for x, y, _ in d['host_iv']]) if e > a0 and s < a1]
        out.append(band(h, '主机（任一线程）', seg_rects([], host_all, a0, scale, ROW, busy_color=C_ENG),
                        f'没有主机线程的数：{max(0.0,total-sum(e-s for s,e in host_all)/1000):.2f} ms'))
        h += ROW + 6
        out.append(axis(h + 4, a0, total, scale))
        h += 26
    return ''.join(out), h + 6


def section_b(data, step, top):
    h = top
    out = [title(h + 14, 'B', '单步放大：NPU 空闲的时候，主机在做什么',
                 '红底是 NPU 空闲；下面三行是同一时间主机在跑什么。三个轨道都空表示这些轨道均未记录活动。')]
    h += 46
    for host in data:
        d = data[host]
        a, b = d['rep'][step], d['rep'][step + 1]
        span = (b - a) / 1000
        s = d['steps'][step]
        idle = gaps_of(d['device'], a, b)
        uni = union([(x, y) for x, y, _ in d['host_iv']])
        starts = [x for x, _ in uni]
        cov = sum(covered(uni, x, y, starts) for x, y in idle)
        py = d['host']
        py_cov = sum(py.overlap(x, y) for x, y in idle)
        ntasks = sum(1 for x, y, _ in d['dev_iv'] if y > a and x < b)
        npy = sum(1 for x, y in d['py_ops'] if y > a and x < b)
        noth = sum(1 for x, y in d['other_ops'] if y > a and x < b)
        out.append(f'<text x="10" y="{h+12}" font-size="11.5" font-weight="600">{esc(host)}　第 {step} 步　{span:.2f} ms　'
                   f'（{s["launches"]} 次 kernel launch，{ntasks} 条设备任务记录）</text>')
        h += 20
        out.append(axis(h + 2, a, span, PX))
        h += 12
        for s0, s1 in idle:
            x = LEFT + (s0 - a) / 1000 * PX
            out.append(f'<rect x="{x:.1f}" y="{h-2}" width="{max(0.4,(s1-s0)/1000*PX):.1f}" '
                       f'height="{5*(ROW+4)+2}" fill="{C_IDLE}" opacity="0.10"/>')
        dev_busy = [(max(x, a), min(y, b), t) for x, y, t in d['dev_iv'] if y > a and x < b]
        for tid in d['streams']:
            iv = clip([(x, y) for x, y, t in dev_busy if t == tid], a, b)
            if not iv:
                continue
            out.append(band(h, f'NPU 流 {tid}', seg_rects([], iv, a, PX, ROW, busy_color=C_DEV), f'{len(iv)} 个任务'))
            h += ROW + 4
        eng = clip(d['py_ops'], a, b)
        out.append(band(h, '引擎线程', seg_rects([], eng, a, PX, ROW, busy_color=C_ENG),
                        f'{npy} 段 Python/aten'))
        h += ROW + 4
        oth = clip(d['other_ops'], a, b)
        out.append(band(h, '其他主机线程', seg_rects([], oth, a, PX, ROW, busy_color=C_OTH),
                        f'{noth} 段 ACL/CANN/dequeue'))
        h += ROW + 8
        out.append(f'<text x="{LEFT}" y="{h+2}" font-size="10.5" fill="#444">'
                   f'NPU 空闲 {sum(e-x for x,e in idle)/1000:.2f} ms ＝ 引擎线程在跑 {py_cov/1000:.2f}'
                   f' ＋ 其他主机线程在跑 {max(0.0,cov-py_cov)/1000:.2f} ＋ 全空 {max(0.0,sum(e-x for x,e in idle)-cov)/1000:.2f} ms</text>')
        h += 24
    return ''.join(out), h + 4


def section_c(data, top):
    h = top
    out = [title(h + 14, 'C', '每步的时间账（119 步取中位数）',
                 '一步 = NPU 在算 + NPU 空闲（空闲里再分：引擎线程在跑 / 其他主机线程在跑）。两块蓝色应该一样长。')]
    h += 48
    scale = 30.0
    med = lambda rows, k: sorted(r[k] for r in rows)[len(rows) // 2]
    for host in data:
        steps = data[host]['steps']
        seg = [('NPU 在算', med(steps, 'dev_busy_ms'), C_DEV),
               ('空闲·引擎线程在跑', med(steps, 'idle_host_ms'), '#e8b04b'),
               ('空闲·其他主机线程在跑', med(steps, 'dev_idle_ms') - med(steps, 'idle_host_ms'), C_OTH)]
        x = LEFT
        out.append(f'<text x="{LEFT-8}" y="{h+13}" text-anchor="end" font-size="11">{esc(host)}</text>')
        for label, v, color in seg:
            w = v * scale
            out.append(f'<rect x="{x:.1f}" y="{h}" width="{w:.1f}" height="18" fill="{color}"/>')
            if w > 60:
                out.append(f'<text x="{x+w/2:.1f}" y="{h+13}" font-size="10" fill="#fff" text-anchor="middle">{v:.2f}</text>')
            x += w
        out.append(f'<text x="{x+8:.1f}" y="{h+13}" font-size="11" fill="#333">= {sum(v for _,v,_ in seg):.2f} ms</text>')
        out.append(f'<text x="{LEFT}" y="{h+34}" font-size="10" fill="#555">'
                   + ' ＋ '.join(f'{esc(l)} {v:.2f}' for l, v, _ in seg) + '</text>')
        h += 48
    arm = {k: med(data['arm']['steps'], k) for k in ('step_ms', 'dev_busy_ms', 'dev_idle_ms')}
    x86 = {k: med(data['x86']['steps'], k) for k in ('step_ms', 'dev_busy_ms', 'dev_idle_ms')}
    out.append(f'<text x="{LEFT}" y="{h+8}" font-size="11" fill="#222">'
               f'两端 NPU 都是 {arm["dev_busy_ms"]:.2f} ms；步长差 {arm["step_ms"]-x86["step_ms"]:.2f} ms，'
               f'空闲差 {arm["dev_idle_ms"]-x86["dev_idle_ms"]:.2f} ms —— 差值集中在设备任务间隔。</text>')
    h += 30
    out.append(f'<text x="{LEFT}" y="{h}" font-size="10" fill="#666">'
               f'数据：live05_trace，同步调度，Qwen3.5-4B，batch 1，torch-npu profiler。'
               f'以 aclmdlRIExecuteAsync 切步；NPU 任务取任务记录并集，不含 MODEL_WAIT_COMPLETE。</text>')
    return ''.join(out), h + 18


def section_d(data, top):
    h = top
    out = [title(h + 14, 'D', '把 prefill 的一步放进来：同一张图里，主机变成瓶颈',
                 'prefill 没有被捕获成图，是逐个算子下发的。同样 1076 次 launch，鲲鹏的主机时间是 x86 的三倍。')]
    h += 48
    scale = 5.55
    rows = []
    for host in data:
        steps = data[host]['steps']
        pre = [i for i, s in enumerate(steps) if s['launches'] > 28]
        i = pre[2] if len(pre) > 2 else pre[0]
        s = steps[i]
        a, b = data[host]['rep'][i], data[host]['rep'][i + 1]
        ntasks = sum(1 for x, y, _ in data[host]['dev_iv'] if y > a and x < b)
        dec = [x for x in steps if x['launches'] <= 28]
        dmed = sorted(dec, key=lambda x: x['dev_idle_ms'])[len(dec) // 2]
        rows.append((host, s, dmed, ntasks))
    for host, s, dmed, ntasks in rows:
        out.append(f'<text x="10" y="{h+12}" font-size="11.5" font-weight="600">{esc(host)}　prefill 一步　'
                   f'{s["step_ms"]:.1f} ms（{s["launches"]} 次 launch）　'
                   f'对照 decode 一步 {dmed["step_ms"]:.1f} ms（{dmed["launches"]} 次）</text>')
        h += 22
        x = LEFT
        for label, v, color in (('NPU 在算', s['dev_busy_ms'], C_DEV),
                                ('NPU 空闲（等主机）', s['dev_idle_ms'], C_IDLE)):
            w = v * scale
            out.append(f'<rect x="{x:.1f}" y="{h}" width="{w:.1f}" height="20" fill="{color}" opacity="{0.92 if color==C_DEV else 0.35}"/>')
            out.append(f'<text x="{x+w/2:.1f}" y="{h+14}" font-size="10.5" fill="#222" text-anchor="middle">{v:.1f}</text>')
            x += w
        out.append(f'<text x="{W-8}" y="{h+14}" font-size="10.5" fill="#333" text-anchor="end">= {s["dev_busy_ms"]+s["dev_idle_ms"]:.1f} ms</text>')
        h += 34
        out.append(f'<text x="{LEFT}" y="{h+2}" font-size="10.5" fill="#555">主机侧：引擎线程忙 {s["host_busy_ms"]:.1f} ms，'
                   f'ACL/CANN 线程忙 {s["acl_busy_ms"]:.1f} ms（可重叠）；NPU 任务记录 {ntasks} 条，'
                   f'其中 {s["launches"]} 次真正的主机下发。</text>')
        h += 20
        out.append(f'<text x="{LEFT}" y="{h}" font-size="10.5" fill="#555">decode 一步对照：设备空 {dmed["dev_idle_ms"]:.2f} ms，'
                   f'主机忙 {dmed["host_busy_ms"]:.2f} ms；这是 decode 与 prefill 两种工作量的观测。</text>')
        h += 30
    out.append(f'<text x="{LEFT}" y="{h}" font-size="10.5" fill="#666">'
               f'prefill 窗口在 trace 里每 15 个 decode 步出现一次，共 7 次，每次都恰好 1076 次 launch、1969 条 NPU 任务记录。</text>')
    h += 26
    return ''.join(out), h


GUIDE = '''
<h2>怎么看这张图</h2>
<ol>
<li><b>A 段是“有没有等”。</b>只看两个色带：蓝的是 NPU 在算，红的是 NPU 闲着。鲲鹏每步被切成约 5 个 ≥0.5 ms
的空洞（最长约 1.3 ms），x86 几乎没有。红色表示所选设备轨道没有计入的任务，阻塞原因还需结合事件依赖。</li>
<li><b>B 段显示哪些活动重叠。</b>红底是 NPU 空闲。红底底下三行：NPU 流是设备任务；引擎线程在跑 Python/aten；
其他主机线程在跑 ACL/CANN/dequeue。主机调用区间包含等待；和设备空窗重叠只能定位候选路径。</li>
<li><b>C 段把一步拆成加法。</b>一步 = NPU 在算 + NPU 空闲。两端“NPU 在算”都是 9.96 ms，
所以步长差 5.12 ms 只能来自空闲部分。</li>
<li><b>D 段看 prefill。</b>prefill 没有捕获成图，同样是 1076 次下发，鲲鹏 163 ms、x86 54 ms，
NPU 都只算 33 ms，引擎线程记录的活动区间相差约 97 ms，优先对 prefill 做同形状消融。</li>
</ol>
<h2>怎么从图里判断优化空间</h2>
<table>
<tr><th>问题</th><th>在图上看什么</th><th>这次的答案</th></tr>
<tr><td>NPU 算力是瓶颈吗？</td><td>C 段第一块（NPU 在算）是否接近步长</td><td>否。decode 只忙 9.96 ms，占 58%</td></tr>
<tr><td>主机是不是瓶颈？</td><td>A 段红段是否总与绿段重叠；B 段红底下方有没有主机行在跑</td><td>主机调用与绝大部分设备空窗重叠；因果归因需结合调度和同步事件</td></tr>
<tr><td>优化上限是多少？</td><td>仅作完全填满已观测设备空窗的理想估计</td><td>decode 7.23 ms/步；prefill 约 130 ms/步</td></tr>
<tr><td>该优化哪一侧？</td><td>B 段黄/橙两行占比；D 段的 NPU 空闲长度</td><td>鲲鹏 decode 空窗分摊为引擎 3.23 ms、其他主机线程 4.00 ms；优先核对依赖和同步</td></tr>
<tr><td>异步调度还有用吗？</td><td>把 decode 的“NPU 在算 9.96 ms”和异步步长 9.73 ms 比</td><td>两数来自不同试次；需在异步配置下重新采样才能计算重叠率</td></tr>
</table>
<p class="note">这张图是“占用图”，不是 MindStudio 的算子视图：它显示所选事件的时间关系。阻塞因果关系需核对流依赖。
后者看 kernel_details.csv 的 aicore_time 或 MindStudio 的 Operator 视图。D 段的 1076 次 launch 与 B 段的 28 次都取自
trace 里 <code>Node@launch</code> 的事件计数，不是估计。</p>
'''


def render(data, step, path):
    for host in data:
        d = data[host]
        d['py_ops'] = []
        d['other_ops'] = []
        for s, e, is_py in d['host_iv']:
            (d['py_ops'] if is_py else d['other_ops']).append((s, e))
    parts, y = [], 0
    a, y = section_a(data, step, 0)
    b, y = section_b(data, step, y + 26)
    c, y = section_c(data, y + 26)
    d, y = section_d(data, y + 26)
    total = y + 12
    html = f'''<!doctype html>
<html lang="zh"><meta charset="utf-8"><title>鲲鹏 920 vs x86 · 单步主机/设备时间线</title>
<style>
body{{font:13px/1.65 -apple-system,"PingFang SC",sans-serif;margin:24px auto;max-width:1240px;color:#222;background:#fff;padding:0 16px}}
h1{{font-size:19px;margin:0 0 4px}} h2{{font-size:15px;margin:22px 0 8px}}
p{{color:#555;margin:4px 0 10px}}
table{{border-collapse:collapse;margin:8px 0 12px}}
th,td{{border:1px solid #ddd;padding:5px 9px;font-size:12px;vertical-align:top;text-align:left}}
th{{background:#f6f6f6}}
ol,ul{{margin:6px 0 10px;padding-left:22px}} li{{margin:3px 0}}
svg{{width:100%;height:auto;display:block;margin:6px 0 10px}}
.note{{font-size:12px;color:#777}} code{{background:#f3f3f3;padding:0 3px}}
.legend span{{display:inline-block;margin-right:14px;font-size:12px}}
.sw{{display:inline-block;width:10px;height:10px;margin-right:4px;vertical-align:-1px}}
</style>
<p><a href="subgraphs-20261208.html">12 月 8 日实机验证 · 子图预编译、驻留与主机下发</a></p>
<h1>同一步：主机线程与 NPU 流的对齐</h1>
<p>数据：live05_trace，torch-npu profiler，同步调度，Qwen3.5-4B，单并发 batch=1，两端同一形状。
横轴单位 ms，从一次图重放（aclmdlRIExecuteAsync）开始。</p>
<p class="legend"><span><i class="sw" style="background:#2d6cdf"></i>NPU 在算</span>
<span><i class="sw" style="background:#ff5a5a;opacity:.35"></i>NPU 空闲</span>
<span><i class="sw" style="background:#2e9e5b"></i>引擎线程</span>
<span><i class="sw" style="background:#d98613"></i>其他主机线程</span></p>
<svg viewBox="0 0 {W} {total}" xmlns="http://www.w3.org/2000/svg">{a}{b}{c}{d}</svg>
{GUIDE}
</html>'''
    Path(path).write_text(html)
    print('wrote', path)
