"""Correctness probe for a language model: does it predict the obvious next word, and what does greedy decoding write?

Prints, for a few fill-in-the-blank sentences, the probability the model gives to the real next word (teacher forcing),
and for two open prompts the greedy tokens with their candidates. It also writes a JSON file with the per-token
log-probabilities, so that two frameworks can be compared position by position:
  tests/lp-<name>.json = {"cloze_lp": [[...], ...], "raw_ids": [...], "raw_gen_ids": [...], "tf_on_other": [...]}
`score(token_ids, n_new)` returns (logprobs of each token, candidates or None); `n_new == 1` means teacher forcing.
"""
import json
import math
import os

CLOZE = [
    "The capital of France is",
    "Two plus two equals",
    "The largest planet in the solar system is",
    "Water boils at a temperature of 100 degrees",
    "The city of Kunming sits on a high plateau in south-west China. Because of its mild weather it is often called the City of",
]
NEXT = [" Paris", " four", " Jupiter", " Celsius", " Eternal Spring"]
OPEN_RAW = ("The city of Kunming sits on a high plateau in south-west China. Because of its mild weather it is often "
            "called the City of Eternal Spring. Lakes, old temples and flower markets draw visitors all year, and the "
            "surrounding mountains offer walking trails with wide views of the valley.")
OPEN_CHAT = "Introduce the city of Kunming in one sentence."
OUT_DIR = "/data/kp1207/sglang/tests"


def pct(x):
    return "%.3f" % math.exp(x)


def run(tokenizer, score, label, name="ref", other=None):
    rec = {"label": label, "cloze_lp": [], "raw_gen_ids": []}
    out = ["== %s" % label]
    hit = 0
    for s, nxt in zip(CLOZE, NEXT):
        ids = tokenizer.encode(s, add_special_tokens=False)
        n_ids = tokenizer.encode(nxt, add_special_tokens=False)
        full = ids + n_ids
        lp, top = score(full)
        if len(lp) < len(full) or len(top) < len(full):
            out.append("  %-64.64s 返回的长度不对: 概率 %d, 候选 %d, 应为 %d" % (s, len(lp), len(top), len(full)))
            rec.setdefault("bad_len", []).append([s, len(lp), len(top), len(full)])
            lp = (lp + [0.0] * len(full))[:len(full)]
            top = (list(top) + [None] * len(full))[:len(full)]
        rec["cloze_lp"].append(lp)
        for k in range(1, len(n_ids) + 1):
            i = len(ids) + k - 1  # position of the k-th token of the real next word
            c = top[i][:3] if top and i < len(top) and top[i] else None
            ok = bool(c) and c[0][0] == full[i]
            hit += ok
            out.append("  %-64.64s 真实的词 %-15r 概率 %s  %s  %s" % (
                s if k == 1 else "", tokenizer.decode(n_ids[:k]), pct(lp[i]), "对" if ok else "错(或无候选)",
                [(tokenizer.decode([t[0]]), pct(t[1])) for t in c] if c else ""))
    rec["cloze_hit"] = hit
    out.append("  填空：真实的词排第一的 %d / %d" % (hit, sum(len(tokenizer.encode(n, add_special_tokens=False)) for n in NEXT)))
    raw_ids = tokenizer.encode(OPEN_RAW, add_special_tokens=False)
    rec["raw_ids"] = raw_ids
    for kind, text, ids in (("裸文本", OPEN_RAW, raw_ids), ("对话格式", None, None)):
        if ids is None:
            text = tokenizer.apply_chat_template([{"role": "user", "content": OPEN_CHAT}], tokenize=False, add_generation_prompt=True)
            ids = tokenizer.encode(text)
        gen, top = score(ids, n_new=32)
        toks = [tokenizer.decode([t]) for t in gen]
        out.append("  [%s] 贪心生成的 32 个词: %r" % (kind, "".join(toks)))
        for k in range(3):
            c = top[k] if top and k < len(top) and top[k] else None
        if kind == "裸文本" and len(gen) < 32:
            out.append("       注意: 只生成了 %d 个词" % len(gen))
            out.append("       第 %d 个词 %r 的候选: %s" % (k + 1, toks[k], [(tokenizer.decode([t[0]]).replace("\n", "\\n"), pct(t[1])) for t in c[:5]] if c else "(没有)"))
        if kind == "裸文本":
            rec["raw_gen_ids"] = list(gen)
    if other and os.path.exists(other):
        o = json.load(open(other))
        if o.get("raw_gen_ids") and o.get("raw_ids") == raw_ids:
            lp, _ = score(raw_ids + o["raw_gen_ids"])
            rec["tf_on_other"] = {"label": o["label"], "lp": lp, "gen": o["raw_gen_ids"]}
            out.append("  把另一套框架(%s)生成的 32 个词逐个喂给本框架，它们各自的概率: %s" % (
                o["label"], " ".join(pct(x) for x in lp[len(raw_ids):])))
    with open(os.path.join(OUT_DIR, "lp-%s.json" % name), "w") as f:
        json.dump(rec, f)
    print("\n".join(out), flush=True)
