#!/usr/bin/env bash
source "$(dirname "$0")/lib.sh"
require_running
"${COMPOSE[@]}" exec "$SERVICE" bash
