<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-573",
  "title": "Fit the booking page on a phone",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-573-booking-phone-width",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-573",
  "claimId": "00d0613a-a30d-4a30-b8c9-44df900b3fbb",
  "startedAt": "2026-11-17T21:19:33.0016524+05:00",
  "updatedAt": "2026-11-17T17:23:38Z",
  "completedAt": "2026-11-17T17:23:38Z",
  "fixCount": 6,
  "relatedTaskIds": [],
  "overlapDecision": "Open booking PRs 877 (provider photo) and 878 (patient match) change other behaviour; none fixes the sideways scroll on a phone",
  "changeRequest": {
    "provider": "github",
    "id": "890",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/890",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/sdev-573-booking-phone-width",
    "title": "SDEV-573: The booking page fits a phone from the time step on",
    "updatedAt": "2026-11-17T17:23:41Z",
    "mergedAt": "2026-11-17T17:23:38Z",
    "closedAt": "2026-11-17T17:23:38Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-573: Fit the booking page on a phone

## Summary
<!-- engineering-memory:summary:start -->
On a phone the booking page no longer scrolls sideways on any step, long names, emails and bio links break at the edge, and the header's Call is a phone icon.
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
- Refactor and header commits built in a detached worktree (.worktrees/sdev-573-dedupe) while four Astra reviews read the PR worktree; they move onto the branch after the reviews finish.
- Four Astra xhigh reviews: fixed both confirmed MEDIUMs (picker grid, long email or name in headings) and the provider bio wrap the reviewer called a follow-up (one class, same bug). Kept the class-based phone test and ran it through the code and review steps instead of adding data markers.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. patient-booker.tsx: the step grid sets grid-cols-1 below lg, so the time, who and identity/review steps keep to the screen and the summary line ends in an ellipsis.
2. 2. booker-steps.tsx: the provider page grid sets grid-cols-1 below lg, so a long visit reason no longer widens the page.
3. 3. booker-parts.tsx: BOOKER_COLUMNS holds the booker page's grid (phone column, then 340/380px side column from lg); patient-booker, booker-clinic and booker-skeletons use it.
4. 4. public-booking.dom.tsx: five copies of the Continue-with lookup now use continueWith() and continueWithTime(); heading() and the phone test share stepHeading().
5. 5. org-booking-entry.tsx: the phone header's Call is a bare phone icon (ghost, PATIENT_ICON_ACTION 44px tap area, -my-2 keeps the header at 41px, -me-3 lines the glyph up with the header edge); aria-label Call <clinic> kept.
6. booker-clinic.tsx picker grid sets grid-cols-1; StepHeading heading and lead, and the provider bios in booker-steps.tsx and provider-profile-page.tsx, set wrap-anywhere so one long word breaks at the edge.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/web/src/components/scheduling/patient/patient-booker.tsx
- apps/web/src/components/scheduling/patient/booker-steps.tsx
- apps/web/src/components/scheduling/__tests__/fixtures/public-booking.dom.tsx
- apps/web/src/components/scheduling/patient/booker-parts.tsx
- apps/web/src/components/scheduling/patient/booker-clinic.tsx
- apps/web/src/components/scheduling/patient/booker-skeletons.tsx
- apps/web/src/components/scheduling/patient/org-booking-entry.tsx
- apps/web/src/components/scheduling/patient/provider-profile-page.tsx
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- New DOM test failed before the fix and passes after; the public booking fixture passes (45 tests).
- Headless Chromium repro with the app's Tailwind classes and Inter at 320-414px: dev overflowed 6-46px with typical names and 29-140px with long ones; with grid-cols-1 the overflow is 0 at every width.
- Biome on the edited files, scripts/ui-policy.mjs and tsc for apps/web passed. No check on the running app: no web container was running.
- Branch web on :3000 (project summit-sdev573, API from the main checkout): real walk at 320, 360 and 390px showed 0px sideways scroll on the clinic, time, who and About you steps, with the visit summary open and closed.
- Refactor: class-token equivalence check (flow grid identical; clinic and skeleton grids gain only grid-cols-1, whose children all set min-w-0); 46 booking tests pass; Biome, ui-policy and web tsc pass.
- Header: new test failed first (text Call) then passed; real header components rendered with the app CSS at 360/390px light and dark: 44x44 tap, 20px icon, header height 41px unchanged, 0px overflow.
- Review fixes: phone test failed first on the clinic page's picker grid, then all 46 booking tests pass; Biome on edited files, ui-policy and web tsc pass. wrap-anywhere was not measured in a browser.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-17T21:19:33.0016524+05:00 — Task claimed.
- 2026-11-17T21:28:07.2226319+05:00 — Fix committed on fix/sdev-573-booking-phone-width; not pushed, no PR yet.
- 2026-11-17T21:43:57.9653507+05:00 — Before screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-16\SDEV-573-before.png (dev, Frisco ER time step at 360px, scrolled sideways 15px)
- 2026-11-17T21:44:01.5530567+05:00 — After screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-16\SDEV-573-after.png (branch, same view, fits the screen)
- 2026-11-17T21:44:04.7979700+05:00 — Before screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-16\SDEV-573-before-2.png (dev, About you at 320px, scrolled sideways 21px)
- 2026-11-17T21:44:08.6116086+05:00 — After screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-16\SDEV-573-after-2.png (branch, same view, fits the screen)
- 2026-11-17T21:50:59.6102220+05:00 — Pushed and opened PR #890 against dev with before and after screenshots; CI and review pending.
- 2026-11-17T22:15:30.2185428+05:00 — Pushed BOOKER_COLUMNS, test helpers, header phone icon and review fixes to PR #890 (head 7bf9d883e); PR description updated with header shots.
- 2026-11-17T22:15:34.2669762+05:00 — Before screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-16\SDEV-573-before-3.png (header Call button, 360px)
- 2026-11-17T22:15:37.6474949+05:00 — After screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-16\SDEV-573-after-3.png (header phone icon, 360px)
- 2026-11-17T22:20:55.8960788+05:00 — Retook the after screenshots on the rebuilt :3000 branch web (head 7bf9d883e, same James Whitfield view, header phone icon); replaced SDEV-573-after.png and -after-2.png, the PR images and the before-and-after page. 0px sideways scroll on every step at 320, 360 and 390px.
- 2026-11-17T17:23:38Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Before and after page: https://claude.ai/artifact/S2GN6uhvS6yKxXK6AxyCTy

SDEV-573 (C-2). On a phone, from the time step to the review step, the booking page grew wider than the screen and scrolled sideways. Each step now stays inside the screen. When the one-line "Your visit" summary is too long, it ends in "…". On a phone, the header's Call button is now a bare phone icon.

## Screenshots

Frisco ER, James Whitfield, Emergency evaluation.

**Pick a time, 360px phone**

| Before: scrolls 15px sideways | After: fits the screen |
|---|---|
| <img width="300" alt="Before: the time step slid 15px sideways; the clinic logo and the left edge are cut off" src="https://github.com/user-attachments/assets/528f9cbb-d82b-4517-9411-f1158e02f200" /> | <img width="300" alt="After: the time step fits the screen with equal margins; the header shows a phone icon" src="https://github.com/user-attachments/assets/b1737c85-5414-469c-8b4a-c3cdc6b8fc9b" /> |

**About you, 320px phone**

| Before: scrolls 21px sideways | After: fits the screen |
|---|---|
| <img width="267" alt="Before: About you slid 21px sideways; the cards no longer line up with the header" src="https://github.com/user-attachments/assets/9d67733f-a823-45a8-a6a2-6d6d1f03bbfe" /> | <img width="267" alt="After: About you fits the screen; the header shows a phone icon" src="https://github.com/user-attachments/assets/c1e8285f-f38e-45db-876b-d8e8de49dba0" /> |

**Header, 360px phone**

| Before: Call button | After: phone icon |
|---|---|
| <img width="300" alt="Before: the header shows an outlined Call button beside Frisco ER" src="https://github.com/user-attachments/assets/44761379-b475-4a97-bbdf-1895f1b5f685" /> | <img width="300" alt="After: the header shows a phone icon with no border or text" src="https://github.com/user-attachments/assets/684574f4-b0f9-45d9-bf66-2f7c97517977" /> |

## What changed

- `BOOKER_COLUMNS` in `booker-parts.tsx` is now the one class list for the booker page's columns. It sets `grid-cols-1` below `lg`. The steps in `patient-booker.tsx`, the clinic page and its loading skeleton use it. The steps' grid used to set columns only from `lg` up. So on a phone, its one implicit column grew to fit its widest unbroken line: the "Your visit" summary. `truncate` keeps that line on one row, and a column with no set width counts the line's full length.
- The provider page grid in `booker-steps.tsx` and the clinic page's picker grid also get `grid-cols-1`. A long visit reason or a long specialty widened the page there in the same way.
- Step headings, their lead line and provider bios now break a long word at the screen's edge (`wrap-anywhere`). A long email in "We sent it to", a long first name in "Welcome back", or a link in a bio has no space to break at.
- On a phone, the header's call link is a phone icon with a 44px tap area. Screen readers still hear "Call" and the clinic's name.
- Tests: the phone-width test now runs from the clinic page through the code and review steps. A new test checks that the header's call link is an icon named for the clinic. The fixture shares one helper for the step heading and one for the time step's Continue.

## Review notes

- Why the time step shows it first: its sticky Continue bar reaches 16px past the column, to both screen edges. So any growth of the column scrolls the page. Later steps scroll only once the line is more than 16px too wide.
- The fix goes on the grids, not as `min-w-0` on each child. So text in a child added later can't widen them. A child with a fixed width wider than the screen still would.
- On the clinic page, `BOOKER_COLUMNS` adds `grid-cols-1` with no visible change, because each of its children already sets `min-w-0`.
- On a phone, a long visit reason in a choice row now ends in "…" instead of widening the page. Letting it wrap is a separate design choice and is not in this PR, because four steps share that row.
- happy-dom has no layout, so the tests check the grids' classes, as `chart-overview.test.tsx` does.

<!-- codesmith:footer -->
---
<a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1797526239&installation_model_id=432349&pr_number=890&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F890&signature=21418eb15571f67095a487290ac453cd680d6482433d8d456e112c6f8c6bfe38"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark-3x.png" width="190" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/890?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->



<!-- engineering-memory:change-description:end -->
