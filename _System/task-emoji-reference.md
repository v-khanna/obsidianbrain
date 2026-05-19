---
type: reference
status: active
tags: [reference, tasks]
---

# Task emoji reference

Canonical syntax for tasks in this vault. This is what Obsidian Tasks, TaskForge, and Claude all parse.

## The shape

```markdown
- [ ] <text> [emoji and metadata] [[project]] #tag
```

## Dates

| Emoji | Meaning | Example |
|-------|---------|---------|
| `📅` | **Due** — hard deadline | `📅 [[2026-04-20]]` |
| `⏳` | **Scheduled** — plan to work on this day | `⏳ 2026-04-18` |
| `🛫` | **Start** — cannot start before | `🛫 2026-04-18` |
| `✅` | **Done** — completion date | `✅ 2026-04-14` |
| `❌` | **Cancelled** | `❌ [[2026-04-15]]` |

## Priority

| Emoji | Level |
|-------|-------|
| `🔺` | Highest |
| `⏫` | High |
| `🔼` | Medium |
| `🔽` | Low |
| `⏬` | Lowest |

## Recurring

| Emoji | Meaning |
|-------|---------|
| `🔁 every week` | recurring weekly |
| `🔁 every 2 weeks on Monday` | every other Monday |
| `🔁 every month on the 15th` | monthly on 15th |

## Dependencies (optional, less used)

| Emoji | Meaning |
|-------|---------|
| `🆔 xyz123` | task ID |
| `⛔ xyz123` | blocked by task `xyz123` |

## Full examples

```markdown
- [ ] Ship the v2 launch 📅 [[2026-04-22]] ⏫ [[example-project]] #launch
- [ ] Email contact about latency 🛫 2026-04-18 🔼 [[example-project]]
- [ ] Weekly review 📅 2026-04-19 🔁 every week on Sunday 🔺 [[example-project]]
- [x] Publish doc ✅ 2026-04-14 [[example-project]]
- [ ] Research alternatives 🛫 2026-04-25 🔽 [[example-project]]
```

## Rules

- Text first, then emojis, then `[[links]]`, then `#tags`.
- Always include at least one `[[project]]` link so tasks roll up in queries.
- ISO dates only (`YYYY-MM-DD`).
- Don't mix `📅` and `⏳` for the same task unless they truly differ.

## Mobile

TaskForge (iOS) reads this exact syntax from the vault. Anything you write here shows up there.
