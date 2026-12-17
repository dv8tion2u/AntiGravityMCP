#!/usr/bin/env bash
# Waypoint Resume — re-enables AI desktop input after the Kill Switch was triggered.
set -euo pipefail

LOCK_FILE="${XDG_CACHE_HOME:-$HOME/.cache}/waypoint/kill.lock"
rm -f "$LOCK_FILE"

if [[ "${XDG_SESSION_TYPE:-}" != "x11" ]] && command -v systemctl >/dev/null 2>&1; then
  systemctl --user start ydotool.service 2>/dev/null || true
fi

if command -v notify-send >/dev/null 2>&1; then
  notify-send -u normal -a "Waypoint" \
    "Waypoint Resumed" \
    "AI mouse & keyboard input is ready again."
fi
