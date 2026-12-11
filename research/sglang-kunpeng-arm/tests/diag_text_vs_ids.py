"""Same prompt sent to a running sglang server in several ways: does the answer depend on how the request is sent?

Ways: (1) text, answer not streamed; (2) text, answer streamed; (3) token ids made by the client; (4) chat completions;
(5) plain completions. For each way the script prints the token ids the server derived from the input (from the
per-token probabilities), the token ids it generated, the text it returned, and the text the client gets by decoding
the generated ids itself.

usage: python diag_text_vs_ids.py <model path> [port] [label]
"""
import http.client
import json
import sys

MODEL = sys.argv[1]
PORT = int(sys.argv[2]) if len(sys.argv) > 2 else 30000
LABEL = sys.argv[3] if len(sys.argv) > 3 else "text-vs-ids"
SP = {"temperature": 0, "max_new_tokens": 24, "ignore_eos": True}
OPEN = ("The city of Kunming sits on a high plateau in south-west China. Because of its mild weather it is often "
        "called the City of Eternal Spring. Lakes, old temples and flower markets draw visitors all year, and the "
        "surrounding mountains offer walking trails with wide views of the valley.")

from transformers import AutoTokenizer  # noqa: E402

tok = AutoTokenizer.from_pretrained(MODEL)
out = ["== 文字方式和词编号方式的对比 %s" % LABEL]
client_ids = tok.encode(OPEN)                       # the way the client would send it
client_ids_nospecial = tok.encode(OPEN, add_special_tokens=False)
out.append("  客户端自己切分: %d 个词 (不加特殊符号时 %d 个); 开头 %s, 结尾 %s" % (
    len(client_ids), len(client_ids_nospecial), client_ids[:6], client_ids[-4:]))


def post(path, body):
    c = http.client.HTTPConnection("127.0.0.1", PORT, timeout=600)
    c.request("POST", path, body=json.dumps(body), headers={"Content-Type": "application/json"})
    r = c.getresponse()
    return r.status, r.read().decode("utf-8", "replace")


def ids_of(entries):
    return [int(e[1]) for e in (entries or []) if e and len(e) > 1 and e[1] is not None]


def show(name, status, text, m, gen_ids):
    in_ids = ids_of(m.get("input_token_logprobs")) if m else []
    same_in = "和客户端切分相同" if in_ids == client_ids else ("和客户端切分不同" if in_ids else "没有返回")
    if in_ids and in_ids != client_ids:
        k = next((i for i, (a, b) in enumerate(zip(in_ids, client_ids)) if a != b), min(len(in_ids), len(client_ids)))
        same_in += "（第 %d 个位置起: 服务器 %s, 客户端 %s）" % (k, in_ids[k:k + 6], client_ids[k:k + 6])
    out.append("  [%s] 状态码 %s" % (name, status))
    out.append("      输入的词: %d 个, %s" % (len(in_ids), same_in))
    if in_ids:
        out.append("      服务器切分后再翻回文字: %r" % tok.decode(in_ids)[:150])
    out.append("      生成的词编号: %s" % gen_ids)
    out.append("      生成的词编号由客户端翻成文字: %r" % (tok.decode(gen_ids) if gen_ids else ""))
    out.append("      服务器返回的文字: %r" % text[:200])


st, raw = post("/generate", {"text": OPEN, "sampling_params": SP, "return_logprob": True, "logprob_start_len": 0})
o = json.loads(raw)
show("文字, 不流式", st, o.get("text", ""), o.get("meta_info"), ids_of(o.get("meta_info", {}).get("output_token_logprobs")))

# streamed: collect both the pieces and the final record
pieces, last = "", {}
c = http.client.HTTPConnection("127.0.0.1", PORT, timeout=600)
c.request("POST", "/generate", body=json.dumps({"text": OPEN, "sampling_params": SP, "stream": True}),
          headers={"Content-Type": "application/json"})
r = c.getresponse()
while True:
    line = r.readline()
    if not line:
        break
    line = line.decode("utf-8", "replace").strip()
    if not line.startswith("data:"):
        continue
    d = line[5:].strip()
    if d == "[DONE]":
        break
    d = json.loads(d)
    pieces += d.get("text", "")
    last = d
out.append("  [文字, 流式] 状态码 %s" % r.status)
out.append("      服务器返回的文字: %r" % pieces[:200])
out.append("      最后一条记录里的完整文字: %r" % str(last.get("text", ""))[:200])
if last.get("meta_info"):
    out.append("      生成的词编号: %s" % ids_of(last["meta_info"].get("output_token_logprobs")))

st, raw = post("/generate", {"input_ids": client_ids, "sampling_params": SP, "return_logprob": True, "logprob_start_len": 0})
o = json.loads(raw)
show("词编号, 不流式", st, o.get("text", ""), o.get("meta_info"), ids_of(o.get("meta_info", {}).get("output_token_logprobs")))

st, raw = post("/v1/completions", {"model": "x", "prompt": OPEN, "max_tokens": 24, "temperature": 0})
try:
    o = json.loads(raw)
    out.append("  [标准补全接口 /v1/completions] 状态码 %s, 文字: %r" % (st, o["choices"][0]["text"][:200]))
except Exception:
    out.append("  [标准补全接口 /v1/completions] 状态码 %s, 原始返回: %r" % (st, raw[:300]))

st, raw = post("/v1/chat/completions", {"model": "x", "max_tokens": 48, "temperature": 0,
                                        "messages": [{"role": "user", "content": "Use one sentence to introduce the city of Kunming."}]})
try:
    o = json.loads(raw)
    msg = o["choices"][0]["message"]
    out.append("  [对话接口 /v1/chat/completions] 状态码 %s, 回答: %r ; 思考过程: %r" % (
        st, str(msg.get("content"))[:200], str(msg.get("reasoning_content"))[:200]))
except Exception:
    out.append("  [对话接口 /v1/chat/completions] 状态码 %s, 原始返回: %r" % (st, raw[:300]))

json.dump(out, open("/data/kp1207/sglang/tests/diag-%s.json" % LABEL, "w"), ensure_ascii=False)
print("\n".join(out), flush=True)
