<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SETTINGS-SPLIT-3",
  "title": "[3/4] Settings split PR 712",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/settings-split-3-scheduling-settings",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/settings-split-3",
  "claimId": "2cedb874-6808-41d8-8a2f-b98d7313ef03",
  "startedAt": "2026-11-11T23:03:26.3400707+05:00",
  "updatedAt": "2026-11-12T11:45:18Z",
  "completedAt": "2026-11-12T11:45:18Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Split PR 3 of 4 from umbrella SETTINGS-CLINIC-SETUP; disjoint files",
  "changeRequest": {
    "provider": "github",
    "id": "712",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/712",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/settings-split-3-scheduling-settings",
    "title": "[3/4] Settings: My availability week, visit type mode icons, Clinic info",
    "updatedAt": "2026-11-12T11:45:21Z",
    "mergedAt": "2026-11-12T11:45:18Z",
    "closedAt": "2026-11-12T11:45:18Z"
  }
}
engineering-memory:metadata:end -->

# SETTINGS-SPLIT-3: [3/4] Settings split PR 712

## Summary
<!-- engineering-memory:summary:start -->
Providers see their next 7 days at a glance, and visit types show in person and telehealth as icons.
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
- Alone from dev: web tsc clean, Biome clean on touched files, tests for touched folders pass, UI policy 13 pass.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-11T23:03:26.3400707+05:00 — Task claimed.
- 2026-11-12T11:45:18Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Video: https://docs.google.com/videos/d/1InMpUtocH1Okodq3EXOnxLnxQ21jOtiNxll8gCJFXoo/play?usp=sharing

Providers see their next 7 days at a glance, and visit types show their mode as icons.

## Changes
- My availability: a "Next 7 days" panel shows each day's open hours as bars, what is booked, and the free time left. It replaces the old week bars (`week-bars.tsx` is removed).
- Visit types: in person (stethoscope) and telehealth (camera) show as icons beside the name. A type that offers both shows both. The mode is named on hover and for screen readers. The row's tile is a plain calendar, so the mode isn't shown twice.
- Clinic info and the scheduling pages load with matching skeletons and recover from a failed load.

## Review notes
- `own-bookings.ts` turns booked appointments into per-day minutes. It is unit tested in `own-bookings.test.ts` and `next-seven-days.test.tsx`.
- Most of this diff is tests and test fixtures (about 440 of the ~1,200 lines).

## Screenshots
<img width="900" alt="My availability next 7 days" src="https://github.com/user-attachments/assets/d22c1d7e-1b39-439b-97ce-479742a98c8d" />
<img width="900" alt="Visit types with mode icons" src="https://github.com/user-attachments/assets/45be441e-d321-4247-9444-9ff5fe2f01ec" />
<img width="900" alt="Clinic info for front desk" src="https://github.com/user-attachments/assets/3675227a-a47a-49f5-8204-c29268d51f77" />

## Split
One of 4 PRs split from the Settings umbrella branch `feat/settings-clinic-setup`. Each is based on `dev` and touches its own files, so they can merge in any order. Merging [1/4] first is best, because it fixes a page that fails today.

<!-- codesmith:footer -->
---
<a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1797011977&installation_model_id=432349&pr_number=712&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F712&signature=a1db3226b466ccd00fb2dc32b1b15736f410b5d1e4a72e51939d272e70b478e1"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark-3x.png" width="190" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/712?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->

<!-- engineering-memory:change-description:end -->
