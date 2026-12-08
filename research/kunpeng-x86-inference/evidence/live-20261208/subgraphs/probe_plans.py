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
    hot = [96, 128, 192]
    spec = {"cudagraph_mode": "FULL_AND_PIECEWISE", "cudagraph_capture_sizes": sorted(captures + (hot if trial == "capture" else []))}
    if trial == "compile":
        spec["compile_sizes"] = hot
    llm = LLM(model=os.environ["BENCH_MODEL"], seed=42, tensor_parallel_size=1,
              gpu_memory_utilization=.5, language_model_only=True,
              max_model_len=1024, max_num_seqs=4, max_num_batched_tokens=512,
              enable_prefix_caching=False, async_scheduling=True,
              additional_config={"enable_cpu_binding":False}, compilation_config=spec)
    (folder/"ready.json").write_text(json.dumps({"ready_s":time.perf_counter()-started,"spec":spec}))
    lengths = (64, 95, 96, 127, 128, 192, 257)
    def run(length, output):
        prompt = prompt_for(920, length, length)
        start = time.perf_counter_ns()
        result = llm.generate([{"prompt_token_ids":prompt}], SamplingParams(temperature=0, max_tokens=output,ignore_eos=True),use_tqdm=False)
        elapsed = (time.perf_counter_ns()-start)/1e6
        ids = list(result[0].outputs[0].token_ids)
        assert len(ids)==output
        return dict(length=length,output=output,elapsed_ms=elapsed,ids=ids)
    for n in lengths:
        run(n, 1)
    with (folder/"waves.jsonl").open("w", buffering=1) as f:
        for i,mode in enumerate((0,1,1,0,1,0)):
            with (folder/"switch").open("r+b",buffering=0) as gate:
                gate.write(bytes((mode,0)))
            for n in lengths[::1 if i%2==0 else -1]:
                print(json.dumps(dict(run(n,1),mode=mode,wave=i)),file=f)
    with (folder/"diagnostic.jsonl").open("w",buffering=1) as f:
        for mode in (0,1):
            with (folder/"switch").open("r+b",buffering=0) as gate:
                gate.write(bytes((mode,1)))
            for n in lengths:
                print(json.dumps(dict(run(n,16),mode=mode)),file=f)
if __name__=="__main__":
    main()
