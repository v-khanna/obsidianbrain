#!/usr/bin/env bash
# Lightweight Stop nudge for the Brain vault.
# Reminds you to /claude-log at session end if there are uncommitted changes.
# Writes nothing. Doesn't block.

BRAIN_DIR="${BRAIN_DIR:-$HOME/Brain}"

dirty=$(git -C "$BRAIN_DIR" status --short 2>/dev/null | wc -l | tr -d ' ')
[ "${dirty:-0}" -eq 0 ] && exit 0

printf '{"systemMessage":"Brain: %s dirty file(s). /claude-log to capture, or /brain-record next time for live logging."}' "$dirty"
