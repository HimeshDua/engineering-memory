<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-580-UNDO-BAR",
  "title": "Toasts with an action show how long it is left",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-580-undo-progress",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-580-undo-bar",
  "claimId": "a353581a-78a3-4cf0-8af6-95499bc503ca",
  "startedAt": "2026-11-17T18:33:37.2716790+05:00",
  "updatedAt": "2026-11-17T19:32:37.8941699+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up to SDEV-580 on its own branch: visual countdown in the shared toast; SDEV-580 changes only save timing",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-580-UNDO-BAR: Toasts with an action show how long it is left

## Summary
<!-- engineering-memory:summary:start -->
The Undo toast after Done and the fax discard bar now show a rail that empties over the 10 seconds Undo is left.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Undo toasts said only 'Saving in a few seconds', so readers could not see how long Undo was left.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Rail follows the caller's deadline (data.until) and never pauses, because the Undo hold never pauses; mirroring Base UI's pause state was rejected as fragile.
- Only toasts with a caller-owned deadline get a rail; rail hidden under reduced motion.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/web/src/components/ui/countdown.tsx, toast.tsx, globals.css, inbox use-work-actions.tsx, file-fax-detail.tsx
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Toast, fax and inbox tests pass; biome, stylelint, ui-policy, web tsc clean; Sol review found 4 issues in first design, redesign approved.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-17T18:33:37.2716790+05:00 — Task claimed.
- 2026-11-17T18:45:28.3119438+05:00 — Committed on fix/sdev-580-undo-progress, merges clean with SDEV-580 branch; not pushed; no browser check yet.
- 2026-11-17T19:17:43.8049853+05:00 — Before screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-16\SDEV-580-UNDO-BAR-before.png
- 2026-11-17T19:17:46.7377337+05:00 — After screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-16\SDEV-580-UNDO-BAR-after.png
- 2026-11-17T19:17:49.9938434+05:00 — After-dark screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-16\SDEV-580-UNDO-BAR-after-dark.png
- 2026-11-17T19:32:34.0241853+05:00 — Astra xhigh review: one medium (rail contrast 2.3:1); fixed with solid fill. Dedupe: rail now uses shared summit-drain keyframes.
- 2026-11-17T19:32:37.8941699+05:00 — After screenshot (solid rail): C:\Users\User\Pictures\demo-shots\week-of-2026-11-16\SDEV-580-UNDO-BAR-after-2.png
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
