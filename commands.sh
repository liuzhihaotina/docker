# Docker 镜像构建
# dockerfile名字为 "Dockerfile" 时的构建命令如下
# docker build -t docker-cfg:latest .

# dockerfile可以任意命名（符合文件命名规则 即可）
# 假设文件名是 "cuda11.8.0-ubuntu20.04-ros-noetic" 构建命令如下
# docker build -f "cuda11.8.0-ubuntu20.04-ros-noetic" -t my-ros-image:latest .

# =======================================================================
# 打包镜像（已生成 docker-cfg_latest.tar 时可直接跳过）
# docker save -o tmp/docker-cfg_latest.tar docker-cfg:latest

# 将 tar 包传到另一台机器（示例）
# scp docker-cfg_latest.tar user@remote-host:/path/to/

# 在目标机器导入镜像
# docker load -i docker-cfg_latest.tar

# 查看导入结果
# docker images | grep docker-cfg

# =======================================================================
# 运行容器（如需 GPU，请保留 --gpus all）
# docker run --rm -it --gpus all docker-cfg:latest bash

