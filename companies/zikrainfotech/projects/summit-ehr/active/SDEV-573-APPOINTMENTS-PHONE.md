<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-573-APPOINTMENTS-PHONE",
  "title": "Keep an appointment's time readable on a phone",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-573-appointments-phone",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-573-appointments",
  "claimId": "ead5f09c-f642-4212-a968-ad58f7db027c",
  "startedAt": "2026-11-18T14:33:53.6734722+05:00",
  "updatedAt": "2026-11-18T14:53:35.5729384+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Only umbrella PR 730 (never merges) touches these files; SDEV-583 is handbook docs. This fixes the appointments row and provider profile heading on phones, found by the SDEV-573 responsive sweep.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-573-APPOINTMENTS-PHONE: Keep an appointment's time readable on a phone

## Summary
<!-- engineering-memory:summary:start -->
On a phone, patients now read an appointment's full time and status, and a provider's profile fits the screen in the booking page's look.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
A responsive sweep after SDEV-573 found two phone breaks: at 280-320px the Your appointments row truncated the time (11:00p...) and wrapped the move-visit note one word per line, and at 280px a long provider name pushed the profile page 29px wider than the screen.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Both were width stolen in a flex row: the appointment status sat beside the min-w-0 details column, and the profile avatar sat beside the name, so long words had too little room and nothing let them break.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- The status reads under the visit details, so the time keeps the row's full width.
- Profile direction B (Trays) chosen by Himesh from three options: clinic header, photo above the name, About and Where they see patients in grey trays, full-width Book button on phones.
- Clinic header extracted into clinic-header.tsx so the booking page and profile share one bar; no visual change on the booking page.
- Profile places come from the existing visitPlaces rules (new providerPlaces), so the profile never lists a place the booker would not offer.
- Telehealth row shows no detail: how a visit joins belongs to the booked visit.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Patient Your appointments list rows: status position.
- Public provider profile /book/[orgSlug]/providers/[providerId]: layout, clinic header, places, frame sizing.
- Clinic booking page header now rendered by the shared ClinicHeader.
- Files: patient-appointments.tsx, clinic-header.tsx (new), org-booking-entry.tsx, patient-booker-model.ts, provider-profile-page.tsx, provider-profile-entry.tsx, providers/[providerId]/page.tsx, two fixture tests.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- None performed yet.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-18T14:33:53.6734722+05:00 — Task claimed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
