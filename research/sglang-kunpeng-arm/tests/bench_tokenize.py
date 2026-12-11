"""No-card measurement of the tokenizer and detokenizer stages on Kunpeng, with the Qwen3.5-4B tokenizer.

These two stages run in their own processes and never touch the card, so what is measured here is their real host cost:
  - tokenizer:    encode one prompt of about 64 tokens (what the request pays before it reaches the scheduler);
  - detokenizer:  what one streaming step pays, i.e. batch-decode the short token window each request has not sent yet
                  (the detokenizer is incremental: it decodes a window, not the whole sequence).
The sampler stage is not measured: Ascend sampling calls torch_npu operators, which need the card.

Run (Kunpeng):   python bench_tokenize.py
"""
import json
import statistics
import time

from transformers import AutoTokenizer

MODEL = "/mnt/moark-models/Qwen3.5-4B"


def timeit(fn, n, repeat=7):
    meds = []
    for _ in range(repeat):
        ts = []
        for _ in range(n):
            t = time.perf_counter()
            fn()
            ts.append((time.perf_counter() - t) * 1e6)
        meds.append(statistics.median(ts))
    return round(min(meds), 1), round(statistics.median(meds), 1)


def emit(item, n, us):
    print(json.dumps({"tag": "tokenize", "item": item, "runs": n, "us_min": us[0], "us_median": us[1]}))


def main():
    tok = AutoTokenizer.from_pretrained(MODEL)
    emit("environment", 1, (0, 0))
    print(json.dumps({"tag": "tokenize", "item": "tokenizer", "fast": tok.is_fast, "class": type(tok).__name__}))
    prompts = [
        "请用三句话介绍一下鲲鹏 920 处理器的架构特点，并说明它在人工智能推理场景下的优势和不足。",
        "Write a short Python function that merges two sorted lists into one sorted list, with a brief explanation.",
        "Summarize the causes of the French Revolution in two paragraphs, then list three long-term consequences.",
    ]
    ids = [tok.encode(p) for p in prompts]
    print(json.dumps({"tag": "tokenize", "item": "prompt token counts", "counts": [len(x) for x in ids]}))
    for p, n in zip(prompts, [len(x) for x in ids]):
        lo, med = timeit(lambda: tok.encode(p), 2000)
        emit(f"encode one prompt of {n} tokens", 2000, (lo, med))
    lo, med = timeit(lambda: tok(prompts), 1000)
    emit("encode a batch of 3 prompts (library batch call)", 1000, (lo, med))

    # Detokenizer, one streaming step: each request decodes the tokens since its last clean cut.
    gen = ids[0][:16]
    windows = [gen[i : i + 2] for i in range(0, 14)]
    for bs in (1, 4, 32):
        rows = [windows[i % len(windows)] for i in range(bs)]

        def step():
            tok.batch_decode(rows, skip_special_tokens=True, spaces_between_special_tokens=True)
            tok.batch_decode([r[:-1] for r in rows], skip_special_tokens=True, spaces_between_special_tokens=True)

        lo, med = timeit(step, 1000)
        emit(f"detokenize one streaming step, batch {bs}, window of 2 tokens (read and suffix halves)", 1000, (lo, med))
    lo, med = timeit(lambda: tok.decode(ids[0][:80], skip_special_tokens=True), 2000)
    emit("decode a whole 80-token answer at once (non-streaming request)", 2000, (lo, med))


if __name__ == "__main__":
    main()
