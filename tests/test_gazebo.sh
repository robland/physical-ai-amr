#!/usr/bin/env bash
# AC04 — Gazebo Harmonic / AC05 — ros_gz integration
source "$(dirname "$0")/../scripts/lib.sh"
require_running

ver="$(in_container 'gz sim --versions' | tail -n1)"
[[ "$ver" == 8.* ]] && pass "Gazebo Harmonic $ver" || fail "unexpected Gazebo version '$ver'"

in_container 'timeout 90 gz sim -s -r --iterations 1000 shapes.sdf >/dev/null 2>&1' \
  && pass "Headless simulation: 1000 iterations" || fail "Headless simulation failed"

out="$(in_container '
  set -m
  gz sim -s -r shapes.sdf >/dev/null 2>&1 & GZ=$!
  sleep 5
  ros2 run ros_gz_bridge parameter_bridge "/clock@rosgraph_msgs/msg/Clock[gz.msgs.Clock" >/dev/null 2>&1 & BRIDGE=$!
  sleep 3
  timeout 10 ros2 topic echo /clock --once 2>&1
  kill -- -$BRIDGE -$GZ 2>/dev/null || true
' || true)"
grep -q 'sec:' <<<"$out" && pass "ros_gz bridge: /clock received in ROS 2" || fail "ros_gz bridge: no /clock message"
