<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "OPENROUTER-SKILLS",
  "title": "Pin OpenRouter agent skills and add a model capability checklist",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "chore/openrouter-skills",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/landing-medspa",
  "claimId": "3e53db33-e3fa-429c-98c0-e046250bcfcd",
  "startedAt": "2026-12-18T21:33:49.2492646+05:00",
  "updatedAt": "2026-12-18T16:45:48Z",
  "completedAt": "2026-12-18T16:45:48Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "813 adds one model; this pins dev skills and a checklist, no shared files",
  "changeRequest": {
    "provider": "github",
    "id": "814",
    "url": "https://github.com/marzigo/marzigo/pull/814",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "chore/openrouter-skills",
    "title": "Pin OpenRouter agent skills and add the add-model skill",
    "updatedAt": "2026-12-18T16:45:51Z",
    "mergedAt": "2026-12-18T16:45:48Z",
    "closedAt": "2026-12-18T16:45:48Z"
  }
}
engineering-memory:metadata:end -->

# OPENROUTER-SKILLS: Pin OpenRouter agent skills and add a model capability checklist

## Summary
<!-- engineering-memory:summary:start -->
Agents adding a model now list every capability it has (references, frames, edits) and ask before wiring, so new models no longer ship text-only.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Not recorded yet.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- None recorded.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- None performed yet.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-18T21:33:49.2492646+05:00 — Task claimed.
- 2026-12-18T21:33:50.8490180+05:00 — Unplanned: not tied to a project goal
- 2026-12-18T21:34:02.9197337+05:00 — Task rebound: session worktree is the work tree
- 2026-12-18T21:36:51.4458245+05:00 — Pinned openrouter-models, -images, -video, -tts, -stt, -generations in skills-lock.json at 8df47ee,Added .agents/skills/add-model (symlinked in .claude/skills) and D1299,Checks: docs:check exit 0, biome on skills-lock.json clean, scripts scanned (only openrouter, github, npm hosts),Committed locally on chore/openrouter-skills; push and PR wait for Himesh
- 2026-12-18T16:45:48Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed
- Pins six OpenRouter agent skills in `skills-lock.json` (commit 8df47ee): `openrouter-models`, `openrouter-images`, `openrouter-video`, `openrouter-tts`, `openrouter-stt`, `openrouter-generations`. `pnpm agent-skills` installs them for Claude Code and Codex.
- Adds the repo skill `add-model` (`.agents/skills/add-model`, linked in `.claude/skills`). Before an agent adds a model, it reads the full model page and every listing, writes a table of each capability (references, frames, edit, extend, sizes, prices), asks the owner which rows to add, then wires and tests each chosen row.
- D1299 and a progress entry.

Why: HappyWan (PR 757) and Muse Video 2 (PR 811) shipped text-only when they also took reference images, audio, frames or edits. The cut-short API descriptions hid those capabilities.

The other twelve OpenRouter skills (agent scaffolds, SDK, OAuth, usage analytics, Ori, decisions, benchmarks) do not fit how Marzigo calls OpenRouter.

## How to test
1. `pnpm agent-skills`, then check that `.agents/skills/openrouter-*` exist.
2. In Claude Code or Codex, ask "add model <id>" and check that the agent shows a capability table and asks before writing code.

## Checks
- `pnpm docs:check`: exit 0
- `npx biome check skills-lock.json`: clean
- The skill scripts reach only openrouter.ai, github.com and registry.npmjs.org

## Follow-ups
None.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/814?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
