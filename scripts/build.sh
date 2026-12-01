#!/usr/bin/env bash
source "$(dirname "$0")/lib.sh"
info "Building image physical-ai-amr/robotics-dev:jazzy"
"${COMPOSE[@]}" build "$@"
pass "Image built"
