"""Start the sglang HTTP server with the work-around for the sampling operator (a test-environment switch, not a
contribution).

On this machine the operator package's Triton row_argmax does not match the installed triton
("launch expects 16 arguments, got 11"). This points the operator's "auto" and "triton" choices at the package's own
torch-native implementation. The block sits at module top level on purpose: sglang starts its worker processes with
the "spawn" method, and a spawned process imports this file again, so the work-around reaches the workers too.

usage: python kp_serve.py <the arguments of `python -m sglang.launch_server`>
"""
import sgl_kernel_npu.operators.sample.row_argmax  # noqa: F401  (importing registers the implementations)
import sgl_kernel_npu.operators.utils.registry as _registry

_native = _registry.get_impl_by_name("sample.row_argmax", "torch_native")
_registry._IMPLS[("sample.row_argmax", "auto")] = _native
_registry._IMPLS[("sample.row_argmax", "triton")] = _native

if __name__ == "__main__":
    import os
    import sys

    from sglang.launch_server import run_server
    from sglang.srt.plugins import load_plugins
    from sglang.srt.server_args import prepare_server_args
    from sglang.srt.utils import kill_process_tree

    load_plugins()
    _server_args = prepare_server_args(sys.argv[1:])
    try:
        run_server(_server_args)
    finally:
        kill_process_tree(os.getpid(), include_parent=False)
