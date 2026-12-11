"""Correctness diagnosis of a running sglang server, through /generate only.

Only the probability of the tokens that were actually fed in or actually generated is requested (no candidate
lists): sglang's candidate-list code path needs a Triton kernel that does not compile on this machine.

The tests separate "processing the input" from "generating token by token":
  1. fill-in-the-blank, teacher forced: the answer is part of the input, so only input processing is involved;
  2. context sensitivity: the same continuation after a related text, an unrelated text, and no text;
  3. natural text against its shuffled tokens, teacher forced;
  4. greedy generation, 32 tokens, with the probability of every generated token;
  5. is the greedy choice really the most probable token: the chosen token is compared with other tokens that are
     forced into the same position (teacher forced).

usage: python diag_client.py <model path> [port] [label]
"""
import json
import math
import random
import sys
import urllib.request

MODEL = sys.argv[1]
PORT = sys.argv[2] if len(sys.argv) > 2 else "30000"
LABEL = sys.argv[3] if len(sys.argv) > 3 else "diag"
URL = "http://127.0.0.1:%s/generate" % PORT

CLOZE = [
    ("The capital of France is", " Paris"),
    ("Two plus two equals", " four"),
    ("The largest planet in the solar system is", " Jupiter"),
    ("Water boils at a temperature of 100 degrees", " Celsius"),
    ("The city of Kunming sits on a high plateau in south-west China. Because of its mild weather it is often "
     "called the City of", " Eternal Spring."),
]
OPEN = ("The city of Kunming sits on a high plateau in south-west China. Because of its mild weather it is often "
        "called the City of Eternal Spring. Lakes, old temples and flower markets draw visitors all year, and the "
        "surrounding mountains offer walking trails with wide views of the valley.")
CONT = (" Eternal Spring. Lakes, old temples and flower markets draw visitors all year, and the surrounding "
        "mountains offer walking trails.")
UNRELATED = ("Regular exercise improves sleep quality and reduces stress. A balanced diet with plenty of vegetables "
             "gives the body the vitamins and minerals that it needs to stay healthy and strong through the year.")
CANDIDATES = ["\n", "\n\n", " The", " It", " In", " This", " Kunming", " Yunnan", " K", " Pass", " Passage", ".", " Spring",
              " City", " The city", " Because", " Eternal"]

from transformers import AutoTokenizer  # noqa: E402

tok = AutoTokenizer.from_pretrained(MODEL)
out, rec = [], {"label": LABEL}
_shown = [False, False]


def enc(s):
    return tok.encode(s, add_special_tokens=False)


def pct(x):
    return "%.3f" % math.exp(x)


def call(ids, n_new=1):
    """(probability of every input token except the first, probability of every generated token)."""
    req = {"input_ids": ids, "sampling_params": {"temperature": 0, "max_new_tokens": n_new, "ignore_eos": True},
           "return_logprob": True, "logprob_start_len": 0}
    r = urllib.request.urlopen(urllib.request.Request(
        URL, data=json.dumps(req).encode(), headers={"Content-Type": "application/json"}), timeout=600)
    m = json.loads(r.read())["meta_info"]
    if not _shown[0]:
        _shown[0] = True
        out.append("  (接口返回的原始样例) input_token_logprobs[:3] = %s ; output_token_logprobs[:2] = %s" % (
            str(m.get("input_token_logprobs"))[:300], str(m.get("output_token_logprobs"))[:200]))
    raw_in = m.get("input_token_logprobs") or []
    raw_gen = m.get("output_token_logprobs") or []
    # a position without a prediction (the first token, which nothing predicts) carries None instead of a number
    none_at = [i for i, e in enumerate(raw_in) if not e or e[0] is None]
    if none_at != [0] and not _shown[1]:
        _shown[1] = True
        out.append("  (注意) 输入里有 %d / %d 个位置没有预测值，位置是 %s" % (len(none_at), len(raw_in), str(none_at[:12])))
    lp_in = [0.0 if (not e or e[0] is None) else float(e[0]) for e in raw_in]
    lp_gen = [(float(e[0]), int(e[1]), e[2] if len(e) > 2 else None) for e in raw_gen if e and e[0] is not None]
    if len(lp_in) != len(ids):
        out.append("  (注意) 输入 %d 个词，接口返回 %d 个位置的概率" % (len(ids), len(lp_in)))
    return lp_in, lp_gen


def forced(ids, word):
    """Probability of the first token of `word` when it follows `ids` (teacher forced)."""
    ext = enc(word)
    if len(ext) != 1:
        raise ValueError("not a single token: %d tokens" % len(ext))
    lp, _ = call(ids + ext)
    return lp[-1]


def mean_lp(ids):
    lp, _ = call(ids)
    return sum(lp[1:]) / max(1, len(lp) - 1), lp


out.append("== 诊断 %s" % LABEL)

# 1. fill in the blank, teacher forced
rec["cloze"] = []
for s, nxt in CLOZE:
    ids = enc(s + nxt)
    lp, _ = call(ids)
    n = len(enc(s))
    ps = [pct(x) for x in lp[n:]]
    rec["cloze"].append([s, lp[n:]])
    out.append("  [1 处理输入] %-58.58s 接着的词的概率: %s" % (s, " ".join("%s=%s" % (repr(t), p) for t, p in zip(tok.convert_ids_to_tokens(ids[n:]), ps))))

# 2. context sensitivity
c_ids, a_ids, b_ids = enc(CONT), enc(OPEN), enc(UNRELATED)
la, _ = call(a_ids + c_ids)
lb, _ = call(b_ids + c_ids)
l0, _ = call(c_ids)
n = len(c_ids)
ca, cb, c0 = sum(la[-n:]), sum(lb[-n:]), sum(l0[1:])
rec["context"] = [ca, cb, c0]
out.append("  [2 处理输入] 同一段续写（%d 个词）的总对数概率: 接在相关文字后面 %.1f, 接在无关文字后面 %.1f, 单独出现 %.1f" % (n, ca, cb, c0))
out.append("                相关文字最后一句: ...%s" % OPEN[-60:])
out.append("                续写开头: %r" % CONT[:50])

# 3. natural against shuffled
ids = enc(OPEN)
mn, lp_n = mean_lp(ids)
rnd = random.Random(0)
sh = ids[:]
rnd.shuffle(sh)
ms, _ = mean_lp(sh)
rec["natural"] = [mn, ms]
out.append("  [3 处理输入] 每个词的平均对数概率: 通顺的文字 %.2f (%d 词), 同一批词打乱顺序 %.2f" % (mn, len(ids), ms))

# 4. greedy generation
ids = enc(OPEN)
_, g = call(ids, 32)
rec["gen"] = [[a, b] for a, b, _ in g]
text = tok.decode([t for _, t, _ in g])
out.append("  [4 逐词生成] 贪心生成的 32 个词: %r" % text)
out.append("                每个词的概率: %s" % " ".join(pct(a) for a, _, _ in g))
chat = tok.apply_chat_template([{"role": "user", "content": "Introduce the city of Kunming in one sentence."}],
                               tokenize=False, add_generation_prompt=True)
_, gc = call(tok.encode(chat), 32)
out.append("  [4 逐词生成] 对话格式提问「一句话介绍昆明」: %r" % tok.decode([t for _, t, _ in gc]))
out.append("                每个词的概率: %s" % " ".join(pct(a) for a, _, _ in gc))
rec["gen_chat"] = [[a, b] for a, b, _ in gc]

# 5. is the greedy choice the most probable token
_, g1 = call(ids, 1)
best_lp, best_id = g1[0][0], g1[0][1]
rows = []
for w in CANDIDATES:
    try:
        rows.append((forced(ids, w), w))
    except Exception as e:  # the server refused this request; report it instead of stopping
        rows.append((float("nan"), "%s (%s)" % (w, e)))
try:
    o = json.load(open("/data/kp1207/sglang/tests/lp-vllm.json"))
    if o.get("raw_ids") == ids:
        for t in o["raw_gen_ids"][:6]:
            lp, _ = call(ids + [t])
            rows.append((lp[-1], "(vLLM 选的) %r" % tok.decode([t])))
except Exception:
    pass
rows.sort(key=lambda r: -r[0] if r[0] == r[0] else 1e9)
rec["argmax"] = [[best_lp, best_id], rows]
out.append("  [5 取样] 贪心选的词是 %r (对数概率 %.3f)" % (tok.decode([best_id]), best_lp))
for lp, w in rows[:8]:
    flag = "  <-- 比贪心选的词概率更高" if lp == lp and lp > best_lp + 1e-3 else ""
    out.append("                强制换成 %-28r 对数概率 %.3f%s" % (w, lp, flag))
out.append("  [5 取样] 结论: %s" % ("取样有问题，贪心没有选概率最高的词" if any(r[0] == r[0] and r[0] > best_lp + 1e-3 for r in rows)
                              else "取样的词在这 %d 个候选里概率最高" % len(rows)))

low = sum(1 for a, _, _ in g if a < -2)
out.append("  总结: 处理输入一步 %s；逐词生成一步 %s；取样 %s" % (
    "看起来正常（填空答案概率高、通顺文字远比打乱后可能、续写受上下文影响）"
    if min(sum(r[1]) for r in rec["cloze"]) > -1.0 and ca > cb + 2 and mn > ms + 1 else "可疑",
    "正常（生成通顺，32 个词里概率低于 0.14 的有 %d 个）" % low if low <= 3 else "可疑（生成不通顺，32 个词里有 %d 个概率低于 0.14）" % low,
    rec["argmax"] and ("有问题" if any(r[0] == r[0] and r[0] > best_lp + 1e-3 for r in rows) else "在这组候选里没有发现问题")))
json.dump(rec, open("/data/kp1207/sglang/tests/diag-%s.json" % LABEL, "w"))
print("\n".join(out), flush=True)
