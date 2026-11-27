<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-644-EDGE",
  "title": "Patient edge pages: paperwork links, portal refused, not found, provider gone, crash",
  "status": "change_open",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-644-patient-edge-pages",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-644-edge",
  "claimId": "47e038df-560b-45a6-910a-e3b77e9073bf",
  "startedAt": "2026-11-27T15:27:47.9970922+05:00",
  "updatedAt": "2026-11-27T11:57:00Z",
  "completedAt": null,
  "fixCount": 5,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up of the SDEV-644 audit (PR 1103); own branch and worktree",
  "changeRequest": {
    "provider": "github",
    "id": "1112",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/1112",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "feat/sdev-644-patient-edge-pages",
    "title": "feat(patient): calm screens for broken links, missing pages and crashes (SDEV-644)",
    "updatedAt": "2026-11-27T11:57:00Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# SDEV-644-EDGE: Patient edge pages: paperwork links, portal refused, not found, provider gone, crash

## Summary
<!-- engineering-memory:summary:start -->
Patients who hit a broken link, missing page or crash see a calm Summi card with a next step.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Broken paperwork links, refused portal accounts, missing pages, removed providers and crashes showed raw or staff-style screens; home links sent patients to /.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Patient areas had no not-found or error boundaries of their own, and the shared fallbacks hard-coded the staff home.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- areaHome(pathname) picks home by area: portal home, booking page, kiosk start, none for standalone links, / for staff.
- Catch-all [...rest] pages call notFound() so mistyped paths reach the segment not-found.
- StateAction stays in the portal folder to keep the PR small.
- StateAction stays in the portal folder: 18 importers, so moving it is a follow-up PR.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Error and not-found home links now go to the patient's own portal, booking or kiosk page instead of the staff app
2. Summi notices for paperwork links, refused portal account, not found, provider gone and crashes
3. Provider-gone card centred
4. CI: dev merged for web 0.4.0; release note added; start test hash token renamed so the colour policy passes
5. Review: SummiNoticePage replaces four copies of the page wrapper; Refused uses PortalNotice with an eyebrow line
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/web/src/components/errors/area-home.ts, not-found-fallback.tsx; app/global-error.tsx
- Portal, booking and kiosk not-found.tsx, error.tsx and [...rest] catch-alls
- Paperwork, portal, booking and kiosk edge notices; lib/intake/patient.ts IntakeLinkInactiveError
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Biome, tsc (no new errors), ui-policy and touched bun tests pass; Codex gpt-6.1-sol review, findings fixed
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-27T15:27:47.9970922+05:00 — Task claimed.
- 2026-11-27T16:32:53.6327634+05:00 — CI fix: dev merged in (web 0.4.0); release note added; start page test token no longer looks like a hex colour.
- 2026-11-27T16:59:35.8359449+05:00 — Review feedback (2 threads) fixed, pushed and resolved.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Closes #1114.

Follow-up to #1103 (SDEV-644), which is merged.

Patients who hit a broken paperwork link, a missing page, a crash, or a provider that is gone now see the same calm Summi card as the unavailable pages, with a next step. Before, most of these were one line of text, the staff 404, or the full-page global error.

Prototype: https://claude.ai/artifact/1SgJXnGEph9FMmRU5RTSih

## Screenshots

From the app (local):

<img width="640" alt="Portal: We can't find that page, Go to portal home" src="https://github.com/user-attachments/assets/b7561022-2295-406f-80b1-81ba0305c1b1" /> <img width="640" alt="Booking: We can't find that page, Book a visit" src="https://github.com/user-attachments/assets/2a897cce-18c5-4fbe-b350-1a5edae829db" />

<img width="640" alt="Booking: This provider isn't listed anymore, See all providers" src="https://github.com/user-attachments/assets/03da5112-1c9d-417b-8326-df4f1e150ab0" /> <img width="640" alt="Paperwork: This paperwork link isn't complete" src="https://github.com/user-attachments/assets/be0707c3-b57e-4d35-88a0-d71e77ea9611" />

The other states (refused account, used or expired link, failed to open, crash), from the prototype:

<img width="900" alt="Prototype: paperwork link states" src="https://github.com/user-attachments/assets/9cb9d0c2-21bd-4ebd-b251-3210fda6bc43" />

<img width="900" alt="Prototype: portal, booking and kiosk states" src="https://github.com/user-attachments/assets/f60f3704-83a5-4de9-9bdb-cdca9b9b2fa3" />

## What changed

- **Paperwork links.** A missing link says it isn't complete. A used or expired code (404 or 410, now `IntakeLinkInactiveError`) says the link isn't active and to ask the clinic for a new one. Any other failure to open shows an oops card with Try again, never the raw error. The loading line becomes a quiet status.
- **Refused portal account.** Now drawn in the portal's auth frame with Summi, the clinic name, the reason and Sign out.
- **Not found.** New `not-found.tsx` for the portal clinic segment, booking and kiosk, with a way back (portal home, the clinic's booking page, or the front desk). The paperwork code routes get the "isn't active" card.
- **Provider gone.** A removed provider shows "This provider isn't listed anymore" with See all providers, from both the route and `ProviderProfileEntry`.
- **Crashes.** New `error.tsx` for portal, booking and kiosk. Try again uses the boundary's `retry`, so the server content reloads, not just the boundary.
- **Home goes to the right place.** The shared not-found and the global error screen used to send everyone to `/`, the staff app. They now choose home by area: portal home, the clinic's booking page, or the kiosk start for patients; nothing for standalone paperwork, payment and visit links; `/` for staff. The portal, booking and kiosk error screens offer that home next to Try again.

## Review notes

- Three catch-all pages (`portal/[orgSlug]/[...rest]`, `book/[orgSlug]/[...rest]`, `kiosk/[code]/[...rest]`) only call `notFound()`. Without them a mistyped path skips the segment's not-found and lands on the global one. Real routes still win over them.
- The paperwork notices use `StateAction` from the portal folder. Moving it to `universal` would be cleaner; left out to keep this PR small.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1798369206&installation_model_id=432349&pr_number=1112&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F1112&variant=run_proof&signature=769313e3941dfefd2774315734da05f5f284753d710d3430c61455b790f12cd7"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-run-proof-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-run-proof-v2-light.svg"><img alt="Run Proof" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-run-proof-v2-dark-3x.png" width="102" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/1112?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->


<!-- engineering-memory:change-description:end -->
