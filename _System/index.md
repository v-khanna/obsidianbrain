# Vault Index

Catalog of all wiki pages. Updated during triage and filing. Claude reads this first to find relevant pages.

New here? Open `CLAUDE.md` at the repo root — the pattern, the skills, what this vault is for.

**Routing source of truth:** [[_System/workspaces.yaml]] — every skill (meetings-sync, brain-triage, brain-file, brain-lint) reads this for folder/keyword/people routing. Update when a workspace moves, archives, or is added.

## Live file tree

Auto-rendered by Dataview when the page is opened in Obsidian. Always reflects current vault state.

```dataview
LIST
FROM ""
WHERE !contains(file.folder, "_Claude/graphify-out") AND !contains(file.folder, ".obsidian")
GROUP BY file.folder
SORT file.folder ASC
```

## All directories

```
.
├── _Claude/                          Claude's workspace (user reads, Claude writes)
│   ├── potential-projects/           speculative project sketches
│   ├── research/                     compiled research by topic
│   ├── scratch/                      active working notes
│   ├── sessions/                     cross-session logs by project
│   └── superpowers/                  formal plans + specs
│       ├── plans/
│       └── specs/
├── _Inbox/                           quick captures (mobile, ⌘⇧M, agents)
├── _Sources/                         immutable archive of raw inbox after triage
├── _System/                          templates, registry, setup docs, this index
│   └── templates/                    workspace templates (workspace-*.md)
├── Archive/                          done/paused projects
├── Daily/                            daily notes (YYYY-MM-DD)
├── Journal/                          voice-to-text entries
└── attachments/                      PDFs, images, scanned docs
```

User-created workspaces appear as top-level folders alongside the above. Add them by copying from `_System/templates/workspace-*.md` and registering in `_System/workspaces.yaml`.

## Workspaces

*Add a one-liner here for each workspace page as you create it. Group by domain.*

### Example layout (replace with your own)

- `[[ExampleWorkspace/overview]]` — short description of what this workspace is about
- `[[ExampleWorkspace/sub-page]]` — short description

## Archive

*Move done/paused entries here when a workspace closes out.*

## _Claude (Claude's workspace — user reads, Claude writes)

### Potential projects
*Speculative sketches Claude drafts during exploratory sessions.*

### Research
*Compiled research, filed by topic.*

### Scratch (active working notes)
*In-flight notes Claude maintains across a session.*

### Sessions (cross-session memory via `/claude-log` and `/brain-record`)
*One folder per project. Live logs + primers + finalized session logs.*

### Superpowers (formal plans + specs)
*Long-form implementation plans and design specs.*
