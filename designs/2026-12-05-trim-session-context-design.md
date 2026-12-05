# Trim session context: design

## Why

Every Claude and Codex session, in every repo, loads `profile/agent-profile.md` (through the global `CLAUDE.md` and `~/.codex/AGENTS.md`) and `engine/agent-workflow.md`. Together they are about 26 KB, or about 6.5k tokens. About 10 KB of that is needed only for rare tasks: the weekly demo, the work-file archive, artifact prototypes, and image or video generation. Loading it every time costs tokens and dilutes the rules that apply to every task.

Idea taken from ICM (RinDig/icm-architect): an entry file routes and holds no payload. Each step loads only what it needs. Each fact has one home.

## Goals

- Cut the always-loaded text by about 10 KB (about 38 percent).
- Keep every rule. Moved text keeps its wording; only the location changes.
- Firm rules stay in the core: Checks, Git and PRs, Risky actions, and task start, during and end.
- Claude and Codex keep getting the same instructions.

## Non-goals

- No rewording of rules to make them shorter.
- No change to engine code, tests, or the CLI.
- No change to Windows instruction files (`sync-agent-files.py` runs without `--include-windows`).
- No change to repo files (Marzigo and Summit `CLAUDE.md` and `AGENTS.md`).

## Approaches

- **A. Trigger lines pointing at reference files (chosen).** Works the same in Claude and Codex, needs no new tools. Risk: an agent skips the file. Low, because each trigger is an explicit request or a clear task type.
- B. One skill per topic. Rejected: 265 skills already crowd the list, it needs copies for Claude and Codex, and proactive rules (archive files I share) trigger badly from a skill description.
- C. Shorten text in place. Rejected: about 20 percent saved, with a risk of changing firm rules.

## What moves

| From | Section | To | Left behind |
|---|---|---|---|
| `agent-profile.md` | Artifact workflow | `profile/on-demand/artifact-workflow.md` | 1 trigger line |
| `agent-profile.md` | Show, not only tell: diagram tools, images through Codex, videos | `profile/on-demand/visuals.md` | 4 lines: when to make a visual, no diagrams in chat, where files go, keep them clean; 1 trigger line |
| `agent-profile.md` | Work files and artifacts (archive rules) | `engine/artifact-archive.md`, new "Rules" section at the top, merged with the workflow copy and deduplicated | 3 lines: archive shared files and final outputs, throwaway output goes to `.tmp/scratch/`, trigger line |
| `agent-workflow.md` | Work-file archive | merged into the same "Rules" section | 1 trigger line |
| `agent-workflow.md` | Weekly demo page | `engine/weekly-demo.md` | 1 trigger line |
| `agent-workflow.md` | Screenshots for the weekly demo (filing steps) | `engine/weekly-demo.md` | 3 lines: ask for before and after on visible changes, the plain-sentence summary rule, trigger line |

The Two providers (T3) section stays. Most of it applies outside T3 too, so moving it would save little.

## Trigger lines (draft)

- Profile, Artifact workflow: "For major UI work, a UI prototype, or publishing an artifact, read `~/.engineering-memory/profile/on-demand/artifact-workflow.md` first and follow it."
- Profile, Show, not only tell: "Before you pick a diagram tool, or make an image or a video, read `~/.engineering-memory/profile/on-demand/visuals.md`."
- Profile, Work files: "Before you archive, classify, export, verify or suggest removing a file, read the Rules section of `~/.engineering-memory/engine/artifact-archive.md` and follow it."
- Workflow, Weekly demo: "When the user asks for the weekly demo, or when you file a before or after screenshot, read `~/.engineering-memory/engine/weekly-demo.md` first."
- Workflow, Work-file archive: "Archive rules and commands: `~/.engineering-memory/engine/artifact-archive.md`."

## Steps

1. Check the store has no unrelated uncommitted changes in these files. Copy the global `CLAUDE.md` and `~/.codex/AGENTS.md` to a backup first (git already tracks the store files).
2. Create the three new files with the moved text, wording unchanged except for merging the two archive copies.
3. Replace the moved sections with the lines above.
4. Run `profile/sync-agent-files.py` (WSL targets only).
5. Checks: every path in a trigger line exists; the engine `Instructions` tests pass; before and after byte counts; diff review to confirm no rule was dropped.
6. Ask before committing and pushing the store.

## Left to the builder

- Exact folder name `profile/on-demand/`.
- Small wording edits needed to stitch the remaining lines together.
