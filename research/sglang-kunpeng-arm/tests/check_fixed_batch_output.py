"""Replay the same four-prompt HTTP batches with greedy sampling and logprobs."""
import argparse
import json
from pathlib import Path
from urllib.request import Request, urlopen

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("port", type=int)
parser.add_argument("record", type=Path)
parser.add_argument("--tokenizer-dir", type=Path)
args = parser.parse_args()
reference = json.loads(args.record.read_text().split(" ", 1)[1])
prompts = [r["prompt"] for r in reference["per_request"]]
assert reference["requests_at_once"] == 4
base_url = f"http://127.0.0.1:{args.port}/"
request_field = "text"
requests = prompts
if args.tokenizer_dir:
    from transformers import AutoTokenizer

    tokenizer = AutoTokenizer.from_pretrained(args.tokenizer_dir, local_files_only=True)
    requests = tokenizer(prompts, add_special_tokens=True)["input_ids"]
    request_field = "input_ids"


def post(path, body):
    request = Request(
        base_url + path, json.dumps(body).encode(),
        {"Content-Type": "application/json"},
    )
    with urlopen(request, timeout=120) as response:
        return response.read()


for repeat in range(2):
    for offset in range(0, len(prompts), 4):
        batch = prompts[offset:offset + 4]
        post("flush_cache", {})
        response = json.loads(post("generate", {
            request_field: requests[offset:offset + 4],
            "return_logprob": True, "top_logprobs_num": 3,
            "sampling_params": {
                "temperature": 0, "max_new_tokens": 16, "ignore_eos": True,
            },
        }))
        assert len(response) == len(batch)
        for prompt, entry in zip(batch, response, strict=True):
            meta = entry["meta_info"]
            assert len(entry["output_ids"]) == 16
            print(json.dumps({
                "repeat": repeat, "batch_offset": offset, "prompt": prompt,
                "output_ids": entry["output_ids"], "cached_tokens": meta["cached_tokens"],
                "output_top_logprobs": meta["output_top_logprobs"],
            }), flush=True)
