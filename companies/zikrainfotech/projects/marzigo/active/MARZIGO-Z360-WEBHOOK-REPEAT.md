<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "MARZIGO-Z360-WEBHOOK-REPEAT",
  "title": "Z360 webhook: a repeat of a finished event changes nothing",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/z360-webhook-repeat",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/z360-webhook-repeat",
  "claimId": "e2f47be6-cec4-4152-97a4-f44d6df55c85",
  "startedAt": "2026-12-03T20:09:36.8678986+05:00",
  "updatedAt": "2026-12-03T20:33:20.6014290+05:00",
  "completedAt": null,
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "Open PRs 537 574 578 580 582 584 589 touch no Z360 webhook, webhook claim or suppression files",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# MARZIGO-Z360-WEBHOOK-REPEAT: Z360 webhook: a repeat of a finished event changes nothing

## Summary
<!-- engineering-memory:summary:start -->
A Z360 event sent again no longer brings back a texts or calls opt-out that the owner lifted.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
processZ360Event applied effects before webhookClaim stored the event id. A redelivered identifier.dnd_changed re-suppressed a number the owner had lifted, then answered repeat. A message.received STOP from a number no contact held at first did the same, because no sms_in row was written for the applyInboundText guard.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The suppression UPSERT clears lifted_at, so the effects were not safe to repeat. The claim on cmo-core cannot roll back writes already made in cmo-contacts.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D918: the pre-check is a core webhooks helper used only by Z360 for now. The Zernio inline check in apps/app/src/webhooks/process.ts could move to it later.
- Concurrent duplicate deliveries can still both apply across the two databases. Left as a follow-up: closing it needs a guard row in cmo-contacts, and a miss errs toward more opt-outs.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. isWebhookFinished in packages/core/src/webhooks/index.ts opens the same statuses as webhookClaim: received and failed, plus unmatched only with reopenUnmatched.
2. 2. processZ360Event answers repeat before any effect when the event is stored as finished. A failed or missing row still runs, so a half-done delivery is completed.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/core/src/webhooks/index.ts
- packages/core/src/z360/webhook.ts
- packages/core/test/z360.test.ts
- docs/decisions.md
- docs/progress.md
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- None performed yet.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-03T20:09:36.8678986+05:00 — Task claimed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
