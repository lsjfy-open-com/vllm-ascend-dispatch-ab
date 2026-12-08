"""Protocol regression checks with disposable data only."""
import argparse
import contextlib
import io
import json
import sqlite3
from pathlib import Path
import sys
import tempfile
import unittest

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'tools'))
import analyze
import gap


def row(block, order, variant, parallel=False):
    elapsed = 3 if variant == 'A' else 2
    return dict(schema_version=1, experiment='protocol-test', workload='sample', kind='host',
                comparison='cross_host', config_id='3'*64, trial_id=f'{block}/{order}',
                block=block, order_index=order, variant=variant, host_id=variant,
                arch='x86_64' if variant == 'A' else 'aarch64', cache='off', profile='none',
                execution='parallel' if parallel else 'serial', pair_token=f'block-{block}',
                accelerator_id='none', elapsed_s=elapsed, call_ms=[elapsed]*100,
                correctness_digest='5'*64)


class Protocol(unittest.TestCase):
    def test_cross_host_parallel_noise_and_wrong_matches(self):
        design = ['AA','BB','AA','BB'] + ['BA','AB']*3
        for parallel in (False, True):
            trials = [row(i, k, v, parallel and i >= 4) for i, order in enumerate(design)
                      for k, v in enumerate(order, 1)]
            out = analyze.report([analyze.validate(r) for r in trials])
            self.assertIn('-33.33%', out)
            self.assertIn('区间超出实测重复噪声', out)
            self.assertIn('call_ms_p99', out)
            self.assertIn('仅描述', analyze.report(trials[-2:]))
            trials[-1]['correctness_digest'] = 'bad'
            with self.assertRaisesRegex(ValueError, 'digest'):
                analyze.report(trials)
            trials[-1]['correctness_digest'] = '5'*64
            trials[-1]['cache'] = 'cold'
            with self.assertRaisesRegex(ValueError, 'cache'):
                analyze.report(trials)

    def test_four_cell_gap_and_bad_pair(self):
        rows = []
        for block in range(8):
            kind = 'aa' if block < 2 else 'effect'
            for variant in 'AB':
                for arch in ('aarch64', 'x86_64'):
                    index = 1 if (variant == 'A') == (block % 2 == 0) else 2
                    r = row(block, index, variant)
                    time_s = 1 if arch == 'x86_64' else (2 if kind == 'aa' or variant == 'A' else 1.5)
                    r.update(arch=arch, trial_id=f'{block}/{variant}/{arch}', host_id=arch, comparison='four_cell',
                             execution='parallel', block_kind=kind, pair_token=f'{block}/{variant}',
                             code_id='1'*64 if variant == 'A' or kind == 'aa' else '2'*64,
                             elapsed_s=time_s, call_ms=[time_s] * 100)
                    rows.append(analyze.validate(r))
        out = gap.summarize(rows)
        self.assertIn('差距缩小', out)
        self.assertIn('R_new/R_old 0.7500', out)
        with self.assertRaisesRegex(ValueError, 'four cells'):
            gap.summarize(rows[:-1])
        rows[-1]['pair_token'] = 'mismatched launcher'
        with self.assertRaisesRegex(ValueError, 'paired launcher'):
            gap.summarize(rows)

    def test_import_and_trace_checks(self):
        with tempfile.TemporaryDirectory() as tmp:
            p = Path(tmp)
            manifest = dict(trial='test', exit_code=0, status='ok', lane='npu', cache='off', arch='aarch64',
                            hostname='example', started_utc='start', profile='msprof')
            design = dict(experiment='temporary', workload='fixture', comparison='same_host_ab', block=0,
                          order_index=1, variant='A', config_id='3'*64, accelerator_id='test-only')
            raw = dict(request_index=0, input_ids=[3,4], token_ids=[5,6], ttft_ms=10,tpot_ms=3,itl_ms=[3])
            config = {'batch': 1}
            met = dict(elapsed_s=.05, ttft_ms=[10], tpot_ms=[3], itl_ms=[3], itl_scope='adjacent_single_token_chunks',
                       correctness_digest=analyze.digest([[5,6]]), workload_digest=analyze.digest([config, [[3,4]]]),
                       workload=config, request_count=1, output_tokens=2)
            for name, data in [('manifest.json', manifest), ('service-metrics.json', met), ('requests.jsonl', raw),
                               ('design.json', design), ('trace-inventory.json', {'raw_files':0})]:
                (p/name).write_text(json.dumps(data))
            args = argparse.Namespace(run_dir=p, design=p/'design.json', append=None)
            with self.assertRaisesRegex(ValueError, 'raw'):
                analyze.import_service(args)
            trace = p / 'trace'
            raw = trace / 'PROF_test/device_0/data.bin'
            raw.parent.mkdir(parents=True)
            raw.write_bytes(b'raw')
            db = trace / 'msprof_123.db'
            audit = dict(raw_files=1, raw_examples=['PROF_test/device_0/data.bin'],
                         exported_databases=[db.name], exported_timelines=[])
            (p/'trace-inventory.json').write_text(json.dumps(audit))
            db.write_bytes(b'not a database')
            with self.assertRaisesRegex(ValueError, 'valid exported'):
                analyze.import_service(args)
            db.unlink()
            with sqlite3.connect(db) as conn:
                conn.execute('create table events(ts integer)')
            with contextlib.redirect_stdout(io.StringIO()) as db_out:
                analyze.import_service(args)
            self.assertTrue(json.loads(db_out.getvalue())['trace_verified'])
            db.unlink()
            exported = trace / 'trace_view.json'
            audit.update(exported_databases=[], exported_timelines=[exported.name])
            (p/'trace-inventory.json').write_text(json.dumps(audit))
            exported.write_text('[]')
            with self.assertRaisesRegex(ValueError, 'valid exported'):
                analyze.import_service(args)
            exported.write_text('{"traceEvents":[{"ts":123}]}')
            with contextlib.redirect_stdout(io.StringIO()) as json_out:
                analyze.import_service(args)
            self.assertTrue(json.loads(json_out.getvalue())['trace_verified'])
            raw.unlink()
            with self.assertRaisesRegex(ValueError, 'missing raw'):
                analyze.import_service(args)
            manifest['profile'] = 'none'
            (p/'manifest.json').write_text(json.dumps(manifest))
            with contextlib.redirect_stdout(io.StringIO()) as stdout:
                analyze.import_service(args)
            imported = json.loads(stdout.getvalue())
            self.assertNotIn('itl_ms_p99', analyze.metrics(imported))
            met['ttft_ms'] = [3]
            (p/'service-metrics.json').write_text(json.dumps(met))
            with self.assertRaisesRegex(ValueError, 'ttft_ms'):
                analyze.import_service(args)


if __name__ == '__main__':
    unittest.main()
