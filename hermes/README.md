# Hermes — Telegram mobile access (optional)

Hermes is a small agent that runs on a VPS, clones your obsidianbrain repo, and answers Telegram DMs with read/write access to the vault. Lets you query your vault from your phone and drop quick captures into `_Inbox/` without opening Obsidian.

**Status:** the production version is kept private (the author's specific VPS, Telegram bot token, etc. are tangled with it). This `hermes/` directory documents the pattern so you can build your own. A reference implementation may land at `v-khanna/hermes` in the future.

## What it does

- **Read queries:** "what's in my inbox?" → Hermes greps `_Inbox/` and replies with the contents.
- **Write captures:** any DM that's not a slash command gets written to `~/Brain/_Inbox/YYYY-MM-DD-HHMM-<slug>.md` via `git commit + push`. Your local vault pulls it on next sync.
- **Slash commands:** `/inbox`, `/today`, `/grep <term>`, `/triage` (kicks off `/brain-triage` in a Claude Code session on the VPS).

## Architecture

```
Phone → Telegram DM
         ↓
       Telegram Bot API
         ↓
       Hermes (Node/Python) on VPS
         ├─ git pull (sync local clone of obsidianbrain)
         ├─ command parsing
         ├─ vault read/write
         ├─ git commit + push
         └─ DM reply
         ↓
       Your local Obsidian (Obsidian Git auto-pulls every 5 min)
```

## Required infra

- A VPS with shell access (IONOS, Hetzner, DigitalOcean — anything with persistent storage works)
- A Telegram bot token (create via @BotFather)
- Git push access to your obsidianbrain repo (SSH key on the VPS)
- Obsidian Git plugin in your local Obsidian, set to auto-pull on startup + every 5 min

## Setup pattern (sketch)

1. On the VPS: install Node or Python, clone your obsidianbrain repo, set up the SSH key for git push.
2. Write a Telegram bot handler that:
   - Listens for DM messages
   - For each message, decides: command (starts with `/`) or capture
   - For commands: dispatch (run `git pull`, then grep/parse/respond)
   - For captures: write to `_Inbox/YYYY-MM-DD-HHMM-<slug>.md`, `git commit -m "hermes capture"`, `git push`
3. Persist a rules file (`~/.hermes/BRAIN_RULES.md`) with constraints: "never create files unless user says 'create'", "never create future daily notes", etc.
4. Run as a systemd service or `pm2`.

## Security notes

- The Telegram bot should only respond to your own Telegram user ID (whitelist).
- The VPS holds a git deploy key with write access to your vault repo — protect it.
- Anything in `_Inbox/` will sync to your local machine on next pull, so don't send secrets via DM.
