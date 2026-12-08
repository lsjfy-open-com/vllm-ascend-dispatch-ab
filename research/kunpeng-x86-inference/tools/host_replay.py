#!/usr/bin/env python3
"""Run the existing count-only host mock, or compare matched Arm/x86 report files."""
import argparse
import csv
import hashlib
import json
import math
import os
from pathlib import Path
import statistics
import subprocess
import sys
import tempfile


FIELDS = ('op', 'layers', 'batch', 'spec')


def require(condition, message):
    if not condition:
        raise ValueError(message)


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def read_json(path):
    return json.loads(path.read_text(encoding='utf-8'))


def run(args):
    require(sys.version_info >= (3, 10), 'run requires Python 3.10+')
    require(args.rounds > 0 and args.loops > 0, 'rounds and loops must be positive')
    root = args.mock_dir.resolve()
    manifest = read_json(root / 'source/SOURCES.json')
    require(manifest['head_commit'] == args.commit, 'source manifest does not match --commit')
    require(not args.output.exists(), 'use a new output filename for each independent process')
    hashes = {p.name: digest(p) for p in sorted(root.glob('*.py'))}
    expected = {entry['local']: entry['sha256'] for entry in manifest['files']}
    with tempfile.TemporaryDirectory() as work:
        command = [sys.executable, str(root / 'run_ab.py'), '--matrix', args.matrix,
                   '--rounds', str(args.rounds), '--loops', str(args.loops), '--seed', '920',
                   '--variants', 'A,B,B+', '--output', work]
        if args.cpu is not None:
            command.extend(['--cpu', str(args.cpu)])
        env = dict(os.environ, PYTHONDONTWRITEBYTECODE='1', PYTHONHASHSEED='0')
        env.pop('PYTHONOPTIMIZE', None)  # The reference checks equivalence with assert.
        subprocess.run(command, cwd=root, env=env, check=True, stdout=sys.stderr)
        reports = list(Path(work).glob('ab_*.json'))
        require(len(reports) == 1, 'expected one report from the reference runner')
        report = read_json(reports[0])
    require(report['source']['files'] == expected, 'reported source fingerprints changed')
    require(report.get('mock', {}).get('mode', 'count-only') == 'count-only', 'count-only required')
    report['host_replay'] = {'harness_sha256': hashes, 'pythonhashseed': '0'}
    encoded = (json.dumps(report, ensure_ascii=False, indent=2) + '\n').encode('utf-8')
    args.output.parent.mkdir(parents=True, exist_ok=True)
    # Use a link for atomic no-clobber publication, including concurrent invocations.
    with tempfile.NamedTemporaryFile(dir=args.output.parent) as tmp:
        tmp.write(encoded)
        tmp.flush()
        os.link(tmp.name, args.output)
    print(args.output)


def fixtures(report, arch):
    env = report['env']
    require(env['machine'] == arch and env['platform'].startswith('Linux'), f'expected Linux {arch}')
    require(report['dev_mode'] is False, 'development-mode report')
    require(len(report['cpus']) == 1, 'select a single CPU per report')
    cpu = report['cpus'][0]
    require(env['affinity'] == [cpu['cpu']], 'the process was not pinned to the reported CPU')
    require(report['correctness']['equivalence_checks'] > 0 and report['correctness']['fallback_checks'] > 0,
            'missing reference equivalence/fallback checks')
    require(report.get('mock', {}).get('mode', 'count-only') == 'count-only', 'count-only required')
    result = {tuple(f[k] for k in FIELDS): f for f in cpu['fixtures']}
    require(result and len(result) == len(cpu['fixtures']), 'missing or duplicate fixture')
    return result


def compare(args):
    arm, x86 = (read_json(p) for p in (args.arm, args.x86))
    left, right = fixtures(arm, 'aarch64'), fixtures(x86, 'x86_64')
    for key in ('source', 'params', 'correctness', 'host_replay'):
        require(arm.get(key) == x86.get(key), f'mismatch in {key}')
    for key in ('python', 'implementation'):
        require(arm['env'][key] == x86['env'][key], f'mismatch in {key}')
    require(left.keys() == right.keys(), 'fixture sets differ')
    rows = []
    for identity in sorted(left):
        af, xf = left[identity], right[identity]
        for name in ('tasks', 'captured_fields', 'trace_len', 'equivalence_checks', 'crossings'):
            require(af[name] == xf[name], f'{identity}: different {name}')
        require(af['median_us'].keys() == xf['median_us'].keys(), f'{identity}: different stages')
        for stage in af['median_us']:
            values = []
            for f in (af, xf):
                value = f['median_us'][stage]
                require(math.isfinite(value) and value > 0, 'invalid timing')
                if 'raw_us' in f:
                    raw = f['raw_us'][stage]
                    require(len(raw) == arm['params']['rounds'], 'incomplete round data')
                    require(abs(statistics.median(raw) - value) <= 0.000501, 'median disagrees with rounds')
                values.append(value)
            a, x = values
            rows.append((*identity, stage, a, x, round(a / x, 5), round(a - x, 3)))
    print(f"count-only · source {arm['source']['head_commit']} · Python {arm['env']['python']} · "
          f"{len(left)} fixtures · host wall time per step", file=sys.stderr)
    if not arm.get('host_replay'):
        print('Historical reports have upstream file hashes; benchmark harness hashes were not recorded.', file=sys.stderr)
    writer = csv.writer(sys.stdout, lineterminator='\n')
    writer.writerow((*FIELDS, 'stage', 'arm_median_us', 'x86_median_us', 'arm_over_x86', 'arm_minus_x86_us'))
    writer.writerows(rows)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    sub = parser.add_subparsers(dest='action', required=True)
    runner = sub.add_parser('run', help='run in a fresh process and record source/fixture provenance')
    runner.add_argument('--mock-dir', required=True, type=Path)
    runner.add_argument('--commit', required=True, help='full upstream commit recorded in source/SOURCES.json')
    runner.add_argument('--output', required=True, type=Path)
    runner.add_argument('--cpu', type=int)
    runner.add_argument('--matrix', choices=('default', 'full'), default='full')
    runner.add_argument('--rounds', type=int, default=15)
    runner.add_argument('--loops', type=int, default=200)
    comparator = sub.add_parser('compare', help='emit CSV for all matched stages and fixtures')
    comparator.add_argument('arm', type=Path)
    comparator.add_argument('x86', type=Path)
    args = parser.parse_args()
    try:
        (run if args.action == 'run' else compare)(args)
    except (OSError, ValueError, KeyError, TypeError, subprocess.CalledProcessError) as error:
        parser.exit(1, f'host_replay: {error}\n')


if __name__ == '__main__':
    main()
