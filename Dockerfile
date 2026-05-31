FROM nvcr.io/nvidia/cuda:11.8.0-runtime-ubuntu20.04

ENV DEBIAN_FRONTEND=noninteractive
ENV TZ=Asia/Shanghai
ENV LANG=C.UTF-8
ENV LC_ALL=C.UTF-8

# ── apt 换源 ─────────────────────────────────────────────────────────────
RUN sed -i 's|http://archive.ubuntu.com|https://mirrors.aliyun.com|g' \
         /etc/apt/sources.list \
    && sed -i 's|http://security.ubuntu.com|https://mirrors.aliyun.com|g' \
         /etc/apt/sources.list

# ── 基础工具 ─────────────────────────────────────────────────────────────
RUN apt-get update && apt-get install -y --no-install-recommends \
    apt-utils \
    curl \
    gnupg2 \
    lsb-release \
    ca-certificates \
    build-essential \
    python3-pip \
    && rm -rf /var/lib/apt/lists/*

# ── pip 换源 ─────────────────────────────────────────────────────────────
RUN pip3 install --no-cache-dir --upgrade pip \
    && pip3 config set global.index-url https://mirrors.aliyun.com/pypi/simple/ \
    && pip3 config set install.trusted-host mirrors.aliyun.com

# ── ROS Noetic 源（gpg --dearmor 正确处理 ASCII key）────────────────────
RUN curl -sSL https://raw.githubusercontent.com/ros/rosdistro/master/ros.asc \
      | gpg --dearmor -o /usr/share/keyrings/ros-archive-keyring.gpg \
    && echo "deb [signed-by=/usr/share/keyrings/ros-archive-keyring.gpg] \
      http://packages.ros.org/ros/ubuntu focal main" \
      > /etc/apt/sources.list.d/ros-latest.list

# ── 安装 ROS Noetic ──────────────────────────────────────────────────────
RUN apt-get update && apt-get install -y --no-install-recommends \
    ros-noetic-ros-base \
    python3-rosdep \
    python3-rosinstall \
    python3-rosinstall-generator \
    python3-wstool \
    && rm -rf /var/lib/apt/lists/*

# ── 初始化 rosdep ────────────────────────────────────────────────────────
RUN rosdep init && rosdep update

# ── 视频解码工具 ─────────────────────────────────────────────────────────
RUN apt-get update && apt-get install -y --no-install-recommends \
    ffmpeg \
    v4l-utils \
    && rm -rf /var/lib/apt/lists/*

# ── 环境变量 ─────────────────────────────────────────────────────────────
ENV ROS_DISTRO=noetic
RUN echo "source /opt/ros/noetic/setup.bash" >> /root/.bashrc

# ── Entrypoint ───────────────────────────────────────────────────────────
RUN echo '#!/bin/bash'                           > /ros_entrypoint.sh \
    && echo 'set -e'                            >> /ros_entrypoint.sh \
    && echo 'source /opt/ros/noetic/setup.bash' >> /ros_entrypoint.sh \
    && echo 'exec "$@"'                         >> /ros_entrypoint.sh \
    && chmod +x /ros_entrypoint.sh

ENTRYPOINT ["/ros_entrypoint.sh"]
CMD ["bash"]