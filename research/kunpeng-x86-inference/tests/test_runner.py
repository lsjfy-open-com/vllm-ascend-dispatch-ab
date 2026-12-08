"""Collector contract tests. Every workload and every device/profiler result is synthetic."""
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile
import unittest

TOOLS = Path(__file__).resolve().parents[1] / "tools"
SEED = """import os, pathlib, sys
p = pathlib.Path(os.environ['BENCH_CACHE_DIR']) / 'xdg'
p.mkdir(exist_ok=True)
(p / 'test.fixture').write_bytes(b'synthetic')
print(sys.argv[1])
"""


class CollectorTests(unittest.TestCase):
    def setUp(self):
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.root = Path(tmp.name)
        self.collected = self.root / "collected"
        for role in ("arm", "x86"):
            dest = self.root / role / "tools"
            dest.mkdir(parents=True)
            shutil.copy(TOOLS / "run_trial.py", dest)
        self.pair = [sys.executable, "-B", str(TOOLS / "run_pair.py"),
                     "--arm", "local", "--x86", "local", "--arm-dir", str(self.root / "arm"),
                     "--x86-dir", str(self.root / "x86"), "--arm-python", sys.executable,
                     "--x86-python", sys.executable, "--loopback-test", "--lane", "cpu",
                     "--output", str(self.collected)]

    def run_cmd(self, argv, env=None):
        return subprocess.run(argv, capture_output=True, text=True, env=env, timeout=90)

    def record(self, trial, role):
        return json.loads((self.collected / trial / role / "manifest.json").read_text())

    def test_pair_cache_literal_arguments_and_recovery(self):
        arg = 'literal "$HOME" and a single quote: \''
        for name, mode in (("first", "cold"), ("second", "warm")):
            cmd = [*self.pair, "--trial", name, "--cache", mode, "--cache-key", "key"]
            result = self.run_cmd([*cmd, "--", sys.executable, "-c", SEED, arg])
            self.assertEqual(result.returncode, 0, result.stderr)
            for role in ("arm", "x86"):
                base = self.collected / name / role
                m = self.record(name, role)
                self.assertTrue(m["loopback_test"])
                self.assertEqual(m["exit_code"], 0)
                self.assertEqual((base / "stdout.log").read_text().strip(), arg)
                self.assertTrue(json.loads((base / "environment.json").read_text())["script_sha256"])
            # Recover actual files into the pair after a lost local copy.
            (self.collected / name / "arm").rename(self.collected / name / "parked")
            self.assertEqual(self.run_cmd([*cmd, "--collect-only"]).returncode, 0)
            self.assertEqual(self.record(name, "arm")["status"], "ok")

        for name, mode, key in (("missing", "warm", "wrong"), ("collides", "cold", "key")):
            cmd = [*self.pair, "--trial", name, "--cache", mode, "--cache-key", key,
                   "--", sys.executable, "-c", SEED, arg]
            self.assertNotEqual(self.run_cmd(cmd).returncode, 0)
            self.assertEqual(self.record(name, "arm")["status"], "failed")

    def test_pair_failures_are_recorded_and_timeout_is_bounded(self):
        for name, payload, timeout, expected in [("exit17", "raise SystemExit(17)", 3, 17),
                    ("stalled", "import time; time.sleep(10)", .2, 124)]:
            result = self.run_cmd([*self.pair, "--cache", "off", "--trial", name,
                                    "--timeout", str(timeout), "--", sys.executable, "-c", payload])
            self.assertNotEqual(result.returncode, 0)
            for role in ("arm", "x86"):
                self.assertEqual(self.record(name, role)["exit_code"], expected)

    def test_perf_cpu_is_separate_from_device_profiles(self):
        perf = self.root / "perf"
        perf.write_text("#!" + sys.executable + "\n" + """import os, pathlib, subprocess, sys
if sys.argv[1:] == ['--version']:
    print('fixture')
    sys.exit(0)
args = sys.argv[1:]
assert args[:7] == ['record', '-e', 'cpu-clock', '-F', '99', '-g', '-o']
assert args[8] == '--'
if os.environ.get('PERF_EMPTY') != '1':
    pathlib.Path(args[7]).write_bytes(b'integration fixture')
sys.exit(subprocess.call(args[9:]))
""")
        perf.chmod(0o755)
        env = dict(os.environ, PATH=str(self.root) + os.pathsep + os.environ["PATH"])
        for name, empty, expected in [("cpu_profile", "0", 0), ("cpu_missing", "1", 1)]:
            env["PERF_EMPTY"] = empty
            cmd = [*self.pair, "--cache", "off", "--trial", name, "--profile", "perf-cpu",
                   "--", sys.executable, "-c", "import os; assert os.environ['BENCH_PROFILE'] == 'perf-cpu'"]
            self.assertEqual(self.run_cmd(cmd, env).returncode, expected)
            for role in ("arm", "x86"):
                record = self.record(name, role)
                self.assertEqual(record["profile"], "perf-cpu")
                self.assertEqual(record["exit_code"], expected)
                audit = json.loads((self.collected / name / role / "trace-inventory.json").read_text())
                self.assertEqual(audit["perf_data_bytes"] > 0, expected == 0)
                self.assertEqual(audit["raw_files"], 0)

    def test_profiler_evidence_and_child_exit(self):
        # A fake profiler accepts --application, writes a synthetic raw file and
        # database, and deliberately returns 0 even when its application failed.
        mock = self.root / "msprof"
        mock.write_text("#!" + sys.executable + "\n" + """import os, pathlib, sqlite3, subprocess, sys
if '--help' in sys.argv:
    sys.exit(0)
args = dict(x.split('=', 1) for x in sys.argv[1:])
root = pathlib.Path(args['--output']) / 'PROF_test'
root.mkdir()
if os.environ['FIXTURE_RAW'] == '1':
    data = root / 'device_0' / 'data'
    data.mkdir(parents=True)
    (data / 'sample').write_text('fixture')
with sqlite3.connect(root / os.environ['FIXTURE_DB']) as db:
    db.execute('create table test(value integer)')
subprocess.call(args['--application'], shell=True)
""")
        mock.chmod(0o755)
        env = os.environ.copy()
        env["PATH"] = str(self.root) + os.pathsep + env["PATH"]
        for name, rc, raw, db, expected in [
                ("db_only", 0, True, "msprof_20260101.db", 0),
                ("bad_app", 17, True, "msprof_20260101.db", 17),
                ("missing_raw", 0, False, "msprof_20260101.db", 1),
                ("unrelated_db", 0, True, "custom.db", 1)]:
            env.update(FIXTURE_RAW=str(int(raw)), FIXTURE_DB=db)
            cmd = [sys.executable, "-B", str(TOOLS / "run_trial.py"), "--root", str(self.root / "out"),
                   "--trial", name, "--lane", "npu", "--cache", "off", "--profile", "msprof",
                   "--", sys.executable, "-c", f"raise SystemExit({rc})"]
            result = self.run_cmd(cmd, env)
            self.assertEqual(result.returncode, expected, result.stderr)
            m = json.loads((self.root / "out" / name / "manifest.json").read_text())
            self.assertEqual(m["profiled_app_exit_code"], rc)
        empty = self.run_cmd([sys.executable, "-B", str(TOOLS / "run_trial.py"),
            "--root", str(self.root / "out"), "--trial", "empty", "--lane", "npu",
            "--cache", "off", "--profile", "torch-npu", "--", sys.executable, "-c", "pass"])
        self.assertNotEqual(empty.returncode, 0)


if __name__ == "__main__":
    unittest.main()
