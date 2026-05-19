# obsidianbrain — operating manual for Claude

This is the user's unified vault. They write freely in daily notes + `_Inbox/`. Claude does the filing and structural work when asked.

## The contract

- **User's job**: open today's daily note, write whatever. No format required. Mix todos and notes. Drop quick thoughts into `_Inbox/` (mobile capture, `⌘⇧M`, etc.).
- **Claude's job**: when told (e.g. `/brain-triage` or "organize the vault"), read the dump and file each item to the right place. Never demand format from the user. Never require frontmatter they have to type. Ask about ambiguities.

## Folders

| Folder | What it holds |
|---|---|
| `Daily/` | One note per day, `YYYY-MM-DD.md`. Primary write target. |
| `Journal/` | Voice-to-text entries. Long-form personal writing. |
| `_Inbox/` | Quick captures (mobile, `⌘⇧M`, agents). Processed on `/brain-triage`. |
| `_Sources/` | Immutable archive of raw inbox items after triage. Organized by month (`YYYY-MM/`). |
| `_System/` | Templates, registry (`workspaces.yaml`), setup docs, vault index. |
| `_Claude/` | Claude's workspace: `sessions/`, `research/`, `scratch/`. Claude writes, user reads. |
| `Archive/` | Done / paused projects. Never delete, move here. |
| `attachments/` | PDFs, images, scanned documents. |

Top-level workspace folders (e.g. `Work/`, `Career/`, `Projects/`, `Writing/`) are user-created from `_System/templates/workspace-*.md`. They are not pre-shipped — define your own domains.

## Syntax that makes Claude's job easier (all optional for the user)

- Todo: `- [ ] text` on any line. Natural-language dates OK ("tomorrow", "next Friday").
- Obsidian Tasks emoji (`📅 YYYY-MM-DD ⏫ [[project]]`) — Claude uses this when *filing*, but the user never has to type it.
- `[[wikilinks]]` — use liberally when writing. Unresolved links are fine.
- Prefix a line with `(private)` or tag `#noTriage` to keep it out of the triage loop.

## Skills

| Skill | Trigger | What it does |
|-------|---------|-------------|
| `/brain-triage` | Manual | Reads daily note + inbox, files items to wiki pages, archives originals to `_Sources/` |
| `/brain-record` | Manual / `/loop` | Live session journaling. Writes a verbose live log + a token-efficient primer for the next AI session. |
| `/brain-drop` | Manual | Drops a session summary into `_Inbox/` (for the user's vault) |
| `/brain-file` | Manual / suggested | Files a research answer or analysis as a permanent wiki page |
| `/brain-lint` | Manual | Audits vault health — orphans, dead links, stale todos. Report only. |
| `/meetings-sync` | Manual | Pulls Granola meetings into workspace folders. Optional, needs Granola MCP. |
| `/claude-log` | Manual / end of session | Writes rich session log to `_Claude/sessions/` (for Claude's memory) |

## Vault index

`_System/index.md` — catalog of all wiki pages with one-liner descriptions. Claude reads this first to navigate. Updated during triage and filing.

## Routing registry

`_System/workspaces.yaml` — single source of truth for where things go. Every skill (triage, meetings-sync, brain-file, brain-lint, brain-record) reads this for folder/keyword/people routing. Add a workspace once; every skill knows.

## Rewrite-not-append on ingestion

When bringing a new source into the vault, *update* existing entity pages — don't dump summaries as new floating notes. If a new fact contradicts existing content, leave both and mark `contradiction:: <explanation>`.

## Sync (optional, user's choice)

- Git — pair with Obsidian Git plugin for autocommit + push on a timer.
- Obsidian Sync — Mac ↔ iPhone in seconds if you pay the $5/mo.
- Telegram bridge (Hermes) — see `hermes/README.md` for the optional VPS-side agent.
