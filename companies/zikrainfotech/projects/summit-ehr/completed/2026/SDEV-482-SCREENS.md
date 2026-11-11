<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-482-SCREENS",
  "title": "Summit admin console screens: menu, Dashboard, Clinics and clinic page",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-482-admin-fe-1-shell",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-482-fe-shell",
  "claimId": "2a11171f-6114-4517-903f-d7706f6c7dde",
  "startedAt": "2026-11-06T21:23:06.2016715+05:00",
  "updatedAt": "2026-11-09T12:52:22Z",
  "completedAt": "2026-11-09T12:52:22Z",
  "fixCount": 6,
  "relatedTaskIds": [],
  "overlapDecision": "Continues SDEV-482, which closed itself when backend PR 599 merged; PRs 620 to 623 are still open and need a live record",
  "changeRequest": {
    "provider": "github",
    "id": "623",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/623",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/sdev-482-admin-fe-4-detail",
    "title": "[4/4] SDEV-482: clinic detail page",
    "updatedAt": "2026-11-09T12:52:24Z",
    "mergedAt": "2026-11-09T12:52:22Z",
    "closedAt": "2026-11-09T12:52:22Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-482-SCREENS: Summit admin console screens: menu, Dashboard, Clinics and clinic page

## Summary
<!-- engineering-memory:summary:start -->
Summit admins get their own console with a separate menu, a Dashboard, a Clinics list and a page for each clinic; the screens are in review as PRs 620 to 623.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
A Summit admin shares the clinic app's menu and gets one Organizations page, so they cannot see which clinics are live, stuck in setup or quiet, or open one clinic to see how it runs.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
No root cause: this is new work. SDEV-482 closed itself at 19:46 on 6 Nov when its linked backend PR 599 merged, so this record carries the four screen PRs.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Split the screens by page: 620 shell and shared code, 621 Dashboard, 622 Clinics list with create and edit, 623 clinic page. Each PR sits on the one before it.
- The screens ship after the backend, with no backend in these PRs. The backend PRs 589 to 599 all merged on 6 Nov.
- This record links PR 623, the last in the stack, so a merge of PR 620 does not close it early.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Separate console menu with Dashboard, Clinics and Recent clinics; the clinic picker offers Sign in to clinic and Exit to Summit admin (PR 620).
2. Dashboard with overview panels, usage table, Needs attention, visits and service health (PR 621).
3. Clinics table with status, setup and 30 day visits, plus one-step create and full edit dialogs (PR 622).
4. Clinic page with Overview, Services, Staff, Setup and Activity (PR 623).
5. All 7 Astra review findings fixed and pushed to their PRs, including the ZIP lookup timezone overwrite and clinic chart dates.
6. Dedupe pass on all four PRs: 49 files, 746 fewer lines net. Added lines against dev went from 9,869 to 9,122.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Summit admin navigation, /admin Dashboard, the Clinics list and the clinic page. Clinic users no longer see admin links in their menu.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- CI: PRs 620 to 623 passed validate and check on their pushed heads on 6 Nov.
- Astra xhigh review of the stack: 7 medium findings, each checked against code, then fixed and pushed.
- Not done: nobody has reviewed PRs 620 to 623 yet. The dedupe commits below have not been through CI.
- CI after the dedupe: PRs 620 to 623 passed validate and check on heads 04189238c, 00938f5fe, 9533cdc82 and 054f32dc8 on 6 Nov. This replaces the earlier line saying the dedupe commits had not been through CI.
- Before the push, each branch passed typecheck, lint and biome check. Tests passed 167, 194, 234 and 258, with 0 failed.
- Astra xhigh review of the dedupe pass found nothing. It read the code only and did not run it.
- Not done: Dashboard charts have not been rechecked in light and dark since the last chart colour cut.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-06T21:23:06.2016715+05:00 — Task claimed.
- 2026-11-06T21:24:08.1456354+05:00 — Change-request branch mismatch accepted: Stack of PRs 620 to 623: the record tracks the last PR so it stays open until the whole stack merges
- 2026-11-06T21:25:43.9519546+05:00 — Continues SDEV-482. Its closed record still says the backend is in review and 7 findings are open; both are out of date. All 11 backend PRs merged by 19:46 on 6 Nov, and the findings were fixed at 20:11.
- 2026-11-06T21:25:49.5245255+05:00 — Dedupe in progress, local only at 21:30: Astra cut about 111 lines from PRs 622 and 623 and Opus cut 543 lines from the shell and Dashboard code. Local branches are 1 to 7 commits ahead of origin; the port was paused for demo mode and nothing is pushed.
- 2026-11-06T21:25:55.1455841+05:00 — PR 621 has no Dashboard screenshot yet. PRs 620, 622 and 623 reuse PR 574 shots with first admin names hidden.
- 2026-11-06T21:25:59.8490545+05:00 — Demo mode serves the admin branch on :3000 from .worktrees/sdev-482-demo. The screens live in worktrees sdev-482-fe and sdev-482-fe1, not the worktree path in this record.
- 2026-11-06T21:26:04.5591275+05:00 — Artifacts: Admin Console Backend Comic https://claude.ai/artifact/9cWXjNt2h2HUvVqjfPvCpD (public); prototypes are linked in closed record SDEV-482.
- 2026-11-06T22:08:48.1749738+05:00 — Ready for review: PRs 620 to 623 are pushed, green and merge clean, and the dedupe is on all four. Nobody has reviewed them yet. Status stays change_open, the engine status for an open PR waiting on review; needs_review only means a PR closed without merge.
- 2026-11-06T22:08:50.6489309+05:00 — Validate on PR 621 hit the 20 minute limit once, stalled in a scripts/pr-video test this stack does not touch. A second run on the same commit passed, and so did the rerun.
- 2026-11-06T22:08:53.1903949+05:00 — Demo mode is off. :3000 now runs next dev from .worktrees/sdev-482-demo at 39c425933, which does not have the dedupe. Agent runtime, Medplum app and LiveKit are still stopped.
- 2026-11-06T22:09:14.3011492+05:00 — After screenshots: C:\Users\User\Pictures\demo-shots\week-of-2026-11-02\SDEV-482-clinics-after.png, SDEV-482-overview-after.png, SDEV-482-activity-after.png and SDEV-482-edit-details-after.png. They predate the dedupe.
- 2026-11-06T22:09:45.7144838+05:00 — Review is planned for the week of 9 Nov 2026. PRs 620 to 623 wait for the reviewer until then.
- 2026-11-09T12:52:22Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Part 4 of 4 of the Summit admin console frontend. No backend is in this PR.

Before, a Summit admin could not open a clinic and see how it runs. This PR adds a page for each clinic, so support starts from one place: how it's used, which services work, who is on staff, how far setup got, and what changed.

## What changes

- **Header card.** The clinic's status, place and start date, with Sign in to clinic and Edit beside them.
- **Overview.** Visits, waits, bookings, intake packets and service traffic, compared with last week and with all of Summit.
- **Services.** Each service the clinic uses, and whether it's working.
- **Staff.** Who is on the team, their last sign-in and any pending invite.
- **Setup.** What's finished and what's next.
- **Activity.** The latest 50 changes, by day, with repeats grouped and filters by area.

## Screenshots

**Overview**

![Clinic overview with totals, visits, waits, bookings, intake and services](https://github.com/user-attachments/assets/c2629019-fc64-46d2-b2ca-db70e13c221d)

**Activity**

![Clinic Activity tab listing changes by day in one column](https://github.com/user-attachments/assets/69c96f22-3817-4f1b-bbde-1ae87235cf16)

## Review order

1. `organizations/[id]/page.tsx` and `clinic-card.tsx`.
2. `overview-tab.tsx`, then `setup-tab.tsx`.
3. `services-tab.tsx`, the largest tab.
4. `staff-tab.tsx` and `activity-tab.tsx`.

## Review notes

- It reuses `dashboard-panels` and `service-health` from part 2, and the edit dialog and actions menu from part 3, which is why it comes last.
- It replaces the redirect from part 2 with the real page. `use-setup-data.ts` gains `portalFailed`, and nothing else outside the clinic page changes.
- A failed refresh shows the failure and a retry, not the last figures. A failed portal read shows as unread, not Off.
- An archived clinic isn't in the overview, so it says figures aren't available rather than "No visits yet".
- Tests cover the page model, the Overview and Setup tabs, and how Services loads.

## The four parts

| Part | PR | What it adds |
|---|---|---|
| 1 of 4 | #620 | Console menu, clinic picker, shared code |
| 2 of 4 | #621 | Dashboard |
| 3 of 4 | #622 | Clinics list, create and edit |
| 4 of 4 | #623 | Clinic detail page |

## Stack and merge order

Needs [3/4], and this PR's base is that branch. Retarget to `dev` once it merges. This is the last part, so it can use your usual merge method.

<!-- engineering-memory:change-description:end -->
