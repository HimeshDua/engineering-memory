<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "SDEV-378",
  "title": "Fix Error Message on Intake Delete of Summit-POC",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "fix/convex-error-data-messages",
  "worktree": "/home/hems/projects/summit-poc/.worktrees/convex-error-data-messages",
  "claimId": "bf7be9c7-1e04-4c79-a98f-7d5d01b2fcca",
  "startedAt": "2026-10-09T16:56:09.8611389+05:00",
  "updatedAt": "2026-10-09T12:34:27Z",
  "completedAt": "2026-10-09T12:34:27Z",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "SDEV-378 is PR 131 itself; PRs 60, 79 and 81 are a timezone fix, an audit-test chore and a Next bump; FIX-CONVEX-ERROR-DATA was this PR's earlier record, closed as superseded by SDEV-378",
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

# SDEV-378: Fix Error Message on Intake Delete of Summit-POC

## Summary
<!-- engineering-memory:summary:start -->
Production toasts now show the server's real reason (for example why an intake packet can't be deleted) instead of generic text or raw Convex error text, and patients and staff never see developer-only details.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
In production Convex redacts error messages, so UI code that read error.message showed generic fallbacks or raw '[CONVEX ...] Server Error' text, and checks on message text never matched.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Only the ConvexError payload on error.data reaches the browser in production; the client read error.message, and some user-facing backend checks threw a plain Error.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- extractErrorMessage reads error.data first; snake_case or UPPER_CASE string payloads are codes and never shown,CONFIGURATION_ERROR payloads always show the caller's fallback because their text names server env vars,Re-wrapped errors (JSON as the message) are unwrapped to the inner message,Branch on extractErrorCode, never on message text,Patient flows use code SLOT_UNAVAILABLE and one fixed message for stale or unavailable slots,Check-in API routes return only link codes (401) or a generic code, never raw Convex text,A guard test fails on new ConvexError messages with timestamps, minutes-of-day or env var names
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. Shared helper reads ConvexError data and hides machine codes, setup errors and re-wrapped JSON,2. 130+ client handlers use the shared helper instead of error.message,3. Code checks replace text checks: rate limit, kiosk existing patient, pre-visit link, membership redirect, reschedule conflict, booking slot,4. User-facing backend checks throw ConvexError with a code,5. Self-review: patient billing copy, telehealth and check-in setup details hidden, packet-QR staff wording removed,6. Review feedback: re-wrap sources fixed, scheduling copy without timestamps or minutes, portal status copy, eligibility and fax raw text hidden, realtime hooks keep raw text for logs,7. Guard test against developer-only text in ConvexError messages
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- src/lib/errors.ts shared helper and about 130 client error handlers,Public booking, kiosk, intake, patient portal, check-in routes and telehealth guest join,Staff scheduling, eligibility, fax setup, prerecorded transcription and provider telehealth join,convex billing, scheduling, referrals, review summaries, eligibility, fax and transcription error copy
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- bun run typecheck: pass on 50390b11,Biome clean on all 58 changed files,bun test on related suites: 2416 pass, 0 fail across 288 files,CI Checks green on 50390b11; PR mergeable and clean,Four Opus review agents, a sweep agent and two verification agents: no blockers left
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-09T16:56:09.8611389+05:00 — Task claimed.
- 2026-10-09T17:22:06.1021965+05:00 — Review feedback from abdullahz360 addressed in 50390b11; all 8 threads answered and a summary comment posted.,Handed off for lead review: PR #131 against dev (head 50390b11), CI green, merges cleanly. Status stays change_open until the PR merges.
- 2026-10-09T12:34:27Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
My wording: Improved error handling with proper message showing on toaster

https://www.loom.com/share/59fe47d89a884b51ad76d3745eb1e952

Claude's Wording:

Task: SDEV-378 — Fix Error Message on Intake Delete of Summit-POC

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
5. Backend checks that users can hit now throw `ConvexError` with a code:
   - billing checkout, manual charge and discount;
   - public patient reveal;
   - referral targets and generation;
   - membership plan sync;
   - review summary date range.
   - Some callers still show their own generic toast (staff billing view, portal billing, reputation page). They now get a clean error, ready for a better toast later.
   - Two were left as plain errors on purpose. `createKioskPatient` already maps its errors. The AI letter error is caught inside a `try` and recorded.
6. Machine codes are never shown as text. A string payload like `checkin_link_unavailable` or `RATE_LIMITED` is a code: `extractErrorMessage` falls back, and `extractErrorCode` returns it. Pre-visit and the appointment-type editor now check the code.
7. Billing-disabled errors use `BILLING_DISABLED`, not `FORBIDDEN`, so they never get the "ask an organization admin" wording.

### Self-review fixes

8. Patient-facing billing text is reworded. Patients booking online saw staff text, such as "Configure a deposit".
9. Patients never see internal setup details:
   - Telehealth guest join maps `CONFIGURATION_ERROR` to "Telehealth isn't available right now." Before, it named server env vars.
   - The check-in API routes return the Convex code, such as `invalid_or_expired_token`, and never the raw message. The recording route now returns 401 for token errors in production too.
   - The packet-QR intake page shows the server's patient text for `FORBIDDEN`, not the staff wording.
10. More spots that still showed raw `[CONVEX …] Server Error` now use the shared helper: eligibility check, translated audio, patient messages, portal message composer, portal guardian email, public intake upload, AI consent form.
11. Checks that matched on text now match on the code:
    - kiosk existing-patient banner (`EXISTING_PATIENT_VERIFICATION_REQUIRED`);
    - the dashboard redirect when a user loses membership (`MEMBERSHIP_*`). This never fired in production before.
12. The helper trims a string payload before it checks for a code.
13. Tests now assert the `ConvexError` code, so a switch back to a plain `Error` fails them.

### Review feedback fixes

14. Re-wrapped errors no longer show raw JSON:
    - The sources are fixed: prerecorded transcription and the telehealth room now throw and save staff-safe text. The raw cause goes to the server log.
    - As a backstop, the shared helper unwraps a JSON message to its inner message.
15. `CONFIGURATION_ERROR` text is never shown, because it names server env vars. Screens show their own fallback, or clearer copy where it helps:
    - provider telehealth join: "Telehealth isn't available right now. Contact your administrator.";
    - staff live session: "The secure telehealth room is still being prepared…";
    - fax setup and release: "Fax service isn't connected yet…", with Telnyx status codes hidden.
16. Scheduling errors no longer show UTC timestamps or minute numbers:
    - Staff see "This time conflicts with another appointment for this provider." or "The provider isn't available on 2026-10-09."
    - Patient booking and kiosk use code `SLOT_UNAVAILABLE` with "That time slot is no longer available. Please pick another." This also covers the booking cutoff window.
    - Stripe setup errors at checkout give patients a payment fallback.
17. Raw status values are gone:
    - Portal reschedule and cancel say "can't be rescheduled online. Please contact the clinic."
    - Staff status errors read "that is checked in" and no longer show `"checked_in"`.
18. Check-in routes pass on only link codes, such as `invalid_or_expired_token`, and return 401 for them at both token steps. Setup codes become `mint_failed`.
19. Patient screens show only `ConvexError` copy: the portal profile request, portal messages and the membership join.
20. Other spots where users saw developer text:
    - eligibility errors and raw response bodies;
    - required intake answers that named internal question keys.
21. Realtime hooks keep the raw error in logs and telemetry. Users see the clean message.
22. Code checks replace text checks in the reschedule dialog and booking errors.
23. New guard test (`convex/errorCopyGuard.test.ts`). It fails if a `ConvexError` message includes a timestamp, minute numbers, or an env var name outside `CONFIGURATION_ERROR`.
24. Nits: blank lines after imports restored, 2 import blocks fixed, pass-through helpers inlined.

<!-- engineering-memory:change-description:end -->
