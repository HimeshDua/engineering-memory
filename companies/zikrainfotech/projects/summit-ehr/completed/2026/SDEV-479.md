<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-479",
  "title": "Make the audit log name real people and fill the screen",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-479-audit-log",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-479",
  "claimId": "f0a29a5f-694c-4aad-ba58-5944dc892f29",
  "startedAt": "2026-11-04T20:21:39.9785978+05:00",
  "updatedAt": "2026-11-06T10:44:51Z",
  "completedAt": "2026-11-06T10:44:51Z",
  "fixCount": 5,
  "relatedTaskIds": [],
  "overlapDecision": "Keyword noise from staff/member; no open PR changes the audit page or listAuditEvents except stale draft umbrellas 414 and 394",
  "changeRequest": {
    "provider": "github",
    "id": "588",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/588",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/sdev-479-audit-log",
    "title": "SDEV-479: name real people in the audit log and reach older events",
    "updatedAt": "2026-11-06T10:44:54Z",
    "mergedAt": "2026-11-06T10:44:51Z",
    "closedAt": "2026-11-06T10:44:51Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-479: Make the audit log name real people and fill the screen

## Summary
<!-- engineering-memory:summary:start -->
Clinic admins get an audit log that names real people and records, pages past the newest 100, filters by date, action and person, and opens each event in a detail sheet.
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
- CI on PR 588 passed at f5faca626 (validate and check), which runs the full unit suite. The first run failed on one stale source test, now fixed, and one test dev had already fixed.
- Correction to the earlier Not run line: CI has now passed on PR 588 and it ran the full unit suite. make check was not run locally.
- After the dev merge: targeted format, lint, typecheck and 90 API tests pass; CI check and validate pass on a899e2b64.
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
- 2026-11-04T22:06:37.9699836+05:00 — Handoff: PR 588 green at f5faca626, mergeable, awaiting review, not merged. After shot is in the PR description. Follow-ups: date filter, and storing the person on member events. Side stack summit-sdev479 still runs on 3002.
- 2026-11-05T22:24:03.9277906+05:00 — Task resumed.
- 2026-11-05T22:50:41.9641810+05:00 — Review feedback from abdullahz360 fixed and pushed at 763b403ec: export counts, deleted patients kept with stored name, Activity wording, clinic-admin-only log.
- 2026-11-05T22:50:51.1193902+05:00 — Date range, action and staff filters committed locally, not pushed; Codex deep review found 2 real issues, both fixed. Side stack moved to port 3003.
- 2026-11-05T23:00:18.0323135+05:00 — Row click opens an event detail sheet from a new clinic-admin GET audit-events by id; committed locally, not pushed, no independent review yet.
- 2026-11-05T23:00:44.7529378+05:00 — Live check 2026-11-05 23:00: PR 588 green and mergeable, no review yet; the 2 filter commits in .worktrees/sdev-479 are not pushed, so the PR does not hold them.
- 2026-11-06T14:29:16.4328689+05:00 — Codex deep review of the detail sheet found a real cross-clinic leak on events spanning clinics; fixed by showing only the row record on those events. Still local, not pushed.
- 2026-11-06T14:31:02.4782000+05:00 — After screenshot (filtered table): C:\Users\User\Pictures\demo-shots\week-of-2026-11-02\SDEV-479-after-2.png
- 2026-11-06T14:31:07.4577107+05:00 — After screenshot (filter menu): C:\Users\User\Pictures\demo-shots\week-of-2026-11-02\SDEV-479-after-3.png
- 2026-11-06T14:31:11.4188004+05:00 — After screenshot (detail sheet, taken before the Result line was removed): C:\Users\User\Pictures\demo-shots\week-of-2026-11-02\SDEV-479-after-4.png
- 2026-11-06T14:31:15.8491941+05:00 — PR 588 description updated with filters, detail sheet, clinic-admin access and stored delete names; the filter and sheet commits are still local until pushed.
- 2026-11-06T14:32:25.2596404+05:00 — Filters and detail sheet pushed to PR 588 at 27aae26e6; CI result not yet checked.
- 2026-11-06T14:46:03.8006848+05:00 — Optimization commit local, not pushed: audit page payload 29.5 KB to 13.5 KB, team read moved off page load. Duplicate requests on hard load seen across session and audit calls; cause not confirmed.
- 2026-11-06T14:46:47.3654949+05:00 — Optimization pushed to PR 588 at 353484447; CI result for this commit not yet checked.
- 2026-11-06T15:04:13.7021478+05:00 — Event sheet now shows role, type, chart link, event ID copy and All events by; committed locally, not pushed.
- 2026-11-06T15:04:21.0920882+05:00 — Codex deep review found one real issue: two memberships could show the wrong role. Fixed by leaving the role out; tests added.
- 2026-11-06T15:16:48.4509185+05:00 — Merged dev, resolved the service test import conflict, pushed the richer sheet to PR 588.
- 2026-11-06T15:25:40.3510679+05:00 — Ready for review: PR 588 is at a899e2b64, CI green, mergeable, all nine review comments from Abdullah answered.
- 2026-11-06T15:25:42.8159742+05:00 — Sheet screenshot in the PR description is out of date; retake needs the side stack started.
- 2026-11-06T15:26:50.9744746+05:00 — After screenshot (richer detail sheet): C:\Users\User\Pictures\demo-shots\week-of-2026-11-02\SDEV-479-after-5.png
- 2026-11-06T10:44:51Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
https://docs.google.com/videos/d/1xida7qhO38x1N1c_e3cu3tlMX0GW9eWmlB8_xkMvPyw/play?usp=sharing

The clinic audit log could not answer who did what. "By" said "Staff member" for everyone, "Record" said "Clinic" on most rows, and only the newest 100 events could be seen. Now it names the people involved, pages back through older events, filters by date, action and staff, and opens the full details of any event.

## Screenshot

![Audit log after this change, with staff names in the By column](https://github.com/user-attachments/assets/b19c9180-74eb-48fc-9e13-b6aaa5efbcd8)

### Filters

![Audit log filtered by a date range and by action, with the filter chip above the table](https://github.com/user-attachments/assets/7b34e1a7-99ed-418d-8c03-da7ede2356da)

![Filter menu open on Action, with Created, Viewed, Updated, Deleted and Other](https://github.com/user-attachments/assets/0ef3da58-b58a-4630-aaf6-77373c17a76f)

### Event details

![Detail sheet for a schedule save, showing who did it, their role, the action type, the records and the event ID](https://github.com/user-attachments/assets/97397c40-ee35-4179-b977-ea261af0ec9b)

## What changed

- **By** shows the person's name. **Record** shows the patient's name, the person behind a team membership, or the record type. It shows "Clinic" only when the event names nothing else.
- `GET /v1/audit-events` takes `page` and `size`, and returns `total`. Events are cut down to who acted and the record shown, so an export no longer sends every listed patient to the browser.
- The API picks the record each row shows. An export of several patients shows a count, such as "148 patients", and a deleted or erased patient keeps a "Patient" row.
- Rows use the chart Activity's words, such as "Opened the chart", through `activityPhrase`. Events Activity has no words for show a readable form of their code.
- The log has a date range (Today, Last 7, 30 or 90 days, or custom dates) and Action and By filters. `GET /v1/audit-events` takes `from`, `to`, `action`, `notAction`, `agent` and `notAgent`, and the page keeps them in the URL.
- Clicking a row opens a sheet with the full event, read from the new `GET /v1/audit-events/:id`. `?event=<id>` opens it, so Back closes it.
- The sheet also shows the person's role in this clinic, the action type and the event ID with a copy button. A patient's name links to their chart when the viewer can open it, and "All events by" filters the log to that person. The role is left out when the person's membership is gone, unreadable or not the only match.
- `DateRangePicker` now shows a preset's name on its button when the range matches one.
- `DataTable` takes an optional `total` for tables loaded a page at a time. Tables that do not pass it behave as before.
- The `DataTable` footer now uses the same left and right padding as the table's cells. This moves the footer slightly on every table that has one.
- The chart Activity log now shares the same name lookup, with no change in behaviour.

## Review notes

- **A patient delete event now stores the name.** Older rows fall back to it, so the log still says whose chart it was after the patient is deleted or erased. The name therefore stays in the audit trail after erasure. Patients deleted before this change stay as "Patient".
- **Clinic isolation.** Names are read with the API's identity. Patients are searched only inside the acting clinic, so another clinic's patient stays unnamed.
- **The clinic-wide log is for clinic admins only**, in the API, the page and the navigation. Receptionists keep the chart Activity.
- **Events that span clinics show less.** A change to a member of several clinics lists every clinic's records in one flat list, with nothing to say who owns which. When an event names another clinic, its sheet shows only this clinic and the record in the row.
- **The sheet reads at most 100 records per event** and says how many more there are, because an export can name thousands.
- **Paging uses offsets, not cursors.** Medplum only offers cursors on `_lastUpdated`, and numbered pages need offsets. In the query plan, a deep page cost about the same as the first. Sorting by date then id keeps events with equal timestamps in a stable order.
- **Medplum caps offsets at 10,000.** The total is capped there, and the page says "Showing the newest 10,000 events." Choosing earlier dates reaches older events.
- **A new event arriving between page turns can repeat one row on the next page.** No event is lost, so I left this as it is.
- **Deleted records stay generic.** A removed team membership shows "Team membership". Naming removed staff would need the person stored on new events, which is a follow-up.
- **"Fill the screen" from the ticket is dropped on purpose.** Settings pages keep their maximum width.

<!-- engineering-memory:change-description:end -->
