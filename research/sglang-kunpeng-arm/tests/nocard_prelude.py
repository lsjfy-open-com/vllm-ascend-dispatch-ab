"""Prelude for no-card runs on the Kunpeng machine.

sglang refuses to import when torch_npu is installed but no card is visible (sglang/srt/utils/device.py, is_npu), and
some modules import `sgl_kernel_npu` (the vendor kernel package, not installed on this machine) at import time. Tell
sglang a card exists and give it an empty stand-in for that package. Every tensor in these tests stays on the CPU, and
nothing here calls into the stand-in.
"""
import importlib.abc
import importlib.machinery
import sys
import types

import torch

torch.npu.is_available = lambda: True


def _unavailable(name):
    def _call(*args, **kwargs):
        raise RuntimeError(f"sgl_kernel_npu.{name} is an empty stand-in; nothing in these tests may call it")

    return _call


class _Empty(types.ModuleType):
    """Lets `from sgl_kernel_npu.<module> import <name>` import; calling the name raises."""

    def __getattr__(self, name):
        if name.startswith("__") or name in ("operators",):
            raise AttributeError(name)
        return _unavailable(f"{self.__name__.split('.')[-1]}.{name}")


class _StandIn(importlib.abc.MetaPathFinder, importlib.abc.Loader):
    def find_spec(self, fullname, path=None, target=None):
        if fullname == "sgl_kernel_npu" or fullname.startswith("sgl_kernel_npu."):
            return importlib.machinery.ModuleSpec(fullname, self, is_package=True)
        return None

    def create_module(self, spec):
        return _Empty(spec.name)

    def exec_module(self, module):
        pass


if not any(isinstance(f, _StandIn) for f in sys.meta_path):
    sys.meta_path.append(_StandIn())
