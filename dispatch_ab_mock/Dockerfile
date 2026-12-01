# 图下发主机侧 A/B 对比（NPU 调用 mock）—— 容器镜像
#
# 只需要 python3 >= 3.10，不安装任何包，不访问网络。
# 内网用法：把 BASE 换成本地已有的 openEuler 镜像（docker images 里查），例如
#   docker build --build-arg BASE=openeuler/openeuler:24.03-lts -t dispatch-ab .
#   docker run --rm --cpuset-cpus=0-3 --cpuset-mems=0 -v "$PWD":/work dispatch-ab --cpu 0
#
# 若基础镜像里没有 python3（openEuler 22.03 默认是 3.9，不满足要求），在能访问内网软件源的机器上
# 打开下面一行重新 build，再把镜像 docker save / docker load 导入内网。
ARG BASE=openeuler/openeuler:24.03-lts
FROM ${BASE}
# RUN dnf install -y python3 && dnf clean all
WORKDIR /work
ENTRYPOINT ["python3", "/work/run_ab.py"]
