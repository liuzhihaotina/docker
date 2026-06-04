# 国内环境下，建议使用国内的 Docker 镜像仓库（如阿里云、腾讯云等）来加速 Docker 镜像的上传和下载。以下是一个示例流程，假设使用的是 Docker Hub 作为镜像仓库。

# ===== 在本地机器（源机器）=====

# 1. 打标签
docker tag humble_ros2_custom:20260604 liuzhihaotina/humble_ros2_custom:20260604
docker tag humble_ros2_custom:20260604 liuzhihaotina/humble_ros2_custom:latest

# 2. 登录
docker login

# 3. 推送
docker push liuzhihaotina/humble_ros2_custom:20260604
docker push liuzhihaotina/humble_ros2_custom:latest

# ===== 在其他机器 =====

# 4. 拉取
docker pull liuzhihaotina/humble_ros2_custom:20260604

# 5. 运行（保持原来的启动参数）
docker run -it \
  --name humble2 \
  --network=host \
  --privileged \
  -v /dev:/dev \
  -v /tmp/.X11-unix:/tmp/.X11-unix \
  -v /mnt/hd/tina:/workspace \
  -e DISPLAY=${DISPLAY} \
  liuzhihaotina/humble_ros2_custom:20260604 \
  /bin/bash