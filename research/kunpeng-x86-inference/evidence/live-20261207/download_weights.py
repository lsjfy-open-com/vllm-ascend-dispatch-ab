"""Download two weight shards with bounded range requests, then use the separate SHA-256 manifest."""
import os
import subprocess
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

jobs = []
for index, size in enumerate((5329398688, 3990429408), 1):
    name = f"model.safetensors-{index:05}-of-00002.safetensors"
    fd = os.open(name, os.O_RDWR | os.O_CREAT, 0o644)
    os.ftruncate(fd, size)
    for start in range(0, size, 16 << 20):
        jobs.append((name, fd, start, min(size, start + (16 << 20)) - 1))

def fetch(job):
    name, fd, start, end = job
    for attempt in range(5):
        url = f"https://modelscope.cn/models/Qwen/Qwen3.5-4B/resolve/master/{name}?range={start}-{end}&try={attempt}"
        r = subprocess.run(["curl", "-fsSL", "--connect-timeout", "10", "--max-time", "90",
                            "-r", f"{start}-{end}", url], stdout=subprocess.PIPE)
        if r.returncode == 0 and len(r.stdout) == end - start + 1:
            assert os.pwrite(fd, r.stdout, start) == len(r.stdout)
            return
    raise RuntimeError((name, start, end))

with ThreadPoolExecutor(max_workers=12) as pool:
    for i, _ in enumerate(pool.map(fetch, jobs), 1):
        if i % 32 == 0:
            print(i, "/", len(jobs), flush=True)
