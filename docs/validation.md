# Validation — Sprint 01

Run: `scripts/test_environment.sh`

| ID | Criterion | Test | Result |
|---|---|---|---|
| AC01 | Docker image builds | `scripts/build.sh` | ✅ |
| AC02 | ROS 2 Jazzy loaded | `tests/test_ros2.sh` | ✅ Jazzy, 319 packages |
| AC03 | DDS communication | `tests/test_ros2.sh` | ✅ talker → listener |
| AC04 | Gazebo Harmonic | `tests/test_gazebo.sh` | ✅ 8.15.0, 1000 headless iterations |
| AC05 | ros_gz integration | `tests/test_gazebo.sh` | ✅ `/clock` bridged at ~1 kHz |
| AC06 | RViz2 / GUI | `tests/test_gpu.sh` + manual | ✅ D3D12 Iris Xe, Gazebo RTF 100 % |
| AC07 | Persistence | `tests/test_persistence.sh` | ✅ |
| AC08 | Clean-clone rebuild | manual (see below) | ⏳ |
| AC09 | Documentation | this folder | ✅ |

## Reference output

```text
[PASS] ROS_DISTRO=jazzy
[PASS] 319 ROS 2 packages available
[PASS] talker -> listener: 6 messages received
[PASS] Gazebo Harmonic 8.15.0
[PASS] Headless simulation: 1000 iterations
[PASS] ros_gz bridge: /clock received in ROS 2
[PASS] GPU acceleration: D3D12 (Intel(R) Iris(R) Xe Graphics)
[PASS] Workspace persisted across container recreation
[PASS] All 4 test suites passed
```

## Known limitations

- GUI validation (Gazebo window, RViz2) is manual; automated tests cover headless behavior and the OpenGL renderer.
- Tested on a single machine (Intel Iris Xe). NVIDIA/AMD hosts may need a different adapter name.
- The base image tag is not pinned by digest yet.
