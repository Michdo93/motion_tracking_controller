#!/bin/bash
docker exec -it ros_humble_beyondmimic_controller /bin/bash -c "source /ros_entrypoint.sh && source /opt/ros/humble/setup.bash && source /colcon_ws/install/setup.bash && bash"
