#!/usr/bin/env python3
"""Measure an optimization's change to the Arm/x86 gap using four matched cells per block."""
import argparse
import collections
import math
from pathlib import Path
import statistics
import sys

from analyze import check, ci_by_order, metrics, read_rows


def four_blocks(rows):
    check(all(r['comparison'] == 'four_cell' for r in rows), 'four_cell design required')
    common = ('experiment', 'workload', 'config_id', 'kind', 'accelerator_id', 'profile', 'cache',
              'workload_digest', 'itl_scope')
    for field in common:
        check(len({r.get(field) for r in rows}) == 1, f'mismatched {field}')
    scopes = {r.get('cpu_scope') for r in rows if r.get('cpu_s') is not None}
    check(len(scopes) <= 1, 'mixed CPU scopes')
    groups = collections.defaultdict(list)
    for row in rows:
        groups[row['block']].append(row)
    host_ids, code_ids = {}, {}
    tokens = set()
    ordered = []
    for n, group in sorted(groups.items()):
        cells = {(r['variant'], r['arch']): r for r in group}
        check(len(group) == len(cells) == 4, f'block {n} requires one trial in each of four cells')
        kind = group[0].get('block_kind', 'effect')
        for field in ('block_kind', 'correctness_digest', 'output_tokens', 'request_count'):
            check(len({r.get(field) for r in group}) == 1, f'block {n} differs in {field}')
        if group[0]['kind'] == 'host':
            check(len({len(r['call_ms']) for r in group}) == 1, f'block {n} operation count differs')
        for variant in ('A', 'B'):
            arm, x86 = (cells[variant, arch] for arch in ('aarch64', 'x86_64'))
            token = arm.get('pair_token')
            check(token and token == x86.get('pair_token') and token not in tokens,
                  f'block {n} {variant} requires a unique paired launcher token')
            tokens.add(token)
            for field in ('code_id', 'order_index'):
                check(arm[field] == x86[field], f'block {n} {variant} mismatch in {field}')
            label = 'A' if kind == 'aa' else variant
            check(code_ids.setdefault(label, arm['code_id']) == arm['code_id'], f'block {n} changed {label} implementation')
            for r in (arm, x86):
                check(host_ids.setdefault(r['arch'], r['host_id']) == r['host_id'], f'block {n} changed physical host')
        a, b = cells['A', 'aarch64'], cells['B', 'aarch64']
        check(a['order_index'] != b['order_index'], f'block {n} has ambiguous A/B order')
        check((a['code_id'] == b['code_id']) == (kind == 'aa'), f'block {n} code IDs disagree with block_kind')
        order = 'AA' if kind == 'aa' else ('AB' if a['order_index'] == 1 else 'BA')
        ordered.append((order, [metrics(cells[v, arch]) for v in ('A', 'B') for arch in ('aarch64', 'x86_64')]))
    return ordered


def summarize(rows):
    blocks = four_blocks(rows)
    counts = collections.Counter(order for order, _ in blocks)
    all_metrics = sorted({m for _, cells in blocks for cell in cells for m in cell})
    lines = [f"# 四格对照 · {rows[0]['experiment']} · {rows[0]['workload']}", '',
             f"同机重复对照块 {counts['AA']}，原版先行 {counts['AB']}，候选先行 {counts['BA']}。",
             '每个 R 为同版本鲲鹏数值 / x86 数值，R=1 表示两端相等。B/A 为该平台自己的候选相对原版变化。', '']
    for v in ('A', 'B'):
        for arch in ('aarch64', 'x86_64'):
            selected = [r for r in rows if r['variant'] == v and r['arch'] == arch and r.get('block_kind') != 'aa']
            if not selected:
                continue
            fields = ['call_ms'] if rows[0]['kind'] == 'host' else ['ttft_ms', 'tpot_ms', 'itl_ms']
            desc = '，'.join(f"{field} n={sum(len(r.get(field, [])) for r in selected)}" for field in fields)
            if rows[0]['kind'] == 'service':
                desc += f"（可观测 ITL 总上限 {sum(r['output_tokens'] - r['request_count'] for r in selected)}）"
            lines.append(f"- {v} {arch} · {selected[0]['host_id']} · {desc}")
    lines.append('')
    for metric in all_metrics:
        raw, scores = [], collections.defaultdict(list)
        for order, cells in blocks:
            values = [c.get(metric) for c in cells]
            if any(v is None or v <= 0 for v in values):
                continue
            arm_a, x86_a, arm_b, x86_b = values
            ra, rb = arm_a/x86_a, arm_b/x86_b
            scores[order].append(abs(math.log(rb)) - abs(math.log(ra)))
            if order != 'AA':
                raw.append([*values, arm_b/arm_a, x86_b/x86_a, ra, rb, rb/ra])
        if not raw:
            lines.append(f'- {metric} 暂无有效候选四格。')
            continue
        aa, xa, ab, xb, arm, x86, old, new, interaction = [statistics.median(col) for col in zip(*raw)]
        lines.append(f'- {metric}（{len(raw)} 个完整候选四格）　鲲鹏 A {aa:.5g} → B {ab:.5g}（B/A {arm:.4f}），'
                     f'x86 A {xa:.5g} → B {xb:.5g}（B/A {x86:.4f}）。R_old {old:.4f}，R_new {new:.4f}，'
                     f'R_new/R_old {interaction:.4f}。')
        score = statistics.median(scores['AB'] + scores['BA'])
        enough = (len(scores['AB']) == len(scores['BA']) and len(scores['AB']) >= 3 and len(scores['AA']) >= 2
                  and sum(len(vals) for vals in scores.values()) == len(blocks))
        if not enough:
            lines.append(f'  平价距离对数变化 {score:+.5f}，负值表示趋近；重复、顺序或有效样本不足，仅描述。')
            continue
        low, high = ci_by_order(scores)
        noise = max(abs(value) for value in scores['AA'])
        verdict = '差距缩小' if high < -noise else ('差距扩大' if low > noise else '差距变化未超出噪声')
        lines.append(f'  {verdict}。平价距离对数变化 {score:+.5f}，95% 配对区间 [{low:+.5f}, {high:+.5f}]，'
                     f'A/A 实测噪声上界 {noise:.5f}。')
    lines.extend(['', '原始数值和各比值分别对独立块取中位数。趋近平价也可由较快一端退化造成，须与两端自己的绝对值和 B/A 同读。',
                  '主机及器件各阶段的因果贡献仍需对应的分阶段计量和带 correlation 的时间线。'])
    return '\n'.join(lines) + '\n'


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('inputs', nargs='+', type=Path)
    p.add_argument('--output', type=Path)
    args = p.parse_args()
    try:
        text = summarize(read_rows(args.inputs))
        if args.output:
            args.output.write_text(text, encoding='utf-8')
        else:
            sys.stdout.write(text)
    except (ValueError, OSError, KeyError, TypeError) as exc:
        p.exit(2, f'gap analysis failed: {exc}\n')


if __name__ == '__main__':
    main()
