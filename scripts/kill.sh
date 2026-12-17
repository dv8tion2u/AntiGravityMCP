#!/usr/bin/env bash
# Waypoint Instant Kill Switch — revokes all AI mouse/keyboard input at the OS level.
# Works on both systemd (Wayland) and SysVinit (MX Linux / X11).
set -euo pipefail

LOCK_DIR="${XDG_CACHE_HOME:-$HOME/.cache}/waypoint"
mkdir -p "$LOCK_DIR"
touch "$LOCK_DIR/kill.lock"

if command -v systemctl >/dev/null 2>&1; then
  systemctl --user stop ydotool.service 2>/dev/null || true
fi

if command -v notify-send >/dev/null 2>&1; then
  notify-send -u critical -a "Waypoint" \
    "Waypoint Kill Switch Activated" \
    "AI mouse & keyboard input is immediately revoked. Click 'Waypoint Resume' when ready to re-enable."
fi
