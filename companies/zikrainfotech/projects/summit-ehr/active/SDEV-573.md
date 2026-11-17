<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-573",
  "title": "Fit the booking page on a phone",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-573-booking-phone-width",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-573",
  "claimId": "00d0613a-a30d-4a30-b8c9-44df900b3fbb",
  "startedAt": "2026-11-17T21:19:33.0016524+05:00",
  "updatedAt": "2026-11-17T21:44:08.6116086+05:00",
  "completedAt": null,
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "Open booking PRs 877 (provider photo) and 878 (patient match) change other behaviour; none fixes the sideways scroll on a phone",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-573: Fit the booking page on a phone

## Summary
<!-- engineering-memory:summary:start -->
On a phone the booking page no longer scrolls sideways from the time step to the review step, or on a provider's page with a long visit reason.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
On a phone, from the time step to the review step, the booking page grew wider than the screen and scrolled sideways (feedback item C-2).
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The booker's step grid set its columns only from lg up. Below lg its one implicit auto column grew to the min-content width of the one-line 'Your visit' summary (truncate keeps the whole line on one line), so a provider and reason or date and provider line wider than the screen widened the page. The provider page grid had the same gap for a long visit reason.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Fix the grid's column, not min-w-0 on each child: one class protects every child now and later. The clinic page grid is left alone because each of its children already sets min-w-0.
- Long visit reasons in choice rows now truncate on a phone instead of widening the page; letting them wrap is a separate design follow-up (ChoiceRow is shared by four steps).
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. patient-booker.tsx: the step grid sets grid-cols-1 below lg, so the time, who and identity/review steps keep to the screen and the summary line ends in an ellipsis.
2. 2. booker-steps.tsx: the provider page grid sets grid-cols-1 below lg, so a long visit reason no longer widens the page.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/web/src/components/scheduling/patient/patient-booker.tsx
- apps/web/src/components/scheduling/patient/booker-steps.tsx
- apps/web/src/components/scheduling/__tests__/fixtures/public-booking.dom.tsx
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- New DOM test failed before the fix and passes after; the public booking fixture passes (45 tests).
- Headless Chromium repro with the app's Tailwind classes and Inter at 320-414px: dev overflowed 6-46px with typical names and 29-140px with long ones; with grid-cols-1 the overflow is 0 at every width.
- Biome on the edited files, scripts/ui-policy.mjs and tsc for apps/web passed. No check on the running app: no web container was running.
- Branch web on :3000 (project summit-sdev573, API from the main checkout): real walk at 320, 360 and 390px showed 0px sideways scroll on the clinic, time, who and About you steps, with the visit summary open and closed.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-17T21:19:33.0016524+05:00 — Task claimed.
- 2026-11-17T21:28:07.2226319+05:00 — Fix committed on fix/sdev-573-booking-phone-width; not pushed, no PR yet.
- 2026-11-17T21:43:57.9653507+05:00 — Before screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-16\SDEV-573-before.png (dev, Frisco ER time step at 360px, scrolled sideways 15px)
- 2026-11-17T21:44:01.5530567+05:00 — After screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-16\SDEV-573-after.png (branch, same view, fits the screen)
- 2026-11-17T21:44:04.7979700+05:00 — Before screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-16\SDEV-573-before-2.png (dev, About you at 320px, scrolled sideways 21px)
- 2026-11-17T21:44:08.6116086+05:00 — After screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-16\SDEV-573-after-2.png (branch, same view, fits the screen)
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
