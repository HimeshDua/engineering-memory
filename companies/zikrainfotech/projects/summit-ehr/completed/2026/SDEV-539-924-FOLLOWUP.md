<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-539-924-FOLLOWUP",
  "title": "Get started and the sidebar card read again together",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-539-924-get-started-refresh",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-539-924b",
  "claimId": "b211b188-d4c6-4a75-b2be-a1cfe6e96fe9",
  "startedAt": "2026-11-19T16:20:17.3130867+05:00",
  "updatedAt": "2026-11-19T12:32:39Z",
  "completedAt": "2026-11-19T12:32:39Z",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up to merged PR 953 for Astra review findings; SDEV-539-924 is closed on merge.",
  "changeRequest": {
    "provider": "github",
    "id": "959",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/959",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/sdev-539-924-get-started-refresh",
    "title": "SDEV-539: Read Get started again with the sidebar setup card",
    "updatedAt": "2026-11-19T12:32:41Z",
    "mergedAt": "2026-11-19T12:32:39Z",
    "closedAt": "2026-11-19T12:32:39Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-539-924-FOLLOWUP: Get started and the sidebar card read again together

## Summary
<!-- engineering-memory:summary:start -->
Get started and the sidebar setup card now update together when you return to the tab, and the card no longer blanks while a failed read retries.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Astra xhigh review of merged PR 953 found the page and card disagree after focus, and a retrying read blanks the card.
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
1. 1. GetStartedPage uses useFreshSetupData; useSetupData returns the last whole answer for any reload, not only a mixed one.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Two new tests failed first, then 42 targeted tests pass with --isolate; biome clean; tsc 0.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-19T16:20:17.3130867+05:00 — Task claimed.
- 2026-11-19T16:28:54.0038738+05:00 — PR 959 open against dev.
- 2026-11-19T12:32:39Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Get started and the sidebar setup card now update together when you come back to the tab. The card also no longer goes blank while a read that failed earlier tries again. Both come from an Astra review of #953, which merged before the review ran.

## Issue

Refs #924. Follow-up to #953. This merges into `dev`, so the issue needs to be closed by hand after merge.

## Why it happened

- **Page and card disagreed.** #953 made the sidebar card read the checklist again on a return to the tab. Get started did not. After a save in another tab, the card moved to 6 of 7 while the page beside it still showed "Add phone".
- **Card went blank on a retry.** #953 kept the last whole answer while a reload mixed new and old reads. A read that failed before, like the portal, holds no answer while it tries again, so that case was missed. The card disappeared for the whole retry, then came back.

## What changed

- **Get started.** Uses `useFreshSetupData`, the same hook as the card, so both read again on a return to the tab and after a clinic save.
- **`useSetupData`.** While any reload runs, the last whole answer stands in, whether the reads hold a mix or nothing yet. The finished flag still waits for every read, as before.

## Review order

1. `apps/web/src/components/settings/get-started/use-setup-data.ts`: the `data` line.
2. `apps/web/src/components/settings/get-started/get-started-page.tsx`: the hook swap.
3. `setup-landing.test.tsx`. The test commit comes first and fails on `dev`.

## Notes

- On Get started, the page and the card each read the checklist on a return to the tab. Sharing one read would need a shared cache, which is a bigger change than this needs.
- No screenshots: nothing new is drawn. The page and card now show the same count, as in #953's screenshot.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/enable-autofix?expires=1797679540&installation_model_id=432349&pr_number=959&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F959&signature=c3f1e14303d4b39217606a2fb75b64b4e19fb41d44ad46825080ffa5140e8eff"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark-3x.png" width="190" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/959?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
