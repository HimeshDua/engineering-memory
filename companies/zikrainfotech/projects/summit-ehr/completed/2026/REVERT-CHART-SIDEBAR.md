<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "REVERT-CHART-SIDEBAR",
  "title": "Restore the patient chart's own sidebar rail",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/restore-chart-rail",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/restore-chart-rail",
  "claimId": "b4e44907-dac8-411c-960e-20070cb5ea30",
  "startedAt": "2026-11-06T20:59:09.5732334+05:00",
  "updatedAt": "2026-11-09T11:06:57Z",
  "completedAt": "2026-11-09T11:06:57Z",
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "Undoes only the chart rail part of SDEV-513 after the team chose to keep the chart's own sidebar; those records are finished",
  "changeRequest": {
    "provider": "github",
    "id": "627",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/627",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/restore-chart-rail",
    "title": "fix(chart): bring back the chart's own sidebar rail",
    "updatedAt": "2026-11-09T11:06:59Z",
    "mergedAt": "2026-11-09T11:06:57Z",
    "closedAt": "2026-11-09T11:06:57Z"
  }
}
engineering-memory:metadata:end -->

# REVERT-CHART-SIDEBAR: Restore the patient chart's own sidebar rail

## Summary
<!-- engineering-memory:summary:start -->
Staff see the patient chart's own sidebar rail again, as before the SDEV-513 sidebar merge.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The patient chart's section menu moved into the main app sidebar with SDEV-513 (PR 612), and the chart lost its own rail. That move was not meant for the chart.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
PR 612 merged the chart menu into the app sidebar along with the other navigation changes. The team chose to keep the chart's own sidebar.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Reverse only the chart sidebar parts of PR 612, so later chart changes (paperwork, acting clinic) stay.
- The merged app sidebar, top right quick menu and Settings stay as they are.
- section-nav.tsx stays in the app shell with no page setting it; it can go in a follow-up.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. The chart rail is back with its collapse toggle and remembered folded groups, plus the sections sheet below lg.
2. The chart header measures itself for the rail again; matching tests and design notes are restored.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Patient chart navigation. The app sidebar now starts open, so it sits beside the chart rail on smaller screens.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Local: chart tests 788 pass, lint clean, typecheck clean in chart files.
- User confirmed the rail in the browser on the :3004 branch web.
- CI: validate and check pass on PR 627.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-06T20:59:09.5732334+05:00 — Task claimed.
- 2026-11-06T21:14:02.8435605+05:00 — After screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-02\revert-chart-sidebar-after.png
- 2026-11-06T21:14:06.3645136+05:00 — PR 627 opened against dev, screenshot added at the top of its description. Checked locally: chart tests 788 pass, lint clean, typecheck clean in chart files; branch web served on :3004, user confirmed the rail in browser.
- 2026-11-06T22:21:10.1959829+05:00 — Reviewer expected to review this PR in the week of 2026-11-09.
- 2026-11-09T11:06:57Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
![The patient chart with its own sidebar rail](https://github.com/user-attachments/assets/9c341ecb-e900-4402-afe3-3426a3a3c560)

The patient chart's section menu moved into the main app sidebar with SDEV-513 (#612). That change was not meant for the chart. This brings the chart's own rail back, as it was before #612.

What comes back: the chart rail with its collapse toggle and remembered folded groups, the sections sheet below lg, the chart header measuring itself for the rail, and the matching tests and design notes.

What stays: the merged app sidebar, the top-right quick menu and Settings are unchanged.

Review notes:
- Done by reversing only the chart-sidebar parts of #612, so later chart changes (paperwork, acting clinic) are kept.
- The app sidebar now starts open, so it sits beside the chart rail on smaller screens.
- section-nav.tsx stays in the app shell with no page setting it. It can be removed in a follow-up.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

<!-- codesmith:footer -->
---
<a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1796573091&installation_model_id=432349&pr_number=627&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F627&signature=430a0a77e4873a9b7d36695d9c469bb13cc9fa6be01370418967a475664f0f06"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark-3x.png" width="190" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/627?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->

<!-- engineering-memory:change-description:end -->
