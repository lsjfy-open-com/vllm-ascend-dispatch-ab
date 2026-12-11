"""Replay affected HTTP waves as one fixed token-ID batch per request."""

import argparse
import json
from pathlib import Path

from vectorcall_matrix import OUTPUT_TOKENS, post


def plan(root, manifest, destination):
    from summarize_vectorcall_matrix import PAIRS, ROUNDS, compare_outputs, read_round

    prompts = json.loads(manifest.read_text())
    rounds = [read_round(root / run / "matrix.jsonl") for run in ROUNDS]
    selected = {}
    for cell in sorted(rounds[0]):
        length, concurrency = cell
        cases = {r["id"]: r for r in prompts[str(length)]}
        for i, j in (*PAIRS, (0, 3), (1, 2)):
            comparison = compare_outputs(rounds[i][cell], rounds[j][cell])
            changed = {row["id"] for row in comparison["differences"]}
            for wave in rounds[i][cell]:
                ids = [r["id"] for r in wave["requests"]]
                if changed.intersection(ids):
                    selected[length, concurrency, wave["index"]] = dict(
                        length=length, concurrency=concurrency, index=wave["index"],
                        cases=[cases[key] for key in ids],
                    )
    destination.write_text(json.dumps(list(selected.values()), ensure_ascii=False) + "\n")


def replay(plan_path, directory, port, tokenizer_path):
    from tokenizers import Tokenizer

    tokenizer = Tokenizer.from_file(str(tokenizer_path))
    key = (directory / "admin").read_text().strip()
    with (directory / "fixed-replay.jsonl").open("w") as records:
        for wave in json.loads(plan_path.read_text()):
            cases = wave["cases"]
            input_ids = [tokenizer.encode(case["text"], add_special_tokens=False).ids for case in cases]
            if any(len(ids) != case["tokens"] for ids, case in zip(input_ids, cases)):
                raise ValueError("Fixed replay input does not match the measured prompt")
            for repeat in range(2):
                post(port, "flush_cache", {}, key)
                payload = json.loads(post(port, "generate", {
                    "input_ids": input_ids, "return_logprob": True, "top_logprobs_num": 3,
                    "sampling_params": {"temperature": 0, "max_new_tokens": OUTPUT_TOKENS, "ignore_eos": True},
                }, key))
                if len(payload) != len(cases):
                    raise ValueError("Incomplete fixed replay response")
                for request, result in zip(cases, payload):
                    if len(result["output_ids"]) != OUTPUT_TOKENS:
                        raise ValueError("Incomplete fixed replay output")
                    meta = result["meta_info"]
                    print(json.dumps({
                        "length": wave["length"], "concurrency": wave["concurrency"],
                        "index": wave["index"], "repeat": repeat, "id": request["id"],
                        "output_ids": result["output_ids"],
                        "top_logprobs": meta.get("output_top_logprobs"),
                    }), file=records, flush=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    sub = parser.add_subparsers(dest="command", required=True)
    build = sub.add_parser("plan")
    build.add_argument("root", type=Path)
    build.add_argument("manifest", type=Path)
    build.add_argument("destination", type=Path)
    action = sub.add_parser("run")
    action.add_argument("manifest", type=Path)
    action.add_argument("directory", type=Path)
    action.add_argument("--port", type=int, required=True)
    action.add_argument("--reverse", action="store_true")
    options = parser.parse_args()
    if options.command == "plan":
        plan(options.root, options.manifest, options.destination)
    else:
        import os
        replay(options.manifest, options.directory, options.port, Path(os.environ["MODEL"]) / "tokenizer.json")


if __name__ == "__main__":
    main()
