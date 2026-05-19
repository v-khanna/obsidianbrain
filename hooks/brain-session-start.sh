#!/usr/bin/env bash
# Fires when a Claude Code session starts inside a project dir that touches the Brain vault.
# Two nudges:
#   1. If _Inbox/ has unfiled items, suggest /brain-triage.
#   2. Always suggest /brain-record at session start (opt-in live journaling).
# Lightweight — emits a system message, doesn't block, doesn't write.
set -euo pipefail

BRAIN_DIR="${BRAIN_DIR:-$HOME/Brain}"

# Only act in dirs that feed the Brain vault.
# Customize the case below to match your project dirs. By default it fires for:
#   - any subdirectory of $BRAIN_DIR
#   - add your own project paths (e.g. "$HOME/work/foo"*|"$HOME/code/bar"*)
case "$PWD" in
  "$BRAIN_DIR"*) ;;
  # Add additional project paths here, e.g.:
  # "$HOME/work/example-project"*) ;;
  *) exit 0 ;;
esac

PROJECT="$(basename "$PWD")"
TODAY="$(date +%Y-%m-%d)"

# Inbox nudge.
INBOX_COUNT=$(find "$BRAIN_DIR/_Inbox" -maxdepth 1 -type f -not -name '.*' 2>/dev/null | wc -l | tr -d ' ')

# Live-log check — is there an unfinished live session for this project today?
LIVE_LOG=""
if [ -d "$BRAIN_DIR/_Claude/sessions/$PROJECT" ]; then
  LIVE_LOG=$(find "$BRAIN_DIR/_Claude/sessions/$PROJECT" -maxdepth 1 -name "${TODAY}-*-live.md" 2>/dev/null | head -1 || true)
fi

MSGS=()
[ "${INBOX_COUNT:-0}" -gt 0 ] && MSGS+=("Brain inbox has $INBOX_COUNT unfiled item(s) — run /brain-triage when ready.")
if [ -n "$LIVE_LOG" ]; then
  MSGS+=("Live session log in progress: $(basename "$LIVE_LOG") — /brain-record to append a checkpoint, or /brain-record stop to finalize.")
else
  MSGS+=("Start journaling this session with /brain-record (pair with /loop 10m /brain-record for auto-checkpoints).")
fi

# Join messages with newlines.
FULL_MSG=$(printf '%s\n' "${MSGS[@]}")

jq -n --arg msg "$FULL_MSG" \
  '{"hookSpecificOutput": {"hookEventName": "SessionStart", "additionalContext": $msg}}'
