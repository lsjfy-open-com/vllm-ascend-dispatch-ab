"""Instrument a private MRV1 source copy for an interleaved position-preparation experiment."""
import sys
from pathlib import Path

path = Path(sys.argv[1])
s = path.read_text()
start = '        req_indices = np.repeat(self.arange_np[:num_reqs], num_scheduled_tokens)'
stop = '        if self.use_dcp:'
a = s.index(start, s.index('    def _prepare_inputs('))
b = s.index(stop, a)
old = s[a:b]
mid = old[old.index('        # Get the attention state.'):old.index('        # Get positions.')].rstrip()
pos = old[old.index('        # Get positions.'):].rstrip()
methods = '''
    def _screen_prepare_positions(self, counts, n, total, direct):
        positions = self._positions_np_buf[:total]
        if direct and n == 1:
            rows = np.zeros(total, dtype=self.arange_np.dtype)
            cumulative = np.array([total], dtype=np.int64)
            self.query_pos.np[:total] = self.arange_np[:total]
            np.add(self.arange_np[:total], self.input_batch.num_computed_tokens_cpu[0], out=positions)
        elif direct and n == total and np.all(counts == 1):
            rows = self.arange_np[:n].copy()
            cumulative = np.arange(1, n + 1, dtype=np.int64)
            self.query_pos.np[:n] = 0
            positions[:] = self.input_batch.num_computed_tokens_cpu[:n]
        else:
            rows = np.repeat(self.arange_np[:n], counts)
            cumulative = self._get_cumsum_and_arange(counts, self.query_pos.np)
            np.add(self.input_batch.num_computed_tokens_cpu[rows],
                   self.query_pos.np[:cumulative[-1]], out=positions)
        return rows, cumulative, positions

'''
init = '''        import mmap
        import os
        from concurrent.futures import ThreadPoolExecutor
        with open(os.environ["KP_POSITION_MODE"], "rb") as mode_file:
            self._screen_mode = mmap.mmap(mode_file.fileno(), 0, access=mmap.ACCESS_READ)
        self._screen_pool = ThreadPoolExecutor(max_workers=1, thread_name_prefix="kp-positions")
'''
needle='        self.lookback_token_ids:'
assert needle in s
new = '''        screen_mode = self._screen_mode[0]
        use_helper = screen_mode == 1
        direct = screen_mode == 2 and not self.use_dcp and not self.speculative_config
        if use_helper:
            pending = self._screen_pool.submit(self._screen_prepare_positions, num_scheduled_tokens,
                                               num_reqs, total_num_scheduled_tokens, False)
        elif not direct:
            req_indices = np.repeat(self.arange_np[:num_reqs], num_scheduled_tokens)
        try:
''' + '\n'.join('    '+line if line else '' for line in mid.splitlines()) + '''
        finally:
            if use_helper:
                req_indices, cu_num_tokens, positions_np = pending.result()
        if direct:
            req_indices, cu_num_tokens, positions_np = self._screen_prepare_positions(
                num_scheduled_tokens, num_reqs, total_num_scheduled_tokens, True)
        elif not use_helper:
''' + '\n'.join('    '+line if line else '' for line in pos.splitlines()) + '\n\n'
s=s[:a]+new+s[b:]
s=s.replace(needle,init+needle,1)
s=s.replace('    def _prepare_inputs(',methods+'    def _prepare_inputs(',1)
compile(s,str(path),"exec")
path.write_text(s)
