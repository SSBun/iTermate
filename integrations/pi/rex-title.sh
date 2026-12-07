#!/bin/sh
# 只更新调用方 Rex block 所属的标签页；不回退到前台标签页。
set -eu
[ -n "${REX_BLOCK:-}" ] || exit 0
[ "$#" -eq 1 ] && [ -n "$1" ] || exit 2
block_json=$(rex --autostart=false --timeout 3s block inspect "$REX_BLOCK" --json) || exit "$?"
window_id=$(printf '%s' "$block_json" | /usr/bin/plutil -extract block.window_id raw -o - -) || exit "$?"
case "$window_id" in window:*) ;; *) exit 1 ;; esac
exec rex --autostart=false --timeout 3s window rename "$window_id" -- "$1"
