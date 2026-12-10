"""Diagnostic only: per-step host ledger inside the GDN prefill op.

Enabled only when KP_GDN_PROBE is set (output path prefix). Loaded through
PYTHONPATH as ``sitecustomize``; patches vllm_ascend.ops.gdn right after import.
Each step records wall time (perf_counter_ns) and this thread's CPU time
(thread_time_ns). wall - cpu = time the thread was not running (waiting or
descheduled). No profiler is involved.
"""
import os

_prefix = os.environ.get("KP_GDN_PROBE")

if _prefix:
    import atexit
    import hashlib
    import importlib.abc
    import importlib.util
    import inspect
    import json
    import signal
    import sys
    import threading
    import time

    _pc = time.perf_counter_ns
    _tt = time.thread_time_ns
    _buf = []
    _lock = threading.Lock()
    _path = f"{_prefix}.{os.getpid()}.jsonl"
    _variant = os.environ.get("KP_GDN_PROBE_VARIANT", "")  # "" full | noclock | noflush
    _in_mark = [0]

    def _mark(name, fn, *args, **kwargs):
        if _in_mark[0]:
            return fn(*args, **kwargs)
        _in_mark[0] = 1
        try:
            if _variant == "noclock":  # control arm: same wrappers, no clock reads
                result = fn(*args, **kwargs)
                t0, wall, cpu = 0, 0, 0
            else:
                t0 = _pc()
                c0 = _tt()
                result = fn(*args, **kwargs)
                c1 = _tt()
                t1 = _pc()
                wall, cpu = t1 - t0, c1 - c0
        finally:
            _in_mark[0] = 0
        _buf.append((t0, name, wall, cpu, 0))
        return result

    def _mark_tokens(name, tokens, fn, *args, **kwargs):
        """Same as _mark, with a token count attached (conv step)."""
        if _in_mark[0]:
            return fn(*args, **kwargs)
        _in_mark[0] = 1
        try:
            t0 = _pc()
            c0 = _tt()
            result = fn(*args, **kwargs)
            c1 = _tt()
            t1 = _pc()
        finally:
            _in_mark[0] = 0
        _buf.append((t0, name, t1 - t0, c1 - c0, int(tokens)))
        return result

    def _flush(final=False):
        with _lock:
            data = _buf[:]
            del _buf[:]
        if data:
            with open(_path, "a") as out:
                for t0, name, wall, cpu, extra in data:
                    out.write(json.dumps({"t": t0, "n": name, "w": wall, "c": cpu, "x": extra}) + "\n")

    def _loop():
        while True:
            time.sleep(2)
            _flush()

    def _patch(gdn):
        import torch
        from vllm_ascend.device.device_op import DeviceOperator

        src = inspect.getsource(DeviceOperator.fla_gdn_prefill)
        meta = {"variant": _variant, "source_sha256": hashlib.sha256(src.encode()).hexdigest(),
                "pid": os.getpid(), "python": sys.version.split()[0]}

        def prefill(q, k, v, g, beta, initial_state, scale, prebuilt_meta, fused_fwd):
            # Line-for-line copy of DeviceOperator.fla_gdn_prefill (vllm-ascend 0.30.0).
            from vllm.third_party.flash_linear_attention.ops.l2norm import l2norm_fwd

            q = _mark("l2norm_q", lambda: l2norm_fwd(q.contiguous()).contiguous())
            k = _mark("l2norm_k", lambda: l2norm_fwd(k.contiguous()).contiguous())
            v = _mark("v_contig", v.contiguous)
            g = _mark("g_cast_contig", lambda: g.to(torch.float32).contiguous())
            beta = _mark("beta_contig", lambda: beta.to(v.dtype).contiguous())
            initial_state = _mark("state_contig", initial_state.contiguous)

            q = _mark("q_bnsd_contig", lambda: q.transpose(1, 2).contiguous())
            k = _mark("k_bnsd_contig", lambda: k.transpose(1, 2).contiguous())
            v = _mark("v_bnsd_contig", lambda: v.transpose(1, 2).contiguous())

            cu_seqlens = prebuilt_meta.cu_seqlens_host
            chunk_indices = prebuilt_meta.chunk_indices_chunk64_host
            keep_meta = prebuilt_meta.keep_meta
            if keep_meta is not None:
                cu_seqlens = prebuilt_meta.cu_seqlens_kern
                initial_state_kern = _mark("state_gather_contig",
                                           lambda: initial_state[keep_meta].transpose(-1, -2).contiguous())
            else:
                initial_state_kern = _mark("state_transpose_contig",
                                           lambda: initial_state.transpose(-1, -2).contiguous())
            output, final_state, *_ = _mark(
                "fused_fwd", fused_fwd, q, k, v, g, beta,
                initial_state=initial_state_kern, output_final_state=True, chunk_size=64,
                cu_seqlens=cu_seqlens, chunk_indices=chunk_indices, scale=scale, layout="BNSD",
                use_exp2=False, use_qk_l2norm_in_kernel=False, allow_neg_eigval=False,
                disable_recompute=True, state_v_first=False)
            if keep_meta is not None:
                full_final_state = _mark("final_fill_contig",
                                         lambda: initial_state.transpose(-1, -2).contiguous())
                full_final_state[keep_meta] = final_state
                final_state = full_final_state
            return output, _mark("final_transpose_contig",
                                 lambda: final_state.transpose(-1, -2).contiguous())

        assert "l2norm_fwd(q.contiguous()).contiguous()" in src and "state_v_first=False" in src, src

        if _variant != "noreplica":  # control arm: prefill op left untouched
            DeviceOperator.fla_gdn_prefill = staticmethod(prefill)
        orig_gating = DeviceOperator.fused_gdn_gating
        DeviceOperator.fused_gdn_gating = staticmethod(lambda *a, **k: _mark("gating", orig_gating, *a, **k))

        orig_conv = gdn.causal_conv1d_fn

        def conv(x, *a, **k):
            return _mark_tokens("conv", x.shape[0], orig_conv, x, *a, **k)

        gdn.causal_conv1d_fn = conv
        for module_name, step in (("gather_ssm_states", "gather_state"), ("scatter_ssm_states_", "scatter_state"),
                                  ("wait_for_kv_layer_from_connector", "wait_connector")):
            fn = getattr(gdn, module_name)
            setattr(gdn, module_name, (lambda f, s: (lambda *a, **k: _mark(s, f, *a, **k)))(fn, step))

        orig_get = gdn._get_fla_gdn_prefill_op

        def get_op():
            fn = orig_get()
            if fn is None or getattr(fn, "_kp_probe", False):
                return fn
            wrapped = (lambda f: (lambda *a, **k: _mark("fused_fwd_outer", f, *a, **k)))(fn)
            wrapped._kp_probe = True
            return wrapped

        gdn._get_fla_gdn_prefill_op = get_op

        with open(_path + ".meta", "w") as out:
            json.dump(meta, out)
        if _variant != "noflush":  # control arm: no background writer thread
            threading.Thread(target=_loop, daemon=True).start()
        signal.signal(signal.SIGTERM, lambda *_: sys.exit(143))
        atexit.register(lambda: _flush(True))

    class _Finder(importlib.abc.MetaPathFinder):
        done = False

        def find_spec(self, name, path=None, target=None):
            if name != "vllm_ascend.ops.gdn" or self.done:
                return None
            self.done = True
            sys.meta_path.remove(self)
            spec = importlib.util.find_spec(name)
            if spec is None:
                return None
            orig_exec = spec.loader.exec_module

            def exec_module(module):
                orig_exec(module)
                _patch(module)

            spec.loader.exec_module = exec_module
            return spec

    sys.meta_path.insert(0, _Finder())
