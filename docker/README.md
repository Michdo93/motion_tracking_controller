# ROS Humble BeyondMimic Controller - Docker Setup in NVIDIA machine

Docker environment for running ROS2 Humble with BeyondMimic controller and GUI support with NVIDIA GPU acceleration.

## Prerequisites

### System Requirements
- Ubuntu/Debian-based Linux distribution
- NVIDIA GPU with proprietary drivers installed
- Docker and Docker Compose installed
- X11 display server running

### Required Software Installation

#### 1. NVIDIA Container Toolkit
Required for GPU access inside Docker containers:

```bash
# Add NVIDIA package repositories
distribution=$(. /etc/os-release;echo $ID$VERSION_ID)
curl -s -L https://nvidia.github.io/nvidia-docker/gpgkey | sudo apt-key add -
curl -s -L https://nvidia.github.io/nvidia-docker/$distribution/nvidia-docker.list | \
    sudo tee /etc/apt/sources.list.d/nvidia-docker.list

# Install the toolkit
sudo apt-get update
sudo apt-get install -y nvidia-container-toolkit

# Restart Docker to apply changes
sudo systemctl restart docker

# Test that Docker can access your GPU
docker run --rm --gpus all nvidia/cuda:11.8.0-base-ubuntu22.04 nvidia-smi

# Allow Docker containers to access your display
xhost +local:docker
```

