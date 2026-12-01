# Physical AI AMR

> Autonomous Mobile Robot built simulation-first with ROS 2 Jazzy, Gazebo Harmonic and Docker.
> LiDAR & RGB-D perception, SLAM, Nav2 navigation and digital twin supervision.

![ROS 2](https://img.shields.io/badge/ROS%202-Jazzy-22314E?logo=ros)
![Gazebo](https://img.shields.io/badge/Gazebo-Harmonic-F58113)
![Ubuntu](https://img.shields.io/badge/Ubuntu-24.04-E95420?logo=ubuntu&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-Compose%20V2-2496ED?logo=docker&logoColor=white)
![Tests](https://img.shields.io/badge/validation-8%2F8%20passing-brightgreen)

## Overview

This project builds an intelligent differential-drive AMR step by step, in a simulated
industrial environment. The goal is an engineering-grade, reproducible and measurable system:
every sprint (2–4 days) delivers a verifiable technical result, a demo and a write-up.

**Current milestone — Sprint 01:** a reproducible, containerized robotics development
environment (ROS 2 Jazzy + Gazebo Harmonic + RViz2) with GPU acceleration on WSL2 and an
automated validation suite.

## Quick start

Requirements: Windows 11 + WSL2 (Ubuntu 24.04) + Docker Desktop with WSL integration.
See [docs/installation.md](docs/installation.md).

```bash
git clone git@github.com:robland/physical-ai-amr.git
cd physical-ai-amr

scripts/build.sh              # build the image (~10–20 min the first time)
scripts/start.sh              # start the robotics-dev container
scripts/test_environment.sh   # run the validation suite
scripts/shell.sh              # open a shell with ROS 2 sourced
```

Inside the container:

```bash
gz sim shapes.sdf   # Gazebo Harmonic (GUI)
rviz2               # RViz2
```

## Validation (Sprint 01)

| Check | Result |
|---|---|
| ROS 2 distro | Jazzy, 319 packages |
| DDS communication | talker → listener OK |
| Gazebo Harmonic | 8.15.0, headless run OK |
| ROS ↔ Gazebo bridge | `/clock` at ~1 kHz (real-time) |
| Rendering | D3D12 GPU acceleration (Intel Iris Xe), RTF 100 % |
| Persistence | workspace survives container recreation |

Details: [docs/validation.md](docs/validation.md)

## Repository structure

```text
physical-ai-amr/
├── docker/        # Dockerfile, compose.yaml, entrypoint
├── scripts/       # build / start / stop / shell / test_environment
├── tests/         # automated validation suites
├── src/           # ROS 2 packages (mounted into the container)
├── config/        # runtime configuration
└── docs/          # architecture, installation, validation
```

## Roadmap

| # | Sprint | Status |
|---|---|---|
| 01 | Containerized robotics environment | ✅ Done |
| 02 | AMR modeling (URDF / Xacro / TF2) | ⏳ Next |
| 03 | Differential-drive control & teleoperation | |
| 04 | 2D LiDAR integration | |
| 05 | SLAM mapping (SLAM Toolbox) | |
| 06 | Localization (AMCL) | |
| 07 | RGB-D perception & 3D point clouds | |
| 08 | Autonomous navigation (Nav2) | |
| 09 | Dynamic obstacle avoidance | |
| 10 | Robotic mission execution | |
| 11 | Semantic 3D perception (YOLO + depth) | |
| 12 | Digital twin & supervision (MQTT / API) | |

Hardware integration (ESP32 + MQTT) comes after simulation validation.

## Tested on

Windows 11 · WSL 2.3.26 · Ubuntu 24.04.3 · Docker Desktop 27.4 ·
Intel i7-1360P · 16 GB RAM · Intel Iris Xe Graphics

## Documentation

- [Architecture](docs/architecture.md)
- [Installation & troubleshooting](docs/installation.md)
- [Validation](docs/validation.md)
