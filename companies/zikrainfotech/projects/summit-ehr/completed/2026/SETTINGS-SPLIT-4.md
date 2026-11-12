<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SETTINGS-SPLIT-4",
  "title": "[4/4] Settings split PR 713",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/settings-split-4-settings-page-polish",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/settings-split-4",
  "claimId": "44361fa8-4378-4b50-b41d-861131e45766",
  "startedAt": "2026-11-11T23:03:45.4736658+05:00",
  "updatedAt": "2026-11-12T11:45:28Z",
  "completedAt": "2026-11-12T11:45:28Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Split PR 4 of 4 from umbrella SETTINGS-CLINIC-SETUP; disjoint files",
  "changeRequest": {
    "provider": "github",
    "id": "713",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/713",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/settings-split-4-settings-page-polish",
    "title": "[4/4] Settings: page states and polish across Settings",
    "updatedAt": "2026-11-12T11:45:32Z",
    "mergedAt": "2026-11-12T11:45:28Z",
    "closedAt": "2026-11-12T11:45:28Z"
  }
}
engineering-memory:metadata:end -->

# SETTINGS-SPLIT-4: [4/4] Settings split PR 713

## Summary
<!-- engineering-memory:summary:start -->
Settings pages no longer show false empty states on a failed load, and Notifications show Email and SMS per event.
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
- 2026-11-11T23:03:45.4736658+05:00 — Task claimed.
- 2026-11-12T11:45:28Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Video: https://docs.google.com/videos/d/1InMpUtocH1Okodq3EXOnxLnxQ21jOtiNxll8gCJFXoo/play?usp=sharing

Settings pages no longer show a false empty state or an endless spinner when a load fails. Notifications show their choices more clearly.

## Changes
- Library, Templates, Note templates, Patient messages, Team and Audit log: no false "nothing here" on a failed load, house load-error wording, and Try again.
- Notifications: an Email and an SMS box for each event. With notifications off, the saved choices stay visible and read-only. Each patient message says when it is sent (new `whenSent` text in the core notification definitions).
- Public pages: "Status" section with a short description, and smaller Copy link and QR buttons.
- Clinic details: narrower field columns, so related fields share a row.
- Kiosk, Insurance and eligibility: skeletons that match the loaded page, and small sizing fixes.
- Audit log: a smaller Filter button in the section header (`FilterMenu` gains `size="sm"`).

## Review notes
- The pages are independent of each other, so review page by page.
- Biome import order and format fixes are included for the touched files.

## Screenshots
<img width="900" alt="Notifications" src="https://github.com/user-attachments/assets/0cad56f9-170a-40b9-9ce2-9125f420d93b" />
<img width="900" alt="Library" src="https://github.com/user-attachments/assets/d6ca5178-f396-4cee-9848-28dbdaed9a55" />
<img width="900" alt="Team and roles" src="https://github.com/user-attachments/assets/25f17772-a0fd-4f09-9a53-597a8901d0fd" />
<img width="900" alt="Public pages" src="https://github.com/user-attachments/assets/e3f04f5d-e2a4-49aa-a39f-3ce05ad6a28c" />
<img width="900" alt="Patient messages" src="https://github.com/user-attachments/assets/e78006d8-f56c-430e-8c28-0639e866f51d" />

## Split
One of 4 PRs split from the Settings umbrella branch `feat/settings-clinic-setup`. Each is based on `dev` and touches its own files, so they can merge in any order. Merging [1/4] first is best, because it fixes a page that fails today.

<!-- codesmith:footer -->
---
<a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1797011981&installation_model_id=432349&pr_number=713&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F713&signature=abc0cd3af96cfed368eedea69a6bef2c17a3285d0e9997776cfff36fa55bacdf"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark-3x.png" width="190" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/713?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->

<!-- engineering-memory:change-description:end -->
