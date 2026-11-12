<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SETTINGS-SPLIT-1",
  "title": "[1/4] Settings split PR 710",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/settings-split-1-chart-sections",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/settings-split-1",
  "claimId": "8b256512-17e7-46d0-9da2-cb34ca09c84b",
  "startedAt": "2026-11-11T23:02:44.2793744+05:00",
  "updatedAt": "2026-11-12T10:19:38Z",
  "completedAt": "2026-11-12T10:19:38Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Split PR 1 of 4 from umbrella SETTINGS-CLINIC-SETUP; disjoint files",
  "changeRequest": {
    "provider": "github",
    "id": "710",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/710",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/settings-split-1-chart-sections",
    "title": "[1/4] Settings: Chart sections load for a platform admin, one panel per chart group",
    "updatedAt": "2026-11-12T10:19:41Z",
    "mergedAt": "2026-11-12T10:19:38Z",
    "closedAt": "2026-11-12T10:19:38Z"
  }
}
engineering-memory:metadata:end -->

# SETTINGS-SPLIT-1: [1/4] Settings split PR 710

## Summary
<!-- engineering-memory:summary:start -->
A platform admin can open Chart sections in any clinic, and the page shows one panel per chart group with quiet tags.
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
- 2026-11-11T23:02:44.2793744+05:00 — Task claimed.
- 2026-11-12T10:19:38Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Video: https://docs.google.com/videos/d/1InMpUtocH1Okodq3EXOnxLnxQ21jOtiNxll8gCJFXoo/play?usp=sharing

Chart sections said "couldn't be loaded" for a platform admin working in a clinic they don't belong to. The API answered 403, because `/v1/clinic-features` used the members-only clinic check. Kiosk, Notifications and Fax use the management check, which lets a verified platform admin in. This PR gives Chart sections the same check, and tidies the page.

## Changes
- API: `/v1/clinic-features` and its sub-routes use `validateManagementClinic`. Who may switch a section is still the route's own clinic-admin check.
- A failed read no longer lists every section as "Not available yet", which was false. It says the page didn't load and offers Try again.
- Each chart group (Clinical, Visits, Records, Intake, Account) is its own panel, like the other Settings pages.
- "Always on" and "Not available yet" are plain grey text where the switch would be, not dotted pills that read as a live status.
- The page note is one short line.

## Review notes
- Start with `apps/api/src/app.ts`: two lines beside the other Settings route checks. The new case in `apps/api/tests/app.test.ts` fails with 403 before the fix.
- Knock-on: open PR #697 lists who can reach each route and records `/v1/clinic-features` as `assigned`. Once this merges, that line becomes `management`.
- The `app.ts` import order and format warnings from Biome were already on dev. I left them, to keep this diff small.

## Screenshot
<img width="900" alt="Chart sections as a platform admin" src="https://github.com/user-attachments/assets/e58cd3fa-cabb-4a78-870b-48dc963fe64f" />

## Split
One of 4 PRs split from the Settings umbrella branch `feat/settings-clinic-setup`. Each is based on `dev` and touches its own files, so they can merge in any order. Merging [1/4] first is best, because it fixes a page that fails today.

<!-- codesmith:footer -->
---
<a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1797011970&installation_model_id=432349&pr_number=710&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F710&signature=f42a0d8707e9c376cf0c9883799ef3d7f9d406c78cd0354884d3351420bf7e0d"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark-3x.png" width="190" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/710?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->

<!-- engineering-memory:change-description:end -->
