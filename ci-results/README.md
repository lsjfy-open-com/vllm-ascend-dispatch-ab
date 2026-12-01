# ci-results

GitHub Actions 在 x86_64 runner 上用 docker 拉起 openEuler 镜像跑出来的结果，按镜像名分目录：

| 文件 | 内容 |
|---|---|
| `env.txt` | 镜像、日期、runner CPU、容器内 `/etc/os-release` 与 python 版本、状态（OK / PULL_FAILED / PY_TOO_OLD / RUN_FAILED） |
| `report.md` | `run_ab.py` 输出的中文报告 |
| `report.json` | 逐轮原始数据 |

这些是 **x86_64** 上的数字，用途有两个：证明"mock 掉 NPU 后在 openEuler 容器里能跑通"；给鲲鹏 920 的结果一个 x86 对照。不是 920 的结果。
