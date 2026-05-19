# obsidianbrain

How I built an Obsidian setup that mostly takes care of itself. I got tired of pretending I'd keep up with my own system, so I let a bunch of Claude Code skills do the filing, journaling, and audits. I write into an inbox, the skills move things to the right place, and I read the vault in Obsidian like a normal person.

## What's different from a generic Obsidian setup

Most "second brain" templates are scaffolding plus discipline. You set up PARA or Zettelkasten, then spend six months losing to your own system. I stopped trying. Here's what I did instead.

The skills do the actual work. Not Templater. Not Dataview-as-database. There's a `/brain-triage` that reads my inbox and files things to the right workspace. A `/brain-record` for journaling as I go. A `/brain-lint` that flags orphans and dead links. They're regular Claude Code skills, invoked with a slash command. The vault is shaped around what they need.

Top-level folders are domains, not buckets. PARA never stuck — I'd put the same idea under "Area" and "Resource" and "Project" and lose track of which was the canonical one. So the top-level is just whatever your life looks like: `Work/`, `Career/`, `Projects/`, `Personal/`, whatever. Each one is its own workspace with its own rules.

`/brain-record` writes two files per session. A long live log for when you need to remember what actually happened, and a smaller "primer" beside it, written for whatever AI session reads it next. The primer is maybe a fifth the size and gets you most of the way there; the live log is right there if you need the rest.

Routing lives in one file. `_System/workspaces.yaml`. Every workspace has its keywords, the people associated with it, status, where its content goes. Every skill reads from this. Add a workspace once and everything knows.

The verbose stuff goes in `_Claude/`. The readable stuff goes in the workspace pages. Same session, two audiences. You look at the workspace pages day to day; the live logs are there when something happened and you want to dig in.

Inbox gets archived, not deleted. Phone drops things into `_Inbox/`, triage routes them to the right page, and the original moves to `_Sources/YYYY-MM/`. Nothing disappears. Nothing gets quietly rewritten.

Hooks nudge you at the right moments. Open Claude Code in the vault and SessionStart tells you what's unfiled. Try to close with uncommitted changes and Stop reminds you to log.

Telegram access via VPS if you want it. Optional. The pattern's in `hermes/README.md`. The vault works without it.

## Install

You need: macOS (probably works on Linux; not tested on Windows), [Obsidian](https://obsidian.md), [Claude Code](https://docs.anthropic.com/claude/docs/claude-code), `jq`, `git`.

### Layer 1: Vault (5 min)

```bash
git clone https://github.com/v-khanna/obsidianbrain ~/obsidianbrain
```

Open `~/obsidianbrain` in Obsidian. Obsidian will prompt to install the community plugins listed in `.obsidian/community-plugins.json` (Dataview, Periodic Notes, Obsidian Git, Templater, Smart Connections, Custom Sort). Approve them.

You now have a working vault with templates and the index page. No skills yet.

### Layer 2: Skills (10 min)

```bash
cp -r ~/obsidianbrain/skills/* ~/.claude/skills/
```

Now `/brain-triage`, `/brain-record`, `/brain-file`, `/brain-lint`, `/brain-drop`, `/meetings-sync`, and `/claude-log` are invokable in any Claude Code session.

(If you only want some of the skills, copy only those directories.)

### Layer 3: Hooks (5 min)

```bash
mkdir -p ~/.claude/hooks
cp ~/obsidianbrain/hooks/*.sh ~/.claude/hooks/
chmod +x ~/.claude/hooks/brain-*.sh
```

Then merge `~/obsidianbrain/settings.local.json.template` into your vault's `.claude/settings.local.json` (create the file if it doesn't exist). The template adds two hook entries: `SessionStart` (nudges about unfiled inbox or in-progress live logs) and `Stop` (reminds about uncommitted changes).

### Layer 4: Hermes (optional, separate)

See `hermes/README.md` for the Telegram mobile access pattern. This is documented separately because it requires a VPS and isn't strictly needed for the core vault to work.

## How I actually use it

For reference, my own top-level workspaces are: `Nudge/` (my employer), `Career/` (job search + visa), `Projects/` (personal side projects like the vault itself, hermes, a TTS app), `Me/` (personal admin like health, identity, flight history), `Philosophy/` (intellectual corpus), `Writing/` (essays).

Yours will look completely different. Don't copy mine — copy the templates in `_System/templates/` and rename them to fit your life. The point is the structure (one folder per domain), not the specific domains.

## Skills

- **`/brain-triage`** — reads `_Inbox/` and today's daily note, classifies each item, files it to the right workspace page (rewrite-not-append), archives originals to `_Sources/YYYY-MM/`. Routing via `workspaces.yaml`.
- **`/brain-record`** — live session journaling. Opt-in. Creates `_Claude/sessions/<workspace>/YYYY-MM-DD-HHMM-live.md` on first call, appends checkpoints on subsequent calls. On `/brain-record stop`: writes narrative to workspace page, one-line to daily note, primer file for the next AI session, drops the `-live` suffix. Pair with `/loop 10m /brain-record` for auto-pacing.
- **`/brain-drop`** — one-shot session summary into `_Inbox/` for later triage. Use when you don't need the live-log overhead.
- **`/brain-file`** — files a research answer or analysis as a permanent wiki page (instead of routing into an existing workspace page).
- **`/brain-lint`** — audits vault health: dead links, orphan pages, empty pages, stale todos, index drift, unnamed files. Report only — never auto-fixes.
- **`/meetings-sync`** — pulls Granola meetings into workspace folders as deep notes. Requires the Granola desktop app + Granola MCP server.
- **`/claude-log`** — writes a formal cross-session log to `_Claude/sessions/`. Different from `/brain-record`: a one-shot terse summary, not a running journal.

## Customize

**Add a workspace:** edit `_System/workspaces.yaml`, add an entry with `folder`, `keywords`, `people`, `status: active`. Create the corresponding folder in the vault root. The skills will start routing to it on next invocation.

**Archive a workspace:** change its `status:` from `active` to `archived` in `workspaces.yaml`. Move the folder to `Archive/`. Update `folder:` path in the registry. Archived workspaces no longer auto-receive content — matches surface in the triage report for manual review.

**Remove a skill:** delete its directory from `~/.claude/skills/`. The other skills don't depend on each other.

**Use a different Obsidian theme:** change in Obsidian settings. The vault doesn't depend on theme.

## Credits and inspirations

- [Karpathy's LLM Wiki gist](https://gist.github.com/karpathy/442a6bf555914893e9891c11519de94f) — the inbox → triage → archive pattern.
- [PARA](https://fortelabs.com/blog/para/) and [Zettelkasten](https://zettelkasten.de/) — frameworks I started with, eventually moved past.
- [Smart Connections](https://github.com/brianpetro/obsidian-smart-connections) — semantic search inside Obsidian.
- The Claude Code team for hooks + skills + `/loop`.
