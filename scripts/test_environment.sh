#!/usr/bin/env bash
# Runs the full Sprint 01 validation suite
source "$(dirname "$0")/lib.sh"
TESTS=(test_ros2.sh test_gazebo.sh test_gpu.sh test_persistence.sh)
failed=0
for t in "${TESTS[@]}"; do
  printf '\n===== %s =====\n' "$t"
  if bash "$ROOT_DIR/tests/$t"; then :; else failed=$((failed + 1)); fi
done
printf '\n'
if [ "$failed" -eq 0 ]; then pass "All ${#TESTS[@]} test suites passed"; else fail "$failed test suite(s) failed"; fi
