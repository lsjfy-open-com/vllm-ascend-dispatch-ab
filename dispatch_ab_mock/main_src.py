#!/usr/bin/env python3
"""载入 vendored 的 vllm-ascend main 源码。

- updatable_graph.py：校验 sha256 后按文件路径原样 import，A 组跑的就是这份字节。
- attention_v1.py / attention/utils.py / attention_mask.py / acl_graph.py：整文件 import 依赖太多
  （vllm、numpy、torch_npu……），所以按名字从源码树里抽取需要的类 / 函数 / 方法，再 exec。
  抽取是机械的：不改语句，只在 3.9 开发模式下把 dataclass(slots=True) 改成 False（结果会标注）。
"""
import ast
import dataclasses
import enum
import hashlib
import importlib.util
import json
import sys
import types
from pathlib import Path

HERE = Path(__file__).resolve().parent
SOURCE = HERE / "source"
UG_RELATIVE = "vllm_ascend/compilation/updatable_graph.py"
DEV_PY39 = sys.version_info < (3, 10)


def load_manifest():
    return json.loads((SOURCE / "SOURCES.json").read_text(encoding="utf-8"))


def verify_sources(manifest):
    """任何一个文件摘要不符就拒绝运行。"""
    bad = []
    for entry in manifest["files"]:
        raw = (SOURCE / entry["local"]).read_bytes()
        if hashlib.sha256(raw).hexdigest() != entry["sha256"]:
            bad.append(entry["local"])
    if bad:
        raise SystemExit("源码摘要不符，拒绝运行: " + ", ".join(bad))


class _StripSlots(ast.NodeTransformer):
    """仅 3.9 开发模式使用。"""

    def visit_Call(self, node):
        self.generic_visit(node)
        if isinstance(node.func, ast.Name) and node.func.id == "dataclass":
            node.keywords = [k for k in node.keywords if k.arg != "slots"]
        return node


def _parse(path):
    tree = ast.parse(path.read_bytes(), filename=str(path))
    if DEV_PY39:
        tree = _StripSlots().visit(tree)
        ast.fix_missing_locations(tree)
    return tree


def _exec(nodes, path, scope):
    header = "from __future__ import annotations\n"
    code = ast.unparse(ast.Module(body=nodes, type_ignores=[]))
    exec(compile(header + code, str(path), "exec"), scope)


def load_updatable_graph():
    """原样导入 UpdatableGraph 所在模块。"""
    path = SOURCE / UG_RELATIVE
    name = "vllm_ascend.compilation.updatable_graph"
    if not DEV_PY39:
        spec = importlib.util.spec_from_file_location(name, path)
        module = importlib.util.module_from_spec(spec)
        sys.modules[name] = module
        spec.loader.exec_module(module)
        return module
    text = path.read_text(encoding="utf-8")
    assert text.count("slots=True") == 3, "开发模式的文本替换前提变了，请检查源码"
    module = types.ModuleType(name)
    module.__file__ = str(path)
    sys.modules[name] = module  # 3.9 的 dataclass 需要能从 sys.modules 找到所属模块
    dev_text = "from __future__ import annotations\n" + text.replace("slots=True, ", "").replace("slots=True", "")
    exec(compile(dev_text, str(path), "exec"), module.__dict__)
    return module


def _pick(tree, path, *, classes=(), functions=(), methods=None, assigns=()):
    """按名字抽取顶层定义、常量赋值，以及某个类里指定的方法（放回一个同名空类里）。"""
    methods = methods or {}
    picked = []
    found = set()
    for node in tree.body:
        if isinstance(node, (ast.ClassDef, ast.FunctionDef)) and node.name in set(classes) | set(functions):
            picked.append(node)
            found.add(node.name)
        elif isinstance(node, ast.ClassDef) and node.name in methods:
            keep = [m for m in node.body if isinstance(m, ast.FunctionDef) and m.name in set(methods[node.name])]
            found.add(node.name)
            found.update(m.name for m in keep)
            picked.append(ast.ClassDef(
                name=node.name, bases=[], keywords=[], body=keep or [ast.Pass()], decorator_list=[]))
        elif isinstance(node, ast.Assign) and any(isinstance(t, ast.Name) and t.id in assigns for t in node.targets):
            picked.append(node)
            found.update(t.id for t in node.targets if isinstance(t, ast.Name))
    wanted = set(classes) | set(functions) | set(methods) | {n for v in methods.values() for n in v} | set(assigns)
    missing = wanted - found
    if missing:
        raise RuntimeError(f"{path.name} 里找不到 {sorted(missing)}；main 结构可能变了，需更新 source/ 与抽取清单")
    return picked


def registered_task_schema(path):
    """从 full_graph_fia / full_graph_fia_v2 / full_graph_pa 里读出 register_task(...) 的算子名和字段顺序。

    只读源码，不执行。夹具构造 kwargs 时按这个顺序来，启动时再核对一次。
    """
    tree = ast.parse(path.read_bytes(), filename=str(path))
    result = {}
    for node in tree.body:
        if not isinstance(node, ast.ClassDef):
            continue
        for fn in node.body:
            if not isinstance(fn, ast.FunctionDef) or not fn.name.startswith("full_graph_"):
                continue
            for call in ast.walk(fn):
                if isinstance(call, ast.Call) and isinstance(call.func, ast.Name) and call.func.id == "register_task":
                    op = ast.unparse(call.args[0])
                    keys = call.args[1].keys
                    fields = tuple(k.value for k in keys if k is not None)
                    provider = ast.unparse(call.args[2].func)
                    result[fn.name] = {
                        "operation": op,
                        "fields": fields,
                        "has_extra_args": any(k is None for k in keys),
                        "provider": provider,
                    }
    return result


def provider_dynamic_fields(path):
    """从三个 ParamProvider.resolve() 读出每步可能写入 params 的字段名：返回字典的键 + params["x"] = ... 的下标。"""
    tree = ast.parse(path.read_bytes(), filename=str(path))
    result = {}
    for node in tree.body:
        if not (isinstance(node, ast.ClassDef) and node.name.endswith("ParamProvider")):
            continue
        fields = set()
        for fn in node.body:
            if not (isinstance(fn, ast.FunctionDef) and fn.name == "resolve"):
                continue
            for sub in ast.walk(fn):
                if isinstance(sub, ast.Dict):
                    fields.update(k.value for k in sub.keys if isinstance(k, ast.Constant))
                if (isinstance(sub, ast.Subscript) and isinstance(sub.value, ast.Name) and sub.value.id == "params"
                        and isinstance(sub.slice, ast.Constant)):
                    fields.add(sub.slice.value)
        result[node.name] = frozenset(fields)
    return result


def load_attention_defs(updatable_graph):
    """抽取 build() 链路、三个 ParamProvider、mask builder 和重放段。返回命名空间。"""
    v1 = SOURCE / "vllm_ascend/attention/attention_v1.py"
    utils = SOURCE / "vllm_ascend/attention/attention_utils.py"
    mask = SOURCE / "vllm_ascend/attention/attention_mask.py"
    acl = SOURCE / "vllm_ascend/compilation/acl_graph.py"

    torch = sys.modules["torch"]
    scope = {
        "dataclass": dataclasses.dataclass,
        "field": dataclasses.field,
        "Enum": enum.Enum,
        "torch": torch,
        "F": types.SimpleNamespace(pad=None),
        "singleton": lambda cls: cls,
        "ModelConfig": object,
        "is_pd_decode_recompute_scheduler_enabled": lambda: False,
        "_is_glm_model": lambda model_config: False,
        # 只用于 isinstance 判断；夹具不会走这两个分支
        "CrossAttentionSpec": type("CrossAttentionSpec", (), {}),
        "EncoderOnlyAttentionSpec": type("EncoderOnlyAttentionSpec", (), {}),
        "AttentionSpec": type("AttentionSpec", (), {}),
    }
    extra_ctx = types.SimpleNamespace(is_draft_model=False)

    picked = _pick(_parse(utils), utils, functions=("split_decodes_and_prefills", "_select_seq_lens", "uses_pcp_sharded_layout"))
    _exec(picked, utils, scope)
    picked = _pick(_parse(mask), mask, classes=("AttentionMaskBuilder",))
    _exec(picked, mask, scope)
    picked = _pick(
        _parse(v1),
        v1,
        classes=("AscendAttentionState", "AscendMetadata", "FIAParamProvider", "FIAV2ParamProvider", "PAParamProvider"),
        methods={"AscendAttentionMetadataBuilder": ("build", "_split_decodes_and_prefills", "_finalize_pcp_metadata", "build_for_graph_capture")},
    )
    _exec(picked, v1, scope)
    scope["AscendAttentionMetadataBuilder"].metadata_cls = scope["AscendMetadata"]
    scope["AscendAttentionMetadataBuilder"].reorder_batch_threshold = 1

    scope.update(ContextSource=updatable_graph.ContextSource, SharedSource=updatable_graph.SharedSource,
                 _EXTRA_CTX=extra_ctx)
    picked = _pick(_parse(acl), acl, methods={"ACLGraphWrapper": ("_updatable_graph_replay",)})
    _exec(picked, acl, scope)
    scope["_EXTRA_CTX"] = extra_ctx
    scope["ACLGraphWrapper"].enable_enpu = False
    scope["ACLGraphWrapper"].update_stream = None

    schema = registered_task_schema(v1)
    dynamic = provider_dynamic_fields(v1)
    scope["__schema__"] = schema
    scope["__dynamic__"] = dynamic
    return types.SimpleNamespace(**scope), extra_ctx


def main():
    manifest = load_manifest()
    verify_sources(manifest)
    print(json.dumps({"dev_py39": DEV_PY39, "head": manifest["head_commit"]}, ensure_ascii=False))


if __name__ == "__main__":
    main()
