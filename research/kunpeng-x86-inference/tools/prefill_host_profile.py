"""Attribute host time inside prefill and decode steps to Python-level ops.

The trace has one Python pid holding nested ``X`` events (aten::*, aclnn*, the
torch.compile scope ``npu_fx_compiler inference`` ...).  Inclusive durations
double count parents, so this script rebuilds the nesting with a stack and
reports *self* time per event name for

  * prefill steps  - the 7 windows that contain ~1076 kernel launches each
  * decode steps   - the 112 windows that contain 28

Usage:
    python3 tools/prefill_host_profile.py
Output:
    evidence/live-20261204/prefill-host-selftime.csv
"""
import collections
import csv
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import timeline_report as T  # noqa: E402

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / 'evidence' / 'live-20261204' / 'prefill-host-selftime.csv'


def self_times(events, a, b, py_pid):
    """Return Counter[(phase, name)] -> [self_us, inclusive_us, count]."""
    rows = []
    for r in events:
        if r['ph'] != 'X' or r['pid'] != py_pid:
            continue
        try:
            ts = float(r['ts'])
        except ValueError:
            continue
        if not (a <= ts < b):
            continue
        rows.append((ts, float(r['dur'] or 0), r['name'], r['pid'], r['cat']))
    # wider events first at identical timestamps so parents open before children
    rows.sort(key=lambda x: (x[0], -x[1]))
    acc = collections.defaultdict(lambda: [0.0, 0.0, 0])
    children = collections.defaultdict(list)
    stack = []
    for i, (ts, dur, name, pid, cat) in enumerate(rows):
        while stack and rows[stack[-1]][0] + rows[stack[-1]][1] <= ts + 1e-9:
            stack.pop()
        if stack:
            children[stack[-1]].append(i)
        stack.append(i)
    for i, (ts, dur, name, pid, cat) in enumerate(rows):
        child = sum(rows[j][1] for j in children[i])
        key = (name, pid, cat)
        acc[key][0] += max(0.0, dur - child)
        acc[key][1] += dur
        acc[key][2] += 1
    return acc


def main():
    out = []
    for host in ('arm', 'x86'):
        events = T.load_events(host)
        d = T.analyse(host, events)
        rep = d['rep']
        pre = [i for i, s in enumerate(d['steps']) if s['launches'] > 28]
        dec = [i for i, s in enumerate(d['steps']) if s['launches'] <= 28]
        print(host, 'prefill steps', pre, 'decode steps', len(dec))
        totals = {}
        for kind, idx in (('prefill', pre), ('decode', dec)):
            acc = collections.defaultdict(lambda: [0.0, 0.0, 0])
            windows = 0
            for i in idx:
                a, b = rep[i], rep[i + 1]
                windows += 1
                for k, v in self_times(events, a, b, d['py']).items():
                    acc[k][0] += v[0]
                    acc[k][1] += v[1]
                    acc[k][2] += v[2]
            rest = sorted(acc.items(), key=lambda kv: -kv[1][0])[:40]
            total_self = sum(v[0] for v in acc.values()) / windows
            total_inc = sum(v[1] for _, v in acc.items()) / windows
            totals[kind] = (windows, total_self, total_inc)
            print(f'  {kind}: {windows} windows, self {total_self/1000:.1f} ms/step, '
                  f'inclusive sum {total_inc/1000:.1f} ms/step')
            for (name, pid, cat), (s, inc, n) in rest:
                out.append({
                    'host': host, 'phase': kind, 'name': name,
                    'self_ms_per_step': round(s / windows / 1000, 3),
                    'inclusive_ms_per_step': round(inc / windows / 1000, 3),
                    'count_per_step': round(n / windows, 1),
                })
    with OUT.open('w', newline='') as f:
        w = csv.DictWriter(f, fieldnames=list(out[0]))
        w.writeheader()
        w.writerows(out)
    print('wrote', OUT)


if __name__ == '__main__':
    main()
