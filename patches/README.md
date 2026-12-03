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
所以 `dispatch_ab_mock/variant_b.py` 里基于 UpdatableGraph 的 B **不能**直接用，要在这里按版本重写。
v0.23.0 的第一批（S2 回移）已经落地，见 [v0.23.0/README.md](v0.23.0/README.md)；v0.25.1rc1 / v0.28.0.rc1 还没有补丁。

## v0.23.0（已有）

| 文件 | 改什么 | 对应 main 的提交 | 本机验证 |
|---|---|---|---|
| `110-s2-reuse-query-start-loc.patch` | ③ `build()` 不再每步 `pin_memory().to(device)`，直接复用输入批已在设备上的 `query_start_loc` | #21191 | 等价核对通过；③ 少 1 次 pin + 1 次 H2D |
| `120-s2-cache-pa-workspace.patch` | ⑤ PA 分支每层算一组键，键和上一次相同就复用 workspace，变了才重新查（各层键相同时每步只查 1 次）；特殊层会重新查询 | #15579（回移，做法与它一致） | 等价核对通过；36 次 `_npu_paged_attention` 的 kwargs 逐项相同；特殊层重新查询的用例通过 |
| `130-fia-save-sliding-window.patch` | **未生成**：tag v0.23.0 的 FIA 分支已从捕获期参数里取 `sliding_window`，循环内没有逐层读模型配置，问题不存在 | — | — |
| `210-fia-capture-plan.patch` | **贡献（本仓库提出的优化原型）**：⑤ FIA v1 分支每层不变参数做成模板，每步 copy 后填 3 个变化的值；元数据键每步重新判断，重新捕获图后按参数元组身份重建 | 本仓库 | 等价核对通过（kwargs 逐项相同、c8 分支、重新捕获图）；本机纯 Python 口径 ⑤ update **比 A 慢 2.6%** |
| `211-fia-shared-kwargs.patch` | **贡献（优化原型）**：210 之上不再 copy，每层参数字典常驻、每步原地改 3 个键 | 本仓库 | 等价核对通过；本机纯 Python 口径 ⑤ update 比 A 快 3.3%（约 2 µs/步），收益很小、有字典跨步复用的风险 |
| `sets.txt` | 补丁集合：`base`（110 + 120）/ `210` / `211` / `blank`（空）；`--patch-set <集合名>`、`SETS=`、`AB_PATCH_SET=` 用它 | — | — |

本机一键：`DEV=1 bash patches/v0.23.0/selftest.sh`（拷贝 → 按文件名顺序 `patch -p1 --dry-run` → 打上 → 用 `--source-dir` 加载 → 与 A 等价核对 → 120 / 210 / 211 专项核对）；
210 / 211 是优化原型，本机量下来收益很小（210 为负、211 约 −2 µs/步），详见 [v0.23.0/README.md](v0.23.0/README.md)；
日常用 `DEV=1 bash acl/run_023.sh`（含空白对照与 A/B 交替）。
