"""Verify the raw archives from this run before releasing the hosts."""
import hashlib
import json
import sys
from pathlib import Path

root = Path(sys.argv[1])
prompt_outputs = None
for host, first_core in (("arm", 144), ("x86", 0)):
    directory = root / host
    expected = {"system": 3, "base": 6, "pgo": 6}
    if host == "arm":
        expected.update(pgo=12, tuned=12)
    hash_value, filename = (directory / "isa-results.sha256").read_text().split()
    assert hashlib.sha256((directory / filename).read_bytes()).hexdigest() == hash_value
    counts = {}
    samples = 0
    for completed in sorted((directory / "results").glob("*/completed")):
        trial = completed.parent
        variant, rep = trial.name.split("-")
        counts[variant] = counts.get(variant, 0) + 1
        requests = [json.loads(line) for line in (trial / "requests.jsonl").read_text().splitlines()]
        assert len(requests) == 8
        outputs = [(r["input_ids"], r["token_ids"]) for r in requests]
        assert all(len(prompt) == 64 and len(output) == 16 for prompt, output in outputs)
        if prompt_outputs is None:
            prompt_outputs = outputs
        assert outputs == prompt_outputs, trial
        procs = json.loads((trial / "loaded.json").read_text())
        assert len(procs) >= 2 and all(p["allowed"] == list(range(first_core, first_core+8)) for p in procs), trial
        prefix = "/usr/local/python3.12.16/" if variant == "system" else f"/data/kp1207/isa1208/py-{variant}/"
        assert all(p["exe"].startswith(prefix) and p["libs"] and all(lib.startswith(prefix) for lib in p["libs"]) for p in procs), trial
        profiles = list(trial.glob("*.pstats"))
        assert len(profiles) == (3 if rep == "1" else 0)
        samples += len(profiles)
    assert counts == expected, counts
    print(f"{host} · {sum(counts.values())} independent starts · {sum(counts.values())*8} exact requests · {samples} prefill profiles · SHA-256 OK")
