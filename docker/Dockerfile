# syntax=docker/dockerfile:1
FROM osrf/ros:jazzy-desktop

ENV DEBIAN_FRONTEND=noninteractive ROS_DISTRO=jazzy LANG=C.UTF-8 LC_ALL=C.UTF-8

# GAzebo Harmonic + ROS-Gazebo integration + dev tools
RUN apt-get update && apt-get install -y --no-install-recommends \
        ros-jazzy-ros-gz \
        python3-colcon-common-extensions \
        python3-vcstool \
        git sudo nano bash-completion \
        mesa-utils \
    && rm -rf /var/lib/apt/lists/* \

# Non-root user (ubuntu, UID 1000) + workspace
RUN echo "ubuntu ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/ubuntu \
    && chmod 0440 /etc/sudoers.d/ubuntu \
    && mkdir -p /home/ubuntu/ros2_ws/src /home/ubuntu/ros2_ws/build \
                /home/ubuntu/ros2_ws/install /home/ubuntu/ros2_ws/log \
                /home/ubuntu/ros2_ws/config \
    && chown -R ubuntu:ubuntu /home/ubuntu/ros2_ws \
    && touch /home/ubuntu/.sudo_as_admin_successful \
    && echo 'source /opt/ros/jazzy/setup.bash' >> /home/ubuntu/.bashrc \
    && echo '[ -f ~/ros2_ws/install/setup.bash ] && source ~/ros2_ws/install/setup.bash' >> /home/ubuntu/.bashrc

COPY docker/entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

USER ubuntu
WORKDIR /home/ubuntu/ros2_ws

ENTRYPOINT ["/entrypoint.sh"]
CMD ["bash"]