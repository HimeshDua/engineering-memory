<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-379",
  "title": "Improve Settings UI/UX",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "ui/sdev-379-settings-ui",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-379-settings-ui",
  "claimId": "aa14c9ed-5b94-4ba0-8183-0bcc9d1cf9be",
  "startedAt": "2026-10-09T15:39:54.5856650+05:00",
  "updatedAt": "2026-10-09T13:55:35Z",
  "completedAt": "2026-10-09T13:55:35Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Takes over the settings redesign from PR 277 (SDEV-369 keeps only the sidebar colours); PR 82 is the ignored ai-chat umbrella; PR 272 is patient self check-in and only shares the kiosk settings form file",
  "changeRequest": {
    "provider": "github",
    "id": "280",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/280",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "ui/sdev-379-settings-ui",
    "title": "Improve Settings UI/UX (SDEV-379)",
    "updatedAt": "2026-10-09T13:55:39Z",
    "mergedAt": "2026-10-09T13:55:35Z",
    "closedAt": "2026-10-09T13:55:35Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-379: Improve Settings UI/UX

## Summary
<!-- engineering-memory:summary:start -->
Every settings page now shares one calm layout (grouped sections, edit pencils, one save bar, one loading style), Settings opens straight on the right page, and phones get a simple page picker.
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
- 2026-10-09T16:49:22.8823262+05:00 — Merged dev after PR 277 landed, keeping every settings file and joining app-sidebar/app-shell (highlight plus direct Settings link); trimmed tests and leftover code; public links message kept as before. Handed off for lead review: PR #280 against dev (head a13714747), CI green (check, validate), merges cleanly.
- 2026-10-09T17:24:51.6809629+05:00 — Task resumed.
- 2026-10-09T17:59:24.0460199+05:00 — Resolved 14 review comments on PR 280 (abdullahz360): one navigation context and current page, configurable landing page (receptionist to Scheduling), clinic named on Team only for another clinic, inert loading wrapper, shared section metadata, shared save bar and switch row, initials and QR helpers, one link style, DataTable edge padding/size/actions; kept the settings menu design and replied why; design.md updated; an Opus bug hunt found 4 LOW issues, all fixed; 1871 web and repo tests, lint and full typecheck pass; replied on every comment; pushed 5d2a63759
- 2026-10-09T18:02:41.5926356+05:00 — Handed off for lead review again after the review fixes: PR #280 against dev (head 5d2a63759), CI green (check, validate), merges cleanly, every review comment answered. Status stays change_open until the PR merges.
- 2026-10-09T18:04:26.7466783+05:00 — After screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-10-05\SDEV-379-after.png
- 2026-10-09T13:55:35Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
My Wording:
 Improve Settings UI/UX

https://www.loom.com/share/d6eaa231da294071843f327de402352d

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
- `SettingsRow`, `SettingsSwitchRow` and `SettingsActionBar` give every page the same rows and save pattern. The save bar takes `saving`, `dirty` and `onDiscard` and owns its wording, Discard and Save.
- One `useNavigationContext()` decides what the app sidebar, settings menu and Settings links may show; `SettingsShell` works out the current page once.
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
- `DataTable`: muted header text, a smaller footer, and the table pads its own first and last columns. New optional `size` ("sm" rows), column `kind: "actions"`, `showCount` and `pageSize`; all default to the old behaviour.
- `SettingsSection`: its note now has the id `${id}-note`, so a control can point at it.
- `components/ui/combobox.tsx` is unchanged; the kiosk picker renders its own named chip-remove button.
- `QrImage` moved to `components/universal/data/qr-image.tsx`, with `qrFileName`, `qrSvg`, `downloadQrSvg` and `downloadQrPng` beside it; the packet QR card and public links both use them.
- `lib/initials.ts` serves clinic marks and team avatars; settings links share `settingsLinkClass` (`text-primary`, underlined).

Trade-offs:
- Kiosk no longer shows its address or a Copy link on its own page.
- Below desktop width, switching settings pages takes two taps (open the picker, choose), in return for every page being visible.


<!-- engineering-memory:change-description:end -->
