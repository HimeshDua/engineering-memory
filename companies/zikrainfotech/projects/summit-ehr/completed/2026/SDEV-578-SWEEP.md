<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-578-SWEEP",
  "title": "x",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-578-sweep",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-578-sweep",
  "claimId": "e30b8087-989e-459e-9271-3895cf961467",
  "startedAt": "2026-11-17T17:33:54.7068865+05:00",
  "updatedAt": "2026-11-17T14:42:45Z",
  "completedAt": "2026-11-17T14:42:45Z",
  "fixCount": 5,
  "relatedTaskIds": [],
  "overlapDecision": "y",
  "changeRequest": {
    "provider": "github",
    "id": "871",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/871",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/sdev-578-sweep",
    "title": "SDEV-578: Show visit times in the clinic's zone on patient links, and dial every phone link in full",
    "updatedAt": "2026-11-17T14:42:48Z",
    "mergedAt": "2026-11-17T14:42:45Z",
    "closedAt": "2026-11-17T14:42:45Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-578-SWEEP: x

## Summary
<!-- engineering-memory:summary:start -->
Patient visit link pages show times in the clinic's zone (video visits add the patient's own time where it differs), held follow-ups read in the clinic's zone, and every phone link dials the full +1 number.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Patient pages from email and SMS links showed visit times in the device's zone; a held follow-up showed in the reader's zone; two clinic phones showed raw.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The link APIs sent no zone, so pages fell back to the device; the sign list used toLocaleString with no zone.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Visit zone is the one stamped on the appointment at booking, else the clinic's, matching the portal.
- Chart-wide VisitTime (labs, notes, visits) left in the reader's zone; changing only the visit panel would show two times for one visit.
- Emails and SMS carry no visit time or phone by design (privacy); times live on the linked pages.
- Branch stacked on fix/sdev-578-clinic-timezone so booking-page phone links share telHref; merge SDEV-578 first.
- Row 2 closed: chart times stay in the reader own zone (Himesh, by design); no chart-wide clinic-zone change.
- Video visits show clinic time plus the patient's own time where it differs; in-person visits show clinic time only (Himesh).
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. Link pages and sign list show visit times in the clinic's zone; API sends the visit zone (visitTimezone).
2. 2. telHref in web lib/phone: every tel: link dials E.164; booking form, fax retry and inbox phones formatted.
3. Dedupe: core validTimezone and appointmentTimezone replace hand-rolled zone checks in 9 callers (9d4a42e9a).
4. Video visits add the patient's own time where their zone differs; in-person stays clinic time (5db48573f).
5. Sign list falls back to the clinic's zone for a follow-up with no stamped zone (8110831ac, Astra finding).
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Patient pages: appointment-update and video-visit (VisitDateTime in notifications/appointment-update.tsx); API notification-public-routes and video-visits routes send the zone.
- Staff: Sign list held follow-up time (use-sign-list.ts, post-canvas, visit-workspace); tel: links app-wide via lib/phone telHref.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Codex review of zone commit approved; 314 web tests together, API scheduling and video tests, biome and tsc pass.
- Deep Codex review (Astra/high) found extensions joined to dialled numbers; telHref now keeps ;ext= apart (827b75d63).
- Sol/medium review of the telHref commit found no defects.
- Astra/high re-check of both fixes approved; no findings remain.
- Astra xhigh final review of both PRs: one medium finding (Sign list fallback), fixed; no other defects. PR 871 CI green on 8110831ac (check, validate).
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-17T17:33:54.7068865+05:00 — Task claimed.
- 2026-11-17T17:41:35.9476611+05:00 — Record title reads x after a debug claim; real title is in the summary.
- 2026-11-17T18:05:16.2423001+05:00 — Handoff: both branches local, awaiting Himesh's own review before any push or PR.
- 2026-11-17T18:18:14.2519170+05:00 — Dedupe pass 9d4a42e9a: core validTimezone + appointmentTimezone replace 9 hand-rolled zone checks; dead catch in share text removed; booking test setup shared. Checks: biome, tsc, core+API 140 pass 4 skip, web 14 pass.
- 2026-11-17T18:48:01.7104680+05:00 — Before screenshots: C:\Users\User\Pictures\demo-shots\week-of-2026-11-16\SDEV-578-SWEEP-before.png and -before-2.png
- 2026-11-17T18:48:09.5566665+05:00 — After screenshots: C:\Users\User\Pictures\demo-shots\week-of-2026-11-16\SDEV-578-SWEEP-after.png and -after-2.png
- 2026-11-17T19:02:48.8351796+05:00 — Pushed fix/sdev-578-sweep at 9d4a42e9a (stacked on SDEV-578); no PR yet.
- 2026-11-17T19:11:04.0177041+05:00 — 5db48573f: video visits add the patient's own time when their zone differs (Himesh asked); in-person stays clinic time. Tests pass with TZ Tokyo, Chicago, UTC.
- 2026-11-17T19:14:44.4862017+05:00 — After screenshots with the your-time line: C:\Users\User\Pictures\demo-shots\week-of-2026-11-16\SDEV-578-SWEEP-after-3.png (visit page) and -after-4.png (video page); PR 871 body updated.
- 2026-11-17T19:25:26.6003645+05:00 — Astra xhigh final review (gpt-6-astra, 425 s): one real medium finding, Sign list fell back to reader time instead of clinic zone for unstamped follow-ups; fixed in 8110831ac via clinicZone prop from visit-workspace. Tests pass in TZ Tokyo, Chicago, UTC.
- 2026-11-17T19:36:19.5601197+05:00 — Needs review: PR 871 open, CI green on 8110831ac, base retargeted to dev after PR 870 was merged by abdullahz360 at 14:10 UTC.
- 2026-11-17T14:42:45Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Visit times on the pages a patient opens from a link now show in the clinic's time zone, marked "Clinic time", as the booking page does in #870. The Sign list shows a held follow-up in the clinic's zone too. Every phone link in the app now dials the full +1 number, and a few more phone numbers read formatted. Follow-up to SDEV-578.

## Stack

This PR is based on #870 (`fix/sdev-578-clinic-timezone`) and shows only its own changes. Merge #870 first; GitHub then moves this PR's base to `dev`. Merge with a merge commit or rebase, not squash, so the stack's commits stay intact.

## Screenshots

The visitor is in Chicago; the clinic is in Pakistan time.

Visit update page, before and after:

<img width="700" alt="Visit page before: 2:16 AM CST, Shown in your local time" src="https://github.com/user-attachments/assets/3a69571d-33e1-47c3-a954-d8457ac2c6e5" />

<img width="700" alt="Visit page after: 1:16 PM GMT+5, Clinic time, 2:16 AM your time" src="https://github.com/user-attachments/assets/7a7abf42-59d6-423d-b75c-a79968b35986" />

Video visit page, before and after:

<img width="700" alt="Video visit page before: local time" src="https://github.com/user-attachments/assets/94a3c0c4-408b-4de9-910f-fb2e2b43cec9" />

<img width="700" alt="Video visit page after: Clinic time, 2:16 AM your time" src="https://github.com/user-attachments/assets/8c83de19-af7c-4a80-a507-574c38cc316b" />

## What changed

- Visit update and video visit pages: the API now sends the visit's zone. That is the zone stamped on it when it was booked, else the clinic's. The pages show times there, with "Clinic time". Without a zone they keep the reader's local time, as before. The check-in card's "opens at" time follows the same rule.
- Video visits: the patient joins from wherever they are, so when their device's clock reads differently from the clinic's, the time line adds their own time ("Clinic time · 2:16 AM your time", with the day too when it differs). In-person visits show the clinic's time only, since that is when the patient must be there.
- Sign list: a held follow-up reads like "Jan 7, 10:00 AM" in the zone it was booked in, else the clinic's, not the browser's full date string.
- Phone links: one helper, `telHref`, now builds all of the app's `tel:` links (about 20). It dials the full E.164 number and keeps an extension apart (`;ext=`), so the extension is not dialled as part of the number.
- Phone numbers now read formatted in the staff booking form, the fax retry detail and the inbox detail.
- Core gains `validTimezone` and `appointmentTimezone`. Every place that checked a stored zone by hand now uses them.

## Review notes

- Emails and texts were checked and left alone. They carry no visit time or phone number by design, so the patient opens the link to see them.
- Chart times stay in the reader's own zone, by decision. Staff read the chart where they are; only patient-facing pages switch to the clinic's zone.
- One small behaviour change in the shared-visit message text: a visit with a bad stored zone now shows its time in UTC, in the usual format. Before, that code fell back to a raw UTC string.
- Several visit-time tests used to assume the machine runs in UTC. They now pass in any zone.

<!-- engineering-memory:change-description:end -->
