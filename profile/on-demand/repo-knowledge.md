# Where knowledge lives in a repo

Read this when you set up a repo for agents, log a decision, write a release note or progress entry, or save a lesson. It applies to every product. The core profile points here.

Two rules carry the rest:

- **One home per kind of knowledge.** A fact lives in one place. Other places link to it.
- **One small file per entry.** Parallel sessions never edit the same file, so appends never conflict, and an agent loads only the entries it needs. A log that every session appends to is the thing to avoid.

## The homes

| Kind | Home | Shape |
|---|---|---|
| Agent entry | `AGENTS.md` holds the rules; `CLAUDE.md` holds only `@AGENTS.md` | Short. It routes to the rest and holds no long content. Area rules go in nested `AGENTS.md` files or `.claude/rules/`. |
| What we are building | The spec: `plan/`, `PROJECT_BLUEPRINT.md` or similar | Stable. Changes only by decision. |
| How it works now | Current-state docs, such as `docs/handbook/` | Agents read these first. Update them in the same PR as the behaviour. |
| Why we chose X | `docs/decisions/<ID>-<short-slug>.md`, one file per decision | Claim the ID from the shared list first ("Decision IDs" in `~/.engineering-memory/engine/agent-workflow.md`), not from the repo's next-ID script. CI rejects a duplicate ID. The folder listing is the index; no hand-kept index file. |
| What changed | One fragment per PR, such as `.changeset/` | Combined into the changelog at release. Never edit the changelog by hand. |
| In-flight work | The engineering-memory task record and the PR | The record holds state and handoff; the PR holds the description. |
| Team gotchas | The repo: area rules or docs | So teammates' agents learn them too. |
| Personal preferences | `~/.engineering-memory/profile/agent-profile.md` | Synced to Claude and Codex. |

## Reading order for an agent

1. `AGENTS.md`, then the area rules for the files you touch.
2. The current-state doc for the feature.
3. The spec, when the change touches scope.
4. Decisions and history only when you need the why. Search them by ID or word; never read a whole log.

## Repos that do not fit yet

Do not convert a shared repo on your own. When a repo keeps one big append-only log, propose the change to its team with this table. Until then, cut the pain without changing how people write:

- `merge=union` in `.gitattributes` for each append-only log, so local rebases keep both sides' lines.
- A duplicate-ID check in CI. IDs themselves come from the shared list.
- Agent instructions that say to read the last lines or search, never the whole log.
