#!/usr/bin/env bash
source "$(dirname "$0")/lib.sh"
info "Stopping $SERVICE (volumes are kept)"
"${COMPOSE[@]}" down
pass "Stopped"
