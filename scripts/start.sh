#!/usr/bin/env bash
source "$(dirname "$0")/lib.sh"
info "Starting $SERVICE"
"${COMPOSE[@]}" up -d
require_running
pass "$SERVICE is running — open a shell with: scripts/shell.sh"
