"""Turn the live05 torch-npu trace into a per-step device/host occupancy account.

The trace_view.json files are single-line JSON arrays of ~700k events, so they are
streamed with raw_decode instead of json.load. Per decode step (bounded by the
aclmdlRIExecuteAsync calls) the script reports:

  step        wall time between two graph replays
  dev_busy    union of device task records on the compute/copy streams
  dev_idle    step - dev_busy, split by what the host was doing at the same time
  idle_host   device idle while the engine thread runs aten/CPU ops
  idle_aclnn  device idle while the ACL launch thread is busy
  idle_both   device idle while neither is busy (true bubble)

Usage:
    python3 tools/timeline_report.py --hosts arm x86
    python3 tools/timeline_report.py --figure docs/timeline.html

Outputs: evidence/live-20261204/timeline-steps.csv, optional HTML figure.
"""
import argparse
import bisect
import csv
import json
import statistics as st
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
CACHE = Path('/private/var/folders/r0/rm6m5hyd55bcng_ppl6066hh0000gn/T/opencode/tl')


def trace_path(host):
    hits = list((ROOT / 'collected' / 'live05_trace' / host / 'trace').glob('*/ASCEND_PROFILER_OUTPUT/trace_view.json'))
    if len(hits) != 1:
        raise SystemExit(f'expected one trace for {host}, got {hits}')
    return hits[0]


def load_events(host):
    """Return compact event tuples, caching the extraction in a temp dir."""
    cache = CACHE / f'{host}_events.csv'
    if cache.exists():
        with cache.open() as f:
            return [r for r in csv.DictReader(f)]
    s = trace_path(host).read_text()
    dec = json.JSONDecoder()
    i = s.index('[') + 1
    out = []
    while True:
        while i < len(s) and s[i] in ' \n\r\t,':
            i += 1
        if i >= len(s) or s[i] == ']':
            break
        e, i = dec.raw_decode(s, i)
        out.append({
            'ph': e.get('ph'), 'name': e.get('name'), 'pid': str(e.get('pid')),
            'tid': str(e.get('tid')), 'ts': e.get('ts'), 'dur': e.get('dur', ''),
            'cat': e.get('cat') or '', 'args': json.dumps(e.get('args', {}), separators=(',', ':')),
        })
    CACHE.mkdir(parents=True, exist_ok=True)
    with cache.open('w', newline='') as f:
        w = csv.DictWriter(f, fieldnames=list(out[0]))
        w.writeheader()
        w.writerows(out)
    return out


def union(intervals):
    out = []
    for s, e in sorted(intervals):
        if out and s <= out[-1][1]:
            out[-1][1] = max(out[-1][1], e)
        else:
            out.append([s, e])
    return out


def merge_gaps(intervals, min_gap):
    """Merge intervals whose gap is below min_gap (profiler dispatch jitter)."""
    out = []
    for s, e in sorted(intervals):
        if out and s - out[-1][1] <= min_gap:
            out[-1][1] = max(out[-1][1], e)
        else:
            out.append([s, e])
    return out


class Timeline:
    """Sorted, prefix-summed interval set for O(log n) overlap queries."""

    def __init__(self, intervals):
        self.iv = union(intervals)
        self.starts = [s for s, _ in self.iv]
        self.prefix = [0.0]
        for s, e in self.iv:
            self.prefix.append(self.prefix[-1] + (e - s))

    def overlap(self, a, b):
        if not self.iv:
            return 0.0
        lo = max(0, bisect.bisect_right(self.starts, a) - 1)
        hi = bisect.bisect_left(self.starts, b)
        total = 0.0
        for s, e in self.iv[lo:hi]:
            total += max(0.0, min(e, b) - max(s, a))
        return total

    def idle(self, a, b):
        out = []
        cur = a
        lo = max(0, bisect.bisect_right(self.starts, a) - 1)
        hi = bisect.bisect_left(self.starts, b)
        for s, e in self.iv[lo:hi]:
            if e <= a or s >= b:
                continue
            s, e = max(s, a), min(e, b)
            if s > cur:
                out.append((cur, s))
            cur = max(cur, e)
        if cur < b:
            out.append((cur, b))
        return out


def analyse(host, events):
    py_pids = {r['pid'] for r in events if r['cat'] == 'cpu_op'}
    dev_pids = {r['pid'] for r in events if r['name'] in ('MODEL_EXECUTE', 'MODEL_WAIT_COMPLETE')}
    if len(py_pids) != 1 or len(dev_pids) != 1:
        raise SystemExit(f'{host}: ambiguous pids {py_pids} {dev_pids}')
    py, dev = py_pids.pop(), dev_pids.pop()
    stream_ids = sorted({r['tid'] for r in events if r['pid'] == dev and r['ph'] == 'X'}, key=int)
    py_threads = sorted({r['tid'] for r in events if r['pid'] == py and r['cat'] == 'cpu_op'}, key=int)

    def ts_dur(r):
        t = float(r['ts'])
        return t, t + float(r['dur'] or 0)

    device = union([ts_dur(r) for r in events
                    if r['pid'] == dev and r['ph'] == 'X' and r['name'] != 'MODEL_WAIT_COMPLETE'])
    dev_iv = [(lambda t, e: (t, e, r['tid']))(*ts_dur(r)) for r in events
              if r['pid'] == dev and r['ph'] == 'X' and r['name'] != 'MODEL_WAIT_COMPLETE']
    host_iv = []
    for r in events:
        if r['pid'] == dev or r['ph'] not in ('X',):
            continue
        if r['pid'] == py and r['cat'] != 'cpu_op':
            continue
        s, e = ts_dur(r)
        host_iv.append((s, e, r['pid'] == py))
    host = Timeline([ts_dur(r) for r in events if r['pid'] == py and r['cat'] == 'cpu_op'])
    acl = Timeline([ts_dur(r) for r in events if r['name'].startswith('AscendCL@')])
    launches = sorted(float(r['ts']) for r in events
                      if r['name'].endswith('@Node@launch') or 'LaunchKernel' in r['name'])
    rep = sorted(float(r['ts']) for r in events if r['name'] == 'AscendCL@aclmdlRIExecuteAsync')

    steps = []
    for i in range(len(rep) - 1):
        a, b = rep[i], rep[i + 1]
        span = b - a
        idles = Timeline(device).idle(a, b)
        ih = sum(host.overlap(s, e) for s, e in idles)
        ia = sum(acl.overlap(s, e) for s, e in idles)
        ib = sum(max(0.0, (e - s) - host.overlap(s, e) - acl.overlap(s, e)) for s, e in idles)
        lan = [t for t in launches if a <= t < b]
        steps.append({
            'host': host, 'step': i,
            'step_ms': span / 1e3,
            'dev_busy_ms': (span - sum(e - s for s, e in idles)) / 1e3,
            'dev_idle_ms': sum(e - s for s, e in idles) / 1e3,
            'idle_host_ms': ih / 1e3,
            'idle_acl_ms': ia / 1e3,
            'idle_both_ms': ib / 1e3,
            'idle_blocks': len(idles),
            'idle_block_max_ms': max((e - s for s, e in idles), default=0) / 1e3,
            'launches': len(lan),
            'launch_span_ms': (max(lan) - min(lan)) / 1e3 if lan else 0.0,
            'host_busy_ms': host.overlap(a, b) / 1e3,
            'acl_busy_ms': acl.overlap(a, b) / 1e3,
        })
    return {'py': py, 'dev': dev, 'streams': stream_ids, 'py_threads': py_threads,
            'steps': steps, 'device': device, 'host': host, 'acl': acl, 'rep': rep,
            'dev_iv': dev_iv, 'host_iv': host_iv}


def summary(steps):
    keys = ['step_ms', 'dev_busy_ms', 'dev_idle_ms', 'idle_host_ms', 'idle_acl_ms',
            'idle_both_ms', 'idle_blocks', 'idle_block_max_ms', 'launches',
            'launch_span_ms', 'host_busy_ms', 'acl_busy_ms']
    return {k: (st.median(s[k] for s in steps), sorted(s[k] for s in steps)[int(0.9 * len(steps))])
            for k in keys}


if __name__ == '__main__':
    ap = argparse.ArgumentParser()
    ap.add_argument('--hosts', nargs='+', default=['arm', 'x86'])
    ap.add_argument('--csv', default=str(ROOT / 'evidence' / 'live-20261204' / 'timeline-steps.csv'))
    ap.add_argument('--figure', default=None, help='write a standalone HTML timeline')
    ap.add_argument('--step', type=int, default=60, help='step index to draw')
    args = ap.parse_args()
    allrows = []
    data = {}
    for host in args.hosts:
        data[host] = analyse(host, load_events(host))
        allrows += data[host]['steps']
        print(host, 'python pid', data[host]['py'], 'device pid', data[host]['dev'],
              'streams', data[host]['streams'])
        s = summary(data[host]['steps'])
        for k, (med, p90) in s.items():
            print(f'  {k:18s} p50 {med:8.2f}  p90 {p90:8.2f}')
    with open(args.csv, 'w', newline='') as f:
        w = csv.DictWriter(f, fieldnames=list(allrows[0]))
        w.writeheader()
        w.writerows(allrows)
    print('wrote', args.csv)
    if args.figure:
        from timeline_figure import render
        render(data, args.step, Path(args.figure))
