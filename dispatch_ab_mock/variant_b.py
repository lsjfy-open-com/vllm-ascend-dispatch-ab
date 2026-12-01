#!/usr/bin/env python3
"""B / B+：在 main 的 UpdatableGraph 之上做的主机侧优化。设备侧调用次数不变。

A（main）每个 decode 步在主机侧做的事：
  resolve_tasks: 每个 provider 调一次 resolve()（36 层就是 36 次），再对每个任务 bind()：
                 遍历全部捕获字段做 params.get(k, default)，然后 dataclasses.replace 建新任务对象。
  update:        每个任务 apply()：begin / 算子 / end / record 四次跨界（这部分不变）。

B  = 捕获期计划（整数槽）+ 共享解析（同一元数据对象、同一静态参数的 provider 每步只解析一次）
     + 受限字段绑定（复制捕获字典，只覆盖本步真正变化的字段）。每个任务仍有独立的 kwargs 和任务对象。
B+ = B 之上，同签名任务共享同一个 kwargs 对象，不再逐步构造任务对象。省掉的是字典复制和对象构造；
     需要在真机上确认 torch_npu 不会持有 kwargs、且 update 返回后没人再读这些对象。

未知算子、未登记字段、非 ContextSource 的来源，一律回退到 main 的通用路径。
"""
import sys
from dataclasses import dataclass

_SLOTS = sys.version_info >= (3, 10)
_MISSING = object()


def _frozen(cls):
    """frozen dataclass；Python >= 3.10 时带 slots，与 main 源码一致。"""
    return dataclass(frozen=True, slots=True)(cls) if _SLOTS else dataclass(frozen=True)(cls)


@_frozen
class _Item:
    task: object
    slot: int
    provider_index: int
    fast_bind: bool
    allowed: object
    shared: bool
    ws_key: object


@_frozen
class _Plan:
    providers: tuple
    sizes: tuple
    items: tuple
    pa_ws_key: object  # 把 PA 任务 kwargs 压成 workspace 键的函数；捕获期用一次
    single: bool  # 是否所有 provider 都只对应 1 步（ContextSource 情形），决定能否走快路径


def _pa_ws_key(kwargs):
    """与 main UpdatableGraph.update 里 _get_ws_key 相同的键；捕获期算一次即可，形状与地址不会变。"""

    def _sig(t):
        if t is None:
            return (None, None)
        return (t.shape, t.dtype)

    return (
        kwargs["context_lens"].data_ptr(),
        tuple(kwargs["context_lens"].shape),
        _sig(kwargs["query"]),
        _sig(kwargs["key_cache"]),
        _sig(kwargs["value_cache"]),
        _sig(kwargs["block_table"]),
        _sig(kwargs["out"]),
        kwargs["num_kv_heads"],
        kwargs["num_heads"],
        kwargs["scale_value"],
    )


def build_plan(graph, registry, pa_op):
    providers = tuple(graph.provider_sizes)
    slots = {p: i for i, p in enumerate(providers)}
    sizes = tuple(graph.provider_sizes[p] for p in providers)
    items = []
    for task in graph.tasks:
        allowed = registry.get(task.operation)
        fast_bind = allowed is not None and set(allowed).issubset(task.kwargs)
        is_pa = task.operation is pa_op
        items.append(_Item(
            task=task,
            slot=slots[task.provider],
            provider_index=task.provider_index,
            fast_bind=fast_bind,
            allowed=frozenset(allowed) if allowed is not None else None,
            shared=hasattr(task.provider, "resolve_key"),
            ws_key=_pa_ws_key(task.kwargs) if is_pa else None,
        ))
    return _Plan(providers=providers, sizes=sizes, items=tuple(items), pa_ws_key=None, single=all(s == 1 for s in sizes))


class PlannedGraph:
    """混入类：宿主把 main 的 UpdatableGraph 作为基类一起传入 make_planned_class()。"""

    plan = None

    def finalize(self, registry, pa_op):
        """capture_end() 之后、第一次重放之前调用一次。"""
        if self.plan is not None:
            raise RuntimeError("finalize() 只能调用一次")
        self.plan = build_plan(self, registry, pa_op)
        return self

    # ---- 解析与绑定 ----
    def resolve_tasks(self, source):
        plan = self.plan
        if plan is None:
            raise RuntimeError("PlannedGraph 需要先 finalize(registry, pa_op)")
        context = getattr(source, "context", _MISSING)
        if context is _MISSING or not plan.single:
            return self._resolve_generic(source)
        return self._resolve_context(context, plan)

    def _resolve_context(self, context, plan):
        cache = {}
        task_type = type(self.tasks[0]) if self.tasks else None
        bound = []
        append = bound.append
        for item in plan.items:
            task = item.task
            provider = task.provider
            if item.shared:
                key = provider.resolve_key(context)
                params = cache.get(key)
                if params is None:
                    params = cache[key] = provider.resolve(context)
            else:
                params = provider.resolve(context)
            if item.fast_bind and params.keys() <= item.allowed:
                # 本步参数只含已登记字段：复制捕获字典再覆盖，键顺序与 main 的 bind() 一致
                kwargs = task.kwargs.copy()
                kwargs.update(params)
                append(task_type(task.operation, kwargs, provider, item.provider_index, task.handle, task.event))
            else:
                append(task.bind(params))
        return tuple(bound)

    def _resolve_generic(self, source):
        plan = self.plan
        params = [source.get(p) for p in plan.providers]
        for size, group in zip(plan.sizes, params):
            if len(group) != size:
                raise AssertionError(f"provider 返回 {len(group)} 组参数，期望 {size}")
        return tuple(item.task.bind(params[item.slot][item.provider_index]) for item in plan.items)

    # ---- 提交 ----
    def update(self, update_stream, resolved_tasks):
        npu = sys.modules["torch.npu"]
        torch_npu = sys.modules["torch_npu"]
        sys.modules["vllm.logger"].logger.debug_once("Updating host-side attention metadata with UpdatableGraph.")
        begin = npu.graph_task_update_begin
        end = npu.graph_task_update_end
        pa_op = torch_npu._npu_paged_attention
        get_ws = torch_npu._npu_paged_attention_get_workspace
        ws_buffer = {}
        with npu.stream(update_stream):
            for item, task in zip(self.plan.items, resolved_tasks):
                op = task.operation
                kwargs = task.kwargs
                if item.ws_key is not None:
                    ws = ws_buffer.get(item.ws_key)
                    if ws is None:
                        ws_kwargs = kwargs.copy()
                        ws_kwargs.pop("workspace")
                        ws = ws_buffer[item.ws_key] = get_ws(**ws_kwargs)
                    kwargs["workspace"] = ws
                begin(update_stream, task.handle)
                op(**kwargs)
                end(update_stream)
                task.event.record(update_stream)


class SharedKwargsGraph(PlannedGraph):
    """B+：同签名任务共享 kwargs 对象，不逐步构造任务对象。"""

    def _resolve_context(self, context, plan):
        torch_npu = sys.modules["torch_npu"]
        pa_op = torch_npu._npu_paged_attention
        get_ws = torch_npu._npu_paged_attention_get_workspace
        if any(not i.fast_bind for i in plan.items):
            return super()._resolve_context(context, plan)
        params_cache = {}
        kwargs_cache = {}
        ws_cache = {}
        out = []
        append = out.append
        for item in plan.items:
            task = item.task
            provider = task.provider
            if item.shared:
                pkey = provider.resolve_key(context)
            else:
                pkey = ("slot", item.slot)
            params = params_cache.get(pkey)
            if params is None:
                params = params_cache[pkey] = provider.resolve(context)
                if params.keys() - item.allowed:
                    return super()._resolve_context(context, plan)  # 出现未登记字段：整步回退
            gkey = (pkey, item.ws_key)
            kwargs = kwargs_cache.get(gkey)
            if kwargs is None:
                kwargs = task.kwargs.copy()
                kwargs.update(params)
                if item.ws_key is not None:
                    ws_kwargs = kwargs.copy()
                    ws_kwargs.pop("workspace")
                    ws = ws_cache.get(item.ws_key)
                    if ws is None:
                        ws = ws_cache[item.ws_key] = get_ws(**ws_kwargs)
                    kwargs["workspace"] = ws
                kwargs_cache[gkey] = kwargs
            op = task.operation
            append((op, kwargs, task.handle, task.event))
        return tuple(out)

    def update(self, update_stream, resolved_tasks):
        npu = sys.modules["torch.npu"]
        sys.modules["vllm.logger"].logger.debug_once("Updating host-side attention metadata with UpdatableGraph.")
        if resolved_tasks and isinstance(resolved_tasks[0], tuple):
            begin = npu.graph_task_update_begin
            end = npu.graph_task_update_end
            with npu.stream(update_stream):
                for op, kwargs, handle, event in resolved_tasks:
                    begin(update_stream, handle)
                    op(**kwargs)
                    end(update_stream)
                    event.record(update_stream)
            return
        super().update(update_stream, resolved_tasks)


def make_planned_class(base, mixin):
    return type(mixin.__name__, (mixin, base), {})


def make_keyed_provider(provider_cls):
    """给 main 的 ParamProvider 加一个 resolve_key()：同一元数据对象 + 相同静态参数 ⇒ resolve 结果相同。"""

    if "sliding_window" in provider_cls.__dataclass_fields__:
        def resolve_key(self, attn_metadata):
            return (id(attn_metadata[self.layer_name]), self.sliding_window, self.is_draft_model, self.is_non_pa)
    else:
        def resolve_key(self, attn_metadata):
            return (id(attn_metadata[self.layer_name]),)

    keyed = type(provider_cls.__name__ + "Keyed", (provider_cls,), {"resolve_key": resolve_key})
    # 与 main 的 provider 一样保持 slots，属性访问成本一致
    return _frozen(keyed)
