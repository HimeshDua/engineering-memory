<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-330",
  "title": "Kiosk frontend: home cards and scheduling through the existing booker",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "ui/kiosk-frontend",
  "worktree": "\\\\wsl.localhost\\Ubuntu\\home\\hems\\projects\\summit-ehr\\.worktrees\\ui\\kiosk-frontend",
  "claimId": "9560f4d9-a548-4fe7-becd-b8a28b40d452",
  "startedAt": "2026-10-02T19:06:40.9311507+05:00",
  "updatedAt": "2026-12-31T23:30:36.7076597+05:00",
  "completedAt": "2026-10-05T15:54:53Z",
  "fixCount": 10,
  "relatedTaskIds": [],
  "overlapDecision": "Distinct: kiosk settings and intake work is already merged into dev; SDEV-330 only wires the kiosk home cards to the existing booker. User directed not to review other PRs.",
  "changeRequest": {
    "provider": "github",
    "id": "241",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/241",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "ui/kiosk-frontend",
    "title": "Schedule from the kiosk and polish the kiosk and its settings (SDEV-330)",
    "updatedAt": "2026-10-05T15:54:56Z",
    "mergedAt": "2026-10-05T15:54:53Z",
    "closedAt": "2026-10-05T15:54:53Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-330: Kiosk frontend: home cards and scheduling through the existing booker

## Summary
<!-- engineering-memory:summary:start -->
Patients can book an appointment at the clinic kiosk, with times in the clinic's own time zone, and the next person never sees the previous patient's session.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The kiosk has no scheduling path: patients at the kiosk should see a few action cards and be able to schedule an appointment through the existing public booker.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Frontend only: wire the kiosk home cards to the existing components and backend; reuse the public booker unchanged and the shared identity/lookup modules from SDEV-339, no parallel copies.
- Branch ui/kiosk-frontend is stacked on sdev-339-public-booking-flow-frontend (user choice) because the patient-facing booker exists only there; PR targets dev after SDEV-339 lands.
- Rebased onto feat/public-booking-6-public-links (top of the SDEV-339 split stack, PRs 232-237) with user approval; a merge was rejected because the split rewrote SDEV-339 history and conflicted widely.
- Kiosk requirement (user): kiosk is staff-run and on-site, unlike patient-facing /book, so the kiosk booker is fixed to the clinic (organization) timezone with no timezone picker.
- User correction: no edits on the /book side at all. Reverted the optional-timezone prop in shared booker files; kiosk timezone is handled only in kiosk files, so the booker timezone dropdown stays visible but starts at the clinic timezone.
- Kiosk settings redesign follows the user reference: flat Kiosk and On the kiosk sections with label/description/control rows, Live/Off StatusChip, Open kiosk as foreground underlined link (primary-as-text is 2.24:1 in dark), compact idle timeout. Card-based and status-strip versions were rejected.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Kiosk Schedule an appointment card now renders the existing public OrgBookingEntry for the kiosk org slug (kiosk slug is the organization_slugs value), with a Back to home button; falls back to the old read-only type list when no valid slug.
2. Kiosk clears the booker sessionStorage session whenever it is not on the schedule screen (load, Back to home, idle timeout) so the next person cannot resume a previous patient; kiosk slug redirect now uses isOrgSlug instead of an inline regex.
3. Kiosk page metadata: clinic-named title, description and Open Graph via publicClinicName, generic fallback, Summit favicons, still noindex (commit c712ad44, local only).
4. Kiosk service and kiosk intake entry use isOrgSlug instead of identical inline slug regexes (same pattern and 80-char limit).
5. Self-review fix: booking session is cleared whenever the booker is not shown (not only when screen is not schedule), so disabling scheduling mid-session no longer leaves the patient session in the tab; covered by a new test step.
6. Code-only dedup: kiosk scheduling tests merged into the existing kiosk DOM fixture (separate fixture and runner deleted); kiosk catalog uses one capped-search helper for packets and appointment types.
7. OrgBookingEntry takes an optional timezone; when given it fixes the zone and omits onTimezoneChange, and OrgBooker, BookingWorkspace and SchedulingCalendar show the zone as read-only text when onTimezoneChange is absent. /book and staff callers unchanged. Kiosk passes data.timezone.
8. New apps/web/src/components/kiosk/kiosk-booking.tsx loads the clinic catalog and renders the unchanged BookingWorkspace starting in the kiosk clinic timezone; public-kiosk uses it instead of OrgBookingEntry.
9. Kiosk settings page UI/UX: two cards (Kiosk; On the kiosk) like Notifications, whole-row toggles, packets shown only with paperwork on, updated scheduling copy, generic intro removed, max-w-4xl. Logic unchanged. New SSR test settings-form.test.tsx; ui-policy, lint:css, kiosk tests pass; browser save + Open kiosk verified. Uncommitted.
10. Kiosk settings v2: no status badge; state-aware Enable description; Kiosk address row with Copy link/Open; locked-reason notice (archived or view-only); inline packet validation incl. empty state with link to templates; thin layout skeleton; load error by cause (403 no retry, offline, server with Try again). Logic unchanged. 5 SSR tests; ui-policy, lint:css, biome, tsc, kiosk tests pass; every state checked in browser. Uncommitted.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/web/src/components/kiosk/public-kiosk.tsx; new apps/web/src/components/kiosk/__tests__/kiosk-scheduling.dom.test.tsx with fixtures/kiosk-scheduling.dom.tsx.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- New kiosk scheduling DOM tests failed first, then pass; existing intake kiosk DOM tests pass; biome check and apps/web tsc clean.
- Containers rebuilt from the kiosk worktree (compose watch moved off SDEV-339); headless Chromium on localhost kiosk northstar-family-medicine: home cards, Schedule an appointment opens the live public booker with clinic catalog, Back to home returns, no page errors.
- On the stack tip: bun run typecheck, lint, and test:unit all pass (2332 pass, 0 fail).
- After dedup and fix: typecheck, lint, test:unit pass (2331 pass, 0 fail); merged session test fails when the clearing line is removed. Changes uncommitted.
- Clinic-timezone kiosk test failed first then passes; full typecheck, lint, test:unit pass (2331 pass, 0 fail). Uncommitted.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-02T19:06:40.9311507+05:00 — Task claimed.
- 2026-10-02T19:20:00.5919944+05:00 — Kiosk scheduling wired and verified locally; changes uncommitted in the worktree awaiting user review. Full booking through identity code not yet exercised in the browser.
- 2026-10-02T19:28:05.5385215+05:00 — Committed 741d3952 on ui/kiosk-frontend (local only, not pushed).
- 2026-10-02T19:32:40.6163951+05:00 — Cleanup commit ff5ebc10 (kiosk files only): shared home button, metadata owned by page, slimmer test fixture; kiosk tests, lint and web tsc pass; local stack stopped with make down. Three local commits, not pushed.
- 2026-10-02T19:33:39.0425819+05:00 — Squashed into one commit 315dd65c and pushed ui/kiosk-frontend to origin (stacked on sdev-339-public-booking-flow-frontend). No PR yet.
- 2026-10-02T22:16:52.6527053+05:00 — Force-pushed single commit a7f8f399 on ui/kiosk-frontend, based on feat/public-booking-6-public-links. No PR yet; PR should target that branch until the stack merges.
- 2026-10-02T22:43:09.0727157+05:00 — No /book-side files changed vs branch parent; typecheck, lint, test:unit pass (2331/0). Uncommitted. The public-booking stack branches were rewritten on origin (6-public-links now 0ecf399e); branch still sits on old tip ee71dc3c and needs a rebase.
- 2026-10-02T22:50:32.9010704+05:00 — Committed 3248553e (clinic timezone, session fix, test and catalog dedup) on top of a7f8f399; local only, not pushed, still on old stack tip.
- 2026-10-02T23:06:40.1757497+05:00 — Pushed 3248553e to origin/ui/kiosk-frontend (fast-forward, no force). Branch still based on the old stack tip ee71dc3c; moving onto the rewritten stack and squashing awaits user approval for a force-push.
- 2026-10-02T23:22:57.6414463+05:00 — Rebased onto rewritten stack tip 31292816 and squashed to one local commit 5ed4dca8; KioskBooking updated for the new BookingWorkspace (no bookable prop, provider photo URLs). No /book-side files changed; typecheck, lint, test:unit pass (2331/0). Not pushed: needs force-push approval.
- 2026-10-05T14:45:21.5385220+05:00 — Force-pushed 5ed4dca8 to origin/ui/kiosk-frontend (lease on 3248553e); one commit on feat/public-booking-6-public-links 31292816. No PR yet.
- 2026-10-05T15:16:41.5906061+05:00 — Merged origin/dev (22 commits: chart labs, referrals, visit summaries, billing) into ui/kiosk-frontend as 7d27bdb4, no conflicts; typecheck, lint, test:unit pass (2434/0). Local only. Docker now native in WSL; make setup ran from this worktree.
- 2026-10-05T16:17:45.5295918+05:00 — Committed 3be0fb4a (kiosk settings redesign, toasts, scheduling readiness, kiosk home and skeletons) on top of the dev merge 7d27bdb4; local only, 24 commits ahead of origin.
- 2026-10-05T16:29:46.6574502+05:00 — Pushed ui/kiosk-frontend 5ed4dca8..46bdf34f (fast-forward): dev merge plus kiosk polish, sidebar icon, cleanup and scheduling copy commits. No PR yet.
- 2026-10-05T17:22:13.4945576+05:00 — Local commits 414d63bd (booker scales on xl/2xl everywhere, user-approved shared edit), 877d0786 (kiosk timezone read-only via optional onTimezoneChange; /book unchanged, user-approved), 0fdcb042 (kiosk header/footer responsive, icon-only back). Plus earlier f1978bd6, cda86766, 03a9af1d. Not pushed.
- 2026-10-05T17:31:53.8582381+05:00 — Merged origin/dev (PRs 232, 233 landed) as f5ed59bc, pushed; opened PR 241 against dev. Must merge after 234-237; diff includes their commits until then.
- 2026-10-05T18:53:08.3508392+05:00 — Public-booking stack 234-237 merged into dev; rebuilt kiosk work as one commit b0738f95 on latest dev and force-pushed ui/kiosk-frontend (user approved). PR 241 now 18 files +1056/-294. Full typecheck, lint, test:unit pass (2450/0). Old tip kept as local branch kiosk-backup-c1b6b318.
- 2026-10-05T18:59:47.6733666+05:00 — Pushed c047da37: removed 17 descriptive comments (kept 3 why-comments) and shared one SwitchRow in kiosk settings; PR 241 now 18 files +1041/-282. Lint, web typecheck, 78 kiosk/scheduling/ui-policy tests pass.
- 2026-10-05T19:01:25.5163825+05:00 — Handed off for lead review: reviewer is reviewing PR 241 (head c047da37). Status stays change_open until the PR merges.
- 2026-10-05T15:54:53Z — Change request merged.
- 2026-12-31T23:30:36.7076597+05:00 — Summary edited after the task closed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
My wording: Updated booker component, Now the kiosk booker's timezone is based on the organization (not on the user's browser time), added skeletons/error handling on kiosk settings, imrpove responsiveness of header and footer of kiosk with imrpovement of UI. added basic SEO info like title and favicon.

https://www.loom.com/share/f98066b7e91d42b2b8b16df57bebca58


Claude's Wording:

### What changes for users

**Patients at the kiosk**
- **Scheduling:** "Schedule an appointment" opens the clinic's booker. Times are fixed to the **organization's timezone**, which is shown but can't be edited.
- **First screen:**
  - a greeting for the clinic's time of day
  - one card per enabled action
  - a note that the screen resets after the idle timeout
- **Errors:** clear branded screens for "this kiosk isn't available" and "we can't reach the clinic", each with **Try again**.
- **Layout:** lightweight loading skeletons in place of the spinner, and a header and footer that work from phones to large displays.

**Staff in Settings → Kiosk**
- **Layout:** two simple sections, *Access* and *On the kiosk*.
- **Kiosk address:** copy it or open it in one click.
- **Clear reasons:** why settings are locked (archived clinic, or view only), and why scheduling can't be turned on yet (turn on online booking for an appointment type first).
- **Feedback:**
  - a missing intake packet is flagged next to the packets
  - a toast on save and on failure
  - load errors that say whether access, the connection or the server is the problem


<!-- engineering-memory:change-description:end -->
