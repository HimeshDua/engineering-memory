<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-319-SPEND-DECISION",
  "title": "Log D1332: automation emails skip spend limits",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "docs/d1332-automation-spend",
  "worktree": "/home/hems/Projects/marzigo-d1332",
  "claimId": "1d141e92-48f2-4d83-8d0e-493ecd16fc43",
  "startedAt": "2026-12-22T15:22:03.7538008+05:00",
  "updatedAt": "2026-12-28T22:54:51.7472240+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Historical tasks only; THECMO-296 is merged and left its spend choice without a decision file. This only adds that file.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-319-SPEND-DECISION: Log D1332: automation emails skip spend limits

## Summary
<!-- engineering-memory:summary:start -->
Nothing changes for users: this writes down why automation emails do not count toward a business's monthly spend limit. The decision file is committed locally and not pushed.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
PR 818 (THECMO-296) let automation emails skip the spend limit and called the choice D1312, but that id belongs to the Zernio v1 host decision, so the choice had no record.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Automation emails skip the monthly spend limit and the new-wallet brake on purpose; only the wallet pause stops them. An email costs 0.0001 USD and the first 1,000 a month are free.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- docs/decisions/D1332.md on docs/d1332-automation-spend (commit bf80ab077), one new file, no code
- The decision file is now docs/decisions/D1349.md (commit 0a7006465), renumbered from D1332
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- None performed yet.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-22T15:22:03.7538008+05:00 — Task claimed.
- 2026-12-22T15:22:04.6439839+05:00 — Unplanned: not tied to a project goal
- 2026-12-22T15:22:30.8920097+05:00 — Task rebound: Hook blocks writes under .claude/worktrees; worktree moved beside the repo
- 2026-12-22T22:39:23.2868241+05:00 — Handoff: not pushed, no PR. The id D1332 was since taken on main by the magic link sign-in decision (PR 835), so this file needs a new id before it is pushed.
- 2026-12-22T22:45:56.6180772+05:00 — Renumbered on Himesh's request: this decision is D1349, not D1332 as the task title says. Not pushed, no PR.
- 2026-12-28T22:54:51.7472240+05:00 — Checked on 2026-12-28: still not pushed and no PR. The file exists only on the local branch docs/d1332-automation-spend at 0a7006465; the worktree folder marzigo-d1332 no longer exists. The id D1349 is still free on main. Next: Himesh decides to push it as a small docs PR or drop it.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
