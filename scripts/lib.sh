#!/usr/bin/env bash
# Shared helpers for scripts/ and tests/
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
COMPOSE=(docker compose -f "$ROOT_DIR/docker/compose.yaml")
SERVICE="robotics-dev"

info() { printf '\033[34m[INFO]\033[0m %s\n' "$*"; }
pass() { printf '\033[32m[PASS]\033[0m %s\n' "$*"; }
warn() { printf '\033[33m[WARN]\033[0m %s\n' "$*"; }
fail() { printf '\033[31m[FAIL]\033[0m %s\n' "$*"; exit 1; }

# Run a command inside the container with ROS 2 sourced
in_container() {
  "${COMPOSE[@]}" exec -T "$SERVICE" bash -c "source /opt/ros/jazzy/setup.bash; $1"
}

require_running() {
  "${COMPOSE[@]}" ps --status running --services 2>/dev/null | grep -qx "$SERVICE" \
    || fail "Container '$SERVICE' is not running. Run: scripts/start.sh"
}
