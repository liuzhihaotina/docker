# 分割大文件
split -b 3200m -d -a 2 /mnt/hd/tina/docker-cfg/tmp/humble_ros2_custom_20260604.tar /mnt/hd/tina/docker-cfg/tmp/humble_ros2_custom_20260604.tar.part_ && ls -lh /mnt/hd/tina/docker-cfg/tmp/humble_ros2_custom_20260604.tar.part_*

# 合并分割的文件
cat /mnt/hd/tina/docker-cfg/tmp/humble_ros2_custom_20260604.tar.part_* > /mnt/hd/tina/docker-cfg/tmp/humble_ros2_custom_20260604.tar && ls -lh /mnt/hd/tina/docker-cfg/tmp/humble_ros2_custom_20260604.tar