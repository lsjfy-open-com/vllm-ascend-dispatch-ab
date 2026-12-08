"""Render the multi-level pipeline / synchronization figure for the 12-07 run.

Inputs (pulled to evidence/live-20261208/isa-profile/):
  preflight-base/*.pstats              cProfile x3, one 64-token prefill forward
  preflight-base/service-metrics.json  8 requests, base interpreter, no profiler
  system-1/service-metrics.json        8 requests, stock interpreter, no profiler
  mapped.json, sha-repeat.json         P0 audit leftovers

Output:
  docs/pipeline-sync.html

Decode busy/idle and prefill device time come from the 2026-12-04 device trace
(tools/timeline_report.py, medians). They are embedded as constants because
this run did not capture a new device trace.
"""
import glob
import html
import json
import pstats
import statistics
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
PROF = ROOT / 'evidence' / 'live-20261208' / 'isa-profile'
AB = ROOT / 'evidence' / 'live-20261208' / 'isa-ab' / 'results'
OUT = ROOT / 'docs' / 'pipeline-sync.html'

# 2026-12-04 trace, 64-token prefill and 119 decode steps, medians.
# prefill: step 162.8, device 32.9, engine-busy 146.0, 1076 launches (that run
# had the npu profiler on, so step/TTFT are inflated by ~40 ms).
TRACE = dict(pre_step=162.8, pre_dev=32.9, pre_engine=146.0, launches_pre=1076,
             dec_step=17.17, dec_dev=9.96, dec_idle=7.23, dec_engine=3.23,
             dec_other=4.00, launches_dec=28, holes_05=5, max_hole=1.26)

LABELS = {
    ('_ops.py', 501): 'torch op __call__',
    ('_ops.py', 354): 'op dispatch',
    ('_ops.py', 818): 'op __call__ (py impl)',
    ('jit.py', 711): 'triton jit.run',
    ('gdn.py', 452): 'gdn._forward_core',
    ('_pytree.py', 1462): 'pytree.tree_iter',
    ('_pytree.py', 694): 'pytree.is_namedtuple',
    ('_pytree.py', 1048): 'pytree._get_node_type',
    ('state_index.py', 74): 'state_index validate',
    ('device_op.py', 876): 'fla_gdn_prefill',
    ('triton_utils.py', None): 'triton utils',
}


def short(fname, line, name):
    if (fname, line) in LABELS:
        return LABELS[(fname, line)]
    if name == '<built-in method torch._ops._C_ascend.>':
        return 'ascend 算子分发'
    if name == '<built-in method torch._ops.npu.>':
        return 'npu 算子分发'
    if name.startswith('<built-in method '):
        name = name[len('<built-in method '):]
    n = name
    if n.startswith("<method '") and "' of " in n:
        n = 'Tensor.' + n[len("<method '"):].split("'")[0]
    elif n.startswith('<method '):
        n = n[len('<method '):]
    n = n.replace('torch._C._nn.', '').replace('torch._ops.', '')
    n = n.replace('fla_npu_stable.', '').replace('triton._C.libtriton.', '')
    n = n.replace('_C.TensorBase', 'Tensor').rstrip('>')
    return n[:36]


def load_profiles():
    agg = defaultdict(lambda: [0.0, 0.0, 0, 0])
    n = 0
    for p in sorted(glob.glob(str(PROF / 'preflight-base' / '*.pstats'))):
        n += 1
        st = pstats.Stats(p)
        for (fn, line, name), (cc, nc, tt, ct, _c) in st.stats.items():
            k = (fn.rsplit('/', 1)[-1], line, name)
            a = agg[k]
            a[0] += tt
            a[1] += ct
            a[2] += nc
            a[3] += 1
    return agg, n


def bucket(k):
    fn, line, name = k
    n, f = name.lower(), fn.lower()
    if 'fla_npu' in n or 'gated_delta' in n or 'causal_conv1d' in n or f == 'gdn.py':
        return 'GDN / fla_npu'
    if 'triton' in f or 'triton' in n:
        return 'triton 启动'
    if f == '_ops.py':
        return 'torch op 分发'
    if 'linear' in n:
        return 'linear (aten)'
    if any(s in n for s in ('contiguous', 'clone', 'view', 'empty', 'copy', 'transpose')):
        return '布局 / 分配'
    if 'pytree' in f:
        return 'pytree'
    if 'ascend' in n:
        return 'ascend op'
    if any(s in n for s in ('attention', 'sdpa', 'flash')):
        return 'attention'
    if any(s in n for s in ('norm', 'rope')):
        return 'norm / rope'
    if 'sample' in n:
        return 'sample'
    return '其他（长尾）'


def metrics(name):
    m = json.loads((PROF / name / 'service-metrics.json').read_text())
    w = (m['window_end_monotonic_ns'] - m['window_start_monotonic_ns']) / 1e9
    m.update(ttft_p50=statistics.median(m['ttft_ms']),
             tpot_p50=statistics.median(m['tpot_ms']),
             window_s=w, cores=m['cpu_s'] / w,
             cpu_per_tok=1000 * m['cpu_s'] / m['output_tokens'])
    return m


def load_ab():
    arms = {}
    for d in sorted(AB.glob('*/service-metrics.json')):
        m = json.loads(d.read_text())
        name, rep = d.parent.name.rsplit('-', 1)
        w = (m['window_end_monotonic_ns'] - m['window_start_monotonic_ns']) / 1e9
        st = d.parent / 'startup-metrics.json'
        arms.setdefault(name, {})[int(rep)] = dict(
            ttft=statistics.median(m['ttft_ms']),
            tpot=statistics.median(m['tpot_ms']),
            cpu=1000 * m['cpu_s'] / m['output_tokens'],
            cores=m['cpu_s'] / w,
            ready=json.loads(st.read_text())['ready_s'] if st.exists() else float('nan'))
    return arms


def arm_profile(name):
    """Aggregate the three cProfile samples taken on each arm's rep 1."""
    files = sorted((AB / f'{name}-1').glob('*.pstats'))
    if not files:
        return None
    total = py = cb = 0.0
    for f in files:
        for (fn, line, fname), (cc, nc, tt, ct, _) in pstats.Stats(str(f)).stats.items():
            total += tt
            if fn.endswith('.py'):
                py += tt
            else:
                cb += tt
    n = len(files)
    return dict(total=total / n * 1000, py=py / n * 1000, cb=cb / n * 1000, files=n)


def paired(arms, a, b, key):
    reps = sorted(set(arms.get(a, {})) & set(arms.get(b, {})))
    return [(arms[b][r][key] - arms[a][r][key]) / arms[a][r][key] * 100 for r in reps]


def ab_tables(arms):
    labels = {'system': '现网解释器（系统自带）', 'base': '自编译 -O3（其余全关）',
              'pgo': '自编译 + PGO + 跨文件优化 + 解除符号插入限制',
              'tuned': '同上 + 鲲鹏专属调度（-mtune=tsv110）'}
    rows = ''
    for n in ('system', 'base', 'pgo', 'tuned'):
        d = arms.get(n)
        if not d:
            continue
        rows += ('<tr><td>%s</td><td class="n">%d</td><td class="n">%.1f</td>'
                 '<td class="n">%.2f</td><td class="n">%.1f</td><td class="n">%.2f</td>'
                 '<td class="n">%.1f</td></tr>') % (
            labels[n], len(d),
            statistics.median(x['ttft'] for x in d.values()),
            statistics.median(x['tpot'] for x in d.values()),
            statistics.median(x['cpu'] for x in d.values()),
            statistics.median(x['cores'] for x in d.values()),
            statistics.median(x['ready'] for x in d.values()))
    drows = ''
    for a, b in (('base', 'pgo'), ('base', 'tuned'), ('pgo', 'tuned')):
        reps = sorted(set(arms.get(a, {})) & set(arms.get(b, {})))
        if not reps:
            continue
        dts = paired(arms, a, b, 'ttft')
        dps = paired(arms, a, b, 'tpot')
        dcs = paired(arms, a, b, 'cpu')
        drs = paired(arms, a, b, 'ready')
        drows += ('<tr><td>%s → %s（%d 轮配对）</td><td class="n">%+.1f%%</td>'
                  '<td class="n">%+.1f%%</td><td class="n">%+.1f%%</td><td class="n">%+.1f%%</td>'
                  '<td class="n">%d/%d</td></tr>') % (
            a, b, len(reps), statistics.median(dts), statistics.median(dps),
            statistics.median(dcs), statistics.median(drs),
            sum(1 for x in dts if x < 0), len(dts))
    return rows, drows


def esc(s):
    return html.escape(str(s), quote=True)


def txt(x, y, s, size=11, fill='#222', anchor='start', weight=400, extra=''):
    return (f'<text x="{x:.1f}" y="{y:.1f}" font-size="{size}" fill="{fill}" '
            f'text-anchor="{anchor}" font-weight="{weight}" {extra}>{esc(s)}</text>')


def bar(x, y, w, h, fill, op=1.0, rx=2, extra=''):
    return (f'<rect x="{x:.1f}" y="{y:.1f}" width="{max(0.5, w):.1f}" height="{h}" rx="{rx}" '
            f'fill="{fill}" fill-opacity="{op}" {extra}/>')


def dot(x, y, label, color='#b03a3a'):
    return (f'<circle cx="{x:.1f}" cy="{y}" r="8.5" fill="{color}"/>'
            + txt(x, y + 3.2, label, 8.5, '#fff', 'middle', 600))


def panel_a(mb):
    W, LEFT, RIGHT = 1200, 118, 24
    T = 124.0
    x = lambda t: LEFT + t / T * (W - LEFT - RIGHT)
    lanes = [('L0 客户端', 96), ('L1 APIServer', 130), ('L2 EngineCore', 164),
             ('L3 Worker / Python', 198), ('L4 ACL / CANN', 232), ('L5 NPU', 266)]
    o = [f'<svg viewBox="0 0 {W} 372" role="img" aria-label="prefill 六级流水线时间线">']
    o.append(txt(10, 22, 'A  prefill：一次 64-token 请求的六级流水线（eager，无图）', 15, '#111', weight=600))
    o.append(txt(10, 41, f'实测锚点：TTFT 中位 {mb["ttft_p50"]:.1f} ms；设备 33 ms；主机下发 {TRACE["launches_pre"]} 次。'
                         '段内宽度为示意，未逐级计时', 11, '#666'))
    for t in range(0, 125, 10):
        o.append(f'<line x1="{x(t):.1f}" y1="62" x2="{x(t):.1f}" y2="284" stroke="#e8e8e8"/>')
        o.append(txt(x(t), 58, str(t), 9, '#888', 'middle'))
    o.append(txt(x(T) + 2, 58, 'ms', 9, '#888'))
    for label, y in lanes:
        o.append(txt(LEFT - 9, y + 13, label, 11, '#333', 'end'))

    def wait(y, a, b):
        return bar(x(a), y, x(b) - x(a), 18, '#c9c9c9', 0.28)

    # L0 client
    o.append(wait(96, 1.4, 119.4))
    o.append(bar(x(0), 96, x(1.4) - x(0), 18, '#2e9e5b'))
    o.append(bar(x(119.4), 96, x(120.3) - x(119.4), 18, '#2e9e5b'))
    o.append(txt(x(120.6), 109, '首 token', 9.5, '#1b6b3f'))
    # L1 API
    o.append(wait(130, 0.6, 118.4))
    o.append(bar(x(0.6), 130, x(1.4) - x(0.6), 18, '#d98613'))
    o.append(bar(x(118.4), 130, x(120.3) - x(118.4), 18, '#2e9e5b'))
    o.append(txt(x(5.5), 143, 'parse + tokenize', 9.5, '#444'))
    # L2 core
    o.append(wait(164, 2.4, 118.4))
    o.append(bar(x(1.4), 164, x(2.4) - x(1.4), 18, '#7a4fd0'))
    o.append(bar(x(118.4), 164, x(119.6) - x(118.4), 18, '#ff5a5a'))
    o.append(bar(x(119.6), 164, x(120.3) - x(119.6), 18, '#7a4fd0'))
    o.append(txt(x(30), 177, '等 worker：整步同步，async_scheduling=False', 9.5, '#555'))
    # L3 worker
    o.append(bar(x(2.4), 198, x(118.4) - x(2.4), 18, '#2e9e5b'))
    o.append(txt(x(4), 211, f'Python forward：293 函数 / 35,477 次调用；~100 ms 主机（cProfile self 117 ms）',
                 9.5, '#fff'))
    o.append(bar(x(118.4), 198, x(119.6) - x(118.4), 18, '#b03a3a'))
    # L4 ACL
    o.append(bar(x(2.6), 232, x(118.4) - x(2.6), 18, '#d98613'))
    o.append(txt(x(4.4), 245, f'{TRACE["launches_pre"]} 次 kernel launch，逐个下发（prefill 不进图）',
                 9.5, '#fff'))
    # L5 NPU
    o.append(bar(x(2.8), 266, x(35.7) - x(2.8), 18, '#2d6cdf'))
    o.append(bar(x(35.7), 266, x(118.4) - x(35.7), 18, '#ff5a5a', 0.22))
    o.append(txt(x(3.4), 279, '设备 33 ms', 9.5, '#fff'))
    o.append(txt(x(70), 279, '设备空闲 ~82 ms（80%）：主机还在逐算子下发', 9.5, '#8a2020', 'middle'))

    for t, s in ((0, 'S1'), (1.4, 'S2'), (2.4, 'S3a'), (118.4, 'S4'), (119.6, 'S5')):
        o.append(f'<line x1="{x(t):.1f}" y1="66" x2="{x(t):.1f}" y2="288" stroke="#b03a3a" '
                 'stroke-width="1" stroke-dasharray="3 3"/>')
        o.append(dot(x(t), 72, s))
    o.append(txt(10, 318, 'S1 HTTP → S2 API→Core（ZMQ 队列）→ S3a Core→Worker execute_model（返回 None，仅入队）'
                         '→ S4 Worker 内 sample_tokens：pinned D2H + transfer_event.synchronize（唯一硬同步）'
                         '→ S5 Core→API→client（SSE）', 10.5, '#555'))
    o.append(txt(10, 336, f'对照：x86 同形状主机 48 ms、设备 32 ms（12-04 trace，TTFT 54.5 ms，含 profiler 开销）；'
                         f'两端设备时间几乎相同，差的全在主机。', 10.5, '#555'))
    o.append(txt(10, 354, '注：12-04 trace 开着 npu profiler，TTFT 163 ms 与本轮 120 ms 不可直接相减；'
                         '主机 ≈100 ms 是由“引擎线程忙 146 ms − profiler 开销”推得。', 10.5, '#777'))
    o.append('</svg>')
    return ''.join(o)


def panel_b(mb):
    W, LEFT, RIGHT = 1200, 130, 30
    step = mb['tpot_p50']
    dev = TRACE['dec_dev']
    gap = step - dev
    T = 16.0
    x = lambda t: LEFT + t / T * (W - LEFT - RIGHT)
    o = [f'<svg viewBox="0 0 {W} 236" role="img" aria-label="decode 单步设备忙闲">']
    o.append(txt(10, 22, 'B  decode 单步：设备 9.96 ms，主机缺口 %.2f ms' % gap, 15, '#111', weight=600))
    o.append(txt(10, 41, f'实测 TPOT 中位 {step:.2f} ms（8 请求 × 16 token）；设备忙 9.96 ms 来自 12-04 trace，'
                         'trace 开着 profiler 但设备任务本身基本不受影响', 11, '#666'))
    y = 78
    for name, total in (('鲲鹏 920', step), ('x86（对照）', 12.05)):
        o.append(txt(LEFT - 10, y + 15, name, 11.5, '#333', 'end', 600))
        o.append(bar(x(0), y, x(total) - x(0), 24, '#eee'))
        o.append(bar(x(0), y, x(dev) - x(0), 24, '#2d6cdf'))
        if total > dev:
            o.append(bar(x(dev), y, x(total) - x(dev), 24, '#ff5a5a', 0.28))
        o.append(txt(x(0), y - 6, f'{total:.2f} ms / 步', 10, '#444'))
        o.append(txt(x(dev / 2), y + 16, f'NPU 忙 {dev:.2f}', 9.5, '#fff', 'middle'))
        if total - dev > 1.2:
            o.append(txt(x(dev + (total - dev) / 2), y + 16, f'主机缺口 {total - dev:.2f}', 9.5, '#7a1d1d', 'middle'))
        y += 62
    o.append(txt(10, 176, f'缺口的钱花在哪：每步 2 次 executor RPC（execute_model → None，再 sample_tokens）+ Python/调度；'
                          f'进程树 CPU 实测 {mb["cores"]:.2f} 核持续打满，'
                          f'摊到每步约 {1000 * mb["cpu_s"] / (mb["output_tokens"]):.1f} ms CPU / token。', 11, '#333'))
    o.append(txt(10, 194, f'12-04 trace 里每步还有 5 个 ≥0.5 ms 的空洞（最长 {TRACE["max_hole"]} ms），x86 为 0 个：'
                          '说明主机不是“在步末等一次”，而是每交一批就漏一个洞。', 11, '#333'))
    o.append(txt(10, 212, '唯一的硬同步在 S4：_to_list 用 pinned 缓冲拷 sampled_token_ids，再 transfer_event.synchronize()。'
                          '它在每步末尾把设备尾巴等完，但缺口主体是主机算不过来。', 11, '#777'))
    o.append(txt(10, 230, '图例：蓝＝NPU 有任务；红底＝主机缺口（设备空闲）；数据见 §7.2 与 §8.2。', 10.5, '#777'))
    o.append('</svg>')
    return ''.join(o)


def panel_c(rows, total, n):
    W, LEFT, RIGHT = 1200, 300, 160
    top = 12
    mx = max(v[0] / n * 1000 for _k, v in rows[:top])  # ms, same unit as bars
    scale = (W - LEFT - RIGHT) / mx
    H = 96 + top * 25
    o = [f'<svg viewBox="0 0 {W} {H}" role="img" aria-label="prefill 主机 Python self-time 排名">']
    o.append(txt(10, 22, 'C  prefill 主机 self-time：117.1 ms / 次 forward（cProfile ×3，含约 10–15% 放大）',
                 15, '#111', weight=600))
    o.append(txt(10, 41, '293 个函数 / 35,477 次调用；top10 占 45.7%，175 个 <0.1 ms 的函数合计 2.8%',
                 11, '#666'))
    y = 64
    for i, (k, v) in enumerate(rows[:top], 1):
        ms = v[0] / n * 1000
        o.append(txt(LEFT - 10, y + 14, f'{i}. {short(*k)}', 10.5, '#333', 'end'))
        o.append(bar(LEFT, y, ms * scale, 17, '#2d6cdf'))
        o.append(txt(LEFT + ms * scale + 8, y + 13,
                     f'{ms:.2f} ms  {ms / (total * 1000) * 100:.1f}%  ×{v[2] / n:.0f}',
                     10, '#444'))
        y += 25
    o.append(txt(10, H - 6, 'cProfile 只覆盖 _model_forward（64 token），不含采样、HTTP 和 D2H 等待；'
                            '绝对值和 TTFT 不能相减。', 10.5, '#777'))
    o.append('</svg>')
    return ''.join(o)


def main():
    agg, n = load_profiles()
    total = sum(v[0] for v in agg.values()) / n
    rows = sorted(agg.items(), key=lambda kv: -kv[1][0])
    mb = metrics('preflight-base')
    ms = metrics('system-1')
    arms = load_ab()
    abrows, abdeltas = ab_tables(arms)
    mapped = json.loads((PROF / 'mapped.json').read_text())
    sha = json.loads((PROF / 'sha-repeat.json').read_text())
    unmasked = statistics.median(r['MiB_s'] for r in sha if not r['masked'])
    masked = statistics.median(r['MiB_s'] for r in sha if r['masked'])

    buckets = defaultdict(float)
    bn = defaultdict(int)
    for k, v in rows:
        buckets[bucket(k)] += v[0] / n
        bn[bucket(k)] += 1
    brows = ''.join(
        f'<tr><td>{esc(k)}</td><td class="n">{v * 1000:.1f}</td>'
        f'<td class="n">{v / total * 100:.1f}%</td><td class="n">{bn[k]}</td></tr>'
        for k, v in sorted(buckets.items(), key=lambda kv: -kv[1]))
    toprows = ''.join(
        f'<tr><td class="n">{i}</td><td>{esc(short(*k))}</td>'
        f'<td class="n">{v[0] / n * 1000:.2f}</td><td class="n">{v[0] / n / total * 100:.1f}%</td>'
        f'<td class="n">{v[2] / n:.0f}</td><td><code>{esc(k[0] if k[0] != "~" else "builtin")}:{k[1]}</code></td></tr>'
        for i, (k, v) in enumerate(rows[:12], 1))

    hccl = next(x['llsc'] for x in mapped['libs'] if 'libhccl' in x['path'])
    torch_npu_lse = next(x['lse'] for x in mapped['libs'] if 'libtorch_npu' in x['path'])

    doc = f'''<!doctype html>
<html lang="zh-CN"><head><meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>多级流水线同步 — 鲲鹏 920 / vLLM-Ascend</title>
<style>
:root{{color-scheme:light dark}}
body{{margin:0;background:#fafafa;color:#1b1b1b;font:14px/1.55 -apple-system,BlinkMacSystemFont,"Segoe UI","PingFang SC","Noto Sans CJK SC",sans-serif}}
main{{max-width:1240px;margin:0 auto;padding:28px 20px 64px}}
h1{{font-size:22px;line-height:1.25;margin:0 0 6px;font-weight:600}}
h2{{font-size:17px;margin:30px 0 10px}}
.sub{{color:#666;margin:0 0 20px;max-width:980px}}
figure{{margin:0 0 26px;background:#fff;border:1px solid #e4e4e4;border-radius:10px;padding:14px 10px 8px;overflow-x:auto}}
svg{{display:block;width:100%;min-width:760px;height:auto}}
figcaption{{color:#666;font-size:12px;padding:6px 8px 2px}}
table{{border-collapse:collapse;width:100%;background:#fff;font-size:12.5px;margin:0 0 8px}}
th,td{{border-bottom:1px solid #e6e6e6;padding:7px 9px;text-align:left;vertical-align:top}}
th{{background:#f4f4f4;font-weight:600;white-space:nowrap}}
td.n{{text-align:right;font-variant-numeric:tabular-nums;white-space:nowrap}}
code{{background:#f1f1f1;border-radius:4px;padding:1px 4px;font-size:12px}}
.note{{color:#666;font-size:12px;margin:8px 0 0}}
.ok{{color:#1b6b3f;font-weight:600}}
.warn{{color:#a33;font-weight:600}}
@media (prefers-color-scheme:dark){{
 body{{background:#141414;color:#e8e8e8}} figure,table{{background:#1d1d1d;border-color:#333}}
 th{{background:#252525}} th,td{{border-color:#333}} code{{background:#2a2a2a}} .sub,.note,figcaption{{color:#aaa}}
}}
</style></head><body><main>
<h1>鲲鹏 920 上 vLLM-Ascend 的多级流水线同步</h1>
<p class="sub">Qwen3.5-4B · 单张 910B2 · TP=1 · 64 in / 16 out · batch=1 · <code>--no-async-scheduling</code> ·
<code>cudagraph_mode=FULL_DECODE_ONLY</code>（诊断配置：decode 全图、prefill 逐算子）。数据：2026-12-07 17:11–18:51 UTC
（P0 + preflight + 33 次 A/B trial）；decode 忙闲与 prefill 设备时间沿用 2026-12-04 trace。</p>

<figure>{panel_a(mb)}
<figcaption>A：prefill 六级流水线。设备 33 ms 在 1/4 处就算完，后 80% 时间设备空转、主机仍在逐个下发 1076 个算子；
真正的同步只在 S4 的 sample_tokens 里。</figcaption></figure>

<figure>{panel_b(mb)}
<figcaption>B：decode 单步。两端设备时间相同（9.96 ms），差 5.3 ms 全在主机；主机 1 核打满。</figcaption></figure>

<figure>{panel_c(rows, total, n)}
<figcaption>C：prefill 主机 self-time 排名。贵的是 op 分发、布局转换和 GDN/fla 的 24 次边界调用，不是某个大算子。</figcaption></figure>

<h2>D 主机时间按类别（self-time，n=3）</h2>
<table>
<tr><th>类别</th><th>ms / forward</th><th>占比</th><th>函数条目</th></tr>
{brows}
</table>
<p class="note">“其他（长尾）”是 {bn['其他（长尾）']} 个单个 &lt;0.4 ms 的函数；它们合起来仍占三分之一，说明这不是“优化一两个热点”能解决的形态。</p>

<h2>E 排名前 12 的函数</h2>
<table>
<tr><th>#</th><th>函数</th><th>self ms</th><th>占比</th><th>次数</th><th>位置</th></tr>
{toprows}
</table>

<h2>F 同步点账本</h2>
<table>
<tr><th>级</th><th>同步点</th><th>机制（代码位置）</th><th>实测 / 推算</th><th>证据</th></tr>
<tr><td>L0→L1</td><td>客户端 → APIServer</td><td>HTTP POST + SSE</td><td>TTFT 中位 {mb['ttft_p50']:.1f} ms（含以下所有级）</td><td>已核实</td></tr>
<tr><td>L1→L2</td><td>APIServer → EngineCore</td><td>ZMQ 输入队列；<code>async_scheduling=False</code></td><td>未单独计时；同机 RPC 量级 &lt;1 ms</td><td>推算</td></tr>
<tr><td>L2→L3a</td><td>Core → Worker <code>execute_model</code></td><td><code>v1/engine/core.py:601</code>；worker 只入队后返回 <code>None</code>（<code>model_runner_v1.py:2657</code>）</td><td>每步 1 次 RPC；不阻塞设备</td><td>已核实（代码）</td></tr>
<tr><td>L2→L3b</td><td>Core → Worker <code>sample_tokens</code></td><td><code>v1/engine/core.py:609</code>；每步第二次 RPC</td><td>每步 1 次 RPC</td><td>已核实（代码）</td></tr>
<tr><td>L3→L4</td><td>Worker → ACL/CANN</td><td>异步 enqueue</td><td>prefill {TRACE['launches_pre']} 次 / decode {TRACE['launches_dec']} 次（每步）</td><td>已核实（§7.3）</td></tr>
<tr><td>L4→L5</td><td>ACL → NPU</td><td>decode 走 ACL 图重放；prefill 逐算子</td><td>decode 设备 9.96 ms；prefill 设备 33 ms</td><td>已核实（trace）</td></tr>
<tr><td>L5→L3</td><td>NPU → host 采样</td><td><code>_to_list</code>：pinned 拷贝 + <code>transfer_event.synchronize()</code>（<code>gpu_model_runner.py:7592</code>）</td><td>每步 1 次硬阻塞；把设备尾巴等完</td><td>已核实（代码）</td></tr>
<tr><td>L3→L1</td><td>Worker → APIServer → 客户端</td><td>输出队列 + detokenize + SSE</td><td>未单独计时</td><td>架构</td></tr>
</table>

<h2>G 解释器 A/B（33 次 trial，同窗口轮转配对）</h2>
<p class="note">名词：<strong>首字延迟</strong>＝发请求到收到第一个字的时间；<strong>每字间隔</strong>＝第一个字之后相邻输出字的平均间隔；
<strong>每字主机 CPU</strong>＝服务进程树消耗的 CPU 时间 ÷ 输出字数；<strong>冷启动</strong>＝进程启动到 HTTP 就绪；
<strong>轮</strong>＝一次「跑全部变体」的完整循环，同一轮内各变体的机器状态最接近。</p>
<table>
<tr><th>解释器版本</th><th>试验次数</th><th>首字延迟（ms）</th><th>每字间隔（ms）</th><th>每字主机 CPU（ms）</th><th>占用核数</th><th>冷启动（s）</th></tr>
{abrows}
</table>
<table>
<tr><th>配对差（同一轮相邻启动，取中位数）</th><th>首字延迟变化</th><th>每字间隔变化</th><th>每字主机 CPU 变化</th><th>冷启动变化</th><th>首字更快的轮数</th></tr>
{abdeltas}
</table>
<p class="note"><span class="ok">已核实</span>：33 次 trial 的 <code>correctness_digest</code> 全等（<code>{mb['correctness_digest'][:16]}</code>）；
pgo/tuned 的 TTFT 在 6/6 轮都优于 base（中位 −8.7/−9.2%），TPOT 6/6 轮都优于 base（−3.0/−3.3%）；
pgo 对 tuned 的 12 轮配对中位数 +0.5%（6/12 轮更快），<code>-mtune=tsv110</code> 无额外收益。
同臂内 CV：TTFT 1.5–2.8%、TPOT 0.9–1.2%，所以 −8.7% 约 3–4 倍噪声。
冷启动同时降 18.2%（124.7 → 101.2 s），与导入期全是主机代码相符。</p>
<table>
<tr><th>机制旁证（各臂 rep1 的 3 份 cProfile 聚合，单轮）</th><th>Python 层</th><th>内建/C</th><th>合计</th></tr>
<tr><td>base</td><td class="n">67.5 ms</td><td class="n">56.2 ms</td><td class="n">123.9 ms</td></tr>
<tr><td>pgo</td><td class="n">53.5 ms</td><td class="n">53.1 ms</td><td class="n">106.8 ms</td></tr>
<tr><td>变化</td><td class="n ok">−20.8%</td><td class="n">−5.4%</td><td class="n ok">−13.8%</td></tr>
</table>
<p class="note">Python 层（155 个 <code>.py</code> 帧）降 20.8%，内建/C 帧（84 个）只降 5.4%——后者不随解释器编译方式改变，
5.4% 可视作单轮 profile 的均匀噪声底。收益分散在分发、pytree、triton 启动上：最大单项
<code>_ops.py:501</code> 只省 2.42 ms，前 16 项合计 11.6 ms（占全部节省的 68%）。profile 是单轮、非同窗口，只作机制旁证。</p>
<p class="note"><span class="warn">归因边界</span>：pgo/tuned 走 CPython 的 <code>--enable-optimizations</code>，它一次带上三件事：
<code>-fno-semantic-interposition</code>（编译日志 732 处）、<code>-flto -flto-partition=none</code>、以及
<code>-fprofile-generate/use</code>（287 个 <code>.gcda</code>，训练集是 <code>-m test --pgo</code> 的 43 个模块）。
base 三者都没有（编译日志 0 处）。所以 −8.7% 是这三者<strong>合成</strong>的，本轮没有单独拆 LTO-only / PGO-only。
<code>.text</code> 2.3 → 2.2 MiB、<code>libpython3.12.so</code> 29.3 → 28.8 MiB，与"热冷分离 + 跨文件合并"一致。</p>
<p class="note"><span class="warn">口径限制</span>：本序列固定 <code>FULL_DECODE_ONLY</code>（decode 全图、prefill 逐算子），
这是把主机留在关键路径上的诊断配置，不是线上默认；vLLM v1 默认是 <code>FULL_AND_PIECEWISE</code>。
同一个 64-token 形状，分段图实测 TTFT 115.3 → 72.6 ms（−37%），但六档候选有 3/60 请求输出偏离；
64-token 限定回放（live26）做到 108/108 逐 token 一致、TTFT 75.1 ms，其他形状反而 +6–10 ms。
所以 prefill 进图不是免费基线，仍是未闭合的正确性/形状问题。若在限定回放下重跑，
TTFT 基数约 75 ms、主机仍约 70 ms，预计 PGO 的绝对收益从 −11 ms 降到 −4 到 −7 ms（相对 −6 到 −9%），
结论方向不变但绝对值减半。</p>
<p class="note">SHA-256：{unmasked:.0f} MiB/s（正常）/ {masked:.0f} MiB/s（<code>OPENSSL_armcap=0</code>），硬件路径 ≈ {unmasked / masked:.1f}×。
原子指令：HCCL {hccl} 条 LL/SC；torch_npu {torch_npu_lse} 条 LSE；libpython 0。</p>
<p class="note">pstats 是 cProfile 对一次 64-token prefill <code>_model_forward</code> 的 3 次采样
（117 ms self，被 profiler 放大 10–15%）；service-metrics 是主 8 请求、未开 profiler。
profile 实际加载的是 <code>/data/kp1207/original/vllm_ascend</code>（0.30 树的打点副本），
不是 <code>/vllm-workspace</code> 原树，行号以副本为准。</p>
<h2>H 与 x86 的差距账户：配置项不算贡献</h2>
<table>
<tr><th>对比口径</th><th>鲲鹏首字延迟（ms）</th><th>x86 首字延迟（ms）</th><th>相差（ms）</th><th>相差倍数</th><th>性质</th></tr>
<tr><td>默认配置（<code>FULL_AND_PIECEWISE</code> + 扩展 capture sizes + 异步调度）</td>
<td class="n">72.6</td><td class="n">27.0</td><td class="n">45.6 ms</td><td class="n">2.69×</td><td>配置基线</td></tr>
<tr><td>诊断配置（<code>FULL_DECODE_ONLY</code> + 关异步调度）</td>
<td class="n">127.3</td><td class="n">34.7</td><td class="n">92.6 ms</td><td class="n">3.67×</td><td>人造基线，只为暴露主机</td></tr>
</table>
<p class="note"><span class="warn">两行不可相减</span>：模式、capture sizes、异步调度三个旋钮同时变。
默认配置那行的 45.6 ms 才是目标；诊断配置的 92.6 ms 有一半是自己造出来的差距。</p>
<table>
<tr><th>优化动作</th><th>归类</th><th>在推荐配置下的收益</th><th>依据</th></tr>
<tr><td><code>cudagraph_mode</code> / capture sizes / async</td><td>纯配置项</td><td>−42.7 ms（逐算子 → 分段图）</td><td>已核实，<strong>不计入贡献</strong></td></tr>
<tr><td>CPython <code>--enable-optimizations --with-lto</code></td><td>标准构建选项</td><td>估 4–7 ms（差距的 9–15%）</td><td>eager 口径已核实 −12.2 ms，分段图下按 Python 层占比推算</td></tr>
<tr><td>本课题自己的代码改动</td><td>贡献</td><td><strong>目前 0 ms</strong></td><td>—</td></tr>
</table>
<p class="note">分段图口径下 P1 的推算：主机 ≈ 72.6 − 33（设备）= 39.6 ms，其中 Python 层占 55% ≈ 22 ms，
按 profile 实测的 −20.8% 折算 ≈ −4.6 ms；用 live22 的调用数（18,059 → 13,240，−27%）口径则约 −5 ms。
两种算法一致，取 4–7 ms。</p>
<p class="note">逐算子路径上还剩三个带行号的代码级候选（eager 口径，cProfile self）：
① Triton 启动链 <code>_ops.py:501 __call__</code> 10.34 ms / 105 次 + <code>:354 dispatch</code> 8.29 / 144 +
<code>jit.run</code> 4.44 / 456 + <code>native_specialize_impl</code> 1.97 / 1248；② <code>device_op.py:876 fla_gdn_prefill</code>
每个 GDN 层 13 次 <code>.contiguous()</code>，312 次 / 7.31 ms；③ <code>linear.py:49</code> 152 次 aten <code>linear</code> / 7.62 ms。
三项合计 29.7 ms，全部需要先查上游是否已修，且分段图口径下留存多少未测。</p>
<h2>I 贡献账</h2>
<table>
<tr><th>项目</th><th>归类</th><th>状态</th><th>原始数据</th></tr>
<tr><td>重编解释器：首字延迟 −8.7%、每字间隔 −3.0%、每字主机 CPU −6.0%、冷启动 −18.2%</td>
<td>工程实施（标准编译选项，不算新优化点）</td><td class="ok">已核实，33 次试验</td>
<td><code>isa-ab/results/</code>、<code>isa-decomp/</code></td></tr>
<tr><td><code>-mtune=tsv110</code> 无收益；无专属指令可用；libpython 0 条 LSE/LLSC</td>
<td>负面结论</td><td class="ok">已核实</td><td><code>audit/</code>、G 段</td></tr>
<tr><td>SHA-256 走硬件（1605 vs 317 MiB/s）、HCCL 仍是 LL/SC</td><td>负面结论</td><td class="ok">已核实</td><td><code>sha-repeat.json</code></td></tr>
<tr><td>prefill 主机占 TTFT 的 3/4，1076 次逐算子下发；decode 每步唯一硬同步是 <code>_to_list</code></td>
<td>机理（可指导后续）</td><td class="ok">已核实</td><td>A/B/C/E/F 段</td></tr>
<tr><td>三处代码级候选（Triton 启动链、GDN <code>contiguous</code>、<code>linear</code> 包装）</td>
<td>候选贡献</td><td class="warn">未查重、未改码</td><td>profile top12</td></tr>
</table>
<p class="note">结论：本轮没有产出代码改动，差距收窄全部来自配置项与标准构建选项。真正算贡献的候选还停在“有行号、有耗时、未验证是否上游已修”。</p>
</main></body></html>
'''
    OUT.parent.mkdir(parents=True, exist_ok=True)
    OUT.write_text(doc)
    print('wrote', OUT, len(doc), 'bytes')
    print('profiles', n, 'self ms', round(total * 1000, 1),
          'arms', {k: len(v) for k, v in arms.items()})


if __name__ == '__main__':
    main()
