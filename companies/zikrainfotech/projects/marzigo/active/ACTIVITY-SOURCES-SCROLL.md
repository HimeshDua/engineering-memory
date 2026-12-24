<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "ACTIVITY-SOURCES-SCROLL",
  "title": "Activity: scroll the AI app list, drop the Connected accounts border",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/activity-sources-scroll",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/activity-sources-scroll",
  "claimId": "a8dee5ad-a2c4-4b79-9382-bc77277b84bf",
  "startedAt": "2026-12-24T17:57:35.4947738+05:00",
  "updatedAt": "2026-12-24T13:00:42Z",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "",
  "changeRequest": {
    "provider": "github",
    "id": "872",
    "url": "https://github.com/marzigo/marzigo/pull/872",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "fix/activity-sources-scroll",
    "title": "Activity: scroll a long list of AI apps, drop the box around Connected accounts",
    "updatedAt": "2026-12-24T13:00:42Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# ACTIVITY-SOURCES-SCROLL: Activity: scroll the AI app list, drop the Connected accounts border

## Summary
<!-- engineering-memory:summary:start -->
A long list of AI apps on Activity now scrolls inside its panel, and Connected accounts no longer has a box around it.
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
- None performed yet.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-24T17:57:35.4947738+05:00 — Task claimed.
- 2026-12-24T17:57:37.9262899+05:00 — Unplanned: not tied to a project goal
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

- **Where the work was asked:** a long list of AI apps now scrolls inside its panel. About four and a half rows show, and a soft fade marks each side that has more. The card no longer grows and leaves empty space under the chart. An app picked from the address scrolls into the list's view.
- **Connected accounts:** the box around it is gone, in the legend and in the chart's tooltip. The outline was meant for the bar part and the color square, but the row holding the square used the same class. "Other charges" and "Working or no answer" had the same fault and are fixed too.

## How to test

1. Open Activity for a business with five or more AI apps in the range.
2. Scroll the list on the right, and pick the last app.
3. Hover a day with connected account spend. No box shows around that row, there or in the legend.

A new e2e test in `tests/activity/polish.e2e.ts` covers the scrolling list and picking its last app.

## Checks

Typecheck (web and tests) and Biome on the edited files pass locally. Vitest and e2e run in CI. Not checked in a browser yet, so there are no screenshots.

## Follow-ups

None.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1800709146&installation_model_id=444514&pr_number=872&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F872&variant=prove_it_works&signature=a29ee29218bc050048cd6a8f7b89b1bc27d3f9f0b0bfb7ee3c4fca265a129fdf"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/872?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
