<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-411-AUTH-VALIDATION",
  "title": "Fix auth validation announcements in PR 397",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/pr397-validation",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/pr397-validation",
  "claimId": "72e08eb2-d659-4a93-ae12-7bcf7fe8f101",
  "startedAt": "2026-10-20T22:19:33.8269693+05:00",
  "updatedAt": "2026-10-21T10:14:01Z",
  "completedAt": "2026-10-21T10:14:01Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Isolated review follow-up for PR 397, no changes to umbrella or other stack layers.",
  "changeRequest": {
    "provider": "github",
    "id": "397",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/397",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "web/sdev-411-auth-forms",
    "title": "[3/3] SDEV-411: Redesign the sign-in, reset and invite forms",
    "updatedAt": "2026-10-21T10:14:03Z",
    "mergedAt": "2026-10-21T10:14:01Z",
    "closedAt": "2026-10-21T10:14:01Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-411-AUTH-VALIDATION: Fix auth validation announcements in PR 397

## Summary
<!-- engineering-memory:summary:start -->
Reviewed all three auth stack PRs. Kept privacy unchanged; simplified stage lifecycle and colour uploads in PR 396, and shared page shells and button rendering in PR 397. Preserved auth behavior and removed 22 production lines.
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
- Both DOM regression cases failed before the fix and passed afterward.
- Ten focused tests, targeted lint and git diff whitespace checks passed. No browser or screen-reader checks ran.
- Fourteen targeted test entries passed, including DOM fixtures and the sign-in contract. Eight sign-in view HTML outputs matched byte-for-byte before and after.
- Targeted lint passed with two existing img-element warnings in the stage. No typecheck, build, browser or screen-reader checks ran.
- Cross-provider review was rejected by automatic approval review for private source export. Independent local Sol/medium review found no actionable issues.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-20T22:19:33.8269693+05:00 — Task claimed.
- 2026-10-20T22:21:33.3169738+05:00 — Change-request branch mismatch accepted: Isolated fix branch pushed directly to the existing PR head.
- 2026-10-20T22:22:22.9041750+05:00 — Task resumed.
- 2026-10-20T22:31:07.3510966+05:00 — Pushed stage a4b92e975 and forms d530695e9 atomically. Stack history preserved through merge 1cb92a87c; no force push.
- 2026-10-20T23:07:03.2857118+05:00 — Status 2026-10-20: validation fix is pushed to PR 397 head and PR is open. Task is done once PR 397 is reviewed; close it when 397 merges.
- 2026-10-20T23:09:51.4546993+05:00 — Ready for review (2026-10-20): validation fix is on PR 397 head and pushed. Reviewed together with PR 397; close this task when 397 merges.
- 2026-10-21T10:14:01Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
https://docs.google.com/videos/d/1qdMDHbC-aBHITDy21BPA6tw7lvb4YjpmgHzyxqOc2IE/play?usp=sharing

Redesign the sign-in, forgot-password and reset-password forms (including invites) to fit the new auth layout, with clearer errors and focus handling. Medplum login, MFA, email code, profile selection, reset request and `auth/setpassword` calls are unchanged.

What changes for staff:

- **Sign-in:** a "signed in as" chip with **Not you?**, workspace rows, and an opening state. Test accounts show as an even grid of chips, on local and staging only.
- **Verification:** a six-slot code field that takes paste and one-time-code autofill, a switch to an emailed code, and a timed resend.
- **Errors:** each field shows its own error. A rejected password is selected for retyping. A rejected code is cleared, refocused and announced once.
- **Forgot password:** it confirms the address and offers a timed resend.
- **Reset:** a live 8-character rule, a **Request a new link** link when the reset fails, and a full page load on the way out, so a session the reset cleared cannot skip sign-in.

## Review order

1. `components/auth/auth-button.tsx`, `auth-input.tsx`, `password-input.tsx`, `code-input.tsx`, `auth-alert.tsx`, `use-cooldown.ts`: the shared parts. `AuthButton` owns the busy contract (spinner, `aria-busy`, visible label). `AuthInput` takes an `error` prop and wires its description. `CodeInput` is one real input over six slots.
2. `app/(auth)/signin/_hooks/use-sign-in.ts`: it now keeps the email being signed in and counts failures, so the page can react to them. `sendEmailCode` returns whether the email was sent.
3. `app/(auth)/signin/page.tsx` and `_components/*`: the sign-in steps.
4. `app/(auth)/forgot-password/page.tsx` and `reset-password/page.tsx`.
5. `components/auth/test-login-panel.tsx`.
6. Tests: the busy-state contract now checks `AuthButton`. The sign-in copy test reads the shared footer from the layout.

## Review notes

- The 8-character minimum mirrors Medplum's `setpassword` rule. It has not been checked against a live server.
- Workspace rows show the profile name only, because the login response carries no clinic data.

## Stack and merge order

Step **3/3** of the SDEV-411 sign-in redesign stack. Base: `web/sdev-411-auth-stage` (step 2). Umbrella: [#393](https://github.com/Summit-EHR/summit-ehr/pull/393), kept open for whole-diff review; do not merge it.

Merge in order: privacy page → auth stage → auth forms. **Use a regular merge commit for steps 1 and 2; do not squash while a later branch depends on them.** Only step 3 may be squashed.

<!-- engineering-memory:change-description:end -->
