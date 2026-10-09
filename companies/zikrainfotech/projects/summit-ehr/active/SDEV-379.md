<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-379",
  "title": "Improve Settings UI/UX",
  "status": "change_open",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "ui/sdev-379-settings-ui",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-379-settings-ui",
  "claimId": "aa14c9ed-5b94-4ba0-8183-0bcc9d1cf9be",
  "startedAt": "2026-10-09T15:39:54.5856650+05:00",
  "updatedAt": "2026-10-09T15:47:10.1901855+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Takes over the settings redesign from PR 277 (SDEV-369 keeps only the sidebar colours); PR 82 is the ignored ai-chat umbrella; PR 272 is patient self check-in and only shares the kiosk settings form file",
  "changeRequest": {
    "provider": "github",
    "id": "280",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/280",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "ui/sdev-379-settings-ui",
    "title": "Improve Settings UI/UX (SDEV-379)",
    "updatedAt": "2026-10-09T10:43:58Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# SDEV-379: Improve Settings UI/UX

## Summary
<!-- engineering-memory:summary:start -->
Not recorded yet.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Not recorded yet.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- None recorded.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- None performed yet.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-09T15:39:54.5856650+05:00 — Task claimed.
- 2026-10-09T15:44:10.5022411+05:00 — Took over the settings redesign from PR 277: branch ui/sdev-379-settings-ui from 369 plus latest dev, sidebar-colour files reset to dev (app-sidebar/app-shell keep only the settings link lines); lint, typecheck and 702 affected tests pass; opened PR 280 against dev
- 2026-10-09T15:47:10.1901855+05:00 — Handed off for lead review: PR #280 against dev (head 7e1ac9f58), CI green (check, validate), merges cleanly. Status stays change_open until the PR merges.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
My Wording:

Claude's Wording:

## Blueprint milestone

SDEV-379: Improve Settings UI/UX. This work started in SDEV-369 (#277), which now keeps only the sidebar colours. Every settings page now shares one layout and one section style, and several pages need fewer clicks.

**Layout**
- Settings sits inside the normal app shell (app sidebar and header). The header shows only the page title, as the page's `h1`.
- A settings menu sits beside the app sidebar. Groups are General, Booking and Patients. The current page is marked by a grey pill only.
- Settings links (sidebar, header menu, command menu) open the first page you are allowed to see directly; `/settings` stays as a fallback.
- Below desktop width (`lg`), the menu is one button naming the current page; it opens every page under its group, capped at 24rem and scrolling beyond that.
- The page column is `max-w-6xl`, centred in the space beside the menu.

**Sections ("trays")**
- `SettingsSection` is now a tray: a grey panel holding the title, note and main action, over a white card of rows split by hairlines.
- `SettingsRow` and `SettingsActionBar` (a sticky save bar) give every page the same row and save pattern.
- Clinic, Team, Audit logs, Scheduling, Public links, Kiosk, Intake and Notifications all use them.
- Every page loads the same way: its real section titles and notes at once, with shared `SettingsRowSkeleton` rows standing in for the rows.

**Scheduling**
- Trays for Appointment types, Hours (Clinic hours, Holidays and closures), Locations and Providers.
- Clinic hours read in one line, e.g. "Mon – Fri 09:00–17:00 · Sat – Sun closed".
- The closures line shows only upcoming dates.
- Rows are edited from a pencil icon. First-time set-up keeps a text button.
- Clinic hours and Holidays and closures open their own dialogs: time zone and weekly hours in one, date exceptions in the other. Both still save the whole clinic schedule; if a save fails on the other part, that part appears so the error is never hidden.
- The read-only organization slug is no longer shown in the Clinic hours dialog.
- The dialogs drop the boxes around days and date exceptions; time lists stop at about ten rows and scroll.
- The appointment type dialog loads intake packets with the page, so it never flashes "Unavailable packet"; a skeleton covers the rare wait.

**Kiosk**
- Intake packets are a searchable chips picker. A lone published packet is picked when paperwork is turned on.
- "Open" (with its arrow icon) sits in the Access header. The kiosk address and Copy link are gone (Public links has Copy).
- The idle timeout is one field: type any minutes, or pick 2, 5, 10 or 15 from its list.
- Both lists open and close with Select's small fade and zoom (100 ms), and stay still under reduced motion.

**Public links**
- No raw URLs. Copy, QR code (with a PNG download) and Open carry the link.
- A row speaks only when a setting turned the page off (with the link to fix it), or when the status check failed (with Try again).
- An archived clinic shows one notice above the links.

**Team**
- Each member is one cell: initials, name, any exception badge (Invite pending, Inactive), and email beneath.
- Quieter, smaller badges; a smaller Invite member button; no clinic name in the section or its dialogs. The column is named Name, so it does not repeat the Members title.

**Audit logs**
- Columns are When, Action, Record and By. Each action has an icon, and record types use staff words ("Clinic", "Staff member", "Connected app"). Resource ids and names stay hidden. Recent events shows 12 per page.

**Notifications**
- The two tabs name each event for its audience: Patient messages read "The patient gets: “…”", Clinic activity rows are named by the staff alert ("Patient booked an appointment").
- The "Turn on/off all" buttons are gone.
- While "Send patient notifications" is off, the patient switches show off and are disabled. Saved per-event choices are kept, and come back when it is turned on. (The server already sends nothing while it is off.)

**Shared changes other pages get**
- `DataTable`: muted header text and a smaller footer (count and page buttons) for every table. New optional `hideHeader` (per column), `showCount` and `pageSize`; all default to the old behaviour.
- `SettingsSection`: its note now has the id `${id}-note`, so a control can point at it.
- `components/ui/combobox.tsx` is unchanged; the kiosk picker renders its own named chip-remove button.
- `QrImage` moved to `components/universal/data/qr-image.tsx`, unchanged.

Trade-offs:
- Kiosk no longer shows its address or a Copy link on its own page.
- Below desktop width, switching settings pages takes two taps (open the picker, choose), in return for every page being visible.

## Verification

- [x] Tests were added or updated first
- [x] Narrow test command and result are listed below
- [ ] Fresh `make check` passes (left to CI)
- [x] Review findings are resolved or explicitly deferred
- [x] Documentation reflects command, configuration, or architecture changes (none needed)
- [x] No secrets, PHI, production identifiers, or unredacted logs are included
- [x] Lifted code has provenance headers, an immutable source revision, a ledger row, and direct tests (no lifted file is changed)

Commands run, from the repo root:
- `bunx tsc --noEmit -p apps/web`: passes.
- `bun scripts/workspace-bin.mjs biome lint . --diagnostic-level=error`: no errors.
- `bun test --isolate` on the universal, settings, scheduling, kiosk, notifications and public-links folders, `app/(staff)/settings` and `tests/stack`: 702 pass, 0 fail.
- `make check` (lint, unit tests, typecheck, build) passed on this work before the split, while it was on #277.
- Screenshots of every settings page in light and dark at 1440px, and of both schedule dialogs.
- Browser check of the kiosk list motion: `enter 0.1s` / `exit 0.1s`, and none under reduced motion.

Review: four agent reviews (behaviour; accessibility and layout; the fixes; the later changes). Fixed: packet picker names, paperwork toggle leaving the form dirty, double `h1` on template pages, the silent archived and failed states on Public links, past closures leading the summary, the Open kiosk label, fields vanishing while you fix an error in the other schedule part, the paused switches' screen-reader reason, and formatting.

Earlier deferred items, now done: the menu on smaller screens (checked at 375, 768, 1000 and 1024px: no overflow), an `h1` on template pages while loading or on error, and a DOM test for the paperwork toggle undo (`kiosk/__tests__/paperwork-toggle.dom.test.tsx`).

Known overlap: #272 (patient self check-in) also edits `components/kiosk/settings-form.tsx`, so whichever merges second may need a small conflict fix.

## Architecture and security impact

Web UI only. No API, data, tenancy or authorization changes. Settings menu visibility still comes from the same permission context.

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/280?autoLogin=true&ref=codesmith_pr_footer"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v3.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1794134637&installation_model_id=432349&pr_number=280&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F280&signature=c65d9f41742178a95dedcade06d667cf6c437e9c191cddfae82515f76f3daabe"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need. Autofix is disabled.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
