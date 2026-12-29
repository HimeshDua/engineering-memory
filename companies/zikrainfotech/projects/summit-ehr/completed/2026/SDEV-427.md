<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-427",
  "title": "Make the organization switcher consistent",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-427-acting-clinic-persist",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-427",
  "claimId": "317dfd08-5df6-4451-8bda-3fc89e597276",
  "startedAt": "2026-10-23T18:38:37.1434428+05:00",
  "updatedAt": "2026-12-29T22:26:36.5662950+05:00",
  "completedAt": "2026-10-23T19:10:59.1040483+05:00",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Open PRs listed are other features; this fixes acting-clinic persistence across session expiry",
  "changeRequest": {
    "provider": "github",
    "id": "440",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/440",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/sdev-427-acting-clinic-persist",
    "title": "SDEV-427: Keep the acting clinic across session expiry",
    "updatedAt": "2026-10-23T14:09:31Z",
    "mergedAt": "2026-10-23T14:09:28Z",
    "closedAt": "2026-10-23T14:09:28Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-427: Make the organization switcher consistent

## Summary
<!-- engineering-memory:summary:start -->
The clinic picked in the switcher now stays after a session expires and on re-login, per person and per tab.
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
- 2026-10-23T18:38:37.1434428+05:00 — Task claimed.
- 2026-10-23T18:53:32.9032223+05:00 — Review fixes: profile-scoped key, write only on explicit switch, same-member restore keeps tab clinic, blocked storage tolerated; Codex astra/high review found no issues
- 2026-10-23T19:10:59.1040483+05:00 — Task closed as completed: Fix done in PR 440 against dev; no screenshot needed (no visual change)
- 2026-12-29T22:26:36.5662950+05:00 — Change request state refreshed: open to merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
The clinic switcher choice was kept in session storage and deleted when the session expired. After signing back in, the app picked the first clinic instead of the one in use.

The choice now lives in local storage and stays after sign-out.

- The key is per project and per profile, so people sharing a browser keep their own choice.
- It is written only when someone switches clinic. Falling back to the first clinic never erases it, so a clinic that comes back after a temporary access change is restored.
- When a session restores for the same person, the tab keeps its own clinic. A switch in another tab cannot change it silently and skip the unsaved-work guard.
- If the browser blocks storage, sign-in still works; the choice is just not remembered.
- At sign-in, the stored clinic is still checked against the clinics the person is allowed to use.

Review note: the old session-storage value is not migrated. After deploy, each person lands on their first clinic once, then their choice sticks.
<!-- engineering-memory:change-description:end -->
