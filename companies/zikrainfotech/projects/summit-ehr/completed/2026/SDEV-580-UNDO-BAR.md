<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-580-UNDO-BAR",
  "title": "Toasts with an action show how long it is left",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-580-undo-progress",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-580-undo-bar",
  "claimId": "a353581a-78a3-4cf0-8af6-95499bc503ca",
  "startedAt": "2026-11-17T18:33:37.2716790+05:00",
  "updatedAt": "2026-11-17T16:57:09Z",
  "completedAt": "2026-11-17T16:57:09Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up to SDEV-580 on its own branch: visual countdown in the shared toast; SDEV-580 changes only save timing",
  "changeRequest": {
    "provider": "github",
    "id": "875",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/875",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/sdev-580-undo-progress",
    "title": "SDEV-580: Undo shows how long it is left",
    "updatedAt": "2026-11-17T16:57:11Z",
    "mergedAt": "2026-11-17T16:57:09Z",
    "closedAt": "2026-11-17T16:57:09Z"
  }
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
- 2026-11-17T19:38:33.6600414+05:00 — PR 875 opened against dev; lint, typecheck and combined tests pass locally; CI pending.
- 2026-11-17T16:57:09Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
The Undo toast after Done, and the fax discard bar, now show a thin bar along their foot that empties over the 10 seconds Undo is left. Before, the toast said only "Saving in a few seconds."

## Screenshots

Before

![Undo toast before](https://github.com/user-attachments/assets/358d3083-761f-4650-bee4-aa1eff2c4532)

After, 3 seconds in

![Undo toast after](https://github.com/user-attachments/assets/3938e703-776e-4334-b6bc-f06b408877d6)

## What changed

- New `Countdown` (`components/ui/countdown.tsx`). It reads its time once, when it appears, and drains with the shared `summit-drain` keyframes.
- A toast gets the bar only when its sender passes `data.until`, the moment its action ends. The Inbox Done passes its hold's deadline, and the fax bar passes its 10 seconds.
- The bar is hidden when motion is reduced. The global rule stops its animation there, and a full bar would say the time is not running.

## Review notes

- The bar never pauses. Base UI pauses a toast's own timer on hover, focus and window blur, but the Done save runs on its own timer, which never pauses. A bar that paused with the toast would still show time left after the save. So the bar follows the caller's deadline, and toasts without one (Resend, Copy code) get no bar.
- The fill is solid, for 3:1 contrast against its track.
- Independent of the reload fix in the sibling SDEV-580 PR. The two merge cleanly in either order.

<!-- codesmith:footer -->
---
<a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1797518265&installation_model_id=432349&pr_number=875&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F875&signature=1ed640bccd3162e5f23efb79ee8c7b420734948675482695a2a53ba0df46ff58"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark-3x.png" width="190" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/875?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
