<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-606",
  "title": "Record guide videos 1, 2 and 9",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-606-guide-videos",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-606",
  "claimId": "f6a98769-ee3e-4fc5-8aa6-7d46f5665f90",
  "startedAt": "2026-11-19T22:31:57.9475278+05:00",
  "updatedAt": "2026-11-20T21:47:20.3538888+05:00",
  "completedAt": "2026-11-20T21:47:20.3538888+05:00",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "New guide videos 1, 2 and 9 on the guide video kit; earlier tasks were product fixes, not recordings",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-606: Record guide videos 1, 2 and 9

## Summary
<!-- engineering-memory:summary:start -->
Support and clinic staff get three narrated guide videos: creating a clinic, setting it up, and the patient portal.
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
- 2026-11-20T16:10:51.5607380+05:00 — Videos 1, 2 and 9 recorded on the kit stack (production build on :3000) and published as private review pages; Video 1 104 s, Video 2 166 s, Video 9 75 s
- 2026-11-20T16:10:55.2488919+05:00 — Kit: per-video snapshots from a clean base snapshot, and login false for desk scenes that sign someone in themselves
- 2026-11-20T16:10:59.8796945+05:00 — Seed scripts/seed-cedar-ridge-demo.mjs has stages created, progress and portal, plus --resend-invite; 20 tests pass
- 2026-11-20T16:11:04.2474469+05:00 — Found portal bug: on a phone a patient's first message never shows the Sent screen because MessagesPage remounts NewThreadDialog; flagged as a separate task, Video 9 taps Close after Send
- 2026-11-20T16:11:08.4686124+05:00 — Checks run: bun test scripts/guide-video/tests (14 pass), biome on edited files; nothing pushed; Video 3 check waits for Mariam's draft link
- 2026-11-20T21:47:14.9792747+05:00 — User confirmed videos 1, 2 and 9 complete; shown as done on the week-of-2026-11-16 demo page
- 2026-11-20T21:47:20.3538888+05:00 — Task closed as completed: Guide videos 1, 2 and 9 recorded and confirmed complete by the user
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
