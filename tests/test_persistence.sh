#!/usr/bin/env bash
# AC07 — workspace volumes survive container recreation (restarts the container)
source "$(dirname "$0")/../scripts/lib.sh"
require_running

marker="persist-$(date +%s)"
in_container "echo $marker > ~/ros2_ws/install/.persist_test"
"${COMPOSE[@]}" down >/dev/null 2>&1
"${COMPOSE[@]}" up -d >/dev/null 2>&1
require_running
got="$(in_container 'cat ~/ros2_ws/install/.persist_test' || true)"
[ "$got" = "$marker" ] && pass "Workspace persisted across container recreation" || fail "marker lost (got '$got')"
