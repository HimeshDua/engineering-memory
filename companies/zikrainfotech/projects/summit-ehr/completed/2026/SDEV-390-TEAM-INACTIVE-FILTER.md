<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-390-TEAM-INACTIVE-FILTER",
  "title": "SDEV-390 team page inactive members filter",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-390-team-inactive-filter",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-390-team-inactive-filter",
  "claimId": "21e68a68-b667-4184-ad6f-b8fec2ca79b1",
  "startedAt": "2026-10-16T18:21:10.0258910+05:00",
  "updatedAt": "2026-10-19T11:31:50Z",
  "completedAt": "2026-10-19T11:31:50Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Only historical, merged tasks touch the team page; this adds an inactive-members filter",
  "changeRequest": {
    "provider": "github",
    "id": "361",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/361",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/sdev-390-team-inactive-filter",
    "title": "feat(web): filter the team list between active and inactive members",
    "updatedAt": "2026-10-19T11:31:53Z",
    "mergedAt": "2026-10-19T11:31:50Z",
    "closedAt": "2026-10-19T11:31:50Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-390-TEAM-INACTIVE-FILTER: SDEV-390 team page inactive members filter

## Summary
<!-- engineering-memory:summary:start -->
Team page gets an icon toggle beside Invite member that switches between active and inactive members.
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
- Typecheck web, root biome lint on team dirs, 28 team tests (incl. 2 DOM) pass after review fixes
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-16T18:21:10.0258910+05:00 — Task claimed.
- 2026-10-16T18:25:09.3905360+05:00 — Filter toggle committed on feat/sdev-390-team-inactive-filter; typecheck, root lint and 13 targeted tests pass. Remove action and footprint checks are the next PR.
- 2026-10-16T18:34:58.1019390+05:00 — Self-review fixes: toggle matches Invite height, shows only when an inactive member exists, inactive rows drop the repeated chip and the caption names the list. Tests, typecheck and lint pass. Browser check pending; user asked not to run containers for now.
- 2026-10-16T20:02:07.6685961+05:00 — Audit fixes: self and last-admin rows hide Deactivate and block losing the admin role with a reason; platform-admin rows have no edit; toggle shows a count, a blue on-state and keeps ?view=inactive; filter resets after the last reactivation and after an invite; toasts say reactivated and offer View inactive; dialog names the person. Team tests, typecheck, lint pass; headless Chromium run as Clinic Admin confirmed the flow.
- 2026-10-16T21:10:53.7395506+05:00 — After screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-10-12\sdev-390-team-inactive-filter-after.png
- 2026-10-16T21:10:57.4089817+05:00 — After screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-10-12\sdev-390-team-inactive-filter-after-2.png
- 2026-10-16T21:15:00.7043056+05:00 — Deactivate and role-change confirm now opens inside the member dialog instead of a second dialog on top; only the pressed button shows a busy label (28054541e). Visits-ahead count verified working (API returns 1 for Hashir); the generic note only shows before it loads.
- 2026-10-16T21:15:07.8268735+05:00 — Needs review: subagent review of the branch running; branch not pushed yet, no PR.
- 2026-10-16T21:22:10.2077838+05:00 — Opus subagent review found 6 real issues (wrong toast on inactive saves, focus loss, platform admin counted as peer admin, missing last-admin role note); all fixed in 31f806d54 with tests
- 2026-10-16T21:25:19.2798190+05:00 — Squashed to c5a36b035 (backup branch backup/sdev-390-team-inactive-filter-5commits), pushed, PR #361 opened against dev
- 2026-10-19T14:58:50.2235101+05:00 — CI ui-policy failed on primary text in the pressed toggle; switched to info colours, squashed onto latest dev as b87d39d59 and force-pushed with lease
- 2026-10-19T16:22:06.9441489+05:00 — Needs review: PR #361 at b87d39d59 is on latest dev with CI green (check, validate); waiting for a reviewer to be assigned. Next: PR 2, Remove with visit and session checks.
- 2026-10-19T11:31:50Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
<!-- summit-pr-video:98f973bde87fb2157e789cbadc50c0c6ed156c459fc63cb9c302ddacad98e204:start -->
### PR acceptance review
PR head: b87d39d593c05a580373ba53b4060d7d2c526db2
Result: **PASSED** · 2 selected scenarios · 37.4 seconds
Scope: web-only; shared local backend
<!-- Review SHA256: 08a84bd09ec26c5d872b73a4f22aaa648292d589164ffd3de35828835b1ff201 -->

https://github.com/user-attachments/assets/6d8c8a22-7368-4d03-af5f-b7d53de1db84
<!-- summit-pr-video:98f973bde87fb2157e789cbadc50c0c6ed156c459fc63cb9c302ddacad98e204:end -->

## Summary
SDEV-390, part 1 of 2. Admins can now see inactive team members on their own, and the member dialog says up front what it cannot change. Part 2 (Remove, with checks for visits and sessions) follows in its own PR.

## Changes
- **Inactive filter**: an icon toggle beside "Invite member" shows only inactive members, with a count. It appears only while someone is inactive. The view is kept in the URL as `?view=inactive`.
- **Auto reset**: when the last inactive member is reactivated, the list returns to all members and the toggle hides.
- **Clear limits**: the dialog hides Deactivate and says why for your own account, the clinic's only admin, and shared members. Removing the last admin's role turns Save off with a note. Platform admin rows offer no edit.
- **One dialog**: the deactivate and leave-schedule questions replace the form inside the same dialog, with the visits left behind, instead of a second dialog on top.
- **Feedback and focus**: toasts say "deactivated", "reactivated" or "updated", and a deactivation offers "View inactive". Focus goes back to the toggle, Invite, or the button that opened a question.

The API guards (no self-deactivation, keep one active admin, platform admins refused) are unchanged. The UI now matches them before a request is sent.

## Checks
- Web typecheck, root Biome lint on the team folders.
- 28 team tests, including 2 DOM tests for the filter reset, URL, in-place confirm and focus.
- Browser check on the local stack during development.

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/361?autoLogin=true&ref=codesmith_pr_footer"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v3.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1794759895&installation_model_id=432349&pr_number=361&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F361&signature=e55ba95544e5a45038c63de43cc2d5983e95453bc1721fd1f8a6be1d75ae35ed"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
