<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "MARZIGO-Z360-WEBHOOK-REPEAT",
  "title": "Z360 webhook: a repeat of a finished event changes nothing",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/z360-webhook-repeat",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/z360-webhook-repeat",
  "claimId": "e2f47be6-cec4-4152-97a4-f44d6df55c85",
  "startedAt": "2026-12-03T20:09:36.8678986+05:00",
  "updatedAt": "2026-12-03T16:08:44Z",
  "completedAt": "2026-12-03T16:08:44Z",
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "Open PRs 537 574 578 580 582 584 589 touch no Z360 webhook, webhook claim or suppression files",
  "changeRequest": {
    "provider": "github",
    "id": "592",
    "url": "https://github.com/marzigo/marzigo/pull/592",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/z360-webhook-repeat",
    "title": "Z360 webhook: a repeat of a finished event changes nothing (D918)",
    "updatedAt": "2026-12-03T16:10:42Z",
    "mergedAt": "2026-12-03T16:08:44Z",
    "closedAt": "2026-12-03T16:08:44Z"
  }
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
- New z360 tests failed before the fix (sms_status back to unsubscribed) and pass after; z360.test.ts 17 of 17.
- Core typecheck passed; Biome clean on touched files.
- Full @cmo/core suite: 3494 of 3499 passed; 5 unrelated 5 s timeouts (forms-design, forms-files, library-r2-retry, task-budget, business-usage) passed alone, 103 of 103.
- Codex gpt-6-astra high read-only review: no correctness issue in the fix; one real pre-existing concurrency race, recorded as a follow-up and the comment made accurate.
- apps/app outreach-z360.test.ts: 53 of 53 passed.
- Two Astra xhigh read-only reviews on origin/main...HEAD: no actionable findings in either (status rule matched the claim in 16 SQLite cases; receiver, metrics, staff queue, failure paths and D1 read replicas checked).
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-03T20:09:36.8678986+05:00 — Task claimed.
- 2026-12-03T20:41:36.5027808+05:00 — Committed a884b96a on fix/z360-webhook-repeat; not pushed, no PR yet. Waiting for the user to approve push and draft PR.
- 2026-12-03T20:50:27.6908447+05:00 — Merged origin/main (D916 handoff doc) into the branch; resolved append-only log conflicts in docs/decisions.md and docs/progress.md keeping both lines.
- 2026-12-03T20:50:32.9377828+05:00 — PR 592 opened as draft, description updated with checks and reviews, marked ready; GitHub reports MERGEABLE with no required checks; CI typecheck, lint, test and build pending at handoff.
- 2026-12-03T16:08:44Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

A Z360 event sent again no longer brings back an opt-out the owner lifted (D918).

`processZ360Event` applied an event's effects before `webhookClaim` stored the event id. On a redelivery the effects ran again, and only then did the claim answer `repeat`. For two consent events that undid the owner's work:

- `identifier.dnd_changed`: the suppression upsert clears `lifted_at`, so a number the owner had lifted with a consent note went back on the list, and the contact's texts and calls turned off again.
- `message.received` STOP from a number no contact held when it first came: no `sms_in` timeline row is written for it, so the guard in `applyInboundText` never trips. If the person was added and lifted later, a redelivery turned their texts off again.

The fix:

- New `isWebhookFinished` in `@cmo/core/webhooks`, next to `webhookClaim`. It opens the same statuses the claim does: `received` and `failed`, plus `unmatched` only on staff replay (D199).
- `processZ360Event` checks it first and answers `repeat` with no effects for a finished event. A missing row or one kept as `failed` still runs, so a delivery that died halfway is completed by Z360's retry.
- The code now keeps the promise in `docs/z360-handoff.md` section 8: a repeat of a good event changes nothing.

`message.received` from a known contact was already safe: `applyInboundText` skips a text whose timeline row exists.

## How to test

- `pnpm test --filter @cmo/core -- z360`
- `pnpm test --filter @cmo/app -- outreach-z360` (the receiver end to end, including repeats)
- New cases in `packages/core/test/z360.test.ts` ("a repeat of a finished Z360 event"):
  - A Do Not Disturb event after a `failed` first try is applied. The owner lifts texts. The same event again answers `repeat`; texts stay on, calls stay off, no new timeline rows.
  - A STOP from an unknown number goes on the list. The person is added and the owner lifts it. The same event again answers `repeat` and changes nothing.
  - Both failed before the fix (texts were back to `unsubscribed`).

Checks run locally: core typecheck, Biome on the touched files, the full `@cmo/core` suite (3,494 of 3,499 passed; the 5 others were 5-second timeouts in heavy unrelated tests and passed when run alone), and `apps/app/test/tools/outreach-z360.test.ts` (53 of 53).

Reviews: three read-only reviews by a second model (one at high effort, two at extra high). The first found the concurrency race listed under Follow-ups. The other two found no issues: the status rule matches the claim in 16 SQLite cases, and the receiver, metrics, staff queue, failure paths and D1 read replicas behave as before.

## Screenshots

None. No screen changes.

## Follow-ups

- Two deliveries of the same event at the same moment can still both apply. The consent writes land in cmo-contacts, which the claim on cmo-core cannot roll back. Closing that needs a guard row in cmo-contacts. A miss errs toward more opt-outs.
- The Zernio branch of `apps/app/src/webhooks/process.ts` has the same check inline; it could call `isWebhookFinished`.
- Z360 does not send these events yet; the receiver is built and the sender is proposed.

<!-- engineering-memory:change-description:end -->
