<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-461",
  "title": "Patient portal Frontend Improvements",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-447-7-portal-shell",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-461-patient-portal",
  "claimId": "d04e02a7-8003-4028-a92c-2ccaaa1937c5",
  "startedAt": "2026-10-30T21:25:49.3114345+05:00",
  "updatedAt": "2026-11-04T14:47:48Z",
  "completedAt": "2026-11-04T14:47:48Z",
  "fixCount": 7,
  "relatedTaskIds": [],
  "overlapDecision": "SDEV-461 owns the patient portal layers (#526, #531, #532) of the shared SDEV-447 stack; SDEV-447 owns the messaging layers; #524 and #525 are shared",
  "changeRequest": {
    "provider": "github",
    "id": "531",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/531",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/sdev-447-7-portal-shell",
    "title": "[7/9] SDEV-447: Patient portal shell, navigation and sign-in",
    "updatedAt": "2026-11-04T14:47:52Z",
    "mergedAt": "2026-11-04T14:47:48Z",
    "closedAt": "2026-11-04T14:47:48Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-461: Patient portal Frontend Improvements

## Summary
<!-- engineering-memory:summary:start -->
Patients get a redesigned portal on desktop and phone: a new shell and navigation, sign-in, Home, Appointments, Paperwork, Care team and Login settings, and booking that fits the page.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The patient portal pages were basic, did not work well on phones or beside a sidebar, and the booker could not fit the portal's content area.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not a defect: frontend improvement work on top of the PR #508 portal backend.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Frontend only; the PR #508 portal backend (now in dev) is used unchanged.
- Summi stays exactly as dev has it (SDEV-473); portal pages use only the calm, oops and search moods.
- Booker fit is opt-in (BookerRoom), so /book, kiosk and the staff booking dialog stay unchanged.
- Care team Message opens a new conversation to that provider via /portal/messages?to=<name> (SDEV-447 layer #533 reads it).
- Multi-clinic portal (one account across clinics) researched and left for later; grants come from chart email matching.
- Portal work ships as layers of the shared SDEV-447 stack: #526 booker, #531 portal shell and sign-in, #532 care pages; #525 shared pieces and umbrella #524 are shared with SDEV-447 (messaging UI).
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 2. Sign-in, signed-out and portal-not-available pages moved onto the new frame (#531).
2. 3. Home shows the next visit and what to do before it; check-in handles paperwork holds and early, late and Telehealth refusals (#532).
3. 4. Appointments: upcoming and past visits, Change menu (reschedule, cancel), Telehealth vs in person in every row, Join link on the day (#532).
4. 5. Paperwork, expired form page, Care team and Login settings rebuilt on the same tray layout (#532).
5. 6. The booker scales to the box a page gives it, so it fits beside the portal sidebar (#526).
6. 7. CI test fixes: colour token test skips fill-mode classes, vendor name removed from test fakes, matchMedia fakes Summi can listen to.
7. Portal shell: sidebar rail on wide screens, sheet menu on phones, patient switcher for guardians, unread counts beside Messages (#531).
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/web/src/app/(portal)/** pages for sign-in, signed-out, portal-available and paperwork/[formId].
- apps/web/src/components/scheduling/booking/booker-frame.tsx and booker-step.ts (fit and scale).
- apps/web/src/components/portal/** (shell, navigation, sidebar-rail, patient-switcher, portal-page, skeletons, states, auth, care, settings).
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Portal tests pass (sign-in, portal-shell, portal-states, care, login-settings, messages, already-signed-in, portal-ssr, portal-medplum, portal-available); Summi and application-fallback tests pass.
- CI green on all 9 stack PRs before the Summi update; CI rerunning after it. No browser check run.
- Per split: biome on changed files, web tsc and the split's own tests; all 436 tests/stack policy tests pass on the tip.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-30T21:25:49.3114345+05:00 — Task claimed.
- 2026-10-30T21:27:47.4573512+05:00 — Created as the patient portal ticket for the shared SDEV-447 stack; SDEV-447 keeps the messaging UI layers (#527-#530, #533). PR titles still say SDEV-447.
- 2026-10-30T21:27:52.1315915+05:00 — Planned worktree .worktrees/sdev-461-patient-portal is not created; the work lives in .worktrees/sdev-447-inbox-messages on branch feat/sdev-447-inbox-messages (umbrella #524).
- 2026-10-30T21:30:46.3655422+05:00 — Ready for review: CI green on all 9 stack PRs #525-#533 after the dev Summi update; portal layers #526, #531 and #532 wait for review, merge in order 1 to 9.
- 2026-10-30T23:10:25.2220135+05:00 — Live check 2026-10-30 23:10: portal PRs #526, #531 and #532 open, CI green, no review yet.
- 2026-11-02T14:38:15.5150632+05:00 — Merged dev up the SDEV-447 stack: #526 and #531 merged cleanly; #532 paperwork conflict resolved (branch 8 layout plus dev open flow without a second code and View responses; dev success toasts carried to the moved code). Pushed, CI running
- 2026-11-02T14:46:53.8246086+05:00 — From the Codex review of the dev merge: Home paperwork Start/Continue now opens through the portal in the same tab (no second code), sharing useOpenPaperwork with the Paperwork page (#532, merged into #533)
- 2026-11-04T14:47:48Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
**Video:** [Watch the walkthrough](https://docs.google.com/videos/d/1CyWxoiR_KdnD_OE3puXRSsUSPdJs7EroiuROKruAbSo/play?usp=sharing)

The patient portal gets its new frame. A sidebar rail on wide screens, a sheet menu on phones, a patient switcher for guardians, and unread counts beside Messages. Sign-in, signed-out and the "portal not available" page move onto the same frame. The pages inside the frame stay as they are on dev until steps 8 and 9.

## Review order

1. `components/portal/portal-context.tsx`, `portal-guard.tsx`, `portal-api.ts`, `portal-medplum.ts`: the session and how requests reach the API.
2. `components/portal/portal-shell.tsx`, `sidebar-rail.tsx`, `portal-navigation.tsx`, `patient-switcher.tsx`: the frame and its navigation.
3. `components/portal/portal-page.tsx`, `portal-skeletons.tsx`, `portal-states.tsx`: the page wrapper, loading and error states that steps 8 and 9 use.
4. `components/portal/auth/**`, `app/(portal)/portal/sign-in`, `signed-out`, `app/(portal)/_components/portal-available.tsx`: sign-in and its edges.
5. `components/portal/messages/unsent.tsx`, `use-portal-messages.ts`: here only because the shell reads unread counts from them.
6. Tests under `components/portal/__tests__/` and `portal-available.dom.test.tsx`.

## Review notes

- Login settings moves in step 8, because it uses the care pages' tray layout.
- The dev care and messages pages still render inside the new frame at this step. Their tests pass here unchanged.

## Stack and merge order

Step **7/9** of the SDEV-447 stack. Base: `feat/sdev-447-6-staff-setup` (#530). Umbrella: [#524](https://github.com/Summit-EHR/summit-ehr/pull/524), kept open for whole-diff review; do not merge it.

Merge in order 1 to 9. **Use a regular merge commit for steps 1 to 8; do not squash while a later branch depends on them.** Only step 9 may be squashed after the others are merged.

## Review sequence

1. [#525](https://github.com/Summit-EHR/summit-ehr/pull/525) Shared pieces for messages and the portal
2. [#526](https://github.com/Summit-EHR/summit-ehr/pull/526) The booker fits the page it is on
3. [#527](https://github.com/Summit-EHR/summit-ehr/pull/527) Messaging parts: composer, files and photos, message list
4. [#528](https://github.com/Summit-EHR/summit-ehr/pull/528) A staff conversation view: thread, composer and previews
5. [#529](https://github.com/Summit-EHR/summit-ehr/pull/529) Staff read and answer patient messages in the Inbox
6. [#530](https://github.com/Summit-EHR/summit-ehr/pull/530) Staff set up patient messages and portal access
7. [#531](https://github.com/Summit-EHR/summit-ehr/pull/531) Patient portal shell, navigation and sign-in (this PR)
8. [#532](https://github.com/Summit-EHR/summit-ehr/pull/532) Portal home, appointments, paperwork and care team
9. [#533](https://github.com/Summit-EHR/summit-ehr/pull/533) Patients message their clinic in the portal

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/531?autoLogin=true&ref=codesmith_pr_footer"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v3.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3-3x.png" width="162" height="28"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1795965289&installation_model_id=432349&pr_number=531&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F531&signature=a6fd94fde84adaa44f2f4de908212304379dd99ebbb0988d5fd7dccb2739995b"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark-3x.png" width="190" height="28"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->

<!-- engineering-memory:change-description:end -->
