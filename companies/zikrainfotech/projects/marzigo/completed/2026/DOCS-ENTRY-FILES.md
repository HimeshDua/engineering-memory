<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "DOCS-ENTRY-FILES",
  "title": "Docs: one file per decision and progress entry",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "claude/docs-entry-files-5fbc4f",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/docs-entry-files-5fbc4f",
  "claimId": "dc207df1-24e4-496c-8eb7-b0020c381bbb",
  "startedAt": "2026-12-18T16:07:10.0218863+05:00",
  "updatedAt": "2026-12-18T18:01:26.3811586+05:00",
  "completedAt": "2026-12-18T18:01:26.3811586+05:00",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Other PRs only append lines to docs/decisions.md and docs/progress.md, which this task replaces; no shared code",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# DOCS-ENTRY-FILES: Docs: one file per decision and progress entry

## Summary
<!-- engineering-memory:summary:start -->
Open PRs stop conflicting on the shared docs logs: each decision and progress entry is now its own file.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Every PR added lines at the end of docs/decisions.md and docs/progress.md, so each main move made open PRs conflict there, and a conflicted PR runs no CI.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Two PRs that add different lines at the same spot (the end of a file) are an add/add conflict for git.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1287: one file per decision in docs/decisions/ and dated progress files in docs/progress/; old two files removed.,D-id moved from D1286 to D1287 because PR 808 took D1286; docs:next-id only sees pushed branches.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Split script moves every old entry into its own file; reruns give no diff.,Added pnpm docs:next-id, docs:index and docs:check, with script tests.,Merged main and re-ran the split before merge, after PRs 803 and 808 landed.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- docs/decisions/ and docs/progress/: new layout; the README says how to add an entry.,docs/decisions.md and docs/progress.md removed; open PRs that still add to them conflict once.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- PR 807 CI: every check passed on the final head before merge.,docs:check and the split script tests pass; D-id count matches the old file.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-18T16:07:10.0218863+05:00 — Task claimed.
- 2026-12-18T16:07:10.6246231+05:00 — Unplanned: not tied to a project goal
- 2026-12-18T16:07:20.0313977+05:00 — Task rebound: session worktree
- 2026-12-18T18:00:31.7294340+05:00 — PR 807 merged 2026-12-18 12:57 UTC as 87bf2ee1b; not released (latest tag v0.2.99).,Left for others: 86 plan/backlog cards, prompt-templates.md and five code comments still name the old docs files.
- 2026-12-18T18:01:26.3811586+05:00 — Task closed as completed: PR 807 merged 2026-12-18 as 87bf2ee1b
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
