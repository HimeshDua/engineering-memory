<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "FIX-CONVEX-ERROR-DATA",
  "title": "Show ConvexError data messages in production toasts",
  "status": "superseded",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "fix/convex-error-data-messages",
  "worktree": "/home/hems/projects/summit-poc/.worktrees/convex-error-data-messages",
  "claimId": "b988081e-d756-4ead-a373-dd692aa97871",
  "startedAt": "2026-10-09T14:31:48.2140535+05:00",
  "updatedAt": "2026-12-29T22:26:55.9119980+05:00",
  "completedAt": "2026-10-09T15:00:16.6955929+05:00",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Only src/lib/errors.ts; PR 62 edits clinical record dialogs, not the shared error helper",
  "changeRequest": {
    "provider": "github",
    "id": "131",
    "url": "https://github.com/Summit-EHR/summit-poc/pull/131",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/convex-error-data-messages",
    "title": "[SDEV-378] Fix Error Message on Intake Delete of Summit-POC",
    "updatedAt": "2026-10-09T12:34:28Z",
    "mergedAt": "2026-10-09T12:34:27Z",
    "closedAt": "2026-10-09T12:34:27Z"
  }
}
engineering-memory:metadata:end -->

# FIX-CONVEX-ERROR-DATA: Show ConvexError data messages in production toasts

## Summary
<!-- engineering-memory:summary:start -->
Not recorded yet.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Production intake packet delete showed only a generic toast; the real FK_REFERENCED reason was hidden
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
- 2026-10-09T14:31:48.2140535+05:00 — Task claimed.
- 2026-10-09T14:34:13.7921594+05:00 — Root cause: Convex prod redacts ConvexError message to Server Error; extractErrorMessage read only message, never error.data,Fix: extractErrorMessage reads error.data (string or .message) first; test in src/lib/errors.test.ts,Checks: bun test errors.test.ts, biome, tsc pass; pushed fix/convex-error-data-messages, no PR yet
- 2026-10-09T14:58:22.6031150+05:00 — Widened: ~200 UI raw err.message spots routed through extractErrorMessage; local parsers replaced; forgot/reset password use extractErrorCode,Backend: 21 user-facing plain Error throws converted to ConvexError (billing, public booking reveal, referrals, membership, review range),Checks: typecheck pass, biome clean on 130 files, 402 related tests pass; pushed 058e2cf1 to PR 131
- 2026-10-09T15:00:16.6955929+05:00 — Task closed as superseded: Renamed to tracker task SDEV-378; same PR 131
- 2026-12-29T22:26:55.9119980+05:00 — Change request state refreshed: open to merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Problem

In production, Convex replaces every error message with `Server Error`. Only a `ConvexError` payload reaches the browser, and only on `error.data`.

Our UI read `error.message` almost everywhere. So in production:

- Toasts showed generic fallbacks, such as "Failed to delete packet", when the server had a clear reason.
- About 200 spots showed raw text like `[CONVEX M(...)] [Request ID: …] Server Error` to users.
- Checks such as `message.includes("RATE_LIMITED")` never matched.
- Some user-facing backend checks threw a plain `Error`. Production hides those completely.

Locally, Convex keeps the full message, so none of this shows in dev.

## Fix

1. `extractErrorMessage` (`src/lib/errors.ts`) reads `error.data` first: a string payload, or `data.message`. If there's nothing there, it uses the old parsing.
2. Client toasts and error helpers now call `extractErrorMessage` instead of `err instanceof Error ? err.message : "…"`. This covers 110+ files and was done with a careful script. Spots that use the raw text for logic, such as `raw.includes(...)`, were left alone.
3. Forgot password and reset password read `RATE_LIMITED` with `extractErrorCode`.
4. Local copies of the parser were replaced with the shared helper: booking OTP, portal profile request, new intake, patients page and telehealth join.
5. Backend checks that users can hit now throw `ConvexError` with a code, so the reason reaches the client:
   - billing checkout, manual charge and discount;
   - public patient reveal;
   - referral targets and generation;
   - membership plan sync;
   - review summary date range.
   - Two were left as plain errors on purpose. `createKioskPatient` already maps its errors. The AI letter error is caught inside a `try` and recorded.

## Checks

- `bun run typecheck`: pass.
- Biome on all changed files: clean.
- `bun test` on related tests: 402 pass across 28 files. One portal test now checks for the shared helper instead of the old regex.

<!-- engineering-memory:change-description:end -->
