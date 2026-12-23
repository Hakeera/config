#!/usr/bin/env bash
# Reinicia a polybar (chamado pelo i3)
pkill -u "$UID" -x polybar
while pgrep -u "$UID" -x polybar >/dev/null; do sleep 0.2; done
exec polybar example >"${XDG_RUNTIME_DIR:-/tmp}/polybar.log" 2>&1
