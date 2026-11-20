<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-606",
  "title": "Record guide videos 1, 2 and 9",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-606-guide-videos",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-606",
  "claimId": "f6a98769-ee3e-4fc5-8aa6-7d46f5665f90",
  "startedAt": "2026-11-19T22:31:57.9475278+05:00",
  "updatedAt": "2026-11-20T15:19:32.8935308+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "New guide videos 1, 2 and 9 on the guide video kit; earlier tasks were product fixes, not recordings",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-606: Record guide videos 1, 2 and 9

## Summary
<!-- engineering-memory:summary:start -->
Guide videos 1 (create a clinic), 2 (set up your clinic) and 9 (patient portal) for the Cedar Ridge series, made with the guide video kit.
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
- Recorded on the kit's own stack (summit-guide-video project, production web on :3000), so the user's summit-ehr data stays untouched.
- Kit: one snapshot per video (stack.sh save/restore <video>), and desk scenes may set login false to sign in someone who is not a test login.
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
- 2026-11-19T22:31:57.9475278+05:00 — Task claimed.
- 2026-11-19T22:50:23.5616250+05:00 — Dry runs pass for Video 1 (create clinic, Setup tab) and Video 2 (invite, password, TOTP two-step, all settings pages). Scripts drafted, waiting for approval.
- 2026-11-20T15:19:32.8935308+05:00 — Video 1 cut done (1 min 44 s), review page published privately; seed script with tests; next Video 2.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
