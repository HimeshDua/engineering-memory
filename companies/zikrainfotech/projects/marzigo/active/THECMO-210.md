<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-210",
  "title": "Verify email shares of Marzigo",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "codex/thecmo-210-auth-email-errors",
  "worktree": "/home/hems/.codex/worktrees/thecmo-210-auth-email-errors/marzigo",
  "claimId": "2a7af814-101e-4afc-ba39-a85a25748e58",
  "startedAt": "2026-12-09T15:52:32.2486262+05:00",
  "updatedAt": "2026-12-09T16:07:31.9878407+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "This task handles Better Auth email delivery outcomes in OTP and Team. THECMO-205 changes no code, THECMO-211 touches other UI modules, and PR 537 changes site behavior and organization scope. Shared progress and decision logs are appended in isolated worktrees.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-210: Verify email shares of Marzigo

## Summary
<!-- engineering-memory:summary:start -->
Marzigo shows email delivery errors for sign-in codes and team invites while preserving pending invites.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Not recorded yet.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Better Auth awaited both email callbacks but caught their errors, so the endpoint returned success even when SES rejected the message.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Return delivery failure through the request-local after hook, keep the saved invite and its link, and retain the suppression warning through team refresh.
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
- All 3 SES rejection cases reproduced HTTP 200 before the fix. Afterward 51 targeted Worker tests, 8 Team tests and 3 Chromium tests passed. App and web typechecks and targeted Biome passed. Claude review failed to run and an independent Codex review found the suppression refresh race, which the final browser run verified.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-09T15:52:32.2486262+05:00 — Task claimed.
- 2026-12-09T16:07:31.9878407+05:00 — Committed the fix locally as 4003f5930. The implementation is ready for review and awaits authorization to push.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
