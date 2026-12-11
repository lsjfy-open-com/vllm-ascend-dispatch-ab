"""Identity check of a model directory: a sha256 per file, compared with a reference list.

The 27B experiment may start only when the weights are, file by file, the same ones the vLLM line used. The reference
lists live in the vLLM line's evidence (research/kunpeng-x86-inference/evidence/live-20261209/boot/27b-sha-arm.txt and
27b-sha-x86.txt), in `sha256sum` format: "<hex>  ./<relative name>".

Example (Kunpeng):
  python card_sha256.py --dir /mnt/moark-models/<27B model directory> \
      --reference 27b-sha-arm.txt --out results/27b-sha-sglang-arm.txt
"""
import argparse
import hashlib
import json
import os


def manifest(directory):
    out = {}
    for root, _, files in os.walk(directory):
        for name in sorted(files):
            path = os.path.join(root, name)
            rel = "./" + os.path.relpath(path, directory)
            h = hashlib.sha256()
            with open(path, "rb") as f:
                for block in iter(lambda: f.read(16 << 20), b""):
                    h.update(block)
            out[rel] = h.hexdigest()
    return out


def read_reference(path):
    ref = {}
    with open(path, encoding="utf-8") as f:
        for line in f:
            parts = line.split(None, 1)
            if len(parts) == 2:
                ref[parts[1].strip()] = parts[0]
    return ref


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--dir", required=True)
    ap.add_argument("--reference", required=True, nargs="+")
    ap.add_argument("--out", required=True)
    args = ap.parse_args()
    got = manifest(args.dir)
    with open(args.out, "w", encoding="utf-8") as f:
        for name in sorted(got):
            f.write(f"{got[name]}  {name}\n")
    for ref_path in args.reference:
        ref = read_reference(ref_path)
        missing = sorted(set(ref) - set(got))
        extra = sorted(set(got) - set(ref))
        mismatch = sorted(n for n in set(ref) & set(got) if ref[n] != got[n])
        same = len(ref) - len(missing) - len(mismatch)
        print(json.dumps(dict(tag="sha256", dir=args.dir, reference=os.path.basename(ref_path), reference_files=len(ref),
                              directory_files=len(got), identical=same, missing=missing, extra=extra, mismatched=mismatch,
                              verdict="IDENTICAL" if same == len(ref) == len(got) else "DIFFERENT")), flush=True)


if __name__ == "__main__":
    main()
