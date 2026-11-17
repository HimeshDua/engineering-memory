<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-580-STEPBAR",
  "title": "Progress bars show the current step as a tint, not solid",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/stepbar-current-tint",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/stepbar-current-tint",
  "claimId": "60825928-b165-4557-bc20-1a0120a637af",
  "startedAt": "2026-11-17T19:22:37.4837072+05:00",
  "updatedAt": "2026-11-17T15:50:59Z",
  "completedAt": "2026-11-17T15:50:59Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up from SDEV-580 review: only the shared StepBar's current-step fill; no undo or toast code",
  "changeRequest": {
    "provider": "github",
    "id": "876",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/876",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/stepbar-current-tint",
    "title": "SDEV-580: Progress bars fill only the steps already passed",
    "updatedAt": "2026-11-17T15:51:02Z",
    "mergedAt": "2026-11-17T15:50:59Z",
    "closedAt": "2026-11-17T15:50:59Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-580-STEPBAR: Progress bars show the current step as a tint, not solid

## Summary
<!-- engineering-memory:summary:start -->
In the Inbox task and referral progress bars, the current step now shows as a light tint, so only steps already passed look complete.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The current step's segment was solid blue, so a task waiting for Done looked done; the user saw it right after pressing Undo.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Tint mixed into --color-border, not transparent, so the opening sweep gradient never paints the segment twice (Sol review finding).
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/web/src/components/universal/intake/session-status.tsx (labelled StepBar only)
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- New session-status tests (3) and 310 caller tests pass; biome lint, ui-policy, web tsc clean; import-order error pre-exists on dev.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-17T19:22:37.4837072+05:00 — Task claimed.
- 2026-11-17T19:32:23.9468625+05:00 — Before screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-16\SDEV-580-STEPBAR-before.png
- 2026-11-17T19:32:27.1639432+05:00 — After screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-16\SDEV-580-STEPBAR-after.png
- 2026-11-17T19:32:30.8558464+05:00 — After-dark screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-16\SDEV-580-STEPBAR-after-dark.png
- 2026-11-17T19:38:47.3470858+05:00 — PR 876 opened against dev; lint, typecheck and combined tests pass locally; CI pending.
- 2026-11-17T15:50:59Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
In the Inbox task pane and the referral stepper, the current step was drawn solid blue. A task waiting for Done showed a full bar under "Done" that looked finished, which stood out right after pressing Undo. The current step now fills in a light tint, so only steps already passed look full.

## Screenshots

Before

![Progress bar before](https://github.com/user-attachments/assets/9477b250-778f-43d1-bf72-6a12b981e761)

After

![Progress bar after](https://github.com/user-attachments/assets/ddf5d9ea-9ef8-4b83-8504-42aa40f878f0)

After, dark

![Progress bar after, dark](https://github.com/user-attachments/assets/7c89a011-eb79-4c86-aeb2-88838a64ce1e)

## What changed

- The labelled `StepBar` (`components/universal/intake/session-status.tsx`) fills the current step in a 40% tint of its tone (info, warning or destructive). Steps passed stay solid green.
- The plain segmented bar used by paperwork cards is unchanged.

## Review notes

- The tint is mixed into the track's colour (`--color-border`), not into transparent. The opening sweep paints over the fill, and a see-through tint would show twice as strong until the sweep ends.
- The dot, the bolder label and `aria-current` still mark the current step, so colour is not the only signal.
- `StepBar` is shared. This changes the Inbox task pane and the referral stepper. Intake review and visit review use other bars and are unchanged.

<!-- codesmith:footer -->
---
<a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1797518270&installation_model_id=432349&pr_number=876&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F876&signature=c89463fc6114c7877668042c9de84dc04000821853956b0190e1c74354d7a403"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark-3x.png" width="190" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/876?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
