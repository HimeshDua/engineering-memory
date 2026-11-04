<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-479",
  "title": "Make the audit log name real people and fill the screen",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-479-audit-log",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-479",
  "claimId": "f0a29a5f-694c-4aad-ba58-5944dc892f29",
  "startedAt": "2026-11-04T20:21:39.9785978+05:00",
  "updatedAt": "2026-11-04T21:15:52.4974882+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Keyword noise from staff/member; no open PR changes the audit page or listAuditEvents except stale draft umbrellas 414 and 394",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-479: Make the audit log name real people and fill the screen

## Summary
<!-- engineering-memory:summary:start -->
The audit log now names the person who acted and the patient or record involved, and reaches events past the newest 100.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The audit log said Staff member for everyone, showed Clinic as the record for most events, sat in a capped width, and loaded only the newest 100 events.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
formatAuditEvent kept only the reference type, read entity[0] which is usually the clinic, and the API searched with a fixed _count=100.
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
- 2026-11-04T20:21:39.9785978+05:00 — Task claimed.
- 2026-11-04T20:37:21.4792974+05:00 — Product check: names and older events needed for the HIPAA review duty; full width is cosmetic and kept only because the ticket asks. No customer request found.
- 2026-11-04T20:37:26.0927113+05:00 — Checked on local Medplum: bundle.total, page overlap, clinic-scoped patient names, offset limit 10000, two-key sort, _count=0 total, and all 658 events reached once.
- 2026-11-04T20:37:30.4135042+05:00 — Codex deep review found one real issue, a repeated last page for sizes that do not divide 10000; fixed. No name leak or table regression found.
- 2026-11-04T20:37:34.8985250+05:00 — Checks: biome check, tsc build, targeted core, api and web tests pass. No browser check, no make check, no push yet. Commit 5cb3c485f.
- 2026-11-04T21:01:53.9086937+05:00 — Astra xhigh review: fixed membership events showing no person and added a note at the 10000 limit; rejected anchoring pages because a new event only repeats one row, nothing is lost.
- 2026-11-04T21:01:58.2703368+05:00 — Side stack summit-sdev479 runs on 3002, 4311 and 8104. Real login and audit API checked for clinic admin and receptionist. Removed memberships stay Team membership.
- 2026-11-04T21:12:50.5208217+05:00 — Performance check on the real Medplum query: GIN index plan, 37 ms busiest clinic, offset costs the same as cursor would, no index needed. API now sends only actor and subject; Refresh no longer reacts to page turns.
- 2026-11-04T21:15:52.4974882+05:00 — User kept the settings page max width, so the full-width part of the ticket was removed. Table footer now lines up with the table text.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
