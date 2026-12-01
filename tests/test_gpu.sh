#!/usr/bin/env bash
# AC06 prerequisite — WSLg display + OpenGL renderer (GPU optional)
source "$(dirname "$0")/../scripts/lib.sh"
require_running

out="$(in_container 'glxinfo -B 2>&1' || true)"
renderer="$(grep -m1 'OpenGL renderer' <<<"$out" | cut -d: -f2- | xargs || true)"

if [ -z "$renderer" ]; then
  fail "No OpenGL context (WSLg display not reachable)"
elif [[ "$renderer" == D3D12* ]]; then
  pass "GPU acceleration: $renderer"
else
  warn "Software rendering: $renderer (works, but slower)"
fi
