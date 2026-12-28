<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-326-OWNER-STEPS",
  "title": "Delete the old Zernio secret and webhook in production",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "chore/thecmo-326-owner-steps",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/thecmo-326-owner-steps",
  "claimId": "25cd6f67-cf4a-46a6-9553-ae35b5ef624c",
  "startedAt": "2026-12-28T21:26:31.0571314+05:00",
  "updatedAt": "2026-12-28T21:30:52.6046560+05:00",
  "completedAt": "2026-12-28T21:30:52.6046560+05:00",
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "Record only: the owner steps THECMO-326 left open. Its record locked when PR 837 merged. No code, branch or worktree is made. Belongs to finished goal G4.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-326-OWNER-STEPS: Delete the old Zernio secret and webhook in production

## Summary
<!-- engineering-memory:summary:start -->
Nothing changes for users. The unused Zernio v1 webhook secret and v1 webhook are removed from production, which finishes the owner steps of THECMO-326 and the v1 cleanup of THECMO-291.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Release v0.2.103 (2026-12-21) closed the v1 route, but its secret stayed on marzigo-jobs-production and its webhook stayed, paused, in the Zernio dashboard.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- marzigo-jobs-production does not get ZERNIO_WEBHOOK_SECRET_V2: only the app Worker answers /webhooks/zernio/v2, and scripts/secrets-map.json gives that secret to app only.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Himesh deleted ZERNIO_WEBHOOK_SECRET in Infisical production on 2026-12-28.
2. Himesh deleted the paused webhook Marzigo production (/webhooks/zernio) in the Zernio dashboard on 2026-12-28; Marzigo production v2 stays.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- 2026-12-28 wrangler secret list (names only): the app, jobs and public production Workers no longer list the v1 secret; app still lists the V2 secret.
- 2026-12-28: POST /webhooks/zernio answers 404 and POST /webhooks/zernio/v2 answers 401 without a signature, as expected.
- Not checked: the Zernio dashboard after the delete (Himesh confirmed it), and the unmapped log lines the runbook names.
- 2026-12-28 16:29 UTC: two new Zernio events reached production D1 after the old webhook was deleted, so the v2 webhook still delivers.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-28T21:26:31.0571314+05:00 — Task claimed.
- 2026-12-28T21:26:32.1296530+05:00 — Unplanned: not tied to a project goal
- 2026-12-28T21:27:12.0052351+05:00 — Left: docs/runbooks/zernio-webhooks.md still lists these removal steps as open; take them out with the next docs change.
- 2026-12-28T21:30:52.6046560+05:00 — Task closed as completed: Old secret and webhook deleted; v2 events still arrive after the delete.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
