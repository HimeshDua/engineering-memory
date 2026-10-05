<!-- engineering-memory:metadata:start
{
    "schemaVersion":  1,
    "companyId":  "zikrainfotech",
    "projectId":  "summit-ehr",
    "taskId":  "SDEV-330",
    "title":  "Kiosk frontend: home cards and scheduling through the existing booker",
    "status":  "change_open",
    "repositoryKey":  "github.com/summit-ehr/summit-ehr",
    "branch":  "ui/kiosk-frontend",
    "worktree":  "\\\\wsl.localhost\\Ubuntu\\home\\hems\\projects\\summit-ehr\\.worktrees\\ui\\kiosk-frontend",
    "claimId":  "9560f4d9-a548-4fe7-becd-b8a28b40d452",
    "startedAt":  "2026-10-02T19:06:40.9311507+05:00",
    "updatedAt":  "2026-10-05T12:31:39Z",
    "completedAt":  null,
    "fixCount":  10,
    "relatedTaskIds":  [

                       ],
    "overlapDecision":  "Distinct: kiosk settings and intake work is already merged into dev; SDEV-330 only wires the kiosk home cards to the existing booker. User directed not to review other PRs.",
    "changeRequest":  {
                          "provider":  "github",
                          "id":  "241",
                          "url":  "https://github.com/Summit-EHR/summit-ehr/pull/241",
                          "state":  "open",
                          "isDraft":  false,
                          "sourceBranch":  "ui/kiosk-frontend",
                          "title":  "Schedule from the kiosk and polish the kiosk and its settings (SDEV-330)",
                          "updatedAt":  "2026-10-05T12:31:39Z",
                          "mergedAt":  null,
                          "closedAt":  null
                      }
}
engineering-memory:metadata:end -->

# SDEV-330: Kiosk frontend: home cards and scheduling through the existing booker

## Summary
<!-- engineering-memory:summary:start -->
Not recorded yet.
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
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Blueprint milestone

SDEV-330 ΓÇö Kiosk frontend. The kiosk's **Schedule an appointment** card now opens the clinic's public booker, and the kiosk and its settings page get a full UI pass.

**Merge after #234 ΓåÆ #235 ΓåÆ #236 ΓåÆ #237.** This branch is built on the public-booking stack, so until those land the diff also shows their commits (6b885b4c, 34be63cb, 2d4d6c52, 31292816). The kiosk work is the 11 commits from 5ed4dca8 onward. Merge with a merge commit or "rebase and merge", not squash.

- **Kiosk scheduling:** the schedule card opens the unchanged public booker, fixed to the organization's timezone: shown, not editable. The booker's verified-patient session is cleared whenever the booker isn't on screen (load, back home, idle timeout, scheduling turned off), so the next person at the kiosk can't reopen the previous patient's appointments.
- **Kiosk screens:**
  - greeting by clinic time, action cards and a privacy note with the idle timeout
  - branded "isn't available" and "can't reach the clinic" screens with Try again
  - thin loading skeletons
  - responsive header (icon-only back, clinic name, clock) and footer
  - clinic-named page title and description, still noindex
- **Kiosk settings:**
  - flat Access and On the kiosk sections
  - copyable kiosk address
  - locked-state reasons, and the packet error shown inline
  - load errors by cause
  - save and error toasts
  - the scheduling option is disabled, with a pointer to Scheduling, while the clinic has nothing bookable online
- **Shared booker (two small changes):**
  - It grows 1.1├ù at `xl` and 1.2├ù at `2xl` everywhere it renders.
  - The timezone change handler is optional; without it the timezone shows as text. `/book` still passes one, so its dropdown is unchanged. Only the kiosk leaves it out.
- **Tidy-up:**
  - The kiosk slug checks use `isOrgSlug`.
  - The kiosk catalog shares one capped search.
  - Kiosk now has its own sidebar icon.
  - Copy-only tests were removed.

## Verification

- [x] Tests were added or updated first
- [x] Narrow test command and result are listed below
- [ ] Fresh `make check` passes (not run; the commands below were run instead)
- [x] Review findings are resolved or explicitly deferred
- [ ] Documentation reflects command, configuration, or architecture changes (no command or configuration changes)
- [x] No secrets, PHI, production identifiers, or unredacted logs are included
- [ ] Lifted code has provenance headers, an immutable source revision, a ledger row, and direct tests (no lifted code)

Checks:
- `bun scripts/workspace-bin.mjs tsc --build --pretty false`: passes.
- `bun test --isolate apps/web/src/components/kiosk apps/web/src/components/universal/intake/__tests__/public-packet-start.test.tsx apps/web/src/components/scheduling apps/api/tests/scheduling apps/api/tests/intake-delivery apps/api/tests/lib`: 277 pass, 0 fail, after merging current `dev`.
- `bun run test:unit`: 2434 pass, 0 fail, run earlier on this branch before the later kiosk commits.
- `bun test tests/stack/ui-policy.test.ts` and `bun run lint:css`: pass.

Checked in a browser on the local stack, light and dark, 390px to 1920px:
- kiosk home and booker; the booker uses the organization timezone even when the device is set to Asia/Karachi
- the not-available and offline screens
- every kiosk settings state: saved, editing, packet error, loading, 503, 403, toasts

Not checked in a browser: the staff Schedule dialog at `xl`/`2xl` sizes after the booker scaling.

## Architecture and security impact

- Frontend only, apart from the kiosk API swapping inline slug regexes for the equivalent `isOrgSlug`. No new endpoints, migrations or authorization changes.
- The kiosk reuses the public booking API and its session and rate limits. On a shared device, the client-side session clearing above is the safety measure.
- Known limits, out of scope here:
  - Kiosk bookings are tagged and capped as online bookings.
  - All devices behind one clinic IP share the public booking rate limit.

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/241?autoLogin=true&ref=codesmith_pr_footer"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v2.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v2.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v2.svg"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1793795499&installation_model_id=432349&pr_number=241&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F241&signature=90d2808638f9d4cd23d1b84d30e04fdd5d1ff1e52b65da822421dc89e20b414b"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need. Autofix is disabled.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
