"""Enqueue whole cohorts before engine stepping and retain both scheduler rows and outputs."""
import json
import os
from pathlib import Path
from vllm import LLM, SamplingParams
from service_trial import prompt_for

def main():
    root=Path(os.environ["BENCH_TRIAL_DIR"])
    model=LLM(model=os.environ["BENCH_MODEL"], tensor_parallel_size=1, async_scheduling=True,
              max_model_len=1024,max_num_batched_tokens=512,max_num_seqs=4,gpu_memory_utilization=0.5,
              language_model_only=True,enable_prefix_caching=False,seed=42,
              additional_config={"enable_cpu_binding":False},
              compilation_config={"cudagraph_mode":"FULL_AND_PIECEWISE","cudagraph_capture_sizes":[1,2,4,16,64,256]})
    sampling=SamplingParams(temperature=0,max_tokens=16,ignore_eos=True)
    cohorts=[([64]*4,4*i) for i in range(8)]
    cohorts += [([63,64,65,257],32),([1,16,255,256],36),([64],40)]
    log=Path(os.environ["KP_STEP_TRACE"])
    offset=log.stat().st_size if log.exists() else 0
    for i,(lengths,start) in enumerate(cohorts):
        prompts=[prompt_for(920,start+j,n) for j,n in enumerate(lengths)]
        batch = [{"prompt_token_ids":p} for p in prompts]
        model.sleep(level=0)
        try:
            model.enqueue(batch,sampling,use_tqdm=False)
        finally:
            model.wake_up(tags=["scheduling"])
        outputs=model.wait_for_completion(use_tqdm=False)
        keyed={tuple(o.prompt_token_ids):o for o in outputs}
        outputs=[keyed[tuple(p)] for p in prompts]
        assert [list(o.prompt_token_ids) for o in outputs]==prompts
        tokens=[list(o.outputs[0].token_ids) for o in outputs]
        assert all(len(t)==16 for t in tokens)
        with log.open() as f:
            f.seek(offset)
            timeline=[json.loads(line) for line in f.readlines()]
            offset=f.tell()
        assert timeline, "worker hook did not observe a step"
        with (root/"cohorts.jsonl").open("a") as f:
            f.write(json.dumps(dict(cohort=i,inputs=prompts,outputs=tokens,steps=timeline))+"\n")

if __name__=="__main__":
    main()
