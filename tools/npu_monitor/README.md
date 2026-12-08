# 昇腾 NPU 实时监控

本机浏览器打开 [监控面板](http://127.0.0.1:18765/)。按卡查看 AI Core 利用率、HBM 占用、温度、功耗和最近十分钟的利用率或显存占比曲线。进程表保留设备报告的 PID、容器内 PID 和可确认的实验用途。展开“近期占卡记录”能查看最近十分钟出现过的 PID、首末观测时刻和峰值显存。进程显存按驱动的 MiB 单位显示，卡级 HBM 换算为 GiB，两者的合计可以不同。设备利用率采用驱动报告的 AI Core 指标。系统进程表支持按名称或者 PID 筛选，以相邻快照的 CPU ticks 计算占用，100% 对应一个逻辑核。可用 `--sample-cpu` 固定采样核，该核须在所有选中机器的允许掩码内。

面板通过本机已有的 SSH 认证，以普通只读命令获取远端快照。默认每三秒采样一次；间断处不连线。关闭浏览器后约四十秒暂停远端采样，重新打开会恢复。网络或驱动故障会在页面显示，最近一次成功采样的时间保留。历史保存在监控进程内存中。

## 双机监控

顶部可选择服务器。每个 SSH 目标各自采样并独立保留卡号、进程、容器和趋势记录。主页面使用 `/api/fleet`，原有接口 `/api/status` 返回首台服务器的数据。

若两台已配置 SSH 别名并使用密钥，通过如下命令启动：

```sh
python3 tools/npu_monitor/dashboard.py --port 32222 \
  --server a ascend-arm - --server b ascend-x86 -
```

每个 `--server` 的三个参数依次为唯一 ID、SSH 目标、专用连接套接字。已有登录连接时把末尾的 `-` 换成对应套接字路径。使用密码的服务器可按下节方式分别建立两条连接。

## 单机连接

当本机 SSH 配置中已有服务器别名（下面示例用 `kunpeng`）且已核对主机指纹，可通过 SSH 密钥运行。需要交互式登录时，先建立专用复用连接，在 SSH 提示下输入密码。

```sh
session_dir=$(mktemp -d)
ssh -fMN -S "$session_dir/control" kunpeng
python3 tools/npu_monitor/dashboard.py --host kunpeng --control "$session_dir/control"
```

若服务器使用非默认 SSH 端口，在 SSH 配置中指定，或在上述两个命令分别传入 `-p PORT` 和 `--port PORT`。两条命令使用相同的 SSH 目的地。面板只监听 127.0.0.1，可用 `--listen` 更换本地端口，`--until` 限定采样截止时间。用 Ctrl-C 停止前台服务后，用 `ssh -S "$session_dir/control" -O exit kunpeng` 关闭自己的专用连接。

本轮由本机 launchd 临时托管，可执行 `launchctl remove com.kp920.npu.monitor.dual` 停止面板。本轮面板使用专用 SSH 连接，停止面板不会结束研究进程。

## SSH 意外断线后的恢复

使用同一密码的实例可运行本机连接守护程序。将下面的 dashboard PID、主机别名与套接字路径替换为面板实际使用的值，套接字应位于当前用户独占的目录。密码在终端交互输入，仅保存在守护进程内存中。它通过此前已验证的主机指纹重建 SSH 会话，面板继续沿用原来的套接字。

```sh
python3 tools/npu_monitor/reconnect.py --detach --service-pid "$dashboard_pid" --port 32222 \
  --target ascend-arm "$session_dir/0" --target ascend-x86 "$session_dir/1"
```

网络暂时中断会自动退避重试。若平台拒绝认证或主机指纹验证失败，程序会停止重试该实例，并在其套接字旁写入 `.reconnect-status` 提示。若实例账号已更换，须更新面板的目标账号。可通过启动时打印的 PID 停止守护进程；其关联的面板进程退出时，守护进程也会退出。本机重启后需要重新输入密码。
