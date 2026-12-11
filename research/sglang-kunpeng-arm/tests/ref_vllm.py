"""Reference probe with vLLM + vLLM-Ascend on the same weights (read-only use of the existing vLLM installation)."""
import sys

sys.path.insert(0, "/data/kp1207/sglang/tests")
from ref_probe import run  # noqa: E402

from transformers import AutoTokenizer  # noqa: E402
from vllm import LLM, SamplingParams  # noqa: E402
from vllm.inputs import TokensPrompt  # noqa: E402

if __name__ == "__main__":
    model = sys.argv[1]
    quant = None if len(sys.argv) > 2 and sys.argv[2] == "none" else "ascend"
    tok = AutoTokenizer.from_pretrained(model)
    llm = LLM(model=model, quantization=quant, dtype="bfloat16", max_model_len=4096, max_num_seqs=4, seed=0,
              enforce_eager=True, gpu_memory_utilization=0.85, language_model_only=True)


    def top5(d):
        return sorted(((k, v.logprob) for k, v in d.items()), key=lambda kv: -kv[1])[:5]


    def score(ids, n_new=1):
        o = llm.generate([TokensPrompt(prompt_token_ids=ids)],
                         SamplingParams(temperature=0, max_tokens=n_new, logprobs=5, prompt_logprobs=5 if n_new == 1 else None))[0]
        c = o.outputs[0]
        if n_new == 1:
            lp, top = [0.0], [None]
            for i in range(1, len(ids)):
                lp.append(o.prompt_logprobs[i][ids[i]].logprob)
                top.append(top5(o.prompt_logprobs[i]))
            return lp, top
        return list(c.token_ids), [top5(d) for d in c.logprobs]


    run(tok, score, "vLLM %s + vLLM-Ascend, 量化设置 %s" % (__import__("vllm").__version__, quant), name="vllm",
        other="/data/kp1207/sglang/tests/lp-sglang-src-v1.json")
