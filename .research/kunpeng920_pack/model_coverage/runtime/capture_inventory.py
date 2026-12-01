"""Read one vLLM-Ascend UpdatableGraph capture from the owning worker process."""
import inspect
from collections import Counter
from enum import Enum
from types import BuiltinFunctionType, FunctionType, MemberDescriptorType

ASCEND_REVISION = "94f44dbb923a64313a40710ef523dd1a234ba4cc"
GRAPH_MODULE = "vllm_ascend.compilation.updatable_graph"
MISSING = object()
DESC_FIELDS = ("cg_mode", "num_tokens", "num_reqs", "uniform_token_count",
               "max_query_len", "num_active_loras", "num_ubatches")


def _field(obj, name):
    """Read ordinary attributes and Python slots. Never evaluate a property."""
    value = inspect.getattr_static(obj, name, MISSING)
    if isinstance(value, MemberDescriptorType):
        try:
            return value.__get__(obj, type(obj))
        except AttributeError:
            return MISSING
    return value


def _operation_name(op):
    if isinstance(op, (FunctionType, BuiltinFunctionType)):
        name = op.__qualname__
        module = op.__module__
        return f"{module}.{name}" if type(module) is str else name
    # torch._ops.OpOverload / OpOverloadPacket store schema-qualified names.
    # Do not call op.name(), access tensor properties, or format an arbitrary op.
    for field in ("_name", "_qualified_op_name"):
        name = _field(op, field)
        if type(name) is str and name:
            return name
    return None


def _descriptor(desc):
    result = {}
    for key in DESC_FIELDS:
        value = _field(desc, key)
        if value is None or type(value) in (int, bool, str):
            result[key] = value
        elif isinstance(value, Enum):
            name = _field(value, "_name_")
            if type(name) is str:
                result[key] = name
    return result


def capture_inventory(graph, *, desc=None, rank=None, capture_generation=None):
    """Call after successful capture and before recapture/destruction, on its owner."""
    for label, value in (("rank", rank), ("capture_generation", capture_generation)):
        if value is not None and type(value) is not int:
            raise TypeError(f"{label} must be int or None")
    report = {
        "source_revision_reviewed": ASCEND_REVISION, "rank": rank,
        "capture_generation": capture_generation, "descriptor": _descriptor(desc),
        "status": "unobserved", "reason": None, "registered_task_count": None,
        "counts_by_operation": None, "unknown_operation_count": None, "tasks": None,
    }
    supported = any(cls.__module__ == GRAPH_MODULE and cls.__name__ == "UpdatableGraph"
                    for cls in type(graph).__mro__)
    if not supported:
        report["reason"] = "unsupported_or_missing_graph"
        return report
    if _field(graph, "capture_token") is not None:
        report["reason"] = "capture_active_or_capture_state_unknown"
        return report
    tasks = _field(graph, "tasks")
    if type(tasks) is not list:
        report["reason"] = "task_list_unavailable"
        return report

    operations, rows = Counter(), []
    unknown = 0
    for ordinal, task in enumerate(tasks):
        op = _operation_name(_field(task, "operation"))
        if op is None:
            unknown += 1
        else:
            operations[op] += 1
        provider = _field(task, "provider")
        layer = _field(provider, "layer_name")
        index = _field(task, "provider_index")
        kwargs = _field(task, "kwargs")
        keys = sorted(k for k in kwargs if type(k) is str) if type(kwargs) is dict else None
        rows.append({
            "ordinal": ordinal, "operation": op,
            "layer_name": layer if type(layer) is str else None,
            "provider_index": index if type(index) is int else None,
            "capture_kwarg_keys": keys,
        })
    report.update(status="observed" if rows else "observed_empty",
                  registered_task_count=len(rows), counts_by_operation=dict(operations),
                  unknown_operation_count=unknown, tasks=rows)
    return report


def _self_check():
    from dataclasses import dataclass
    from types import SimpleNamespace as NS

    class Trap:
        def __repr__(self):
            raise AssertionError("value representation was evaluated")

        @property
        def _name(self):
            raise AssertionError("an operation property was evaluated")

    @dataclass(slots=True)
    class Provider:
        layer_name: str

    def plain_op():
        raise AssertionError("operation was invoked")

    Graph = type("UpdatableGraph", (), {"__module__": GRAPH_MODULE})
    graph = Graph()
    graph.capture_token = None
    graph.tasks = []
    assert capture_inventory(graph)["status"] == "observed_empty"
    assert capture_inventory(NS(tasks=[]))["registered_task_count"] is None
    graph.capture_token = object()
    assert capture_inventory(graph)["status"] == "unobserved"
    graph.capture_token = None
    for layer, idx, op in (("layers.0", 0, NS(_name="npu::fia.out")),
                           ("layers.0", 1, NS(_name="npu::fia.out")),
                           ("layers.1", 0, plain_op), ("layers.2", 0, Trap())):
        graph.tasks.append(NS(operation=op, kwargs={"block_table": Trap()},
                              provider=Provider(layer), provider_index=idx))
    report = capture_inventory(graph, desc=NS(num_tokens=8, num_reqs=None),
                               rank=0, capture_generation=2)
    assert report["descriptor"] == {"num_tokens": 8, "num_reqs": None}
    assert report["counts_by_operation"] == {"npu::fia.out": 2, _operation_name(plain_op): 1}
    assert report["registered_task_count"] == 4 and report["unknown_operation_count"] == 1
    assert [t["provider_index"] for t in report["tasks"]] == [0, 1, 0, 0]
    assert [t["layer_name"] for t in report["tasks"]] == ["layers.0","layers.0","layers.1","layers.2"]
    assert all(t["capture_kwarg_keys"] == ["block_table"] for t in report["tasks"])
    print("capture inventory self-check passed (fixtures, no torch or device)")


if __name__ == "__main__":
    _self_check()
