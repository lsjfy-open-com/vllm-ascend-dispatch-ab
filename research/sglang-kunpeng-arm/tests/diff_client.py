"""Is the answer stable, and how close are the candidate words where two versions once differed?

In one earlier run (tests/results/e2e-correct-v1.txt) a request answered "... The city of Dali lies on the edge"
with patch 0009, where every other request answered "... The city of Kunming sits on a high". This script does
three things against a running server:

1. Repeat: the same four prompts as the end-to-end test, four requests at a time, sent exactly the way the
   end-to-end client sends them (text in, streamed, greedy). Every answer's token ids are kept; answers that differ
   from the most common one for the same prompt are listed.
2. Candidates: for the prompt where the answers differed, the probability of each candidate word at that position,
   read by adding the word to the prompt and reading back the probabilities of the added tokens.
3. Stability: the candidate probabilities are read several times.

usage: python diff_client.py <model path> [port] [label] [batches]
"""
import collections
import http.client
import json
import math
import os
import sys
import threading

MODEL, PORT = sys.argv[1], int(sys.argv[2]) if len(sys.argv) > 2 else 30000
LABEL = sys.argv[3] if len(sys.argv) > 3 else "diff"
BATCHES = int(sys.argv[4]) if len(sys.argv) > 4 else 40
PROMPT = ("The city of Kunming sits on a high plateau in south-west China. Because of its mild weather it is often "
          "called the City of Eternal Spring. Lakes, old temples and flower markets draw visitors all year, and the "
          "surrounding mountains offer walking trails with wide views of the valley.")
SP = {"temperature": 0, "max_new_tokens": 16, "ignore_eos": True}
CANDIDATES = (" Kunming", " Dali", " Beijing", " Shanghai", " Lijiang", " Chengdu")

# The way the end-to-end client assembles a streamed answer, taken from that file so the two cannot drift apart.
# the paths can be overridden for a test without a server
_src = open(os.environ.get("E2E_CLIENT_PATH", "/data/kp1207/sglang/tests/e2e_client.py")).read()
_ns = {}
exec(_src[_src.index("def read_stream"):_src.index("def one")], _ns)
read_stream = _ns["read_stream"]

from transformers import AutoTokenizer  # noqa: E402

tok = AutoTokenizer.from_pretrained(MODEL)


def post(body):
    c = http.client.HTTPConnection("127.0.0.1", PORT, timeout=600)
    c.request("POST", "/generate", body=json.dumps(body), headers={"Content-Type": "application/json"})
    r = c.getresponse()
    raw = r.read().decode("utf-8", "replace")
    try:
        return r.status, json.loads(raw)
    except ValueError:
        return r.status, {"raw": raw[:300]}


def e2e_style(text):
    """Exactly the request the end-to-end client sends; returns the generated token ids."""
    conn = http.client.HTTPConnection("127.0.0.1", PORT, timeout=180)
    body = json.dumps({"text": text, "stream": True, "sampling_params": SP})
    conn.request("POST", "/generate", body=body, headers={"Content-Type": "application/json"})
    resp = conn.getresponse()
    chunks = []
    while True:
        line = resp.readline()
        if not line:
            break
        line = line.decode("utf-8", "replace").strip()
        if not line.startswith("data:"):
            continue
        data = line[5:].strip()
        if data == "[DONE]":
            break
        d = json.loads(data)
        chunks.append(d)
        if (d.get("meta_info") or {}).get("finish_reason"):
            break
    conn.close()
    done = (chunks[-1].get("meta_info") or {}).get("completion_tokens") if chunks else None
    last = chunks[-1].get("output_ids") if chunks else None
    if last is not None and done is not None and len(last) == done:
        ids = list(last)
    else:  # incremental streaming: each chunk carries only its new ids
        ids = [t for d in chunks for t in (d.get("output_ids") or [])]
    return {"ids": ids, "text": read_stream(chunks), "done": done, "chunks": len(chunks)}


out, rec = ["== 回答是否稳定 %s" % LABEL], {"label": LABEL}
prompts = ["Passage number %d. " % n + PROMPT for n in (2, 3, 4, 5)]

# 1. Repeat
answers = [collections.Counter() for _ in prompts]
odd = []
failed = []
for b in range(BATCHES):
    res = [None] * 4
    def ask(i):
        try:
            res[i] = e2e_style(prompts[i])
        except Exception as ex:  # keep the other requests of the batch; record it as failed below
            res[i] = None
            print("    (request %d failed: %r)" % (i + 1, ex), flush=True)

    threads = [threading.Thread(target=ask, args=(i,)) for i in range(4)]
    for t in threads:
        t.start()
    for t in threads:
        t.join()
    for i, r in enumerate(res):
        if not r or r["done"] is None:  # the request failed; say so instead of stopping the whole check
            failed.append({"batch": b + 1, "prompt": i + 1})
            continue
        key = tuple(r["ids"])
        answers[i][key] += 1
        if len(answers[i]) > 1 and answers[i][key] == 1:
            odd.append({"batch": b + 1, "prompt": i + 1, "ids": list(key), "text": r["text"][:120]})
rec["repeat"] = [{"prompt": i + 1, "answers": [{"ids": list(k), "times": v, "text": tok.decode(list(k))[:120]}
                                               for k, v in a.most_common()]} for i, a in enumerate(answers)]
rec["odd"] = odd
total = sum(sum(a.values()) for a in answers)
out.append("  1) 四条同时发 %d 批, 共 %d 个请求 (和端到端测试同样的请求形式)" % (BATCHES, total))
for i, a in enumerate(answers):
    out.append("     提示语「Passage number %d」: %d 种回答 -> %s" % (
        i + 1, len(a), " ; ".join("%r ×%d" % (tok.decode(list(k))[13:60], v) for k, v in a.most_common())))
out.append("     没拿到回答的请求 %d 个%s" % (len(failed), (": " + str(failed[:6])) if failed else ""))
rec["failed"] = failed
out.append("     少数回答共 %d 个%s" % (len(odd), (": " + " ; ".join("第 %d 批第 %d 条 %r" % (o["batch"], o["prompt"], o["text"][12:70]) for o in odd[:6])) if odd else ""))


# 2. Candidates
def logprob_of_added(prefix_ids, word):
    """log P(word | prefix): the probabilities of the word's tokens, read from the entries for the added tokens."""
    w = tok.encode(word)
    if not 1 <= len(w) <= 4:
        return None, "切成 %d 个词元, 未读" % len(w), None
    st, r = post({"input_ids": prefix_ids + w, "sampling_params": {"temperature": 0, "max_new_tokens": 1, "ignore_eos": True},
                  "return_logprob": True, "logprob_start_len": 0})
    e = (r.get("meta_info") or {}).get("input_token_logprobs") if isinstance(r, dict) else None
    # the list holds one entry per input token (the first is None) and one more for the token after the input;
    # the added tokens are therefore the entries just before the last one
    if not e or len(e) != len(prefix_ids) + len(w) + 1 or [int(x[1]) for x in e[-1 - len(w):-1]] != w:
        return None, "接口没有按预期返回 (状态码 %s, %d 项)" % (st, len(e or [])), None
    return sum(float(x[0]) for x in e[-1 - len(w):-1]), "倒数第 %d 项起" % (1 + len(w)), len(w)


r0 = e2e_style(prompts[0])
common = answers[0].most_common(1)[0][0] if answers[0] else tuple(r0["ids"])
rec["prefix_ids"] = list(common)
out.append("  2) 在「Passage number 2」这条的回答里, 「The city of」之后各候选词的概率")
# the answer is "\n\nPassage number 3. The city of Kunming sits on a high": keep everything up to "of",
# drop the last five tokens (" Kunming sits on a high")
cut = len(common) - 5
prefix = list(common[:cut])
out.append("     用于读概率的前缀: %r" % tok.decode(prefix))
cands = {}
for w in CANDIDATES:
    reads, where = [], None
    for _ in range(3):
        v, where, tid = logprob_of_added(prefix, w)
        reads.append(v)
    cands[w] = reads
    if None in reads:
        out.append("     %r: 没读到 (%s)" % (w, where))
    else:
        p = [math.exp(v) for v in reads]
        out.append("     %r (%d 个词元): 概率 %.4f / %.4f / %.4f" % (w, tid, p[0], p[1], p[2]))
rec["candidates"] = cands
st, r = post({"input_ids": prefix, "sampling_params": {"temperature": 0, "max_new_tokens": 1, "ignore_eos": True},
              "return_logprob": True, "logprob_start_len": 0})
e = (r.get("meta_info") or {}).get("input_token_logprobs") if isinstance(r, dict) else None
if e:
    out.append("     贪心在这位置选的词: %r, 概率 %.4f (列表共 %d 项, 输入 %d 个词元)" % (
        tok.decode([int(e[-1][1])]), math.exp(float(e[-1][0])), len(e), len(prefix)))
    rec["greedy_here"] = {"id": int(e[-1][1]), "p": math.exp(float(e[-1][0])), "len": len(e)}

json.dump(rec, open(os.environ.get("DIFF_OUT_DIR", "/data/kp1207/sglang/tests") + "/diff-%s.json" % LABEL, "w"), ensure_ascii=False)
print("\n".join(out), flush=True)
