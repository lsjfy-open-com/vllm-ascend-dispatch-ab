# ci-results

GitHub Actions 用 docker 拉起 openEuler 镜像跑出来的结果，按 **runner 架构 / 镜像名** 分目录：

```
ci-results/
  x86_64/openeuler_openeuler_24.03-lts/   env.txt  report.md  report.json
  x86_64/openeuler_openeuler_22.03-lts/   env.txt（状态 PY_TOO_OLD）
  aarch64/...                              仅手动触发勾选 arm64 时产生
```

| 文件 | 内容 |
|---|---|
| `env.txt` | 镜像、镜像架构、日期、runner CPU、容器内 `/etc/os-release` 与 python 版本、状态（OK / PULL_FAILED / ARCH_MISMATCH / PY_TOO_OLD / RUN_FAILED） |
| `report.md` | `run_ab.py` 输出的中文报告 |
| `report.json` | 逐轮原始数据 |

`push` / `pull_request` 跑在 x86_64 runner 上。手动触发（`workflow_dispatch`）时勾选 `arm64` 会在 aarch64 runner 上加跑一遍 openEuler arm64 镜像——架构和鲲鹏 920 同为 aarch64，但核不是 920，只能当旁证。

这些是 CI runner 上的数字，用途有两个：证明"mock 掉 NPU 后在 openEuler 容器里能跑通"；给鲲鹏 920 的结果一个对照。不是 920 的结果。
