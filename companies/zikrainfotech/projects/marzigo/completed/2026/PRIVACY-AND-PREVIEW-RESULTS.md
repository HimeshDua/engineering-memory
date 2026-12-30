<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "PRIVACY-AND-PREVIEW-RESULTS",
  "title": "PRs 883, 897, 898 and 923: results after the merge, and what the release waits for",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "docs/privacy-preview-results-record",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/privacy-preview-results-record",
  "claimId": "98619f78-ba53-4c71-b26a-e4899366c0db",
  "startedAt": "2026-12-30T15:57:28.3463555+05:00",
  "updatedAt": "2026-12-30T15:58:02.7444965+05:00",
  "completedAt": "2026-12-30T15:58:02.7444965+05:00",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up to ENDED-JOB-ARGUMENTS, APPROVAL-PREVIEW-PEOPLE and PREVIEW-STABLE-SECRETS, whose records locked at the merge. No code changes here.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# PRIVACY-AND-PREVIEW-RESULTS: PRs 883, 897, 898 and 923: results after the merge, and what the release waits for

## Summary
<!-- engineering-memory:summary:start -->
The new Terms and Privacy pages and the 30-day cleanup of people's details are on staging, not released yet, and pull request checks should no longer fail now and then for a good API key.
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
- PR 923: merged as 82aa9bdf8 on 2026-12-30. The CI run on main (52726199370) passed, staging deploy included. Preview, MCP Inspector and e2e do not run on main.
- PRs 897 and 898: the first staging cleanup ran on 2026-12-30 at 03:00 UTC on 1524ad9ee. Staging held nothing old enough to clear (0 of 5 jobs, 0 of 239 approvals), so the cleanup is not proven. The Worker log was not read, so a failed step is not ruled out.
- PR 883: merged as faf22de77 on 2026-12-29. Staging shows both pages with the date December 29, 2026 and the new wording.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-30T15:57:28.3463555+05:00 — Task claimed.
- 2026-12-30T15:57:29.6030005+05:00 — Unplanned: not tied to a project goal
- 2026-12-30T15:57:59.0300690+05:00 — Before the release: prove the cleanup on staging with one old ended job and one old approval, both made up. This waits for the yes from Himesh. The first production cleanup cannot be undone.
- 2026-12-30T15:58:00.2498827+05:00 — Before the release: the email to current users about the new Terms and Privacy pages (from the list Maryam made).
- 2026-12-30T15:58:01.3336020+05:00 — After PR 923: a 401 for a good key on the second or later push of a pull request means the fix missed something. On the first push after the merge it is expected, because the secrets change one last time.
- 2026-12-30T15:58:02.7444965+05:00 — Task closed as completed: After-merge results recorded. The open points are release conditions.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
