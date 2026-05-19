---
name: brain-drop
description: Use when in any Claude Code session and wanting to log what was done into the Brain vault. Triggered by /brain-drop. Summarizes the current conversation and drops a file into ~/Brain/_Inbox/ for later triage.
---

# brain-drop

Drop a summary of the current session into `~/Brain/_Inbox/` for later triage. This is for **the user's vault** — human-readable, terse. For Claude's own session log, use `/claude-log` separately.

## What to do

1. Get the timestamp (do NOT guess):
   ```bash
   date "+%Y-%m-%d-%H%M"
   ```
2. Read back through the current conversation to understand what was worked on.
3. Generate a short summary (see format below).
4. Write to `~/Brain/_Inbox/{timestamp}-{topic-slug}.md`
   - `{topic-slug}` = a few hyphenated words describing the work
   - Examples: `2026-05-04-0910-vault-restructure.md`, `2026-04-28-1430-celery-async-task.md`
5. Confirm to the user what was dropped.
6. Remind: "Run `/claude-log` too if you want this session logged for Claude's cross-session memory."

## Summary format

**Code / professional work** — terse, 1-2 lines max:

```
added Celery async task for VOB lookup, tested against sandbox
```

**Non-code work** (research, planning, interview prep, writing) — a few bullets:

```
Interview prep for Company X:
- Built prep doc for the recruiter screen
- Screen confirmed for Apr 29 1pm
- TODO: review system design patterns before call
```

## Rules

- No frontmatter, no YAML, no metadata — just plain text.
- Don't over-describe — `/brain-triage` handles classification and routing to workspace pages.
- Preserve any TODOs or action items that came up during the session.
- Include enough context that triage can figure out where it belongs.
- Workspace destinations are user-defined — see `~/Brain/_System/workspaces.yaml`.
- If `~/Brain/_Inbox/` doesn't exist, create it.

## Related skills

- `/claude-log` — rich session log to `_Claude/sessions/<project>/` (for Claude's memory, not the user's vault)
- `/brain-triage` — processes `_Inbox/` and daily notes into workspace pages
- `/brain-record` — live session journaling (richer than brain-drop; pair with `/loop` for auto-pacing)
