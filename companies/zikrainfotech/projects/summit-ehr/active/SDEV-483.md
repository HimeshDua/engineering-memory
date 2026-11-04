<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-483",
  "title": "Clean up the patient chart: remove unbuilt sections and keep only what urgent care uses",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "himesh/sdev-483-chart-unbuilt-sections",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-483",
  "claimId": "e353911f-dd69-4dae-b1f7-99e176c41d81",
  "startedAt": "2026-11-03T17:59:35.2716581+05:00",
  "updatedAt": "2026-11-04T16:16:01.5651132+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "SDEV-447/461 stack builds Messages and Portal access in the chart; this task leaves those two alone and removes only Requests and AI pre-visit",
  "changeRequest": null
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
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
