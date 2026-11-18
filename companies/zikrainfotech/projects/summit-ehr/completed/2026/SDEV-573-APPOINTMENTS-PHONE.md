<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-573-APPOINTMENTS-PHONE",
  "title": "Keep an appointment's time readable on a phone",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-573-appointments-phone",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-573-appointments",
  "claimId": "ead5f09c-f642-4212-a968-ad58f7db027c",
  "startedAt": "2026-11-18T14:33:53.6734722+05:00",
  "updatedAt": "2026-11-18T10:10:24Z",
  "completedAt": "2026-11-18T10:10:24Z",
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "Only umbrella PR 730 (never merges) touches these files; SDEV-583 is handbook docs. This fixes the appointments row and provider profile heading on phones, found by the SDEV-573 responsive sweep.",
  "changeRequest": {
    "provider": "github",
    "id": "901",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/901",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/sdev-573-appointments-phone",
    "title": "SDEV-573: Keep appointments and the provider profile readable on a phone",
    "updatedAt": "2026-11-18T10:10:26Z",
    "mergedAt": "2026-11-18T10:10:24Z",
    "closedAt": "2026-11-18T10:10:24Z"
  }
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
1. ae0283a73: appointment status moved under the visit details, so the time keeps the row's width on a phone.
2. af66935c2: provider profile in the booking page's look (ClinicHeader, photo above name, trays, providerPlaces, booking frame).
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
- Biome on all edited files, ui-policy and web tsc: pass.
- Tests: public-booking.dom 46, patient-appointments.dom 11, patient-booker-model 8: all pass; the new status and profile tests failed before the fix, the providerPlaces test fails with its sort removed.
- Static render of the real components at 280, 320, 390, 1024 and 1280px with the app's Tailwind build: no sideways scroll after; before, the long-name profile overflowed 29px at 280.
- Live sweep on the :3000 stack before the fix found both bugs; the long-data run at 768px and up did not finish (stack went down).
- Codex second opinion (gpt-6.1-sol, medium): no findings.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-18T14:33:53.6734722+05:00 — Task claimed.
- 2026-11-18T14:58:40.1120948+05:00 — PR 901 opened against dev as an extra-effort follow-up to merged PR 890.
- 2026-11-18T14:58:44.5176939+05:00 — Before/after screenshots: C:\Users\User\Pictures\demo-shots\week-of-2026-11-16\SDEV-573-APPOINTMENTS-PHONE-before.png and -after.png (appointments 320px), -before-2/-after-2 (profile 390px), -before-3/-after-3 (long-name profile 280px).
- 2026-11-18T10:10:24Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
A follow-up to #890 (SDEV-573). A sweep of every booking screen from 280 to 1280px found two more phone problems, and this PR fixes both. On a phone, "Your appointments" now shows each visit's full time. The provider profile now fits the screen and looks like the clinic's booking page.

## Screenshots

Frisco ER, James Whitfield. The long name in the last pair is made up, to test the edge.

**Your appointments, 320px phone**

| Before: the time is cut off | After: the time reads in full |
|---|---|
| <img width="267" alt="Before: the status sits beside the details, so the time reads 11:00p… and the note wraps one word per line" src="https://github.com/user-attachments/assets/548db9c2-293e-4280-b8cb-1ebbfac9962b" /> | <img width="267" alt="After: the status sits under the details; the time and the note read in full" src="https://github.com/user-attachments/assets/c1e44de5-807a-40a8-86f3-30fdd33f5bf1" /> |

**Provider profile, 390px phone**

| Before | After: the booking page's look |
|---|---|
| <img width="300" alt="Before: a card with the photo beside the name, About, the clinic name and a Book an appointment link" src="https://github.com/user-attachments/assets/3c00d564-1218-46b2-b452-911d5d61bd59" /> | <img width="300" alt="After: the clinic header with a phone icon, the photo above the name, About and Where they see patients in trays, and a full-width Book an appointment button" src="https://github.com/user-attachments/assets/eb57410c-3a23-4ece-89f6-1041518c5fde" /> |

**Provider profile with a long name, 280px phone**

| Before: scrolls 29px sideways | After: fits the screen |
|---|---|
| <img width="258" alt="Before: the long last name runs past the card and the screen edge" src="https://github.com/user-attachments/assets/32644f70-9145-40bb-bfd2-40a7eae631bb" /> | <img width="234" alt="After: the long name wraps inside the screen under the photo" src="https://github.com/user-attachments/assets/cf015aea-1511-46bc-8d53-97c3d8033d4a" /> |

## What changed

- Your appointments (`patient-appointments.tsx`): a visit's status ("Just booked", "Cancelled") moves from beside the details to under them. At 280 to 320px the status took the details' width. So the time ended in "…", and "Contact your clinic to move this visit." wrapped one word per line.
- Provider profile (`provider-profile-page.tsx`) now follows the clinic page:
  - the clinic's header, with its phone icon on a phone;
  - the photo above the name, so a long name has the column's full width;
  - "About" and "Where they see patients" in the clinic page's trays;
  - "Book an appointment" as a button, full width on a phone, as on the booker's steps.
- `ClinicHeader` (new `clinic-header.tsx`) is the header from `org-booking-entry.tsx`, moved so both pages share it. The booking page looks the same.
- `providerPlaces` (`patient-booker-model.ts`) lists the provider's sites, then Telehealth, once each. It builds on `visitPlaces`, so the profile lists only places the booker offers.
- The profile route uses the booking page's frame (`PATIENT_PAGE` and the same top padding), so its header and 44px controls match the booking page.
- Tests: the appointments test checks that the status sits in the details column. The profile test checks the header, the call link, the places and the Book link. A unit test covers `providerPlaces`: no duplicates, and Telehealth last.

## Review notes

- Telehealth shows no detail line. How a visit joins belongs to the booked visit, and on a phone that line ended in "…".
- The header's phone icon hides from `lg` up, as on the booking page. So on a desktop the profile shows no phone number. Before this PR it showed none at any width.
- happy-dom has no layout, so the tests check where things sit, not their widths.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/enable-autofix?expires=1797587857&installation_model_id=432349&pr_number=901&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F901&signature=a1c1f9cfb5f78b2fbf8448070361aecba798b39b9ecbd35d6af01eca755e3df3"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark-3x.png" width="190" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/901?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
