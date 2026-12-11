"""Exercise eager GDN metadata with repeated prefixes and mixed request lengths."""
import concurrent.futures
import json
import sys
import time
import urllib.request

base_url = f"http://127.0.0.1:{int(sys.argv[1])}"
deadline = time.monotonic() + 240
while True:
    try:
        with urllib.request.urlopen(base_url + "/health", timeout=3):
            break
    except OSError:
        if time.monotonic() >= deadline:
            raise
        time.sleep(2)


def generate(label, token_ids):
    body = {
        "input_ids": token_ids,
        "sampling_params": {"temperature": 0, "max_new_tokens": 4, "ignore_eos": True},
    }
    request = urllib.request.Request(
        base_url + "/generate",
        json.dumps(body).encode(),
        {"Content-Type": "application/json"},
    )
    with urllib.request.urlopen(request, timeout=120) as response:
        result = json.load(response)
    meta = result["meta_info"]
    assert len(result["output_ids"]) == 4, result
    return {
        "case": label,
        "prompt_tokens": meta["prompt_tokens"],
        "cached_tokens": meta.get("cached_tokens"),
        "output_ids": result["output_ids"],
    }


prefix = [9707, 11] * 256
for label, tokens in [
    ("prefix_prime", prefix + [198]),
    ("prefix_reuse", prefix + [25] * 65),
    ("long_extend", [202] + [9707, 11] * 1500),
]:
    print(json.dumps(generate(label, tokens)), flush=True)

with concurrent.futures.ThreadPoolExecutor(max_workers=4) as executor:
    jobs = [
        executor.submit(generate, f"concurrent_{length}", [200 + i] + [9707] * (length - 1))
        for i, length in enumerate((31, 63, 64, 129))
    ]
    for job in jobs:
        print(json.dumps(job.result()), flush=True)
