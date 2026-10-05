<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "REVIEW-STACK-EXECUTION-20260830",
  "title": "Execute review management reconstruction stack",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "codex/review-stack-coordinator",
  "worktree": "C:\\Users\\User\\Programming\\zikrainfotech\\summit-poc\\.worktrees\\review-stack-coordinator",
  "claimId": "4a82f40e-1b44-4188-bd8b-b7310fb21b84",
  "startedAt": "2026-08-30T14:46:18.5183994+05:00",
  "updatedAt": "2026-08-31T19:08:00.0597253+05:00",
  "completedAt": "2026-08-31T19:08:00.0597253+05:00",
  "fixCount": 3,
  "relatedTaskIds": [],
  "overlapDecision": "This task reconstructs the final accepted behavior into a new linear stack. Existing PRs and branches are read-only sources and will not be edited.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# REVIEW-STACK-EXECUTION-20260830: Execute review management reconstruction stack

## Summary
<!-- engineering-memory:summary:start -->
Reconstructed the accepted review-management implementation into 13 focused, prefix-free, linear PR branches. Every branch is committed, pushed, independently reviewed, and ready for manual PR creation.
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
- Use only review-stack-01-schedule-timezone through review-stack-13-ai-reply-ui for delivery. PR 1 targets dev; every later PR targets its immediate predecessor. The original feat/google-business-profile-reviews, feat/summit-in-app-review-replies, and feat/ai-review-reply-suggestions branches are superseded and must not be merged.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Task 3b: labeled the portal clinic reply RadioGroup with aria-labelledby and marked existing async save errors role=alert; preserved verified-channel and responsive behavior.
2. Task 3b round 1: exported FeedbackReplyPreference test seam, added explicit per-instance RadioGroup id, and added rendered happy-dom accessibility/error regression across two responsive mounts.
3. Added PR7 prerequisite staged inboxItems index by_org_patient_type_created over orgId, patientId, type, createdAt; no PR6 behavior changed.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Delivery chain: review-stack-01-schedule-timezone; review-stack-02-chart-a11y; review-stack-03-google-connection; review-stack-04-google-sync; review-stack-05-notification-plumbing; review-stack-06-portal-preferences; review-stack-07-summit-replies; review-stack-08-reputation-workspace; review-stack-09-google-reply; review-stack-10-summit-reply-ui; review-stack-11-portal-feedback; review-stack-12-ai-reply-backend; review-stack-13-ai-reply-ui.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- PR1 schedule timezone: focused schedule-filtering test passed (13 tests), git diff --check passed; report written.
- PR4 Google sync: focused Google-review and settings suites passed 86 tests with 479 assertions; git diff --check passed.
- PR 4 Task 2 round-one focused verification passed: 98 tests across 6 files with 0 failures and 522 assertions; scoped Biome passed on 18 affected TypeScript/TSX files; git diff check passed. Typecheck, build, browser, commit, rebase, and push were not run.
- PR 4 Task 2 round-two focused verification passed: 6 settings tests with 0 failures and 20 assertions; scoped Biome passed on 3 affected settings files; git diff check passed. Typecheck, build, browser, commit, rebase, and push were not run.
- Task 3b focused source test passed (4 tests), scoped Biome passed, and git diff --check passed; no build/browser/typecheck run.
- Task 3b round 1 combined focused source and rendered tests passed (6 tests, 45 expectations), scoped Biome passed, and git diff --check passed.
- Task 3b round 1 final focused source and rendered tests passed (6 tests, 47 expectations), including distinct label IDs; scoped Biome and git diff --check passed.
- Task 3b round 2 rendered regression now asserts global uniqueness across every [id] in the two-instance container; rendered test passed (2 tests, 11 expectations), scoped Biome and git diff --check passed.
- Task 4a: 69 focused tests passed across six reply/feed/portal suites; scoped Biome passed on 11 changed files; git diff --check passed. No typecheck, build, browser validation, commit, rebase, or push run.
- Task 4a round 2: focused 8-file suite 73 passed, 0 failed, 229 assertions; Biome clean on all 15 changed files; git diff --check clean. No typecheck, build, server, browser, commit, rebase, or push performed.
- Focused inboxItems schema test passed (2 tests, 3 expectations), scoped Biome passed, and git diff --check passed; staged index intentionally left for PR7 to unstage.
- Final delivery verification: all 13 remote branch SHAs matched their local heads; each branch passed its required focused tests, lint, typecheck, and diff validation; the fresh final-tip serial suite passed 7,449 tests with 13 skipped, 37 todo, and 0 failures; merge-tree previews against current dev were conflict-free.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-08-30T14:46:18.5183994+05:00 — Task claimed.
- 2026-08-30T14:49:52.6348647+05:00 — Subtask PR1 assigned to isolated review-stack-01-schedule-timezone worktree; exact git overlap prevents separate claim/resume, awaiting coordinator ownership confirmation.
- 2026-08-30T22:20:03.0969846+05:00 — Task 13 AI reply UI candidate frozen on codex/review-stack-13-ai-reply-ui at patch daea55435abfcbef1d9166523e71811bb300c6cd; 46 focused tests and touched-file Biome passed; no Convex/generated delta; coordinator full gates remain.
- 2026-08-30T23:17:48.7715145+05:00 — Task resumed.
- 2026-08-30T23:41:40.1378304+05:00 — Deep-review fix wave: PR 3 provider discovery now rejects repeated tokens, enforces a 100-page ceiling, and stops OAuth discovery after the second valid location. Independent review passed after boundary coverage; full lint, 7,236-test serial suite, typecheck, and diff check passed. PR 3 amended locally as a82ce3d7 with Himesh identity; no push.
- 2026-08-30T23:51:58.9125758+05:00 — Task 2 PR4 Google synchronization correctness completed in review-stack-04-google-sync: atomic initial sync scheduling, generation-bound page writes, public listing/OAuth decoupling, conservative reply deletion, exact completed-pagination counts, docs, and report written.
- 2026-08-31T00:17:15.3937580+05:00 — PR 4 Task 2 round-one review corrections completed uncommitted: monotonic connection health generations close the ABA path; provider timestamp provenance gates reply deletion; review counts are bounded exact-or-capped with nullable drift and labeled exports; connected/listing and dirty-save UI wiring now have sensitive regressions.
- 2026-08-31T00:24:48.7647984+05:00 — PR 4 Task 2 round-two UI regression correction completed uncommitted: the connected return is isolated from loading/disconnected branches, and the real form now derives dirty state through a pure tested helper whose assignment and OAuth wiring are structurally asserted.
- 2026-08-31T00:35:04.1852625+05:00 — PR 5 Task 3a completed in review-stack-05-notification-plumbing: added failure-path coverage for thrown SMS sender, Telnyx network/503 unknown outcomes, and provider-success log-write failure; 10 focused tests and scoped Biome passed; report written.
- 2026-08-31T00:46:02.4941891+05:00 — PR 5 Task 3a fix round 1 completed: feedback delivery now carries outcomeUnknown through the Convex attempt contract, retains ambiguous provider leases for reconciliation, and suppresses automatic retries; end-to-end thrown/network/503 regressions plus definitive retry coverage passed.
- 2026-08-31T00:48:17.6790256+05:00 — PR 5 Task 3a fix round 2 completed: the delivery log-failure regression now asserts the provider send precedes the one failing log mutation while preserving success.
- 2026-08-31T01:19:36.1356916+05:00 — Task 4a fixed PR 7 reply authorization drift: canonical eligibility and compact feed state now require a submitted feedback request; portal activity list and overview share a bounded indexed allowlist k-way merge that cannot be starved by hidden staff rows.
- 2026-08-31T01:30:13.5975586+05:00 — PR7 Task 4a round 2 fixed both Important review findings: added inboxItems.by_org_patient_type_created and moved orgId/patientId/type into the index range; added try/finally iterator return cleanup on success/error and stopped post-limit advancement. Added exact schema/range and instrumented cleanup tests. Updated task-4a report with rollout trade-off.
- 2026-08-31T19:07:56.1825422+05:00 — Stack publication complete. Prefix-free branches are pushed and ready for manual PR creation; no PR was created automatically. The three original feature branches remain only as historical source branches and are explicitly superseded.
- 2026-08-31T19:08:00.0597253+05:00 — Task closed as completed: Completed and published the verified 13-branch review-management reconstruction stack; manual PR creation remains a user-controlled GitHub action.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
