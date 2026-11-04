<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-483",
  "title": "Clean up the patient chart: remove unbuilt sections and keep only what urgent care uses",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "himesh/sdev-483-chart-unbuilt-sections",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-483",
  "claimId": "e353911f-dd69-4dae-b1f7-99e176c41d81",
  "startedAt": "2026-11-03T17:59:35.2716581+05:00",
  "updatedAt": "2026-11-04T13:51:15Z",
  "completedAt": "2026-11-04T13:51:15Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "SDEV-447/461 stack builds Messages and Portal access in the chart; this task leaves those two alone and removes only Requests and AI pre-visit",
  "changeRequest": {
    "provider": "github",
    "id": "586",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/586",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "himesh/sdev-483-chart-unbuilt-sections",
    "title": "SDEV-483: remove the AI pre-visit stub from the patient chart",
    "updatedAt": "2026-11-04T13:51:18Z",
    "mergedAt": "2026-11-04T13:51:15Z",
    "closedAt": "2026-11-04T13:51:16Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-483: Clean up the patient chart: remove unbuilt sections and keep only what urgent care uses

## Summary
<!-- engineering-memory:summary:start -->
The AI pre-visit stub is gone from the patient chart; Flow sheets, Treatment plans, Care checklist and Requests stay.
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
- Reversed: Flow sheets, Treatment plans and Care checklist stay with all their code, because finished visits feed Flow sheets and the Care checklist. Only the AI pre-visit stub is removed.
- Requests stays for the Tasks section in PR 568. Messages and Portal access get fixed by merging the SDEV-447 stack (PRs 525 to 530), with no code copied into this PR.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Net PR 586 change: chart-modules.ts, chart-modules.test.ts, tests/e2e/chart-access.spec.ts, docs/roles-and-administration.md (+2, -13).
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Final head e6c8e9545: tsc on apps/web passed; 60 tests passed in chart-modules, chart-layout, refused-reads; Biome clean on chart-modules.ts and chart-access.spec.ts; e2e not run.
- Browser: rail 24 sections on :3000 and 23 on :3002 at the PR code, AI pre-visit gone, Flow sheets and Requests present. Test merges with PRs 568, 578, 579, 585 had no conflicts.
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
- 2026-11-04T16:56:42.8200528+05:00 — PR 586 cut down to the AI pre-visit stub only: finished visits feed Flow sheets and the Care checklist, so those sections and all their code were restored.
- 2026-11-04T17:30:04.4043525+05:00 — Before screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-02\SDEV-483-before.png
- 2026-11-04T17:30:10.1685743+05:00 — After screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-02\SDEV-483-after.png
- 2026-11-04T17:37:23.5961550+05:00 — Handoff: PR 586 waits for review and a squash merge; it has two commits. Side container on :3002 stopped. Follow-ups: Paperwork 503 for one seeded patient (Assigned packet changed), and a possible post-visit treatment plan suggestion ticket.
- 2026-11-04T13:51:15Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Removes the AI pre-visit section from the patient chart rail. A clinic admin goes from 24 sections to 23.

It only ever showed "Not available yet". The pre-visit brief lives on the visit page, and the pre-visit call this section described does not exist.

Flow sheets, Treatment plans and the Care checklist stay, with all their code. An earlier commit on this branch removed them, and the second commit brings them back: finished visits feed Flow sheets and the Care checklist, and Treatment plans works today. Requests stays because the chart's Tasks section is being built in that slot.

The net change is the rail entry in `chart-modules.ts`, its test expectations, one e2e list and one docs row.


**Before and after**

The chart rail on a seeded patient. AI pre-visit sat under Intake, and now only Paperwork does.

| Before | After |
| --- | --- |
| ![Before](https://github.com/user-attachments/assets/28611958-099b-4cee-99ca-cddd9dd1b5f0) | ![After](https://github.com/user-attachments/assets/fdf62697-35f4-4379-8994-b725d3f933e6) |

<!-- engineering-memory:change-description:end -->
