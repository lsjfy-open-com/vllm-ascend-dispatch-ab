"""Single-request time to return the requested one or sixteen tokens; separate trace pass."""
import json
import os
import time
from pathlib import Path

def main():
    started = time.perf_counter()
    from vllm import LLM, SamplingParams
    from service_trial import prompt_for
    trial = os.environ["VARIANT"]
    folder = Path(os.environ["RESULT_DIR"])
    captures = [1, 2, 4, 16, 64, 256]
    hot = [257]
    spec = {"cudagraph_mode": "FULL_AND_PIECEWISE", "cudagraph_capture_sizes": sorted(captures + (hot if trial == "capture" else []))}
    if trial == "compile":
        spec["compile_sizes"] = hot
    llm = LLM(model=os.environ["BENCH_MODEL"], seed=42, tensor_parallel_size=1,
              gpu_memory_utilization=.5, language_model_only=True,
              max_model_len=1024, max_num_seqs=4, max_num_batched_tokens=512,
              enable_prefix_caching=False, async_scheduling=True,
              additional_config={"enable_cpu_binding":True}, compilation_config=spec)
    (folder/"ready.json").write_text(json.dumps({"ready_s":time.perf_counter()-started,"spec":spec}))
    lengths = (64, 95, 96, 127, 128, 192, 257)
    def run(length, output, seed=920):
        prompt = prompt_for(seed, length, length)
        start = time.perf_counter_ns()
        result = llm.generate([{"prompt_token_ids":prompt}], SamplingParams(temperature=0, max_tokens=output,ignore_eos=True),use_tqdm=False)
        elapsed = (time.perf_counter_ns()-start)/1e6
        ids = list(result[0].outputs[0].token_ids)
        assert len(ids)==output
        return dict(length=length,output=output,elapsed_ms=elapsed,ids=ids)
    def switch(mode):
        with (folder/"switch").open("r+b",buffering=0) as f:
            f.write(bytes((mode,)))
    for mode in (1,2):
        switch(mode)
        run(257,1)
    with (folder/"waves.jsonl").open("w",buffering=1) as f:
        for mode in (1,2,2,1,2,1):
            switch(mode)
            for seed in (920,921,922,923):
                print(json.dumps(dict(run(257,1,seed),mode=mode,seed=seed)),file=f)
    (folder/"trace-on").touch()
    with (folder/"diagnostic.jsonl").open("w",buffering=1) as f:
        for mode in (1,2):
            switch(mode)
            for n in (192,256,257,258,272,273):
                for seed in ((920,921,922,923,924,925,926,927) if n==257 else (920,921)):
                    print(json.dumps(dict(run(n,16,seed),mode=mode,seed=seed)),file=f)
    (folder/"trace-on").unlink()
    with (folder/"batch4.jsonl").open("w", buffering=1) as f:
        for mode in (1,2,2,1):
            switch(mode)
            for length in (64,257):
                prompts=[{"prompt_token_ids":prompt_for(943+i,length,length)} for i in range(4)]
                start=time.perf_counter()
                result=llm.generate(prompts, SamplingParams(temperature=0,max_tokens=16,ignore_eos=True),use_tqdm=False)
                print(json.dumps(dict(mode=mode,length=length,ms=1000*(time.perf_counter()-start),ids=[list(r.outputs[0].token_ids) for r in result])),file=f)
if __name__=="__main__":
    main()
