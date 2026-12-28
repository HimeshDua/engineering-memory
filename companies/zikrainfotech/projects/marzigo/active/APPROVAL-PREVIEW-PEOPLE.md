<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "APPROVAL-PREVIEW-PEOPLE",
  "title": "Remove people from old approved previews after 30 days",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/approval-preview-people",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/adoring-liskov-f66ab8",
  "claimId": "95ae0eeb-b2b3-4788-a09b-0d1fc75f4317",
  "startedAt": "2026-12-28T23:43:25.8334713+05:00",
  "updatedAt": "2026-12-29T00:08:34.7498067+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up to CONTACT-DELETE-OUTREACH in another database: it cleans the stored preview of used approvals in cmo-core. No active task touches approvals/store.ts.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# APPROVAL-PREVIEW-PEOPLE: Remove people from old approved previews after 30 days

## Summary
<!-- engineering-memory:summary:start -->
Old approvals no longer keep the names, addresses and message text of people a business messaged, merged or deleted: they are removed 30 days after the ask.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
A used approval is kept for good with the preview the person saw, so a deleted contact stayed readable in it.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
purgeApprovals cleared only the encrypted arguments of used approvals, never preview_json.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1422: 30 days, chosen by the owner. The approval row, its counts, price and the words of the yes stay.
- A list of fields that stay, so a field a tool adds later is removed by default.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/core/src/approvals/people.ts, store.ts, list.ts; schedule/housekeeping.ts; the contacts.delete preview line.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Independent read-only review: no fault in the cleanup. Two test mistakes found and fixed in 7a9ee7b75. No tests, typecheck or lint have run; CI runs them after the push.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-28T23:43:25.8334713+05:00 — Task claimed.
- 2026-12-28T23:43:26.7134464+05:00 — Unplanned: not tied to a project goal
- 2026-12-28T23:43:51.7117169+05:00 — Task rebound: The desktop session may edit only its own worktree
- 2026-12-28T23:48:00.5626741+05:00 — Committed locally as b9ebf867f on fix/approval-preview-people, on top of PR 892. Independent review running. Not pushed: waits for the owner's yes.
- 2026-12-28T23:52:27.1509152+05:00 — PR 892 merged. Latest main merged into fix/approval-preview-people (cf71149c5). Ready to push; waits for the owner's yes to open a draft PR.
- 2026-12-29T00:08:34.7498067+05:00 — Draft PR 897 opened on the owner's yes, head 78c3e3564. CI check job running. Marking it ready and merging are not approved yet.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
