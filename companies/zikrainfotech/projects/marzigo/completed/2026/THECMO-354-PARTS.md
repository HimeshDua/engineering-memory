<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-354-PARTS",
  "title": "Med spa page and AI app connections: results after the merge, and what the release waits for",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "docs/thecmo-354-parts-record",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-354-parts-record",
  "claimId": "12828e9f-06e7-44b0-91e4-6b8d9be6460a",
  "startedAt": "2026-12-29T23:24:35.6263759+05:00",
  "updatedAt": "2026-12-29T23:24:56.3943866+05:00",
  "completedAt": "2026-12-29T23:24:56.3943866+05:00",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up to THECMO-354 and THECMO-364 part 1, whose records locked at the merge. No code changes here.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-354-PARTS: Med spa page and AI app connections: results after the merge, and what the release waits for

## Summary
<!-- engineering-memory:summary:start -->
The new med spa page and longer AI app connections are on staging. Customers get both only with the next release.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The THECMO-354 and THECMO-364 records locked when PRs 921 and 922 merged, before the staging results and the last release conditions were written.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Himesh: a ticket moves to Done in Project OS when all of its pull requests are merged. So THECMO-354 is Done, while THECMO-364 and THECMO-366 stay In Progress until their part 2 merges.
- PR 883 (Terms and Privacy) is merged too, so the wait for the Privacy page named in THECMO-353-PARTS is over. Still owed there: the email to current users before the release.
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
- GitHub: PR 921 merged 2026-12-29 18:10 UTC (ce73bd6fe) and PR 922 at 18:11 UTC (1524ad9ee). The main branch runs after both merges, staging deploy included, ended green.
- The building session saw the new headline, the comparison and the phone email link on staging, and the call button hidden.
- Not checked: a full sign-up from a tagged ad link, and the emailed link inside the Facebook or Instagram app on a real phone.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-29T23:24:35.6263759+05:00 — Task claimed.
- 2026-12-29T23:24:37.0393818+05:00 — Serves goal G1: Improve the landing page
- 2026-12-29T23:24:50.3957045+05:00 — Before the release of the med spa page: headline yes from Ansar and Sami, a look by Himesh, Ameen and Eman, the first ads from Eman, and one tagged test sign-up on staging that shows its source on the Team dashboard.
- 2026-12-29T23:24:51.8836170+05:00 — The call button needs one more small pull request once Sami gives the booking page, who takes the call and what it covers.
- 2026-12-29T23:24:53.2692356+05:00 — Before the release of PR 922: Himesh and Sami accept that a stolen sign-in has no last day while someone keeps renewing it.
- 2026-12-29T23:24:54.6464229+05:00 — THECMO-364 part 2 (last used date and emails) has its own record, THECMO-364-PART-2.
- 2026-12-29T23:24:56.3943866+05:00 — Task closed as completed: After-merge results recorded. The open points are release conditions.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
