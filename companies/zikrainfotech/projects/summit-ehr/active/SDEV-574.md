<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-574",
  "title": "Fix the clinic is ready email message",
  "status": "change_open",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-574-invite-email-message",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-574",
  "claimId": "5b31b540-915d-4e07-a45f-664a670d18ff",
  "startedAt": "2026-11-17T19:32:03.6049471+05:00",
  "updatedAt": "2026-11-17T19:37:24.3410201+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Keyword matches only; open PRs checked by diff: #868 edits a template step label in the same dialog, none touches the invite link gating",
  "changeRequest": {
    "provider": "github",
    "id": "873",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/873",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "fix/sdev-574-invite-email-message",
    "title": "SDEV-574: The clinic-ready dialog says the invite was emailed when it was",
    "updatedAt": "2026-11-17T14:37:00Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# SDEV-574: Fix the clinic is ready email message

## Summary
<!-- engineering-memory:summary:start -->
On staging, the clinic-ready dialog now says the invite is on its way when the email went out, and offers the link only when the email failed.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
After creating a clinic on staging, the dialog said staging sends no email and offered Copy invite link, but the invite email arrived within a minute.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
inviteFirstAdmin and resendClinicInvitation in service.ts returned invitationLink whenever SUMMIT_ENV=staging, skipping deliverInvitation's emailSent check; the dialog reads a link as no email.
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
- 2026-11-17T19:32:03.6049471+05:00 — Task claimed.
- 2026-11-17T19:35:16.5071265+05:00 — Failing API tests committed first: staging plus sent email must return no link (create and resend).
- 2026-11-17T19:35:22.5278181+05:00 — Fix: both functions use delivery.invitationLink; dialog copy now says the email didn't go out; stale comments corrected.
- 2026-11-17T19:35:27.1836709+05:00 — Checks: clinic-setup.test.ts 52 pass; service + invitations tests 131 pass (--isolate); web clinic-create.test.tsx 23 pass; biome check on edited files and tsc build for api and web clean.
- 2026-11-17T19:37:20.3181815+05:00 — Codex gpt-6.1-sol review: no defects found.
- 2026-11-17T19:37:24.3410201+05:00 — PR 873 opened against dev.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
On staging, a Summit admin who creates a clinic now sees "The invite is on its way to …" when the invite email goes out. Before, the dialog always said staging sends no email and offered **Copy invite link**, even though the email arrived within a minute.

The link and the Copy button still appear when the email fails on staging. The words for that case now say the email didn't go out.

## What changed

- `inviteFirstAdmin` and `resendClinicInvitation` in `apps/api/src/management/service.ts` now return `delivery.invitationLink`. That is the link `deliverInvitation` gives back only when the email failed on staging. Before, both rebuilt the link from `SUMMIT_ENV` alone and ignored whether the email was sent.
- The clinic create dialog's text for the link case is now "The invite email didn't go out. Copy the invite link and send it to the first admin."
- Two comments that said staging sends no email now describe the real rule.
- New API tests in `clinic-setup.test.ts` cover staging with a sent email, for create and for resend. They are in the first commit and fail without the fix.

## Review notes

- The root cause was in the API, not in the dialog. The dialog reads "a link came back" as "no email was sent", and that is still a fair reading once the API stops sending the link every time. So the dialog logic stays as it is.
- Staging now hands a password-setting link to the creator only when it is needed. Production behaviour does not change, because it never returns the link.
- Not in this PR: when a resend email fails on staging, the admin Staff tab still shows "Invite sent again". It ignores the link the API returns. That is a separate, smaller issue.

<!-- codesmith:footer -->
---
<a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1797518219&installation_model_id=432349&pr_number=873&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F873&signature=0964d95ccb1d20a2b7a3e05637a4c9b31ef1ae82840f3b42c0d76901561fcbd9"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark-3x.png" width="190" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/873?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
