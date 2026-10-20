<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-411-AUTH-VALIDATION",
  "title": "Fix auth validation announcements in PR 397",
  "status": "change_open",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/pr397-validation",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/pr397-validation",
  "claimId": "72e08eb2-d659-4a93-ae12-7bcf7fe8f101",
  "startedAt": "2026-10-20T22:19:33.8269693+05:00",
  "updatedAt": "2026-10-20T22:22:22.9041750+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Isolated review follow-up for PR 397, no changes to umbrella or other stack layers.",
  "changeRequest": {
    "provider": "github",
    "id": "397",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/397",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "web/sdev-411-auth-forms",
    "title": "[3/3] SDEV-411: Redesign the sign-in, reset and invite forms",
    "updatedAt": "2026-10-20T17:21:10Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# SDEV-411-AUTH-VALIDATION: Fix auth validation announcements in PR 397

## Summary
<!-- engineering-memory:summary:start -->
Auth field validation errors now announce even when the invalid field retains focus. PR 397 fix pushed as 139101f3c.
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
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-20T22:19:33.8269693+05:00 — Task claimed.
- 2026-10-20T22:21:33.3169738+05:00 — Change-request branch mismatch accepted: Isolated fix branch pushed directly to the existing PR head.
- 2026-10-20T22:22:22.9041750+05:00 — Task resumed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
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

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/397?autoLogin=true&ref=codesmith_pr_footer"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v3.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1795108246&installation_model_id=432349&pr_number=397&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F397&signature=018e2eb35dddb9d7f4bc672f50bff9fded86805f1e4116f3ee8dc623a8af9261"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
