<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-474",
  "title": "Duplicate Patient Title",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-474-duplicate-patients-title",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-474",
  "claimId": "151863f4-e167-4547-8dac-c0052fa2cfcd",
  "startedAt": "2026-11-06T18:37:55.8886633+05:00",
  "updatedAt": "2026-11-06T14:10:10Z",
  "completedAt": "2026-11-06T14:10:10Z",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Only historical/unrelated PR numbers (#474 is a different PR); this task is the duplicated Patients heading on the list page",
  "changeRequest": {
    "provider": "github",
    "id": "619",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/619",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/sdev-474-duplicate-patients-title",
    "title": "SDEV-474: Name the Patients page once",
    "updatedAt": "2026-11-06T14:10:13Z",
    "mergedAt": "2026-11-06T14:10:10Z",
    "closedAt": "2026-11-06T14:10:10Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-474: Duplicate Patient Title

## Summary
<!-- engineering-memory:summary:start -->
The Patients list no longer shows its name twice: the top bar names it and the page keeps its note and Add Patient button.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The Patients list named itself twice: once in the top bar and again as a large heading right below it.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The top bar already shows each page's name from the navigation, and the Patients page also passed the same name to PageHeading, which required a title.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- The top bar owns the Patients name and is the page's h1, set by surface heading h1 on the nav entry. The list keeps only its note and Add Patient.
- PageHeading title is optional, so every other page stays the same. The patient chart keeps its own h1 because the header claims none on deeper routes.
- The comment trim is a second commit, not an amend, to avoid a force-push.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. PageHeading title is optional, the Patients page and its loading state drop the repeated title, and the nav entry makes the header the h1.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- /patients heading and loading state, and the top bar heading on that page.
- Files: patients page.tsx and loading.tsx, universal/layouts/nav.ts, universal/typography/page-heading.tsx, layouts/__tests__/app-header.test.tsx.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- app-header test file: 5 pass, 0 fail. Biome lint and format clean on the edited files. Comment-only commit 0938afb6f: lint and format only, tests not rerun.
- Local web typecheck was not usable because the worktree lacks @openuidev/react-ui. CI check and validate passed at 0938afb6f.
- No agent browser check. The user viewed /patients on the :3002 side container and supplied the before and after screenshots.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-06T18:37:55.8886633+05:00 — Task claimed.
- 2026-11-06T18:49:23.2694886+05:00 — Before screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-02\SDEV-474-before.png
- 2026-11-06T18:49:27.5717083+05:00 — After screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-02\SDEV-474-after.png
- 2026-11-06T19:06:32.5985374+05:00 — Live check: PR 619 open at 0938afb6f, check and validate green, mergeable, no review yet. The after screenshot is in the PR description. The :3002 side container is stopped.
- 2026-11-06T14:10:10Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
SDEV-474

The Patients list named itself twice: once in the top bar and again as a large heading right below it.

The top bar now owns the name, and is the page's h1. The page keeps the line "Manage patient records" and the Add Patient button, without the repeated title. The loading state matches, so nothing shifts when the list arrives.

After:

![The Patients page after the change](https://github.com/user-attachments/assets/94f0071f-2770-4adf-be8a-6607c1b15c07)

Review notes:
- `PageHeading` takes an optional title. Every other page still passes one and renders as before.
- The patient chart is unchanged. It sits deeper than the list, so the top bar does not claim the h1 there and the chart keeps its own.
- Two header tests cover the list owning its h1 and the chart not.

<!-- codesmith:footer -->
---
<a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1796564560&installation_model_id=432349&pr_number=619&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F619&signature=73d5cb2f2ea84f59e17e3584e96b8927e15704b871a06d57c851659e5918df1a"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark-3x.png" width="190" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/619?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->

<!-- engineering-memory:change-description:end -->
