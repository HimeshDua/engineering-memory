<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-539-PAPERWORK",
  "title": "Portal paperwork: drop repeated Completed label",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-539-portal-paperwork-completed",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-539-paperwork",
  "claimId": "33343bf9-769b-4ce3-9442-7f3b9eb2354a",
  "startedAt": "2026-11-12T16:48:50.9320417+05:00",
  "updatedAt": "2026-11-12T12:39:13Z",
  "completedAt": "2026-11-12T12:39:13Z",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "SDEV-539 follow-up: copy-only change on the portal Paperwork Earlier rows",
  "changeRequest": {
    "provider": "github",
    "id": "743",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/743",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/sdev-539-portal-paperwork-completed",
    "title": "fix(portal): drop the repeated Completed label on earlier paperwork",
    "updatedAt": "2026-11-12T12:39:16Z",
    "mergedAt": "2026-11-12T12:39:13Z",
    "closedAt": "2026-11-12T12:39:13Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-539-PAPERWORK: Portal paperwork: drop repeated Completed label

## Summary
<!-- engineering-memory:summary:start -->
Earlier paperwork rows on the patient portal no longer repeat Completed beside the green check.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
User feedback: the portal Paperwork Earlier rows repeat Completed beside the green check.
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
1. Completed label made sr-only on done rows in the portal Paperwork Earlier tray (branch fix/sdev-539-portal-paperwork-completed, not pushed).
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- biome, web tsc, portal care tests (45 pass); not checked in a browser.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-12T16:48:50.9320417+05:00 — Task claimed.
- 2026-11-12T16:52:24.2711680+05:00 — PR 743 opened against dev. Before screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-09\SDEV-539-paperwork-before.png; after shot still owed.
- 2026-11-12T17:18:01.1988120+05:00 — After screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-09\SDEV-539-paperwork-after.png (added to PR 743)
- 2026-11-12T12:39:13Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Earlier paperwork on the patient portal no longer says "Completed" next to the green check that already says it. Part of SDEV-539.

## Screenshots

Before: each done form shows a green check and the word "Completed" before View responses.

<img width="760" alt="Portal Paperwork before: Completed beside each checked form" src="https://github.com/user-attachments/assets/37ab88fa-6329-416d-9ad2-d3534935bb08" />

After: done forms show only the green check and View responses.

<img width="760" alt="Portal Paperwork after: no Completed text beside the check" src="https://github.com/user-attachments/assets/5de0bafc-7516-43bc-ab4f-5f963a66ac56" />

## What changed

- On done rows in the Earlier tray of the portal Paperwork page, the "Completed" label is now visually hidden. The row shows the check, the title and View responses.
- The word stays as screen-reader text, because the check icon is decorative (`aria-hidden`) and would otherwise leave no spoken status.

## Review notes

- One line in `paperwork-page.tsx`. The expired-link rows are unchanged; they still say "Link expired".
- Existing tests that read "Completed" from the row still pass, since screen-reader text is part of the row's text.

<!-- codesmith:footer -->
---
<a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1797076335&installation_model_id=432349&pr_number=743&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F743&signature=d32868af4100a8f61fdd846f884d5c4817a563fe879c5d75e37b3777fb9d5394"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark-3x.png" width="190" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/743?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->

<!-- engineering-memory:change-description:end -->
