
# Diagnostic worker hook for fixed, pre-enqueued cohorts.
import json as _diag_json
import os as _diag_os
import hashlib as _diag_hash
_diag_prepare = NPUModelRunner._prepare_inputs
_diag_ids = {}
def _record_prepare(self, scheduler_output, num_scheduled_tokens):
    rows = []
    for slot,(rid, count, done) in enumerate(zip(self.input_batch.req_ids[:self.input_batch.num_reqs],
                                num_scheduled_tokens,
                                self.input_batch.num_computed_tokens_cpu)):
        if rid not in _diag_ids:
            size=int(self.input_batch.num_prompt_tokens[slot])
            prompt=self.input_batch.token_ids_cpu[slot,:size].astype("<i4",copy=False)
            _diag_ids[rid]=_diag_hash.sha256(prompt.tobytes()).hexdigest()
        idx=_diag_ids[rid]
        rows.append((idx, int(count), int(done)))
    with open(_diag_os.environ["KP_STEP_TRACE"], "a") as stream:
        stream.write(_diag_json.dumps(rows)+"\n")
    return _diag_prepare(self, scheduler_output, num_scheduled_tokens)
NPUModelRunner._prepare_inputs = _record_prepare
