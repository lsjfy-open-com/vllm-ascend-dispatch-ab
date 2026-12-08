"""Create a conservative experimental TP1 dispatch profile in a private source copy."""
from pathlib import Path
import sys
src=Path(sys.argv[1])
text=src.read_text()
before='''            if force_eager:
                return (CUDAGraphMode.NONE, BatchDescriptor(num_tokens_padded))'''
after='''            # Preserve normal dummy/capture handling. On real non-uniform steps,
            # restrict PIECEWISE to a single fresh, unpadded 64-token prefill.
            limit_prefill = (
                force_uniform_decode is None and not uniform_decode
                and not (num_reqs == 1 and num_tokens == 64
                         and max_num_scheduled_tokens == 64
                         and self.input_batch.num_computed_tokens_cpu[0] == 0)
            )
            if force_uniform_decode is None and not uniform_decode:
                stamp = (num_reqs, num_tokens, bool(limit_prefill))
                if not hasattr(self, '_research_prefill_shapes'):
                    self._research_prefill_shapes = set()
                if stamp not in self._research_prefill_shapes:
                    self._research_prefill_shapes.add(stamp)
                    logger.info('research prefill requests=%d tokens=%d forced_none=%s', *stamp)
            if force_eager or limit_prefill:
                return (CUDAGraphMode.NONE, BatchDescriptor(num_tokens_padded))'''
assert text.count(before)==1
src.write_text(text.replace(before,after))
