"""A stand-in for the Ascend card, so sglang's real code can run on the Kunpeng machine without a card.

How it works (nothing here touches a card):
  - `torch_npu` is replaced by a fake module before anything imports it. Every `torch_npu.<op>(...)` call is recorded
    (operator name, shapes of the tensor arguments) and then executed on the processor by the pure-torch implementation
    that the kernel package `sgl_kernel_npu` ships for the same operator (`impl="torch_native"`).
  - The kernel package itself is the real source, so sglang's operator wrappers, argument checks and impl selection all
    run for real.
  - `acl` is replaced by an empty module that answers "unknown hardware", which makes the kernel package pick the
    generation of a 910B card (soc 220).

With `op_cost_us` set, every recorded call is reported with a price instead of being timed, because on a real card the
processor only pays for issuing the call (about 93 us on Kunpeng, about 24 us on x86, measured on vllm-ascend).

Record and replay (see `begin`): run one forward under `begin(record_pass=True)` and it is written to `trace`; run it
again under `begin(record_pass=False)` and nothing is computed, every step returns its recorded result. The time of the
second run is the processor-side work of one forward. `trace` lists, in order, every card operator call and every aten
operator outside of them, i.e. everything that would be a launch on a real card.

Usage as a prelude:
    import mock_card
    mock_card.install()            # before importing sglang
    mock_card.call_log             # list of (op name, [shapes of tensor arguments]) since the last clear
    mock_card.unsupported          # names asked for that have no processor implementation
"""
import functools
import importlib
import os
import pkgutil
import sys
import time
import types

import torch
from torch.utils._python_dispatch import TorchDispatchMode  # noqa: E402

torch.npu.is_available = lambda: True

call_log = []
unsupported = {}
_import_errors = {}
_NATIVE = {}  # torch_npu function name -> (operator name, processor implementation)
_PROBING = []

# Record and replay. One forward is written to `trace` as one ordered list of everything that would be sent to the
# card: each card operator call, and each aten operator (on a real card, every aten operator on a card tensor is a
# launch too), each with its result. The same forward is then run again with every entry returning its recorded result
# and nothing computed. The time of that second run is what the processor does per forward besides computing.
# Entry: (kind, name, result, inside) with kind "card" or "aten"; `inside` tells whether an aten operator belongs to
# the processor implementation of a card operator (then it is work of the card, not of the processor).
record = False
replay = False
trace = []
_pos = 0
_depth = 0
marks = None  # list to fill with a timestamp per step while set


class CardTrace(TorchDispatchMode):
    _names = {}  # operator object -> name (asking for the name costs more than the dispatch itself)

    def __torch_dispatch__(self, func, types, args=(), kwargs=None):
        name = self._names.get(func)
        if name is None:
            name = self._names[func] = str(func.overloadpacket.__name__)
        return _step("aten", name, lambda: func(*args, **(kwargs or {})))


def begin(record_pass, with_marks=False, passthrough=False):
    """Prepare a record pass (which fills `trace`), a replay pass (which uses it), or with `passthrough` a pass that
    only goes through the mode and computes as usual (to price the mode itself). Returns the mode for a `with` block."""
    global record, replay, _pos, marks
    if record_pass:
        trace.clear()
    record, replay, _pos = record_pass, not (record_pass or passthrough), 0
    marks = [] if with_marks else None
    return CardTrace()


def _step(kind, name, compute):
    global _pos, _depth
    if replay:
        # The aten operators inside a card operator are work of the card: they are not replayed, the card operator
        # returns its recorded result as a whole.
        while trace[_pos][3]:
            _pos += 1
        entry = trace[_pos]
        if entry[0] != kind or entry[1] != name:
            raise RuntimeError(f"mock card: replay step {_pos} is {kind} {name}, recorded was {entry[0]} {entry[1]}")
        _pos += 1
        if marks is not None:
            marks.append(time.perf_counter())
        return entry[2]
    global_marks = marks
    if global_marks is not None:
        global_marks.append(time.perf_counter())
    if kind == "card":
        _depth += 1
    start = len(trace)  # a card operator is written where it starts, ahead of the aten operators it runs internally
    try:
        out = compute()
    finally:
        if kind == "card":
            _depth -= 1
    if record:
        trace.insert(start, (kind, name, out, kind == "aten" and _depth > 0))
    return out


class _P:
    """A permissive stand-in argument used only to discover which torch_npu function an implementation calls."""

    def __getattr__(self, name):
        if name.startswith("__"):
            raise AttributeError(name)
        return self

    def __getitem__(self, item):
        return self

    def __call__(self, *args, **kwargs):
        return self

    def __int__(self):
        return 1

    def __index__(self):
        return 1


def _shape_of(value):
    if isinstance(value, torch.Tensor):
        return list(value.shape)
    if isinstance(value, (list, tuple)):
        return [_shape_of(v) for v in value[:4]]
    return None


def _dispatch(name, *args, **kwargs):
    if _PROBING:
        _PROBING[-1].add(name)
        return _P()
    entry = _NATIVE.get(name)
    if entry is None:
        unsupported[name] = unsupported.get(name, 0) + 1
        raise RuntimeError(f"mock card: no processor implementation for torch_npu.{name}")
    if not replay:
        call_log.append((name, [_shape_of(a) for a in args if isinstance(a, (torch.Tensor, list, tuple))]))
    return _step("card", name, lambda: entry[1](*args, **kwargs))


# What the fake card library raises when something reaches into it. A script that only needs a name probe to
# fail quietly (for example a patcher that walks every loaded module with hasattr) sets this to ImportError.
ACL_PROBE_ERROR = RuntimeError


class _FakeAcl(types.ModuleType):
    def __getattr__(self, name):
        if name.startswith("__"):
            raise AttributeError(name)
        raise ACL_PROBE_ERROR(f"mock card: acl.{name} is not available without a card")


def _import_everything():
    import sgl_kernel_npu

    root = next(iter(sgl_kernel_npu.__path__))
    failures = 0
    names = []

    def visit(path, prefix):
        for item in pkgutil.iter_modules([path]):
            if item.name.startswith("_") or item.name == "examples":
                continue
            full = prefix + item.name
            if item.ispkg:
                visit(os.path.join(path, item.name), full + ".")
            else:
                names.append(full)

    visit(root, "sgl_kernel_npu.")
    for name in names:
        try:
            importlib.import_module(name)
        except Exception as error:  # noqa: BLE001
            failures += 1
            _import_errors[name] = repr(error)[:200]
    return failures


def _build_native_map():
    """For each operator whose card implementation is a direct call of a torch_npu function, pair that function with
    the operator's processor implementation. Read from the source of the registered function: the real torch_npu module
    is already bound in the kernel package, so it cannot record the call."""
    import inspect
    import re

    from sgl_kernel_npu.operators.utils import registry

    for (op_name, impl), fn in list(registry._IMPLS.items()):
        if impl not in ("ops-nn", "auto"):
            continue
        native = registry._IMPLS.get((op_name, "torch_native"))
        try:
            source = inspect.getsource(fn)
        except (OSError, TypeError):
            continue
        for name in re.findall(r"torch_npu\.(\w+)\(", source):
            if native is not None and name not in _NATIVE:
                _NATIVE[name] = (op_name, native)
    return len(registry._IMPLS)


def install(verbose=False):
    """Override the card operators of the installed torch_npu, in this process only. The module itself stays real."""
    import torch_npu

    real = torch_npu
    sys.modules["acl"] = _FakeAcl("acl")
    # Answer "910B family" when the kernel package asks which card generation it is running on.
    c = types.SimpleNamespace(**{k: getattr(real._C, k) for k in dir(real._C) if not k.startswith("__")})
    c._npu_get_soc_version = lambda: 220
    real._C = c
    real_load = torch.ops.load_library
    torch.ops.load_library = lambda path: real_load(path) if os.path.exists(path) else None
    redirect_device()
    # The functions of torch.npu that need a card get harmless stand-ins.
    for name, stand_in in (("synchronize", lambda *a, **k: None), ("get_device_name", lambda *a, **k: "mock-910B"),
                           ("set_device", lambda *a, **k: None), ("current_device", lambda *a, **k: 0),
                           ("is_available", lambda: True), ("device_count", lambda: 1)):
        setattr(torch.npu, name, stand_in)
    # Imported first, on its own: a failed import halfway through leaves it half-initialized and every later import
    # of it fails with a confusing circular-import error.
    try:
        importlib.import_module("torch._dynamo")
        _import_errors.pop("torch._dynamo", None)
    except Exception as error:  # noqa: BLE001
        _import_errors["torch._dynamo"] = repr(error)[:300]
    failures = _import_everything()
    entries = _build_native_map()
    for name, (op_name, native) in _NATIVE.items():
        setattr(real, name, functools.partial(_dispatch, name))
    # Every other card operator keeps its name but reports that the stand-in cannot run it.
    for name in list(vars(real)):
        if (name.startswith("npu_") or name.startswith("_npu_")) and name not in _NATIVE and callable(getattr(real, name)):
            setattr(real, name, functools.partial(_dispatch, name))
    ops = {op for op, _ in _NATIVE.values()}
    if verbose:
        print(f"kernel package: modules that failed to import: {failures}; registry entries: {entries}; "
              f"card operators with a processor implementation: {len(_NATIVE)} (covering {len(ops)} operators)")
        shown = 0
        groups = {}
        for mod, error in sorted(_import_errors.items()):
            if mod == "torch._dynamo":
                print(f"  torch._dynamo import: {error}")
                continue
            groups.setdefault(error[:70], []).append(mod)
        for error, mods in sorted(groups.items(), key=lambda kv: -len(kv[1]))[:8]:
            print(f"  import failed ({len(mods)} modules), e.g. {mods[0]}: {error}")
            shown += 1
    return dict(failed_modules=failures, registry_entries=entries, mapped_functions=len(_NATIVE), operators=len(ops))


def _is_card(device):
    return isinstance(device, (str, torch.device)) and str(device).split(":")[0] == "npu"


def redirect_device():
    """Keep every tensor on the processor: new tensors asked for on the card are created on the processor instead, and
    `.to(card)` moves nothing. Factory functions are not seen by a dispatch mode, so they are wrapped one by one."""
    def wrap_factory(name):
        real = getattr(torch, name)

        def factory(*args, device=None, **kwargs):
            if _is_card(device):
                device = "cpu"
            return real(*args, device=device, **kwargs)

        setattr(torch, name, factory)

    for name in ("empty", "zeros", "ones", "full", "arange", "randint", "randn", "rand", "empty_like", "zeros_like",
                 "ones_like", "eye", "tensor", "as_tensor"):
        wrap_factory(name)
    real_to = torch.Tensor.to

    def to(self, *args, **kwargs):
        args = tuple("cpu" if _is_card(a) else a for a in args)
        if _is_card(kwargs.get("device")):
            kwargs["device"] = "cpu"
        return real_to(self, *args, **kwargs)

    torch.Tensor.to = to
    torch.Tensor.npu = torch.Tensor.cpu
    torch.Tensor.is_npu = property(lambda self: False)


def add_reference(torch_npu_name, fn):
    """Give the stand-in a processor implementation for a card operator that the kernel package does not wrap
    (used to try an operator that a patch calls for the first time). The function receives the arguments of the
    torch_npu call and must return what the card operator returns."""
    import torch_npu

    _NATIVE[torch_npu_name] = ("reference:" + torch_npu_name, fn)
    setattr(torch_npu, torch_npu_name, functools.partial(_dispatch, torch_npu_name))


def add_torch_ops_reference(namespace, op_name, fn):
    """Same as `add_reference` for an operator reached as `torch.ops.<namespace>.<op_name>` instead of a function of
    the torch_npu module. The call is recorded like any card operator."""
    def dispatch(*args, **kwargs):
        return _step("card", op_name, lambda: fn(*args, **kwargs))

    setattr(getattr(torch.ops, namespace), op_name, dispatch)


def summary():
    counts = {}
    for name, _ in call_log:
        counts[name] = counts.get(name, 0) + 1
    return dict(calls=len(call_log), by_op=counts, unsupported=dict(unsupported))
