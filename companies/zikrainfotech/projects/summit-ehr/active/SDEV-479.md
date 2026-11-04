<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-479",
  "title": "Make the audit log name real people and fill the screen",
  "status": "change_open",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-479-audit-log",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-479",
  "claimId": "f0a29a5f-694c-4aad-ba58-5944dc892f29",
  "startedAt": "2026-11-04T20:21:39.9785978+05:00",
  "updatedAt": "2026-11-04T21:24:13.4464728+05:00",
  "completedAt": null,
  "fixCount": 5,
  "relatedTaskIds": [],
  "overlapDecision": "Keyword noise from staff/member; no open PR changes the audit page or listAuditEvents except stale draft umbrellas 414 and 394",
  "changeRequest": {
    "provider": "github",
    "id": "588",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/588",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "fix/sdev-479-audit-log",
    "title": "SDEV-479: name real people in the audit log and reach older events",
    "updatedAt": "2026-11-04T16:20:38Z",
    "mergedAt": null,
    "closedAt": null
  }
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
- Names are read when the log opens, not stored on events, so an erased patient's name does not stay in the trail.
- Patient names are searched only inside the acting clinic; staff names use the API identity, like the chart Activity log.
- Offset paging, not cursors: Medplum offers cursors only on _lastUpdated, numbered pages need offsets, and the query plan showed deep pages cost about the same.
- Medplum caps offsets at 10000, so the total is capped there and the page says so. A date filter is the follow-up.
- Rejected anchoring pages: a new event between page turns can repeat one row, but none is lost.
- Full width dropped at the user's request; settings pages keep max-w-6xl.
- No database index added: the query already uses Medplum's GIN indexes, and Medplum's schema is not ours to change.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. By shows the person's name; Record shows the patient, the person behind a team membership, or the record type.
2. GET /v1/audit-events takes page and size, returns total, and sends only who acted and the record shown.
3. Events are sorted by date then id, and the last page stops exactly at the offset limit.
4. DataTable takes an optional total for route-loaded pages, and its footer lines up with the table's text.
5. Refresh no longer shows Refreshing on page turns.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Audit log page and hooks: apps/web/src/app/(staff)/settings/audit, components/settings/audit-model.ts.
- API: management/audit-event-names.ts (new), management/service.ts, app.ts route, patients/activity.ts shares readNames.
- Core: contracts/management.ts adds auditEventSubject, auditEventsQuerySchema, AUDIT_EVENT_LIMIT.
- Shared DataTable footer padding moves slightly on every table that has one.
- Limits: removed memberships stay Team membership; delete events and deleted patients keep no name; receptionists now see patient names here.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- After merging dev: tsc build, biome lint and format on the 21 changed files, targeted api, core and web tests pass.
- Local Medplum: all 658 events reached once, offset limit 10000 confirmed, patient ids return nothing through another clinic, EXPLAIN shows GIN plan at 37 ms on 515k rows.
- Side stack on 3002: real logins and audit API checked for clinic admin and receptionist; user checked the page in the browser and supplied before and after screenshots.
- Codex reviews: Astra high found the repeated last page; Astra xhigh found member events unnamed and silent truncation. Both fixed; later small changes had no further review.
- Not run: make check or the full suite; CI on PR 588 not yet checked.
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
- 2026-11-04T21:21:36.0776726+05:00 — Before screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-02\SDEV-479-before.png
- 2026-11-04T21:21:40.3409703+05:00 — After screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-02\SDEV-479-after.png
- 2026-11-04T21:24:13.4464728+05:00 — Handoff: PR 588 open against dev, follow-ups are a date filter and storing the person on member events. Side stack summit-sdev479 still running on 3002.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
The clinic audit log could not answer who did what. "By" said "Staff member" for everyone, "Record" said "Clinic" on most rows, and only the newest 100 events could be seen. Now it names the people involved and pages back through older events.

## What changed

- **By** shows the person's name. **Record** shows the patient's name, the person behind a team membership, or the record type. It shows "Clinic" only when the event names nothing else.
- `GET /v1/audit-events` takes `page` and `size`, and returns `total`. Events are cut down to who acted and the record shown, so an export no longer sends every listed patient to the browser.
- `auditEventSubject` in `packages/core` picks the record to show. The API and the page share it, so what gets named is what gets shown.
- `DataTable` takes an optional `total` for tables loaded a page at a time. Tables that do not pass it behave as before.
- The `DataTable` footer now uses the same left and right padding as the table's cells. This moves the footer slightly on every table that has one.
- The chart Activity log now shares the same name lookup, with no change in behaviour.

## Review notes

- **Names are read when the log opens, not stored on events.** An erased patient's name does not stay in the trail.
- **Clinic isolation.** Names are read with the API's identity. Patients are searched only inside the acting clinic, so another clinic's patient stays unnamed.
- **Receptionists can read this log**, so they now see patient names here. They already work with these patients in their clinic.
- **Paging uses offsets, not cursors.** Medplum only offers cursors on `_lastUpdated`, and numbered pages need offsets. In the query plan, a deep page cost about the same as the first. Sorting by date then id keeps events with equal timestamps in a stable order.
- **Medplum caps offsets at 10,000.** The total is capped there, and the page says "Showing the newest 10,000 events." Older events need a date filter, which is a follow-up.
- **A new event arriving between page turns can repeat one row on the next page.** No event is lost, so I left this as it is.
- **Deleted records stay generic.** A removed team membership shows "Team membership", and a deleted patient shows "Patient". Naming removed staff would need the person stored on new events, which is a follow-up.
- **"Fill the screen" from the ticket is dropped on purpose.** Settings pages keep their maximum width.

<!-- codesmith:footer -->
---
<a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1796401238&installation_model_id=432349&pr_number=588&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F588&signature=c717e2acef25e63e0679e9bed1e604a090fce767e3abcf8a76cf94fdf721217f"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark-3x.png" width="190" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/588?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
