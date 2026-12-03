<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-187-ERRORS",
  "title": "Zernio errors and fallbacks: unknown outcomes, 409, 403, 4xx reasons",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/zernio-errors",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/zernio-errors",
  "claimId": "2673b6f6-512d-47c5-8ce0-29a097f2d2f4",
  "startedAt": "2026-12-03T21:56:35.6795453+05:00",
  "updatedAt": "2026-12-03T22:17:13.4727398+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "None of the flagged PRs touch packages/adapters/zernio client, rejections, crm or business-profile; 594 changes only zernio-run policy",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-187-ERRORS: Zernio errors and fallbacks: unknown outcomes, 409, 403, 4xx reasons

## Summary
<!-- engineering-memory:summary:start -->
A Zernio write that may have run (5xx, unreadable reply, in-flight 409) now reads as unknown, so the AI does not post or email twice; refusals use words that fit the request.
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
- 2026-12-03T21:56:35.6795453+05:00 — Task claimed.
- 2026-12-03T22:17:13.4727398+05:00 — Root cause: client.ts mapped every 5xx and unreadable 2xx to vendor_error "try again", and every code-less 409 to the duplicate-post text, even on writes that carried an Idempotency-Key.,Fix (D921): write-aware status_unknown in client.ts and account-client.ts; keyed code-less 409 is in-flight; path-aware 404/409; code-less 403 reconnect on posts/ads/analytics; missing_field and wrong_state reasons; CRM create, CRM note and place action sent as writes.,Checks: 19 new adapter tests (15 failed on main), 18 Zernio adapter files 368 pass, 16 app files 932 pass, core 78, jobs 21; tsc adapters, app, core clean; Biome clean. Jobs tsc not run (no worker types file).
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
