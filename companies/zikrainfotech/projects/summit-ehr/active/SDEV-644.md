<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-644",
  "title": "Improve unavailable pages for patient portal, booking, and kiosk",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-644-unavailable-pages",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-644",
  "claimId": "1b7810f1-3bf5-4e71-8b5c-6d6b8579fcbb",
  "startedAt": "2026-11-27T14:39:44.1008664+05:00",
  "updatedAt": "2026-11-27T14:46:30.9897715+05:00",
  "completedAt": null,
  "fixCount": 5,
  "relatedTaskIds": [],
  "overlapDecision": "Keyword-only matches: the open PRs are billing, labs, paperwork and deps work; none touch the portal, booking or kiosk unavailable states",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-644: Improve unavailable pages for patient portal, booking, and kiosk

## Summary
<!-- engineering-memory:summary:start -->
Patients who reach a switched-off portal, online booking page or kiosk now see one calm Summi card that says what still holds and what to do next, instead of a bare line or an icon card.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The three patient-facing unavailable states looked different: the clinic portal showed one line of text on an empty page, booking a dashed icon card, the kiosk an icon and title; none reassured patients that their data or visits were fine.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Reuse the portal's signed-out card (PortalAuthFrame) as the one shared look; promoted to universal/feedback because booking and kiosk need it too.
- Portal card offers no phone: the API 404 for a clinic without a portal names no clinic, and no backend change was in scope.
- Desktop click on Call copies the number (tel: links do nothing useful on most computers); refused copy falls back to dialing.
- Kiosk copy no longer assumes a booked visit: the front desk can check you in or book your visit.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Universal SummiCard and SummiNotice; PortalAuthFrame uses SummiCard.
2. Clinic portal layout: 404 shows a calm card, other failures show We couldn't reach the portal with Try again.
3. BookingClosed on SummiNotice with CallClinicButton (dial on touch, copy on mouse, tick for 2 s).
4. KioskNotice on SummiNotice with calm or oops mood; kiosk copy no longer assumes a booked visit.
5. Copy timer restarts on a second copy (found by the Codex review).
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/web: summi-card.tsx, portal-auth-frame.tsx, (portal)/portal/[orgSlug]/layout.tsx, portal-available.tsx, booking-closed.tsx, call-clinic-button.tsx, kiosk-view.tsx, public-kiosk.tsx
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- bun test --isolate on 7 targeted files: 14 pass.
- Biome on changed files, tsc -p apps/web --noEmit and scripts/ui-policy.mjs: pass.
- Codex gpt-6.1-sol focused review: approve; one real low bug (copy timer) fixed with a regression test.
- Not checked in a browser or on the running stack.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-27T14:39:44.1008664+05:00 — Task claimed.
- 2026-11-27T14:39:58.1725249+05:00 — Before screenshot (portal): C:\Users\User\Pictures\demo-shots\week-of-2026-11-23\SDEV-644-before.png
- 2026-11-27T14:40:01.8332165+05:00 — Before screenshot (booking): C:\Users\User\Pictures\demo-shots\week-of-2026-11-23\SDEV-644-before-2.png
- 2026-11-27T14:40:05.8281395+05:00 — Before screenshot (kiosk): C:\Users\User\Pictures\demo-shots\week-of-2026-11-23\SDEV-644-before-3.png
- 2026-11-27T14:46:30.9897715+05:00 — Committed fb9410231 on feat/sdev-644-unavailable-pages; not pushed, no PR yet. Prototype: https://claude.ai/artifact/BHBNGQ6rJnnsB1TqjJMYL6
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Moved the portal sign-in card into universal SummiCard/SummiNotice and used it for the clinic portal (404 off vs unreached with Try again), BookingClosed (new CallClinicButton: dials on touch, copies on mouse with a Number copied tick) and the kiosk notice.
<!-- engineering-memory:change-description:end -->
