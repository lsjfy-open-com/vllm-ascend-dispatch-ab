#!/usr/bin/env python3
"""Import a completed service run or report one registered, paired experiment."""
import argparse
import collections
import hashlib
import json
import math
from pathlib import Path
import random
import re
import statistics
import sys


DESIGN = ('experiment', 'workload', 'comparison', 'config_id', 'block', 'order_index', 'variant')
SAMPLES = ('ttft_ms', 'tpot_ms', 'itl_ms', 'call_ms')


def check(ok, message):
    if not ok:
        raise ValueError(message)


def number(value, name, *, positive=False):
    check(type(value) in (int, float) and math.isfinite(value) and
          (value > 0 if positive else value >= 0), f'invalid {name}')


def integer(value, name, minimum=1):
    check(type(value) is int and value >= minimum, f'invalid {name}')


def validate(row):
    check(isinstance(row, dict) and row.get('schema_version') == 1, 'schema_version must be 1')
    for name in ('trial_id', 'experiment', 'workload', 'config_id', 'host_id', 'accelerator_id'):
        check(isinstance(row[name], str) and row[name].strip(), f'missing {name}')
    for field in ('config_id', 'correctness_digest'):
        check(isinstance(row[field], str) and re.fullmatch(r'[0-9a-f]{64}', row[field]), f'expected SHA256 {field}')
    check(row['comparison'] in ('same_host_ab', 'cross_host', 'four_cell'), 'invalid comparison')
    if row['comparison'] == 'four_cell':
        check(row.get('execution') == 'parallel', 'four_cell requires simultaneous cross-host pair per version')
        check(row.get('block_kind', 'effect') in ('effect', 'aa'), 'invalid block_kind')
        check(isinstance(row.get('code_id'), str) and re.fullmatch(r'[0-9a-f]{64}', row['code_id']),
              'four_cell requires SHA256 source or configuration change ID')
    check(row['variant'] in ('A', 'B'), 'invalid variant')
    check(row.get('execution', 'serial') in ('serial', 'parallel'), 'invalid execution')
    if row.get('execution') == 'parallel':
        check(row.get('pair_token') and row['comparison'] in ('cross_host', 'four_cell'), 'parallel requires matched cross-host pair_token')
    integer(row['block'], 'block', minimum=0)
    integer(row['order_index'], 'order_index')
    check(row['order_index'] <= 2, 'order_index must be 1 or 2')
    check(row['arch'] in ('aarch64', 'x86_64'), 'invalid arch')
    check(row['cache'] in ('off', 'cold', 'warm'), 'invalid cache')
    check(row['profile'] in ('none', 'torch-npu', 'msprof'), 'invalid profile')
    if row['profile'] != 'none':
        check(row.get('trace_verified') is True, 'profile run requires verified raw and exported trace files')
    number(row['elapsed_s'], 'elapsed_s', positive=True)
    if row.get('ready_s') is not None:
        number(row['ready_s'], 'ready_s', positive=True)
    if row.get('cpu_s') is not None:
        number(row['cpu_s'], 'cpu_s')
        check(row.get('cpu_scope') in ('server_process_tree', 'process', 'thread'), 'invalid cpu_scope')
    check(row['kind'] in ('service', 'host'), 'invalid kind')
    for name in SAMPLES:
        values = row.get(name, [])
        check(isinstance(values, list), f'{name} must be a list of raw observations')
        for value in values:
            number(value, name)
    if row['kind'] == 'host':
        check(bool(row.get('call_ms')), 'host run requires per-operation call_ms')
        check(row['accelerator_id'] == 'none' and row['profile'] == 'none', 'host run must be CPU-only')
    else:
        check(isinstance(row.get('workload_digest'), str) and re.fullmatch(r'[0-9a-f]{64}', row['workload_digest']),
              'service requires SHA256 workload_digest')
        integer(row['output_tokens'], 'output_tokens')
        integer(row['request_count'], 'request_count')
        check(row['accelerator_id'] != 'none', 'service run requires exact NPU model / quantity')
        check(len(row['ttft_ms']) == row['request_count'], 'one TTFT sample per completed request required')
        check(row['output_tokens'] >= row['request_count'], 'each measured request must yield a token')
        check(len(row.get('tpot_ms', [])) <= row['request_count'], 'too many TPOT samples')
        check(len(row.get('itl_ms', [])) <= row['output_tokens'] - row['request_count'], 'too many ITL samples')
        check(row.get('itl_scope') in ('adjacent_single_token_chunks', 'token_timestamps', 'unavailable'), 'declare itl_scope')
        check(row['itl_scope'] != 'unavailable' or not row.get('itl_ms'), 'unavailable ITL includes samples')
    return row


def read_object(path):
    result = json.loads(path.read_text())
    check(isinstance(result, dict), f'expected JSON object in {path}')
    return result


def digest(value):
    return hashlib.sha256(json.dumps(value, sort_keys=True, separators=(',', ':')).encode()).hexdigest()


def check_requests(directory, met):
    with (directory / 'requests.jsonl').open() as source:
        requests = [json.loads(line) for line in source if line.strip()]
    check(len(requests) == met['request_count'] and requests, 'requests.jsonl count mismatch')
    check([r['request_index'] for r in requests] == list(range(len(requests))), 'request order mismatch')
    ids = [r['token_ids'] for r in requests]
    check(sum(map(len, ids)) == met['output_tokens'] and digest(ids) == met['correctness_digest'],
          'output token count or digest differs from raw requests')
    check(digest([met['workload'], [r['input_ids'] for r in requests]]) == met['workload_digest'],
          'workload digest differs from raw input IDs')
    for field in ('ttft_ms', 'tpot_ms'):
        check([r[field] for r in requests if r[field] is not None] == met[field], f'raw {field} mismatch')
    check([v for r in requests for v in r['itl_ms']] == met['itl_ms'], 'raw ITL mismatch')


def check_profile_export(directory):
    inventory = read_object(directory / 'trace-inventory.json')
    trace = (directory / 'trace').resolve()

    def artifact(name):
        path = (trace / name).resolve()
        check(trace in path.parents, 'trace path outside collected archive')
        return path

    check(type(inventory.get('raw_files')) is int and inventory['raw_files'] > 0, 'missing raw trace data')
    check(inventory.get('raw_examples'), 'missing raw trace examples')
    for name in inventory['raw_examples']:
        path = artifact(name)
        check(path.is_file() and path.stat().st_size > 0, f'missing raw trace file {name}')

    for name in inventory.get('exported_databases', []):
        path = artifact(name)
        standard = re.fullmatch(r'(?:msprof_[0-9_-]+|ascend_pytorch_profiler_[0-9]+)\.db', path.name)
        analysis = path.name == 'analysis.db' and path.parent.name == 'ASCEND_PROFILER_OUTPUT'
        if (standard or analysis) and path.is_file():
            with path.open('rb') as handle:
                if handle.read(16) == b'SQLite format 3\0':
                    return
    for name in inventory.get('exported_timelines', []):
        path = artifact(name)
        if not path.is_file() or not (path.name == 'trace_view.json' or re.fullmatch(r'msprof_.*\.json', path.name)):
            continue
        try:
            with path.open(encoding='utf-8') as handle:
                data = json.load(handle)
        except (UnicodeDecodeError, json.JSONDecodeError):
            continue
        events = data.get('traceEvents') if isinstance(data, dict) else data
        if isinstance(events, list) and events:
            return
    raise ValueError('no valid exported timeline JSON or recognized SQLite profiler database')


def import_service(args):
    directory = args.run_dir
    m = read_object(directory / 'manifest.json')
    check(m['exit_code'] == 0 and m['status'] == 'ok' and m['lane'] == 'npu', 'run must be a successful NPU trial')
    check(not m.get('loopback_test'), 'loopback test cannot enter a hardware comparison')
    d = read_object(args.design)
    met = read_object(directory / 'service-metrics.json')
    check_requests(directory, met)
    row = {k: d[k] for k in DESIGN}
    row.update({k: met[k] for k in ('elapsed_s', 'output_tokens', 'ttft_ms', 'correctness_digest', 'itl_scope')})
    for key in ('ready_s', 'cpu_s', 'cpu_scope', 'tpot_ms', 'itl_ms', 'workload_digest'):
        if key in met:
            row[key] = met[key]
    row.update({k: m[k] for k in ('arch', 'profile', 'cache')})
    row.update(schema_version=1, kind='service', accelerator_id=d['accelerator_id'],
               request_count=met.get('request_count', len(met['ttft_ms'])),
               host_id=d.get('host_id', m['hostname']), source_dir=str(directory.resolve()),
               trial_id=f"{m['hostname']}/{m['trial']}/{m['started_utc']}")
    row['execution'] = d.get('execution', 'serial')
    if row['comparison'] == 'four_cell':
        row['code_id'] = d['code_id']
        row['block_kind'] = d.get('block_kind', 'effect')
    if m.get('pair_token'):
        row['pair_token'] = m['pair_token']
        if row['comparison'] in ('cross_host', 'four_cell'):
            check(row['execution'] == 'parallel', 'paired runner launches concurrently; set execution=parallel')
    if row['profile'] != 'none':
        check_profile_export(directory)
        row['trace_verified'] = True
    validate(row)
    line = json.dumps(row, ensure_ascii=False, allow_nan=False) + '\n'
    if args.append:
        with args.append.open('a', encoding='utf-8') as out:
            out.write(line)
    else:
        sys.stdout.write(line)


def read_rows(paths):
    rows = []
    ids = set()
    for path in paths:
        with path.open(encoding='utf-8') as source:
            for i, line in enumerate(source, 1):
                if not line.strip():
                    continue
                try:
                    row = validate(json.loads(line))
                    check(row['trial_id'] not in ids, f"duplicate trial_id {row['trial_id']}")
                except (KeyError, TypeError, ValueError) as exc:
                    raise ValueError(f'{path}:{i}: {exc}') from exc
                ids.add(row['trial_id'])
                rows.append(row)
    check(rows, 'no measured trials')
    return rows


def quantile(values, q):
    ordered = sorted(values)
    return ordered[max(0, math.ceil(q * len(ordered)) - 1)]


def metrics(row):
    result = {'wall_s': row['elapsed_s']}
    if row.get('ready_s') is not None:
        result['ready_s'] = row['ready_s']
    if row['kind'] == 'service':
        result['output_tok/s'] = row['output_tokens'] / row['elapsed_s']
    if row.get('cpu_s') is not None:
        units = row['output_tokens'] if row['kind'] == 'service' else len(row['call_ms'])
        key = 'CPU_s/1k_tok' if row['kind'] == 'service' else 'CPU_s/1k_calls'
        result[key] = row['cpu_s'] * 1000 / units
    for field in SAMPLES:
        data = row.get(field, [])
        for p, n in ((50, 1), (95, 20), (99, 100)):
            if len(data) >= n:
                result[f'{field}_p{p}'] = quantile(data, p / 100)
    return result


def compare_layout(rows):
    check(all(r['comparison'] != 'four_cell' for r in rows), 'use tools/gap.py for four_cell designs')
    for key in ('experiment', 'workload', 'comparison', 'config_id', 'kind', 'accelerator_id',
                'cache', 'profile', 'workload_digest', 'itl_scope'):
        check(len({r.get(key) for r in rows}) == 1, f'{key} differs; supply one matched experiment per report')
    check(len({r.get('cpu_scope') for r in rows if r.get('cpu_s') is not None}) <= 1, 'mixed CPU accounting scopes')
    hosts = {}
    blocks = collections.defaultdict(list)
    for r in rows:
        identity = (r['arch'], r['host_id'])
        check(hosts.setdefault(r['variant'], identity) == identity, 'variant changed host or architecture')
        blocks[r['block']].append(r)
    if len(hosts) == 2:
        if rows[0]['comparison'] == 'same_host_ab':
            check(hosts['A'] == hosts['B'], 'same-host A/B requires identical host identity')
        else:
            check(hosts['A'][0] != hosts['B'][0], 'cross-host ISA comparison requires x86_64 and aarch64')
    ordered = []
    for i, pair in sorted(blocks.items()):
        check(sorted(r['order_index'] for r in pair) == [1, 2], f'block {i} incomplete or repeated')
        a, b = sorted(pair, key=lambda r: r['order_index'])
        for key in ('correctness_digest', 'output_tokens', 'request_count'):
            check(a.get(key) == b.get(key), f'block {i} mismatched {key}')
        order = a['variant'] + b['variant']
        check(a.get('execution', 'serial') == b.get('execution', 'serial'), f'block {i} execution differs')
        if a.get('execution') == 'parallel':
            check(a.get('pair_token') == b.get('pair_token') and order in ('AB', 'BA'), f'block {i} parallel pair mismatch')
            order = 'PAR' if a['variant'] == 'A' else 'PAR_REV'
        if a['kind'] == 'host':
            check(len(a['call_ms']) == len(b['call_ms']), f'block {i} operation count differs')
        ordered.append((order, a, b))
    return ordered


def ci_by_order(values):
    rng = random.Random(52711)
    dist = []
    for _ in range(2000):
        sample = []
        for order in ('AB', 'BA', 'PAR'):
            sample.extend(rng.choices(values[order], k=len(values[order])))
        dist.append(statistics.median(sample))
    return quantile(dist, .025), quantile(dist, .975)


def effect(v):
    return 100 * math.expm1(v)


def report(rows):
    blocks = compare_layout(rows)
    first = rows[0]
    counts = collections.Counter('PAR' if order == 'PAR_REV' else order for order, _, _ in blocks)
    check(not (counts['PAR'] and (counts['AB'] or counts['BA'])), 'use separate reports for serial and parallel effects')
    lines = [f"# {first['experiment']} · {first['workload']}", '',
             f"{first['comparison']}，{first['accelerator_id']}，cache={first['cache']}，profile={first['profile']}。",
             '输入与运行参数依赖共同配置指纹核对。所有配对通过输出摘要与工作量一致性检查。', '',
             '独立配对数 ' + '，'.join(f'{key} {counts[key]}' for key in ('AA', 'BB', 'AB', 'BA', 'PAR')) + '。', '']
    for v in ('A', 'B'):
        items = [r for r in rows if r['variant'] == v]
        if not items:
            continue
        lines.append(f"- {v} = {items[0]['host_id']} ({items[0]['arch']})，{len(items)} 次运行。")
        for key in SAMPLES:
            if any(key in r for r in items):
                total = sum(len(r.get(key, [])) for r in items)
                lengths = [len(r.get(key, [])) for r in items]
                lines.append(f'  - {key} 原始样本 {total}，每轮 {min(lengths)}–{max(lengths)}。')
        if first['kind'] == 'service':
            possible = sum(r['output_tokens'] - r['request_count'] for r in items)
            seen = sum(len(r.get('itl_ms', [])) for r in items)
            lines.append(f"  - ITL 可观测区间 {seen}/{possible}，采样方式 {first['itl_scope']}。")
    if any(r.get('cpu_s') is None for r in rows):
        lines.extend(['', '部分或全部正式窗口缺 CPU 计量；其 CPU 成本不能由墙钟补算。'])
    lines.extend(['', '耗时和 CPU 的负变化表示减少，吞吐的正变化表示提升。B/A 由各独立配对的对数比中位数换算。', ''])
    by_trial = {r['trial_id']: metrics(r) for r in rows}
    keys = sorted({k for data in by_trial.values() for k in data})
    cross = first['comparison'] == 'cross_host'
    for key in keys:
        ratios = collections.defaultdict(list)
        raw = collections.defaultdict(list)
        for order, a, b in blocks:
            x = by_trial[a['trial_id']].get(key)
            y = by_trial[b['trial_id']].get(key)
            if x is None or y is None or min(x, y) <= 0:
                continue
            if order in ('BA', 'PAR_REV'):
                x, y = y, x
            if order == 'PAR_REV':
                order = 'PAR'
            ratios[order].append(math.log(y / x))
            if order in ('AB', 'BA', 'PAR'):
                raw['A'].append(x)
                raw['B'].append(y)
        changes = ratios['AB'] + ratios['BA'] + ratios['PAR']
        if not changes:
            lines.append(f'- {key} 无完整有效 A/B 对。')
            continue
        middle = statistics.median(changes)
        label = (f"- {key}　A {statistics.median(raw['A']):.5g}，B {statistics.median(raw['B']):.5g}，"
                 f'配对 B/A {effect(middle):+.2f}%（{len(changes)} 对）。')
        balanced = (len(ratios['AB']) == len(ratios['BA']) and len(ratios['AB']) >= 3) or len(ratios['PAR']) >= 6
        enough = (balanced and
                  len(ratios['AA']) >= 2 and (not cross or len(ratios['BB']) >= 2) and
                  sum(map(len, ratios.values())) == len(blocks))
        if not enough:
            lines.append(label + ' 顺序、重复数或有效样本不足，仅描述。')
            continue
        low, high = ci_by_order(ratios)
        noise = max(abs(v) for v in ratios['AA'] + ratios['BB'])
        exceeds = low > noise or high < -noise
        verdict = '区间超出实测重复噪声。' if exceeds else '区间与零或实测重复噪声相交。'
        lines.append(label + f' 配对重采样 95% 区间 [{effect(low):+.2f}%, {effect(high):+.2f}%]，'
                     f'重复噪声上界 {effect(noise):.2f}%（对数尺度）。' + verdict)
    lines.append('')
    if first['profile'] == 'none':
        lines.append('本组没有时间线证据。延迟差不能定位到 Host、DMA 或 NPU。')
    else:
        lines.append('本组为带探针运行。逐 rank 对齐 Host 提交、拷贝和设备活动后再判断关键路径。')
    if first['kind'] == 'service' and any(len(r.get('itl_ms', [])) < 100 for r in rows):
        lines.append('部分或全部运行不足 100 个原始 ITL 样本，这些运行不估计 ITL p99。')
    return '\n'.join(lines) + '\n'


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    commands = parser.add_subparsers(dest='action', required=True)
    imp = commands.add_parser('import-service')
    imp.add_argument('run_dir', type=Path)
    imp.add_argument('--design', type=Path, required=True)
    imp.add_argument('--append', type=Path)
    rep = commands.add_parser('report')
    rep.add_argument('inputs', type=Path, nargs='+')
    rep.add_argument('--output', type=Path)
    args = parser.parse_args()
    try:
        if args.action == 'import-service':
            import_service(args)
        else:
            result = report(read_rows(args.inputs))
            if args.output:
                args.output.write_text(result, encoding='utf-8')
            else:
                sys.stdout.write(result)
    except (KeyError, OSError, ValueError, TypeError) as exc:
        parser.exit(2, f'analysis failed: {exc}\n')


if __name__ == '__main__':
    main()
