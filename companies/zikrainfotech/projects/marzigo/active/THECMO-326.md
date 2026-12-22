<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-326",
  "title": "Remove the old Zernio v1 secret and webhook",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "chore/thecmo-326-zernio-v1-cleanup",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/thecmo-326",
  "claimId": "427f1e1f-44f5-4414-8781-987099268702",
  "startedAt": "2026-12-22T20:45:19.0088339+05:00",
  "updatedAt": "2026-12-22T20:48:45.1500024+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Only the owner cleanup left after THECMO-291: v1 secret, v1 webhook, the example env line and the runbook. Earlier zernio branches are finished work; no open PR touches these files.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-326: Remove the old Zernio v1 secret and webhook

## Summary
<!-- engineering-memory:summary:start -->
Not recorded yet.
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
- 2026-12-22T20:45:19.0088339+05:00 — Task claimed.
- 2026-12-22T20:45:26.3003529+05:00 — Serves goal G4: Move every Zernio call from API v1 to v2
- 2026-12-22T20:48:45.1500024+05:00 — Runbook v1 section corrected on the task branch, commit 5de2b5941, not pushed,Checked: v0.2.103 and v0.2.104 source has no read of the v1 secret or route; production D1 shows events still arriving after the v2-only release (136 up to 2026-12-22 15:34 UTC),Checked: both production Workers still list ZERNIO_WEBHOOK_SECRET; marzigo-app-production also lists the V2 secret,Not checked: unmapped log lines. They are only in Workers Logs; wrangler can only tail live. Owner checks in the dashboard,Waiting on owner: delete the vault secret, then the v1 webhook, and the .dev.vars.example line (agent edits blocked)
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
