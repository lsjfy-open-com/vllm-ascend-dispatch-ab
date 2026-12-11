"""Correctness probe with sglang on the same weights, to compare with ref_vllm.py.

Work-arounds (environment and test switches, not contributions): SGLANG_MAMBA_SSM_DTYPE=bfloat16 and kp_serve.py
(the sampling operator's torch-native implementation). kp_serve is imported at module top level so that the worker
processes sglang spawns with "spawn" apply the same switch.

usage: SGLANG_MAMBA_SSM_DTYPE=bfloat16 python ref_sglang.py <model> [source dir, default src-v1]
"""
import sys

sys.path.insert(0, "/data/kp1207/sglang/tests")
import kp_serve  # noqa: F401,E402  (switches the sampling operator)
from ref_probe import run  # noqa: E402

from transformers import AutoTokenizer  # noqa: E402

if __name__ == "__main__":
    model = sys.argv[1]
    src = sys.argv[2] if len(sys.argv) > 2 else "src-v1"
    tok = AutoTokenizer.from_pretrained(model)
    import sglang  # noqa: E402
    from sglang.srt.entrypoints.engine import Engine  # noqa: E402

    assert sglang.__file__.startswith("/data/kp1207/sglang/%s/" % src), sglang.__file__
    eng = Engine(model_path=model, device="npu", dtype="bfloat16", mem_fraction_static=0.85, max_running_requests=4,
                 context_length=4096, disable_cuda_graph=True, log_level="warning")


    def score(ids, n_new=1):
        # top_logprobs_num is 0 on purpose: sglang's top-k log-probability code uses a Triton kernel that does not
        # compile with the triton version installed on this machine.
        sp = {"temperature": 0, "max_new_tokens": n_new, "ignore_eos": True}
        o = eng.generate(input_ids=ids, sampling_params=sp, return_logprob=True, logprob_start_len=0, top_logprobs_num=0)
        m = o["meta_info"]
        if n_new == 1:
            # each entry is [log-probability, token id, token text]; the first one is None (nothing predicts token 0)
            v = [e for e in (m.get("input_token_logprobs") or []) if e]
            lp = [0.0] + [float(e[0]) for e in v]
            if len(lp) < len(ids):
                print("input_token_logprobs:", m.get("input_token_logprobs"), "want", len(ids), flush=True)
            return lp, [None] * len(lp)
        v = [e for e in (m.get("output_token_logprobs") or []) if e]
        gen = [int(e[1]) for e in v]
        return gen, [None] * len(gen)


    run(tok, score, "sglang %s（%s）, 绕法: 16 位循环状态 + 取样换实现" % (getattr(sglang, "__version__", "?"), src),
        name="sglang-%s" % src, other="/data/kp1207/sglang/tests/lp-vllm.json")
