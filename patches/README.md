# patches/：按 vllm-ascend 版本组织的 B 补丁

这里放的是给**容器里原装的 vllm-ascend**打的 patch 文件。它们不进 `dispatch_ab_mock/source/`（那是 main 的 vendored 源码，不可手改），
也不改容器里任何安装文件：`acl/patch_overlay.py` / `acl/patch_b.sh` 会把 `site-packages/vllm_ascend` 拷到 `/ab/patched/<版本>/`，
在这里的补丁打到拷贝上，再用 `PYTHONPATH` 指过去。

## 目录与命名

```
patches/
  README.md                 本文件
  <版本>/                   vllm-ascend 的版本号，和容器里 pip show vllm-ascend 的 Version 一致，例如 v0.23.0、v0.25.1rc1、v0.28.0.rc1
    <三位序号>-<短名>.patch   按序号从小到大依次打（patch -p1 --forward）；序号留空隙，方便中间插入
```

- 序号建议：`0xx` 杂项 / 环境，`1xx` S2 的三项回移（锁页缓存、workspace 缓存、去掉每步 pin_memory().to(device)），
  `2xx` ⑤ update_graph_params 的主机侧重写，`3xx` 实验。
- 一个 patch 只做一件事，文件名能看出改了什么，例如 `110-s2-pinned-query-start-loc.patch`、`210-update-graph-params-plan.patch`。
- 路径前缀用 `a/vllm_ascend/...` 和 `b/vllm_ascend/...`（和 `git diff` 一样），因为是在 `/ab/patched/<版本>/` 目录下以 `patch -p1` 打的。
  生成方法：在容器里 `cp -r site-packages/vllm_ascend /tmp/a/vllm_ascend`，复制一份到 `/tmp/b/vllm_ascend` 改好，然后
  `diff -ruN /tmp/a /tmp/b > patches/<版本>/<序号>-<短名>.patch`（或 `git diff --no-index a b`）。
- 某个版本的目录可以为空或不存在的：那表示这个版本还没有 B，`build` 会得到一份和原装完全相同的拷贝（当作对照组）。
- 新增 / 修改补丁后，在本机跑 `python3 acl/patch_overlay.py --selftest` 确认机制没坏；补丁能不能打上只能在对应版本的容器里
  `bash acl/patch_b.sh build <版本>` 确认，打不上会留下 `.rej` 文件并以退出码 1 结束。

## 现状（2026-12-02）

三个容器版本（v0.23.0 / v0.25.1rc1 / v0.28.0.rc1）都**没有** `compilation/updatable_graph.py`，⑤ 走的是
`vllm_ascend/attention/attention_v1.py` 的 `AscendAttentionBackendImpl.update_graph_params` 老路径（由
`vllm_ascend/compilation/acl_graph.py` 的 `ACLGraphWrapper.__call__` → `update_full_graph_params` 调用）。
所以 `dispatch_ab_mock/variant_b.py` 里基于 UpdatableGraph 的 B **不能**直接用，要在这里按版本重写；第一批最确定的是 S2 的三项回移
（见 `acl/E2E主机侧全流程方案.md` 第 4 节）。在 E2E-H 可行性探测（`acl/e2e_probe.py`）出结果之前，这里先不放补丁。
