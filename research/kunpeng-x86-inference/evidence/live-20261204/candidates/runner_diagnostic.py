
# Research overlay. Measure inclusive wall and caller CPU for the first four
# fixed-length request waves after graph warmup. Attach only to this process.
import functools as _research_functools
import json as _research_json
import os as _research_os
import time as _research_time

def _research_span(method):
    @_research_functools.wraps(method)
    def measured(*args, **kwargs):
        start = _research_time.monotonic_ns()
        cpu = _research_time.thread_time_ns()
        try:
            return method(*args, **kwargs)
        finally:
            cpu_ns = _research_time.thread_time_ns() - cpu
            end = _research_time.monotonic_ns()
            _research_records.append((method.__name__, start, end, cpu_ns))
            if method.__name__ == "sample_tokens":
                with open(_research_os.path.join(_research_os.environ["BENCH_TRIAL_DIR"], "worker-stages-%d.jsonl" % _research_os.getpid()),"a") as file:
                    file.write(_research_json.dumps(_research_records)+"\n")
                _research_records.clear()
    return measured
_research_records = []
for _research_name in ("execute_model", "_update_states", "_prepare_inputs", "_prepare_device_metadata_for_forward",
                       "_build_attention_metadata","_model_forward","sample_tokens","_sample","_update_states_after_model_execute"):
    setattr(NPUModelRunner, _research_name, _research_span(getattr(NPUModelRunner,_research_name)))
