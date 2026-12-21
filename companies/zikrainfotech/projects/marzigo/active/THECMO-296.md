<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-296",
  "title": "Automation emails become Plunk templates",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-296-plunk-templates",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-296-plunk-templates",
  "claimId": "64f451f1-d264-4ee7-b750-c86f2848dc17",
  "startedAt": "2026-12-21T15:30:22.0859907+05:00",
  "updatedAt": "2026-12-21T16:07:16.9263655+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "No active task touches Plunk automations; Plunk branches fix/z360-plunk-audit and connections/plunk-name are merged; other hits are generic name matches",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-296: Automation emails become Plunk templates

## Summary
<!-- engineering-memory:summary:start -->
Automation emails become Plunk marketing templates that Plunk sends itself; Marzigo charges managed sends once each and turns an automation off when the wallet is empty or a change would skip the unsubscribe check.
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
- D1304 template mode: MARKETING templates on SEND_EMAIL steps, Plunk footer is the one unsubscribe link,D1305 charge after send from Plunk sent feed via email.business usage event, UNIQUE per Plunk email id; wallet or D546 lock pauses,D1306 change watch: edit flags and keeps sending; TRANSACTIONAL, CUSTOM recipient, missing template pause,D1307 no once-a-day limit for template automations,D1308 saving automation emails needs a verified sending domain (Plunk rule)
- Renumbered template mode decision D1304 to D1309 (D1304 taken on feat/meta-pixel-capi); recheck fixes: head read during resumed sweep, no automation cap for charging (f25946dd6)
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
- 2026-12-21T15:30:22.0859907+05:00 — Task claimed.
- 2026-12-21T15:30:22.9195897+05:00 — Unplanned: not tied to a project goal
- 2026-12-21T15:49:20.5557108+05:00 — Built template save, 5-minute watch (charge and change checks), plunk_call template guard, migration 0101, docs D1304 to D1308; local commit 35a5b46ee
- 2026-12-21T16:00:24.2559496+05:00 — test
- 2026-12-21T16:00:40.4071139+05:00 — Two reviews (Opus high on money and consent, repo reviewer) found: Plunk sent feed never pages for email.sent, a deleted workflow blocked charging, re-pause after a top-up, a global LIMIT, orphan templates, a swapped template; all fixed in 1f1cc9f9c with tests,Checks: app email and schedule tests 213 passed, db 140, core 51, catalog 1914; typechecks and biome clean; jobs cron test timeouts also fail with the new step turned off
- 2026-12-21T16:07:16.9263655+05:00 — code-review high: 5 nits, 3 fixed (10932bda5), 2 accepted as documented limits; branch has 6 local commits, nothing pushed; waiting for Himesh to approve push and draft PR
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
