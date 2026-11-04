<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-483",
  "title": "Clean up the patient chart: remove unbuilt sections and keep only what urgent care uses",
  "status": "change_open",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "himesh/sdev-483-chart-unbuilt-sections",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-483",
  "claimId": "e353911f-dd69-4dae-b1f7-99e176c41d81",
  "startedAt": "2026-11-03T17:59:35.2716581+05:00",
  "updatedAt": "2026-11-04T16:39:17.4717695+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "SDEV-447/461 stack builds Messages and Portal access in the chart; this task leaves those two alone and removes only Requests and AI pre-visit",
  "changeRequest": {
    "provider": "github",
    "id": "586",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/586",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "himesh/sdev-483-chart-unbuilt-sections",
    "title": "SDEV-483: remove AI pre-visit, Flow sheets, Treatment plans and the Care checklist from the chart",
    "updatedAt": "2026-11-04T11:39:03Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# SDEV-483: Clean up the patient chart: remove unbuilt sections and keep only what urgent care uses

## Summary
<!-- engineering-memory:summary:start -->
Staff no longer see five chart sections that quick care does not use: Requests, AI pre-visit, Flow sheets, Treatment plans and Care checklist (also gone from the Overview and rail counts).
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
- 2026-11-03T17:59:35.2716581+05:00 — Task claimed.
- 2026-11-03T18:01:11.8114881+05:00 — Removed Requests and AI pre-visit from the chart module list and its test (commit b4de2eb3b on himesh/sdev-483-chart-unbuilt-sections). Left Messages and Portal access: the SDEV-447/461 stack builds them. Built sections untouched; Blueprint keep-list not readable, trim deferred.
- 2026-11-03T18:01:15.1620316+05:00 — Checks: bun test on chart-modules, chart-module-panel, chart-unavailable (19 pass); apps/web tsc --noEmit clean; biome clean on edited code. No push or PR yet.
- 2026-11-03T18:16:16.9079850+05:00 — Browser check on a stack built from this branch (clinic admin): 7 of 7 assertions pass, 22 rail sections, Requests and AI pre-visit gone, their ?module= URLs fall back to Overview. 26 s cursor clip in .tmp/sdev-483/ of the worktree. Not pushed.
- 2026-11-03T18:16:19.4047638+05:00 — Codex review (gpt-6.1-sol) found 2 real misses, fixed and amended into a729c3d6a: tests/e2e/chart-access.spec.ts and docs/roles-and-administration.md still named the removed sections.
- 2026-11-03T21:10:33.9446867+05:00 — Second commit 130305921 removes Flow sheets, Treatment plans, Care checklist (web only; core and API policies untouched; visit page care gaps kept, dead Open link dropped). 25 files. Checks: tsc clean, 133 targeted unit tests pass, browser 14/14 on rebuilt stack. Codex review found 1 real leftover (screening write helpers), fixed. Not pushed.
- 2026-11-04T16:16:01.5651132+05:00 — Task resumed.
- 2026-11-04T16:39:17.4717695+05:00 — PR 586 opened against dev: AI pre-visit, Flow sheets, Treatment plans and Care checklist removed; Requests kept for the Tasks PR.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Trims the patient chart to what quick care uses. Four sections leave the rail, so a clinic admin goes from 24 sections to 20.

**What goes**
- AI pre-visit. It only showed "Not available yet". The pre-visit brief lives on the visit page, and the call this section described does not exist.
- Flow sheets. The readings are all in Vitals. The full-size trend chart goes, and Vitals keeps its small trend lines.
- Treatment plans. Long-term care, which quick care does not need yet. Staff can no longer add or read a plan from the chart.
- Care checklist. Routine screening follow-up is long-term care too. Its Overview card and rail count go, and so does recording a screening from the chart.

**What stays**
- Care gaps on the visit page. They still read the checklist rules, so only their link to the removed section goes.
- The treatment-plan policy rules and the care-plan change in `packages/core` and the API. This PR only removes the screen.
- Requests. The chart's Tasks section is being built in that slot.
- Messages and Portal access, which the SDEV-447 stack builds.
- Notes, Visit summaries and History, which are built and used.

**Review order**
1. `_lib/chart-modules.ts` is the rail.
2. `page.tsx`, `chart-overview.tsx` and `pending-work.ts` are the wiring.
3. `visit-workspace.tsx` is the one change outside the chart.
4. The rest is deleted components and tests, and docs.

**Merge note**
This conflicts with the open Tasks, visit brief and roles PRs. The conflicts are in `page.tsx`, `chart-modules.ts`, `chart-modules.test.ts` and three e2e specs deleted here, and they look small. Whichever merges second resolves them.

<!-- codesmith:footer -->
---
<a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1796384343&installation_model_id=432349&pr_number=586&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F586&signature=0c794cd01f2bffae728c2af076d7d7a20ed5ac200945939a982956e9666e3a89"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark-3x.png" width="190" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/586?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
