# Architecture

## Execution layers

```mermaid
flowchart TB
  subgraph WIN["Windows 11 host"]
    GPU["Intel Iris Xe (D3D12)"]
    WSLG["WSLg (Wayland / X11 display)"]
  end
  subgraph WSL["WSL2 — Ubuntu 24.04"]
    REPO["Git repository<br/>src/ · config/ · scripts/"]
    CLI["docker CLI"]
  end
  subgraph DD["Docker Desktop engine"]
    subgraph C["robotics-dev container (osrf/ros:jazzy-desktop)"]
      ROS["ROS 2 Jazzy"]
      GZ["Gazebo Harmonic"]
      RVIZ["RViz2"]
      BR["ros_gz bridge"]
    end
    VOL[("Named volumes<br/>build · install · log")]
  end
  CLI --> DD
  REPO -- bind mount --> C
  VOL --- C
  GZ <--> BR <--> ROS
  C -- "/dev/dxg + /usr/lib/wsl" --> GPU
  C -- "/mnt/wslg + /tmp/.X11-unix" --> WSLG
```

## Key decisions

| Decision | Rationale |
|---|---|
| Docker Desktop as the single engine | No second Docker daemon inside WSL, no conflicts |
| `osrf/ros:jazzy-desktop` base image | Official image: Ubuntu 24.04, ROS 2 Jazzy, RViz2, demo nodes |
| `ros-jazzy-ros-gz` | Gazebo Harmonic from ROS repositories — the officially paired version for Jazzy |
| Non-root `ubuntu` user (UID 1000) | Files created in the container belong to the WSL user |
| Bind mounts for `src/` and `config/` | Edit on the host, build in the container |
| Named volumes for `build/install/log` | Compiled workspace survives container recreation |
| Mesa D3D12 driver (`GALLIUM_DRIVER=d3d12`) | Hardware OpenGL through WSL's DirectX layer — no NVIDIA/CUDA dependency |
| Simulation-first | Hardware (ESP32) integrated only after the simulation is validated |
