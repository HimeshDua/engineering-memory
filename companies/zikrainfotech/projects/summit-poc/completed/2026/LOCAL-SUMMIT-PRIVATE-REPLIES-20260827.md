<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "LOCAL-SUMMIT-PRIVATE-REPLIES-20260827",
  "title": "Summit in-app review replies",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "feat/summit-in-app-review-replies",
  "worktree": "C:\\Users\\User\\Programming\\zikrainfotech\\summit-poc\\.worktrees\\feat\\summit-in-app-review-replies",
  "claimId": "2dbad4d1-30a2-4db0-b3eb-d8a969be70a1",
  "startedAt": "2026-08-27T18:19:45.2538114+05:00",
  "updatedAt": "2026-08-27T20:25:26.4529530+05:00",
  "completedAt": "2026-08-27T20:25:26.4529530+05:00",
  "fixCount": 3,
  "relatedTaskIds": [],
  "overlapDecision": "Distinct dependent feature: Summit-private review replies build on the existing Google Business Profile review integration without adopting change 11.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# LOCAL-SUMMIT-PRIVATE-REPLIES-20260827: Summit in-app review replies

## Summary
<!-- engineering-memory:summary:start -->
Implement Summit-private review replies with one embedded response, first-publish notification outbox, and read-only patient portal visibility.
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
- Choose the authenticated submitting portal account before channel evaluation; legacy rows fall back to oldest active self account, then oldest active guardian account.
- Use embedded clinicReply plus replyFirstPublishedAt index and batched live feed derivation; avoid a persistent eligibility cache and its cross-module invalidation burden.
- Composer behavior is derived by a pure six-state view model. Conflict refetches preserve the local draft and require explicit Use latest response; stale response IDs are rejected before detail is mounted. RATE_LIMITED leaves draft and mode unchanged.
- Deep-link authorization and selected-patient persistence use one authenticated mutation. Compact reputation eligibility is hard-bounded and exposes unavailable plus a partial rail count rather than silently misclassifying rows beyond the read budget. Google Places fallback rows are not reply-eligible.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Implemented Tasks 1-3 contracts, contact-bound OTP verification, account-owned notification preference, authenticated submitter attribution, and fail-closed relationship-specific eligibility.
2. Task 7 review fixes: existing replies now display the immutable initialDeliveryMode rather than the account current default, while edits use a currently eligible transport argument without changing the stored initial choice. Removed raw textarea maxLength so trimmed 4096-character bodies with surrounding whitespace remain valid.
3. Completed private Summit response flow: contact-bound channel eligibility, atomic publish/edit, typed activity, uncertainty-safe outbox worker, staff composer, patient history/detail, deletion cleanup, and four technical documentation updates.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Independent focused Tasks 1-3 run passed 53 tests across 9 files; git diff --check passed.
- Task 7 red proof: summit-review-reply test failed because module was absent; stale-selection test failed because helper was absent; result-message test failed because export was absent. Green: bun test reputation directory 38 pass, 0 fail; touched-file Biome 9 files clean; git diff --check clean.
- Review-fix red tests reproduced both defects. Green: reputation suite 39 pass, 0 fail, 122 assertions; Biome clean on two touched files; git diff --check clean.
- Stable final focused gate: 271 tests passed across backend, delivery, portal, reputation, schema, and deletion slices. Biome checked 91 touched TypeScript/TSX files with no findings. git diff --check passed. Privacy source inspection and final read-only review found no remaining issues. No build, standalone typecheck, browser validation, dev server, commit, or push was run.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-08-27T18:19:45.2538114+05:00 — Task claimed.
- 2026-08-27T18:19:49.3651362+05:00 — Task rebound: The user supplied an already-created dedicated worktree and branch, so the initial claim used an unmaterialized placeholder before binding to the verified requested worktree.
- 2026-08-27T18:39:30.9528416+05:00 — Task resumed.
- 2026-08-27T18:48:56.2069771+05:00 — Tasks 1-3 complete: contracts, contact-bound verification and preference, authenticated submitter attribution, and deterministic fail-closed eligibility. Final focused gate passed 64 tests; touched-file Biome and git diff --check passed.
- 2026-08-27T19:07:35.7152035+05:00 — Tasks 4, 9, and 5 implemented in dependency order. Focused regression passed 70 tests and 215 assertions. Touched-file Biome and git diff check passed. Convex codegen completed.
- 2026-08-27T19:40:19.1326813+05:00 — Task 7 implemented one page-owned Summit review selection, one lazy shared detail sheet, and one reusable reply composer. Both overview and all-reviews Summit rows route to the same detail path; Google reply code remains unchanged.
- 2026-08-27T20:25:26.4529530+05:00 — Task closed as completed: Implementation and focused verification complete; no commit or push requested.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
