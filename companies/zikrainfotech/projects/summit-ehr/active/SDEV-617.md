<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-617",
  "title": "Booking UI fix: selector icons, provider photos, placeholder",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-617-booking-selector",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-617",
  "claimId": "9dc38f91-b265-47e5-a1e4-80dc3c49ce93",
  "startedAt": "2026-11-20T17:35:26.7304520+05:00",
  "updatedAt": "2026-11-20T17:42:25.2460448+05:00",
  "completedAt": null,
  "fixCount": 3,
  "relatedTaskIds": [],
  "overlapDecision": "Only the patient booking selector (booker-clinic, picker-combobox); PR 977 is guide-video scripts",
  "changeRequest": null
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
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- biome check and apps/web tsc clean; public-booking.dom fixture 50 pass, with new placeholder and photo assertions.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-20T17:35:26.7304520+05:00 — Task claimed.
- 2026-11-20T17:42:17.9289623+05:00 — Before screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-16\SDEV-617-before.png
- 2026-11-20T17:42:25.2460448+05:00 — Commit a6a3e0ba2 on fix/sdev-617-booking-selector; stack on :3000 runs from .worktrees/sdev-617; not pushed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
