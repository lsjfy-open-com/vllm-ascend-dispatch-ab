"""Compare candidate tokens to both a matched window and the union of original repeats."""
import collections
import csv
import json
import sys
from pathlib import Path

out=csv.writer(sys.stdout)
out.writerow(["host","batch","candidate","requests","mismatched_vs_first_original_matched_wave","outputs_unseen_in_original_repeats","distinct_prompts","unstable_original_prompts"])
for role in ("arm","x86"):
    root=Path(sys.argv[1])/role/"results"
    for b in (1,4):
        original=collections.defaultdict(set)
        matched={}
        observations=collections.defaultdict(list)
        for file in sorted(root.glob(f"*/wave*-b{b}/requests.jsonl")):
            trial=file.parents[1].name
            for row in map(json.loads,file.read_text().splitlines()):
                prompt,ids=tuple(row["input_ids"]),tuple(row["token_ids"])
                key=file.parent.name,prompt
                if trial=="1-original":
                    matched[key]=ids
                if "original" in trial:
                    original[prompt].add(ids)
                else:
                    observations[trial.split("-")[1]].append((key,prompt,ids))
        for variant,rows in observations.items():
            out.writerow([role,b,variant,len(rows),sum(ids!=matched[k] for k,p,ids in rows),
                          sum(ids not in original[p] for k,p,ids in rows),len(original),
                          sum(len(values)>1 for values in original.values())])
