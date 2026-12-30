<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-319-SPEND-DECISION",
  "title": "Log D1332: automation emails skip spend limits",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "docs/d1332-automation-spend",
  "worktree": "/home/hems/Projects/marzigo-d1332",
  "claimId": "1d141e92-48f2-4d83-8d0e-493ecd16fc43",
  "startedAt": "2026-12-22T15:22:03.7538008+05:00",
  "updatedAt": "2026-12-30T23:04:32.8387667+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Historical tasks only; THECMO-296 is merged and left its spend choice without a decision file. This only adds that file.",
  "changeRequest": {
    "provider": "github",
    "id": "937",
    "url": "https://github.com/marzigo/marzigo/pull/937",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "docs/d1332-automation-spend",
    "title": "Record why automation emails skip the spend limits (D1349)",
    "updatedAt": "2026-12-30T17:59:40Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-319-SPEND-DECISION: Log D1332: automation emails skip spend limits

## Summary
<!-- engineering-memory:summary:start -->
Nothing changes for users: this writes down why automation emails do not count toward a business's monthly spend limit (D1349).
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
- Read the code on main on 2026-12-30: automation emails have no hold, so only the wallet changes and the spend counters do not. The decision text still holds.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-22T15:22:03.7538008+05:00 — Task claimed.
- 2026-12-22T15:22:04.6439839+05:00 — Unplanned: not tied to a project goal
- 2026-12-22T15:22:30.8920097+05:00 — Task rebound: Hook blocks writes under .claude/worktrees; worktree moved beside the repo
- 2026-12-22T22:39:23.2868241+05:00 — Handoff: not pushed, no PR. The id D1332 was since taken on main by the magic link sign-in decision (PR 835), so this file needs a new id before it is pushed.
- 2026-12-22T22:45:56.6180772+05:00 — Renumbered on Himesh's request: this decision is D1349, not D1332 as the task title says. Not pushed, no PR.
- 2026-12-28T22:54:51.7472240+05:00 — Checked on 2026-12-28: still not pushed and no PR. The file exists only on the local branch docs/d1332-automation-spend at 0a7006465; the worktree folder marzigo-d1332 no longer exists. The id D1349 is still free on main. Next: Himesh decides to push it as a small docs PR or drop it.
- 2026-12-30T23:01:10.4805198+05:00 — Pushed with Himesh's yes, draft PR 937 opened. D1349 is now claimed in the shared list. A docs-only PR starts no CI.
- 2026-12-30T23:04:32.8387667+05:00 — Himesh said to merge PR 937 now.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

Adds one decision file, D1349. No code changes.

It records a choice made in #818: Plunk automation emails do not count toward a business's monthly spend limit or the new-wallet brake. Only the wallet pause stops them. #818 called this D1312, but that number belongs to another decision, so the choice had no record.

## How to test

Nothing to run. I read the code on `main` on 30 December 2026 and it still works this way: `automation-watch.ts` records each email with no hold, and `business-usage.ts` then changes the wallet only, not the spend counters.

A pull request that changes only `docs/` starts no CI. No release note: nothing visible changed.

## Follow-ups

None.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1801245580&installation_model_id=444514&pr_number=937&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F937&variant=show_it_working&signature=015f51890fdacbe7279abedc2f5451b2dc6ed9d2363a8f628015a308a20945af"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/937?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
