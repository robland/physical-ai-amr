#!/usr/bin/env bash
# AC02 — ROS 2 Jazzy / AC03 — DDS communication between two nodes
source "$(dirname "$0")/../scripts/lib.sh"
require_running

distro="$(in_container 'echo $ROS_DISTRO')"
[ "$distro" = "jazzy" ] && pass "ROS_DISTRO=jazzy" || fail "ROS_DISTRO='$distro'"

count="$(in_container 'ros2 pkg list | wc -l')"
[ "$count" -gt 100 ] && pass "$count ROS 2 packages available" || fail "only $count packages"

out="$(in_container '
  set -m
  ros2 run demo_nodes_cpp talker >/dev/null 2>&1 & TALKER=$!
  sleep 2
  timeout 6 ros2 run demo_nodes_cpp listener 2>&1
  kill -- -$TALKER 2>/dev/null || true
' || true)"
n="$(grep -c 'I heard' <<<"$out" || true)"
[ "$n" -ge 3 ] && pass "talker -> listener: $n messages received" || fail "talker -> listener: $n messages received"
