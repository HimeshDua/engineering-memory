<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "TICKET-MAP-2026-12-29-LATE",
  "title": "Late 29 December changes to the ticket map",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "record/ticket-map-2026-12-29-late",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/record-ticket-map-2026-12-29-late",
  "claimId": "4ed8b448-70b7-443e-a6c3-63a17252f5eb",
  "startedAt": "2026-12-29T23:17:44.3720253+05:00",
  "updatedAt": "2026-12-29T23:18:09.0452339+05:00",
  "completedAt": "2026-12-29T23:18:09.0452339+05:00",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Record only: adds what changed after TICKET-MAP-2026-12-29 was locked; no code.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# TICKET-MAP-2026-12-29-LATE: Late 29 December changes to the ticket map

## Summary
<!-- engineering-memory:summary:start -->
Nothing changes for users: this adds what changed on the evening of 2026-12-29, after TICKET-MAP-2026-12-29 was locked.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Five pull requests merged after the ticket map was closed, one ticket is new, and two finished records have a missing or old summary that can no longer be edited.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Read this together with TICKET-MAP-2026-12-29. Where the two differ, this record wins.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Merged after the map was closed, not released: THECMO-379 Vercel part (PR 918), THECMO-366 part 1 (PR 919), WEB-READ-MISSING-PAGE (PR 920), THECMO-354 (PR 921), THECMO-364 part 1 (PR 922).
- So every pull request by Himesh from 897 to 922 is merged and waits for the release after v0.2.108. PR 883 by Maryam (Terms and Privacy) is merged and waits too.
- Still open in Project OS after the merge: THECMO-354, THECMO-364 (part 2 has its own record, THECMO-364-PART-2) and THECMO-379 (Netlify is not built).
- New: THECMO-383, the sticker character skill, suggested by Sami. Planned, not built.
- No ticket: PREVIEW-STABLE-SECRETS (draft PR 923) waits for the PREVIEW_SECRET_SEED repository secret. REPLY-DELETE-GOOGLE-LINK is in progress, no pull request yet.
- Missing summary of THECMO-373-LAUNCH-EDIT (PR 901): owners can launch a paused campaign that was made in the ad network, after seeing every budget, end date and switch, and a wrong field name in an ad edit is refused before the yes.
- Old summary of THECMO-374 (PR 899) says no code yet. The real result: ad rules now show on the Automations page.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- On 2026-12-29 at 23:15 PKT the pull request state matched GitHub in all 275 marzigo and 146 summit-ehr records that have a pull request, and each of PRs 897 to 923 has a record or a review log entry.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-29T23:17:44.3720253+05:00 — Task claimed.
- 2026-12-29T23:17:45.2556039+05:00 — Unplanned: not tied to a project goal
- 2026-12-29T23:18:09.0452339+05:00 — Task closed as completed: Record only: late changes of 2026-12-29 written down
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
