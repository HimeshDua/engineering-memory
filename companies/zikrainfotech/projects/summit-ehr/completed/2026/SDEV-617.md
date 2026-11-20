<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-617",
  "title": "Booking UI fix: selector icons, provider photos, placeholder",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-617-booking-selector",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-617",
  "claimId": "9dc38f91-b265-47e5-a1e4-80dc3c49ce93",
  "startedAt": "2026-11-20T17:35:26.7304520+05:00",
  "updatedAt": "2026-11-20T13:57:23Z",
  "completedAt": "2026-11-20T13:57:23Z",
  "fixCount": 8,
  "relatedTaskIds": [],
  "overlapDecision": "Only the patient booking selector (booker-clinic, picker-combobox); PR 977 is guide-video scripts",
  "changeRequest": {
    "provider": "github",
    "id": "993",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/993",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/sdev-617-booking-selector",
    "title": "fix(booking): filter icons, provider photos, and Any as a placeholder (SDEV-617)",
    "updatedAt": "2026-11-20T13:57:26Z",
    "mergedAt": "2026-11-20T13:57:23Z",
    "closedAt": "2026-11-20T13:57:23Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-617: Booking UI fix: selector icons, provider photos, placeholder

## Summary
<!-- engineering-memory:summary:start -->
Patient booking filters show their icons again, providers show photos in the list, and Any reads as a placeholder.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Provider name and Specialty fields lost their icons but kept the icon padding; the provider list had no photos; Any provider/Any specialty sat in the field as editable text.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
PR 944 dropped the BookerField icons; Any was a real selected item, and the newer field-is-the-search picker shows the chosen label as input text.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- None recorded.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. booker-clinic: StethoscopeIcon and Doctor01Icon back on the two BookerFields.
2. booker-clinic: provider rows draw ProviderMark (photo or initials) and AnyoneMark for Any provider.
3. booker-clinic: Any maps to a null value with an empty label, so the field is empty with a muted Any placeholder and picking Any never fills it.
4. specialty-icon.ts: keyword match from NUCC label to a Hugeicons icon, stethoscope fallback; used in the Specialty list and the closed field.
5. booking-form: portal self-booking Specialty uses the null-value placeholder and shared SpecialtyOption (booker-meta).
6. booker-meta BOOKER_LIST: combobox list overrides no-scrollbar with scrollbar-width thin, so the app's hover scrollbar shows.
7. booker-clinic LaterProviderTimes: cards past the six-provider preview read their own times via IntersectionObserver when near the screen.
8. PickerCombobox clearOnOpen (opt-in): opening a chosen filter empties the box with the choice as placeholder; close restores it. On for booker filters only.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- biome check and apps/web tsc clean; public-booking.dom fixture 50 pass, with new placeholder and photo assertions.
- specialty-icon unit test passes; biome and tsc clean; public-booking.dom 50 pass after the icon change.
- biome and tsc clean; public-booking.dom 51 pass incl. new later-card test; scrollbar checked headless on :3000. No test renders the portal self-booking form.
- picker-combobox.dom 4 pass; public-booking.dom 51 pass with reopen assertions; tsc clean; reopen, type, Escape and outside click checked headless on :3000.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-20T17:35:26.7304520+05:00 — Task claimed.
- 2026-11-20T17:42:17.9289623+05:00 — Before screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-16\SDEV-617-before.png
- 2026-11-20T17:42:25.2460448+05:00 — Commit a6a3e0ba2 on fix/sdev-617-booking-selector; stack on :3000 runs from .worktrees/sdev-617; not pushed.
- 2026-11-20T17:56:51.8736327+05:00 — After screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-16\SDEV-617-after.png
- 2026-11-20T17:56:56.5097287+05:00 — PR 993 opened against dev with 7 screenshots; awaiting review.
- 2026-11-20T18:10:34.1132597+05:00 — Commit 84f2cd479 pushed to PR 993; description updated with the three fixes and a scrollbar shot.
- 2026-11-20T18:18:37.4251723+05:00 — Commit a56f03d64 pushed to PR 993 with a reopen screenshot.
- 2026-11-20T13:57:23Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
SDEV-617. Fixes the patient booker's Provider name and Specialty filters.

- **Icons back.** PR #944 dropped the field icons but kept their padding, so the text sat indented next to empty space. Provider name has its stethoscope again. Specialty shows the chosen specialty's icon.
- **Provider photos.** Each provider in the list shows a photo, or initials when there is none. "Any provider" shows a group mark. These are the same marks the staff booking form uses.
- **"Any" is a placeholder.** It used to be a real selected value, so the field showed "Any specialty" as text you could edit. Now "Any" means nothing is selected: the field is empty with a faded "Any …" placeholder, and clicking it gives an empty box to type in. The "Any" rows have an empty label, so picking one never puts "Any …" in the field, not even for a moment.
- **Reopening a chosen filter.** Clicking a filter that already holds a choice empties the box to search, with the choice faded in as its placeholder. Escape or a click outside puts it back. This is an opt-in `clearOnOpen` on `PickerCombobox`, turned on only for these filters, so other pickers are unchanged.
- **Specialty icons.** Specialties are free NUCC labels, so `specialty-icon.ts` matches keywords (emergency, radiology, pediatrics, and so on). General care falls back to a stethoscope.

- **Portal self-booking Specialty.** The same field in the portal's Book a visit form (`booking-form.tsx`, self-booking only; staff never see it) gets the same placeholder and icons. Both forms draw a specialty row through one shared `SpecialtyOption`.
- **Dropdown scrollbar.** The shared combobox list hides its scrollbar. The booker's lists now show the app's own thin scrollbar on hover, so a long provider list reads as one that scrolls. The shared combobox is unchanged.
- **Times past the first six providers.** The page previews open times for six providers at once, to cap requests. Providers 7 and later used to show "Choose More times to check availability". Now each later card reads its own times when it scrolls near the screen, so requests still go only to cards a patient reaches.

There is no test that renders the portal self-booking form; that field is checked through the shared `SpecialtyOption` and the public page tests.

### Screenshots

| Before | After |
|---|---|
| <img src="https://github.com/user-attachments/assets/c0092f21-1694-4100-a167-fc0b99b75b84" width="420" alt="Before: no field icons, Any as text"> | <img src="https://github.com/user-attachments/assets/f4a6f442-65a9-4a99-8f40-b4922baa314b" width="420" alt="After: field icons and faded Any placeholders"> |

| Provider list with photos | Search picks out the match |
|---|---|
| <img src="https://github.com/user-attachments/assets/62358bce-3c63-4af9-a79f-d4b381e53146" width="420" alt="Provider list with photos"> | <img src="https://github.com/user-attachments/assets/28fd5384-97f1-4f9e-b8a0-c05f0e6aee05" width="420" alt="Typing rac shows Rachel Donovan"> |

| No match | Specialty list with icons |
|---|---|
| <img src="https://github.com/user-attachments/assets/d5fe0c2f-5a02-402e-aa52-6bc3ea7d46e2" width="420" alt="No matching providers"> | <img src="https://github.com/user-attachments/assets/c7d2da21-2b34-45ad-82bf-f7f414012daf" width="420" alt="Specialty list, each with an icon"> |

| Chosen specialty shows its icon |
|---|
| <img src="https://github.com/user-attachments/assets/a34bb758-fcfb-4602-b738-7d962c00054b" width="420" alt="Emergency Medicine chosen, ambulance icon in the field"> |

| Long list shows its scrollbar on hover |
|---|
| <img src="https://github.com/user-attachments/assets/685cfb52-06a7-444a-aa6b-c8797cb275ab" width="420" alt="Provider list with a thin scrollbar on hover"> |

| Reopened filter: empty box, choice as placeholder |
|---|
| <img src="https://github.com/user-attachments/assets/5c729aa3-9ed1-4319-b59e-f0e27e213cf5" width="420" alt="Specialty reopened with Emergency Medicine Physician as a faded placeholder"> |

<!-- engineering-memory:change-description:end -->
