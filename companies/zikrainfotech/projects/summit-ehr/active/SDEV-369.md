<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-369",
  "title": "Summit Sidebar Colors - ref ChatGPT app",
  "status": "change_open",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "ui/sdev-369-sidebar-colors",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-369-sidebar-colors",
  "claimId": "4492cfe9-97a3-4707-870d-57c2bbdb0cdf",
  "startedAt": "2026-10-08T16:44:29.3674139+05:00",
  "updatedAt": "2026-10-09T01:17:07.4748665+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Earlier colour/sidebar work (SDEV-333 #242, SDEV-285) is merged into dev; this restyles the sidebar after the ChatGPT/Codex app on top of it",
  "changeRequest": {
    "provider": "github",
    "id": "277",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/277",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "ui/sdev-369-sidebar-colors",
    "title": "Settings redesign: tray sections, clearer tables, kiosk and scheduling polish (SDEV-369)",
    "updatedAt": "2026-10-08T20:14:34Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# SDEV-369: Summit Sidebar Colors - ref ChatGPT app

## Summary
<!-- engineering-memory:summary:start -->
Sidebar frame and accent tokens retuned toward the ChatGPT app with OKLCH contrast checks; current page marked in expanded and collapsed sidebar.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Summit's sidebar should follow the ChatGPT/Codex app sidebar: a grey frame around a white workspace and a highlighted current page. The sidebar was nearly white and never marked the current page.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Sidebar oklch(0.98 0.003 242.926): closest to ChatGPT #f7f7f7 while primary links keep 4.5:1 (0.975 fails at 4.46); Summit's faint blue tint kept,Sidebar-accent oklch(0.945 0.008 242.926), matching ChatGPT's #ededed selected row,Dark mode and Mira item sizes left unchanged; reference shows light mode only,Current item = deepest matching sidebar href; a closed section holding it starts open
- New sidebar-nested token for second-level sidebars (settings nav, AI inbox and conversation list, chart rail): light 0.99/0.002, dark 0.183/0.013, halfway between app sidebar and page like Codex's #f7f7f7/#fcfcfc/#fff
- Scope grew (user, 2026-10-08): whole settings area rebuilt after the ChatGPT desktop app settings, kept on SDEV-369 for now; title to be renamed later,Settings: app sidebar collapses to its rail inside /settings and restores on exit; a Settings panel with search; /settings redirects to the first permitted page (no overview cards); shell owns one visible h1 per page,Rows sit in one rounded bordered group per section (user chose this over the older flat-rows preference); shared SettingsSection/SettingsRow in components/settings/settings-section.tsx
- User rejected the ChatGPT-style outlined groups (too boxy, too empty) and chose a flat Linear-like page: section heading + one-line note over a hairline, flat rows, page description from nav.ts, and an "On this page" column (settings-outline.tsx) that lists sections registered while they have a size; the settings panel stays as committed
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/web/src/app/globals.css sidebar tokens; tests/stack/fixtures/design-theme.json,app-sidebar.tsx, nav-main.tsx, nav-collapsible.tsx, app-shell.tsx; design.md one line
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- app-sidebar.test.tsx (new current-page test), design-theme, ui-tokens, ui-policy, ui-shell, ui-review-regressions, token-usage: 46 pass,web tsc --noEmit clean; biome lint/format on edited files clean apart from pre-existing dev findings; stylelint clean
- ui-tokens (new nested-between test and contrast pairs), design-theme, token-usage, ui-policy, ui-shell, AI inbox/thread-list/chat-ui tests pass; web tsc clean
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-08T16:44:29.3674139+05:00 — Task claimed.
- 2026-10-08T16:51:46.1765347+05:00 — Committed 7f931b4f9 on ui/sdev-369-sidebar-colors; stack switch to this worktree blocked by the permission classifier, waiting on the user
- 2026-10-08T16:58:09.5218914+05:00 — Rebased onto latest dev (now d52aa7541); stack rebuilt from this worktree, all services READY
- 2026-10-08T17:02:33.9070009+05:00 — Committed 2a6e0858d (nested sidebar tone); compose watch synced it into the running stack
- 2026-10-08T18:40:20.4864376+05:00 — Frame committed (3db6c207f, 1d9d8df16); page migrations running in four parallel groups
- 2026-10-08T19:07:15.0510112+05:00 — All eight settings pages moved onto shared SettingsSection/SettingsRow; consistency pass added SettingsActionBar (sticky save bar), SettingsRowIcon, a row status slot and shared Notice; clinic fields became a stacked FormField grid,Pushed branch ui/sdev-369-sidebar-colors (12 commits, head 97b82002c) at the user request; no PR yet
- 2026-10-08T19:28:39.7369232+05:00 — Flat layout committed b3983cd56 (not pushed); every settings test file passes alone, web tsc clean
- 2026-10-08T19:31:22.5286725+05:00 — Pushed b3983cd56 (flat settings pages) to origin at the user request; still no PR
- 2026-10-08T19:47:04.7153109+05:00 — Settings now a full-screen Clerk-style frame (app header and rail hidden, slim bar with Back to Summit, menu inset on the page, brand blue on the current icon); on-this-page map removed at user request; pushed 80a2017f8
- 2026-10-08T19:53:55.2166274+05:00 — Settings frame centred (bar, menu, page share one max-w-6xl container; bar reads Summit / Settings with an outlined Back link); kiosk packets chosen via a chips combobox with auto-pick of a lone packet; pushed 786aebac2
- 2026-10-08T20:01:47.3266224+05:00 — Manual-effort cuts: provider custom hours start from clinic hours; kiosk idle presets; notifications per-section all on/off; pushed 141e5c6cb
- 2026-10-08T20:18:03.3903055+05:00 — Notifications all on/off control moved under each section heading as a text action; pushed 5f2d72801
- 2026-10-08T20:31:08.3184668+05:00 — Public links: Copy both links action and kiosk QR popover with PNG download; QrImage lifted to components/universal/data/qr-image.tsx (packet card reuses it); pushed 5f32f1631
- 2026-10-08T20:41:16.5293475+05:00 — Merged origin/dev (8 template commits) as 37fbf0953; one conflict in template-library.tsx resolved by dropping now-unused HEADING and KIND_ICONS; pushed and rebuilt web
- 2026-10-08T20:45:25.0188700+05:00 — Public links: status as a coloured sentence instead of a badge, raw URLs hidden (shown only when copy fails), Copy both links removed
- 2026-10-08T20:59:56.9770728+05:00 — Settings sections now hold rows in one card each (7fd8e6d77); page title and description moved into the top bar (Settings / Page + description), body starts at the first section; pushed
- 2026-10-08T21:12:28.1970084+05:00 — Settings back inside the app shell (header + sidebar); app header shows the settings page h1 and its description; settings bar removed; pushed
- 2026-10-08T21:28:19.3276043+05:00 — Settings menu beside app sidebar, page max-w-6xl, General group label, header title only; Scheduling: merged hour runs, exception-only badges, section notes; pushed
- 2026-10-08T21:42:35.8286359+05:00 — Scheduling rebuilt as trays (new SettingsSection variant=tray): types, hours (clinic hours + holidays), locations, providers; compact Edit buttons; booking rules skipped (no backend settings); pushed
- 2026-10-08T22:06:07.6091892+05:00 — Every settings page now uses the scheduling tray sections; SettingsSection is tray-only (variant prop removed), skeletons match, section stacks gap-5
- 2026-10-08T22:18:38.9801778+05:00 — Team table: initials avatar with name and email in one cell, Inactive chip, no dot on Invite pending, hidden Actions header, member count in description; DataTable gains hideHeader and showCount, muted headers,Kiosk: Copy link removed (Public links keeps it), Open kiosk moved to the Access tray header; idle timeout is one Base UI Autocomplete field (type a number or pick 2/5/10/15),Fixed stale ui-foundation assertion for sidebarNavigation(context, pathname)
- 2026-10-08T22:41:07.5356685+05:00 — Idle timeout field narrowed to w-20 with the min unit outside it; its list sizes to its labels; merged origin/dev (harness prompt, platform-admin paperwork) with no conflicts; pushed at 4c34090fe
- 2026-10-09T00:02:36.6032161+05:00 — Handed off for lead review: PR #277 against dev (head 1c7440766), CI green (check, validate), merges cleanly. Status stays change_open until the PR merges.
- 2026-10-09T00:12:09.8572435+05:00 — Fixed the deferred items on PR #277: phone settings menu as a sideways row, h1 on template loading/error states, DOM test for the paperwork toggle; still with lead for review
- 2026-10-09T01:17:07.4748665+05:00 — Pushed to PR #277 at 02fdb0a45: intake toolbar (status menu, no type filter), 12 audit events per page, direct Settings links, one skeleton style for every settings page, public links spacing/QR, team Name column, packets preloaded in the type dialog; make check green on 8ad970de6
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
My Wording:

Claude's Wording:

## Blueprint milestone

SDEV-369: the settings area redesign. Every settings page now shares one layout and one section style, and several pages need fewer clicks.

**Layout**
- Settings sits inside the normal app shell (app sidebar and header). The header shows only the page title, as the page's `h1`.
- A settings menu sits beside the app sidebar. Groups are General, Booking and Patients. The current page is marked by a grey pill only.
- `/settings` opens the first page you are allowed to see.
- The page column is `max-w-6xl`, centred in the space beside the menu.

**Sections ("trays")**
- `SettingsSection` is now a tray: a grey panel holding the title, note and main action, over a white card of rows split by hairlines.
- `SettingsRow` and `SettingsActionBar` (a sticky save bar) give every page the same row and save pattern.
- Clinic, Team, Audit logs, Scheduling, Public links, Kiosk, Intake and Notifications all use them. Loading skeletons match.

**Scheduling**
- Trays for Appointment types, Hours (Clinic hours, Holidays and closures), Locations and Providers.
- Clinic hours read in one line, e.g. "Mon – Fri 09:00–17:00 · Sat – Sun closed".
- The closures line shows only upcoming dates.
- Rows are edited from a pencil icon. First-time set-up keeps a text button.
- Clinic hours and Holidays and closures open their own dialogs: time zone and weekly hours in one, date exceptions in the other. Both still save the whole clinic schedule; if a save fails on the other part, that part appears so the error is never hidden.
- The read-only organization slug is no longer shown in the Clinic hours dialog.
- The dialogs drop the boxes around days and date exceptions.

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
- Quieter, smaller badges; a smaller Invite member button; no clinic name in the section or its dialogs.

**Audit logs**
- Columns are When, Action, Record and By. Each action has an icon, and record types use staff words ("Clinic", "Staff member", "Connected app"). Resource ids and names stay hidden.

**Notifications**
- The two tabs name each event for its audience: Patient messages read "The patient gets: “…”", Clinic activity rows are named by the staff alert ("Patient booked an appointment").
- The "Turn on/off all" buttons are gone.
- While "Send patient notifications" is off, the patient switches show off and are disabled. Saved per-event choices are kept, and come back when it is turned on. (The server already sends nothing while it is off.)

**Shared changes other pages get**
- `DataTable`: muted header text and a smaller footer (count and page buttons) for every table. New optional `hideHeader` (per column) and `showCount`; both default to the old behaviour.
- `SettingsSection`: its note now has the id `${id}-note`, so a control can point at it.
- `components/ui/combobox.tsx` is unchanged; the kiosk picker renders its own named chip-remove button.
- `QrImage` moved to `components/universal/data/qr-image.tsx`, unchanged.
- Theme: the `--sidebar` and `--sidebar-accent` tokens were adjusted, and a `sidebar-nested` token was added for second-level sidebars (AI inbox, chart sections).

Trade-offs:
- Kiosk no longer shows its address or a Copy link on its own page.
- Below `lg`, the settings menu is one row that scrolls sideways (group labels kept for screen readers), and the current page scrolls into view.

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
- `bunx biome check` on every changed web file (from `apps/web`): passes.
- `bun test --isolate` on every changed test file plus the scheduling, universal, settings, notifications, kiosk, public-links and `app/(staff)/settings` folders: 314 pass, 0 fail.
- `bun test tests/stack/{settings-ui,ui-policy,ui-review-regressions,ui-foundation,ui-tokens}.test.ts`: all pass.
- Screenshots of every settings page in light and dark at 1440px, and of both schedule dialogs.
- Browser check of the kiosk list motion: `enter 0.1s` / `exit 0.1s`, and none under reduced motion.

Review: four agent reviews (behaviour; accessibility and layout; the fixes; the later changes). Fixed: packet picker names, paperwork toggle leaving the form dirty, double `h1` on template pages, the silent archived and failed states on Public links, past closures leading the summary, the Open kiosk label, fields vanishing while you fix an error in the other schedule part, the paused switches' screen-reader reason, and formatting.

Earlier deferred items, now done: the compact phone menu (checked at 375px: no page-wide sideways scroll), an `h1` on template pages while loading or on error, and a DOM test for the paperwork toggle undo (`kiosk/__tests__/paperwork-toggle.dom.test.tsx`).

## Architecture and security impact

Web UI only. No API, data, tenancy or authorization changes. Settings menu visibility still comes from the same permission context.

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/277?autoLogin=true&ref=codesmith_pr_footer"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v3.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1794078045&installation_model_id=432349&pr_number=277&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F277&signature=365fc3545493f09e1bdd2d41f307c8c21e5f3a3939801f9e2f2b4778d9b3cacd"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need. Autofix is disabled.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->

<!-- engineering-memory:change-description:end -->
