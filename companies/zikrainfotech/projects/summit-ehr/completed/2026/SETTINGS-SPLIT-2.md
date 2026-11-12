<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SETTINGS-SPLIT-2",
  "title": "[2/4] Settings split PR 711",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/settings-split-2-settings-shell-account",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/settings-split-2",
  "claimId": "b2e3a60d-36bb-42c5-bf7e-cb77cfb70dd3",
  "startedAt": "2026-11-11T23:03:07.9301610+05:00",
  "updatedAt": "2026-11-12T11:45:08Z",
  "completedAt": "2026-11-12T11:45:08Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Split PR 2 of 4 from umbrella SETTINGS-CLINIC-SETUP; disjoint files",
  "changeRequest": {
    "provider": "github",
    "id": "711",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/711",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/settings-split-2-settings-shell-account",
    "title": "[2/4] Settings: sidebar Settings list, setup card and Your account sign in",
    "updatedAt": "2026-11-12T11:45:11Z",
    "mergedAt": "2026-11-12T11:45:08Z",
    "closedAt": "2026-11-12T11:45:09Z"
  }
}
engineering-memory:metadata:end -->

# SETTINGS-SPLIT-2: [2/4] Settings split PR 711

## Summary
<!-- engineering-memory:summary:start -->
The Settings list in the main menu marks where you are, a setup card shows clinic setup progress, and two-step sign in runs in a dialog.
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
- 2026-11-11T23:03:07.9301610+05:00 — Task claimed.
- 2026-11-12T11:45:08Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Video: https://docs.google.com/videos/d/1InMpUtocH1Okodq3EXOnxLnxQ21jOtiNxll8gCJFXoo/play?usp=sharing

The main menu's Settings list now marks the group you are in, and clinics that aren't set up see their progress from any page. On Your account, two-step sign in moves into a focused dialog.

## Changes
- Sidebar: the Settings list under the main menu fills the current group. The rest of the sidebar keeps dev's look, with no brand-coloured icons and no bar.
- Setup card under the main menu for people who manage the clinic: a small climb with one mark per step, and "Complete setup" (hidden on Get started itself).
- Get started keeps a brand icon in the Settings menu until setup is done.
- Your account: the Sign in section sits above the Save bar, and Save submits the form through `form=`, so the bar can sit outside it.
- Two-step sign in: setup, turning it off, and adding or removing email codes each open a dialog. Setup shows the QR code beside two numbered steps, and the setup key appears only when asked for.

## Review notes
- `SettingsActionBar` gains an optional `form` prop. Only Your account uses it.
- The setup card shows only to roles that can manage the clinic (`hasSetupPage`), and it is covered by `settings-nav.test.ts` and `setup-card.test.tsx`.
- `two-step-setup.tsx` (the sign-in flow) is unchanged. Only the Settings dialog changed.

## Screenshots
<img width="900" alt="Sidebar Settings list and setup card" src="https://github.com/user-attachments/assets/ff82b02f-c503-41ab-8456-1dbea9542e6b" />
<img width="900" alt="Get started" src="https://github.com/user-attachments/assets/35827047-a6d8-49cf-a917-28f8b4d87075" />
<img width="900" alt="Your account with Sign in above Save" src="https://github.com/user-attachments/assets/f6d42a21-ec46-4ca2-88b5-4396b0a6a5bb" />
<img width="900" alt="Two-step sign in setup dialog" src="https://github.com/user-attachments/assets/d969d902-a632-45c9-b053-52da8da9eb40" />

## Split
One of 4 PRs split from the Settings umbrella branch `feat/settings-clinic-setup`. Each is based on `dev` and touches its own files, so they can merge in any order. Merging [1/4] first is best, because it fixes a page that fails today.

<!-- codesmith:footer -->
---
<a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1797011973&installation_model_id=432349&pr_number=711&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F711&signature=9bec7e4ceecf9bb0621254ef42a34aa1be56a673e4dcd44e7e08bb5c9536855d"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark-3x.png" width="190" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/711?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->

<!-- engineering-memory:change-description:end -->
