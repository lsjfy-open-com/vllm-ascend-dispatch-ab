"""End-to-end first-token latency of a running sglang HTTP server.

Measures the whole path a request takes: HTTP request -> tokenizer -> scheduler -> input processing -> sampling ->
detokenizer -> the first streamed token. This is the number that the single-step script (card_host_or_device.py)
does not cover.

usage: python e2e_client.py <warm-up requests> <measured batches> [port] [requests sent at once]
The prompt is fixed text (about 60 tokens); sampling is greedy, 16 output tokens, no early stop.
The answer is assembled from the streamed chunks by `read_stream`.
With more than one request sent at once, every request gets a different prompt (a different number sentence in
front), so that no two requests share a prefix.
"""
import hashlib
import http.client
import json
import statistics
import sys
import threading
import time

WARM, N = int(sys.argv[1]), int(sys.argv[2])
PORT = int(sys.argv[3]) if len(sys.argv) > 3 else 30000
C = int(sys.argv[4]) if len(sys.argv) > 4 else 1
_counter = [0]
_lock = threading.Lock()


def next_prompt():
    """A prompt nobody has used before in this run."""
    with _lock:
        _counter[0] += 1
        n = _counter[0]
    return ("Passage number %d. " % n) + PROMPT
PROMPT = ("The city of Kunming sits on a high plateau in south-west China. Because of its mild weather it is often "
          "called the City of Eternal Spring. Lakes, old temples and flower markets draw visitors all year, and the "
          "surrounding mountains offer walking trails with wide views of the valley.")


def read_stream(chunks):
    """The complete answer from the chunks of one streamed response, as a string."""
    # sglang streams in one of two ways. By default every chunk carries the whole answer so far; with incremental
    # streaming every chunk carries only the new part. Adding the chunks up is right only for the second way: for
    # the first it repeats the beginning of the answer many times (earlier runs recorded exactly that as "output").
    # meta_info.completion_tokens is the number of tokens generated so far in both ways, and output_ids holds the
    # ids in the chunk: all of them in the first way, only the new ones in the second.
    # A chunk carries the whole answer so far when the number of ids in it equals completion_tokens; the one
    # exception is the first chunk of the second way, where both readings give the same text anyway.
    text = ""
    for d in chunks:
        piece, ids = d.get("text") or "", d.get("output_ids")
        done = (d.get("meta_info") or {}).get("completion_tokens")
        if ids is not None and done is not None:
            whole = len(ids) == done
        else:  # no ids in the answer: the whole answer so far starts with everything received before it
            whole = bool(text) and piece.startswith(text)
        if piece:
            text = piece if whole else text + piece
    return text


def one(prompt):
    conn = http.client.HTTPConnection("127.0.0.1", PORT, timeout=180)
    body = json.dumps({"text": prompt, "stream": True,
                       "sampling_params": {"temperature": 0, "max_new_tokens": 16, "ignore_eos": True}})
    t0 = time.perf_counter()
    conn.request("POST", "/generate", body=body, headers={"Content-Type": "application/json"})
    resp = conn.getresponse()
    first, text, prompt_tokens, completion_tokens, chunks = None, "", None, None, []
    while True:
        chunk = resp.readline()
        if not chunk:
            break
        line = chunk.decode("utf-8", "replace").strip()
        if not line.startswith("data:"):
            continue
        data = line[5:].strip()
        if data == "[DONE]":
            break
        d = json.loads(data)
        piece = d.get("text", "")
        if first is None and piece:
            first = time.perf_counter() - t0
        meta = d.get("meta_info") or {}
        prompt_tokens = meta.get("prompt_tokens", prompt_tokens)
        completion_tokens = meta.get("completion_tokens", completion_tokens)
        chunks.append(d)
        if meta.get("finish_reason"):
            break
    text = read_stream(chunks)
    output_ids = [t for d in chunks[-1:] for t in (d.get("output_ids") or [])]
    total = time.perf_counter() - t0
    conn.close()
    return {"prompt": prompt, "first_token_ms": round(first * 1e3, 2) if first is not None else None, "total_ms": round(total * 1e3, 2),
            "prompt_tokens": prompt_tokens, "completion_tokens": completion_tokens,
            "output_sha1_8": hashlib.sha1(text.encode()).hexdigest()[:8], "output": text[:160], "output_ids": output_ids}


def batch(c):
    """Send c requests at once; return their results in the order sent."""
    out = [None] * c
    prompts = [next_prompt() for _ in range(c)]
    threads = [
        threading.Thread(target=lambda i=i: out.__setitem__(i, one(prompts[i])))
        for i in range(c)
    ]
    for t in threads:
        t.start()
    for t in threads:
        t.join()
    return out


for _ in range(WARM):
    batch(C)
rows = [r for _ in range(N) for r in batch(C)]
ttft = [r["first_token_ms"] for r in rows if r["first_token_ms"] is not None]
print("HOSTCARD " + json.dumps({"tag": "e2e", "warmup": WARM, "measured_batches": N, "requests_at_once": C, "measured": len(rows),
                                "first_token_median_ms": round(statistics.median(ttft), 2),
                                "first_token_min_ms": min(ttft), "first_token_max_ms": max(ttft),
                                "per_request": rows}))
