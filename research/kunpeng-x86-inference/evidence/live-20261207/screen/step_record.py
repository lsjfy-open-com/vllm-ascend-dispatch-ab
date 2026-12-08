
# Diagnostic worker hook for fixed, pre-enqueued cohorts.
import json as _diag_json
import os as _diag_os
_diag_prepare = NPUModelRunner._prepare_inputs
_diag_ids = {}
def _record_prepare(self, scheduler_output, num_scheduled_tokens):
    rows = []
    for rid, count, done in zip(self.input_batch.req_ids[:self.input_batch.num_reqs],
                                num_scheduled_tokens,
                                self.input_batch.num_computed_tokens_cpu):
        idx = _diag_ids.setdefault(rid, len(_diag_ids))
        rows.append((idx, int(count), int(done)))
    with open(_diag_os.environ["KP_STEP_TRACE"], "a") as stream:
        stream.write(_diag_json.dumps(rows)+"\n")
    return _diag_prepare(self, scheduler_output, num_scheduled_tokens)
NPUModelRunner._prepare_inputs = _record_prepare
