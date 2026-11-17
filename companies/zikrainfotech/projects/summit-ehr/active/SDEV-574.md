<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-574",
  "title": "Fix the clinic is ready email message",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-574-invite-email-message",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-574",
  "claimId": "5b31b540-915d-4e07-a45f-664a670d18ff",
  "startedAt": "2026-11-17T19:32:03.6049471+05:00",
  "updatedAt": "2026-11-17T19:36:07.1091255+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Keyword matches only; open PRs checked by diff: #868 edits a template step label in the same dialog, none touches the invite link gating",
  "changeRequest": null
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
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
