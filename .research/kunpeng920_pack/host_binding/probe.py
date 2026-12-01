#!/usr/bin/env python3
"""CPU-only comparison of replay argument binding. No torch, CANN, or device calls."""
import argparse
import ast
import contextlib
import dataclasses
import hashlib
import json
import os
import platform
import random
import statistics
import sys
import time
from pathlib import Path

REVISION = "94f44dbb923a64313a40710ef523dd1a234ba4cc"
DIGEST = "4c8ddd3740b5819bcbcbe4f4b91cd4e9c1e1240276bedb7963837530908efa91"
DYNAMIC_FIELDS = frozenset(["seq_lens", "block_table", "scale"])


def source_methods(path):
    raw = path.read_bytes()
    if hashlib.sha256(raw).hexdigest() != DIGEST:
        raise ValueError(f"Unexpected source checksum for {path}")
    tree = ast.parse(raw)
    nodes = []
    for node in tree.body:
        if not isinstance(node, ast.ClassDef):
            continue
        if node.name in {"SharedSource", "ContextSource", "GraphUpdateTask"}:
            nodes.append(node)
        if node.name == "UpdatableGraph":
            node.bases = []
            node.body = [f for f in node.body if getattr(f, "name", "") == "resolve_tasks"]
            nodes.append(node)
    scope = {"dataclass": dataclasses.dataclass, "replace": dataclasses.replace}
    exec("from __future__ import annotations\n" + ast.unparse(ast.Module(body=nodes, type_ignores=[])), scope)
    return scope


def known_op(**kwargs):
    pass


def unknown_op(**kwargs):
    pass


@dataclasses.dataclass(frozen=True)
class Provider:
    layer_name: str

    def resolve(self, context):
        return context[self.layer_name]


@dataclasses.dataclass(frozen=True)
class Plan:
    providers: tuple
    tasks: tuple


def build_plan(graph):
    providers = tuple(graph.provider_sizes.items())
    slots = {provider: i for i, (provider, _) in enumerate(providers)}
    items = []
    for task in graph.tasks:
        # A registered schema for one *synthetic* operation, never inferred from
        # the previous batch. Unknown operations retain their complete original binder.
        fast_schema = (DYNAMIC_FIELDS if task.operation is known_op
                       and DYNAMIC_FIELDS.issubset(task.kwargs) else None)
        items.append((task, slots[task.provider], fast_schema))
    return Plan(providers, tuple(items))


def resolve_planned(plan, source, task_type, use_schema):
    parameters = [source.get(provider) for provider, _ in plan.providers]
    for (_, size), group in zip(plan.providers, parameters, strict=True):
        assert len(group) == size
    bound = []
    for task, slot, allowed in plan.tasks:
        params = parameters[slot][task.provider_index]
        if use_schema and allowed is not None and params.keys() <= allowed:
            # All supplied keys are known to be present in captured kwargs.
            # Updating an existing dict key keeps the captured argument order.
            kwargs = task.kwargs.copy()
            kwargs.update(params)
            result = task_type(task.operation, kwargs, task.provider, task.provider_index, task.handle, task.event)
        else:
            result = task.bind(params)
        bound.append(result)
    return tuple(bound)


def make_fixture(api, count, steps, fields, *, unknown=False):
    graph = api["UpdatableGraph"]()
    providers = [Provider(f"layer_{i}") for i in range(count)]
    graph.provider_sizes = {p: steps for p in providers}
    graph.tasks = []
    for step in range(steps):
        for i, p in enumerate(providers):
            op = unknown_op if unknown and i == 0 else known_op
            # Treat these Python values as opaque handles. No hardware access.
            values = {"seq_lens": "default_lens", "block_table": "default_table", "scale": 7}
            values.update({f"capture_{k}": object() for k in range(fields - 3)})
            graph.tasks.append(api["GraphUpdateTask"](op, values, p, step, object(), object()))
    return graph, build_plan(graph)


def make_source(api, graph, kind, tick, *, missing=False, unusual=False):
    providers = list(graph.provider_sizes)
    records = []
    for p_idx, p in enumerate(providers):
        for step in range(graph.provider_sizes[p]):
            row = {"seq_lens": tick * 11 + p_idx + step, "block_table": (tick, p_idx, step)}
            if tick % 2 == 0:
                row["scale"] = None
            if unusual and p_idx == 0:
                # A new dynamic key must still be able to override a captured default.
                row["capture_0"] = f"late override {tick}"
            if unusual and p_idx == 1:
                row["unknown_key"] = "ignored in baseline"
            records.append((p.layer_name, row))
    if missing:
        records.pop()
    if kind == "context":
        assert all(size == 1 for size in graph.provider_sizes.values())
        return api["ContextSource"](dict(records))
    return api["SharedSource"]([dict(layer_name=layer, **row) for layer, row in records])


def assert_same_tasks(originals, new):
    assert type(new) is type(originals) and len(new) == len(originals)
    for o, n in zip(originals, new, strict=True):
        assert type(o) is type(n) and o.operation is n.operation
        assert o.provider is n.provider and o.handle is n.handle and o.event is n.event
        assert o.provider_index == n.provider_index and tuple(o.kwargs.items()) == tuple(n.kwargs.items())
        assert o.kwargs is not n.kwargs
    assert len({id(x.kwargs) for x in new}) == len(new)


def check(api):
    calls = 0
    for kind, steps in (("shared", 1), ("shared", 3), ("context", 1)):
        for allow_unknown in (False, True):
            g, p = make_fixture(api, 4, steps, 8, unknown=allow_unknown)
            saved = []
            for tick in (0, 1, 2):
                src = make_source(api, g, kind, tick, unusual=allow_unknown)
                old = g.resolve_tasks(src)
                for fast in (False, True):
                    new = resolve_planned(p, src, api["GraphUpdateTask"], fast)
                    assert_same_tasks(old, new)
                    calls += 1
                    assert (new[0].kwargs["scale"] is None) == (tick % 2 == 0)
                    if allow_unknown:
                        assert new[0].kwargs["capture_0"] == f"late override {tick}"
                        assert all("unknown_key" not in task.kwargs for task in new)
                    new[0].kwargs["probe_workspace"] = tick
                    assert "probe_workspace" not in old[0].kwargs
                    assert "probe_workspace" not in g.tasks[0].kwargs
                    saved.append((new[0], new[0].kwargs.copy()))
            assert all(task.kwargs == snapshot for task, snapshot in saved)
    g,p = make_fixture(api, 2, 3, 8)
    bad = make_source(api, g, "shared", 1, missing=True)
    for fn in (lambda: g.resolve_tasks(bad),lambda: resolve_planned(p,bad,api["GraphUpdateTask"],True)):
        try:
            fn()
        except AssertionError:
            continue
        raise AssertionError("inconsistent per-provider row count must fail")
    return calls


@contextlib.contextmanager
def pin_one():
    previous = os.sched_getaffinity(0) if hasattr(os, "sched_getaffinity") else None
    try:
        if previous:
            os.sched_setaffinity(0, {min(previous)})
        yield min(previous) if previous else None
    finally:
        if previous:
            os.sched_setaffinity(0, previous)


def measure(func, loops):
    start = time.perf_counter_ns()
    for i in range(loops):
        func(i % 2)
    return (time.perf_counter_ns() - start) / loops / 1000


def benchmark(api, kind, providers, steps, fields, loops, rounds, rng, *, unknown=False):
    graph, plan = make_fixture(api, providers, steps, fields, unknown=unknown)
    sources = [make_source(api, graph, kind, t, unusual=unknown) for t in range(2)]
    tt = api["GraphUpdateTask"]
    funcs = {
        "A_original": lambda i: graph.resolve_tasks(sources[i]),
        "B1_slots_original_bind": lambda i: resolve_planned(plan,sources[i],tt,False),
        "B2_slots_schema_bind": lambda i: resolve_planned(plan,sources[i],tt,True),
    }
    raw = {k:[] for k in funcs}
    for f in funcs.values(): measure(f, 20)
    for _ in range(rounds):
        order = list(funcs)
        rng.shuffle(order)
        for k in order: raw[k].append(round(measure(funcs[k], loops), 4))
    keys = funcs.keys()
    # Auditable work counts on tick 0; fallback count comes from actual replace calls.
    old_replace = tt.bind.__globals__["replace"]
    counter = [0]
    def counted(*args, **kwargs):
        counter[0] += 1
        return old_replace(*args, **kwargs)
    work = {}
    try:
        tt.bind.__globals__["replace"] = counted
        for k in keys:
            counter[0] = 0
            tasks = funcs[k](0)
            work[k] = {"returned_task_objects":len(tasks), "observed_dataclasses_replace_calls":counter[0],
                       "kwargs_dicts_in_result":len({id(t.kwargs) for t in tasks})}
    finally:
        tt.bind.__globals__["replace"] = old_replace
    return dict(source=kind, providers=providers, steps_per_provider=steps, task_count=len(plan.tasks),
                captured_fields=fields, contains_unregistered_operation_or_schema=unknown,
                median_us={k:round(statistics.median(raw[k]),3) for k in keys}, raw_block_us=raw,
                operation_counts_sample0=work)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--source",type=Path,default=Path(__file__).parent/"source"/"updatable_graph.py")
    parser.add_argument("--rounds",type=int,default=11)
    parser.add_argument("--loops",type=int,default=200)
    parser.add_argument("--output",type=Path)
    args = parser.parse_args()
    if args.rounds < 1 or args.loops < 1:
        parser.error("rounds and loops must be positive")
    api = source_methods(args.source)
    passed = check(api)
    rng = random.Random(920)
    fixtures = [("context",1,1,4),("context",8,1,12),("context",20,1,16),
                ("shared",8,2,12),("shared",16,2,16),("context",8,1,12)]
    with pin_one() as core:
        cases = [benchmark(api,*case,args.loops,args.rounds,rng,unknown=i==len(fixtures)-1)
                 for i,case in enumerate(fixtures)]
    result = dict(revision=REVISION, source_sha256=DIGEST, architecture=platform.machine(),
                  python=sys.version, pinned_cpu=core, random_seed=920, randomized_rounds=args.rounds,
                  calls_per_variant_per_round=args.loops, correctness_payload_comparisons=passed,
                  scope="Synthetic CPU-only source/resolve/bind. Input-source generation and plan construction outside measured scope. No NPU, no replay, no operator execution, no device events, no real PA/FIA schema.",
                  cases=cases)
    data = json.dumps(result,indent=2,ensure_ascii=False)+"\n"
    if args.output: args.output.write_text(data)
    else: print(data,end="")


if __name__ == "__main__":
    main()
