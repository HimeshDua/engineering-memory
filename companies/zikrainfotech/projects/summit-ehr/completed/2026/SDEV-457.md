<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-457",
  "title": "Show Summi mascot on Assistant home and sidebar",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-457-summi-universal",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-457-summi-universal",
  "claimId": "b8d8f159-55c0-4f99-a86f-b1f85eb4189c",
  "startedAt": "2026-10-26T21:39:45.5065582+05:00",
  "updatedAt": "2026-10-29T11:47:07Z",
  "completedAt": "2026-10-29T11:47:07Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Keyword-only matches; no open PR touches chat-landing or the sidebar brand mark",
  "changeRequest": {
    "provider": "github",
    "id": "509",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/509",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/sdev-457-summi-universal",
    "title": "SDEV-457: Summi across empty, error and sign-in pages",
    "updatedAt": "2026-10-29T11:47:10Z",
    "mergedAt": "2026-10-29T11:47:07Z",
    "closedAt": "2026-10-29T11:47:07Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-457: Show Summi mascot on Assistant home and sidebar

## Summary
<!-- engineering-memory:summary:start -->
Plush Summi guides staff through sign-in, errors, empty lists, no search results and schedule setup, with work still local.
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
- New SummiMark (brand/summi-mark.tsx) reuses login art; eyes moved there so sign-in and the mark share one drawing; sidebar crops body, home adds props; clinic logo still wins on home.
- User rejected the clay login art as generic; new plush Summi art (Codex imagegen) in public/summi; peek.webp leans on the composer stack (z-20 over composer z-10), face.webp in sidebar; login page untouched, restyle is a separate ticket.
- Greeting is a handwritten Caveat note beside Summi with a sketched arrow (user asked to leave the design system here); Caveat is the single scoped exception to Inter-only, via root --font-caveat (next/font cannot load in bun tests), guarded by mira-migration test and a PROVENANCE row.
- Summi's purpose: handwritten starters under the composer (find a patient, summarize a chart, draft a referral letter), each backed by a real agent tool; click fills the draft and focuses the composer; shown only while the draft is empty so it never overwrites typing.
- Starter list removed at user request: Summit is a business product, the Assistant home must not look that different from the rest of the app.
- Tried three alternative mascots in brand colours (flat vector, goat medic, abstract peak); user rejected all and kept the plush Summi as built.
- Motion is CSS only in globals.css: rise-in, note fade, arrow pen-draw, 5s breathing, tilt while a draft is typed (:has textarea not placeholder-shown, not focus, since focus may persist); reduced motion stops it. Lightning CSS drops rotate beside transform, so the tilt lives inside transform.
- CSS transform motion (breathe, tilt, rise) reverted at user request; user wants real frame animation from multiple generated images instead.
- Frame animation: Codex edited base art into look, wave, blink; only the changed region was pasted back on the base with a feathered edge, so frames are pixel-aligned; CSS swaps frame opacity (wave on open, blink every 5.2s, look while a draft is typed).
- Summi animates by frame swaps only and never moves; each new frame fades in over the old one, which stays opaque for 90ms (keyframes, since Chrome skips 0s transitions)
- Wave starts 1.2s after mount and only once every frame has decoded; earlier it overlapped page load work and stuttered
- Sidebar Summi uses icon art drawn for small sizes (no stethoscope) in a brand-colour ring that echoes the Summit logo circle; lazy-loaded so the sidebar preloads nothing
- Summi removed from the sidebar on request; sidebar keeps the Summit logo as on dev, Summi lives on the Assistant home only
- Fresh mascot study at user request (existing art not consulted): Saint Bernard rescue pup, forehead blaze drawn as the Summit peak, brand-blue collar with peak tag; pika draft dropped because it read as a mouse
- Vector SVG builder is the source of truth (9 frame poses, head-only icon under 32 px); Codex GPT-6.1 Sol high + imagegen painted 5 renders from its reference PNG; placement verdicts: use on marketing, sign-in, Assistant, empty states, errors, kiosk, email; sparingly on sidebar, setup done, Assistant working; avoid on clinical alerts and charts
- User found the calm pup decent but not startup-like or emotional; v3 keeps the pup and adds eye whites, thick brows, a signature flipped listening ear, a full-body pose per feeling with feet anchored, saturated orange, blue bandana, sun-yellow accent, no blush
- User chose the plush Summi already on the branch over the v3 pup (it is vibrant and blinks); the mascot study page now shows the plush frames, its live timing and a placement template where Summi leans on the main card; the pup drafts stay as an Explorations tab. No code change was made for the pup
- Four plush frames (thinking, happy, oops, sleepy) drawn with Codex gpt-6.1-sol high as face-only edits of the base art, pasted back through a feathered face mask so each lines up with the base; thinking reuses the raised-paw frame. Study page only, no branch code changed.
- Placement mockups on the study page rebuilt as app-shell mocks (rail, header, panel, real buttons, inputs, lists) so each card reads like the live app.
- Added peek-think/happy/oops/sleepy to apps/web/public/summi and a SummiStill component (one still mood, same lean as SummiPeek); oops now leans on the shared ApplicationFallback card, so the 404 and root error pages show it.
- Sleepy on the empty Today day is waiting: /today exists only on dev, and the branch is 249 commits behind; merging dev would sync into the running stack on :3000, so it needs the user's go-ahead.
- Oops frame redrawn (option C, 'oh no'): Summi's own glossy eyes, raised worried brows, small o mouth, sweat drop. The first version had off-model ringed eyes and faded brows from a too-small paste-back mask; the new mask is [230,158,135,62].
- Puff's base art is plush option A (.tmp/summi-mascot/puff/puff.webp, 480x381, paws 11.02% over the edge, centred). Product use of Puff is still undecided; no code changes.
- Puff sign: keep Hi! (Welcome! barely reads at ~70px); sign-big frame not used
- Team chose Summi only (2026-10-27); Puff dropped. Puff never reached branch code; its art and the two approach pages stay as reference only
- New scope (2026-10-28): /ai stays hidden, so Summi goes on universal pages: 404 and crash page (oops), page-level staff lists when empty (calm, blinking) or no match (new magnifier frame), and later sign-in (plush full body). Never in patient chart, visit or chart modules; patient-facing kiosk and /book keep their icon empty states.
- No root app/not-found.tsx: there is no root layout (one per route group), so it would sit above every html. (public)/not-found.tsx covers start/[code]; staff notFound() is only hidden /ai, so staff keeps the default until ApplicationFallback has an embedded variant (avoids nested main).
- Search frame drawn with Codex from peek-wave-mid (variant B: eye seen through a green plush lens), pasted back with .tmp/summi-mascot/tools/{align,frame}.mjs (crop 135,48,1267x934 to 384x283).
- Sign-in art replaces files in place (summi-body/props/small.webp) so nothing is deleted; oops replaces the head shake; oops shows even with motion paused since a frame swap is feedback, not motion.
- Empty lists use the tray (option B): full-width bg-muted/60 tray with Summi peeking over it, title names the search, and a way-out button (Clear search, Show all kinds, Show all referrals). Floating bordered card rejected as bad UX (reads as an orphan popup). patientEmptyState now takes the search text, not a boolean.
- Sign-in Summi: eyeless plush body plus two eye sprites that follow the pointer, or the caret while typing; shut, smile and oops stay whole-frame swaps; the look frame was removed. Paused or reduced motion keeps the eyes centred.
- Split plan (proposed 2026-10-29): 5 stacked PRs off dev: 1 calendar overlay fix, 2 Summi component plus 404 and crash pages, 3 empty lists with DataTable and all callers, 4 schedule setup cards, 5 sign-in plush stage with moving eyes. Waiting on the go to push the umbrella and open PRs.
- No split (2026-10-29): too small for an umbrella, so PR #509 merges directly; the 5-PR split plan is dropped and the umbrella wording removed.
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
- Biome lint and format on edited files, web tsc, chat-ui and brand tests pass; live /ai screenshots desktop and mobile as provider on local stack.
- Live rAF sampling on local /ai: frame never below full opacity, holds match the timeline, rect constant 188.8x139.13; look frame shows while typing; chat-ui and mira-migration tests, tsc, stylelint and biome on edited files pass
- Live /ai on localhost:3000 as the seeded provider: frames ran base, wave-mid, wave, wave-tilt, then blink
- Study page v4: headless Chromium previews of frames, 12 placements and dark mode; no console errors, no mobile overflow; frames checked by eye against the base.
- Mood frames commit: application-fallback test 2 pass, biome check clean on 3 edited files, apps/web tsc --noEmit clean. No browser check of the 404 yet.
- Oops redraw: compared current vs three Codex options at full size and on a 144px 404 card in light and dark; drift outside the face 6/255; same bytes on branch and study page v5.
- biome lint+format on 24 edited files clean; bun test empty-list, application-fallback, data-table, patient-empty-state pass; tsc --build clean; curl of an unknown URL returns 404 with peek-oops.webp. No browser check yet.
- tsc clean; biome lint+format clean on edited files; application-fallback tests 5 pass; auth tests 21 pass (agent run); curl /signin 200 lists all seven plush frames; /nope serves the tray card. No browser check by me.
- Headless Chromium on :3000 (2026-10-28): 404 centred light/dark/phone with theme class; sign-in frames open>look>shut>oops>happy switch live; no-match on Patients, Schedule list, Inbox faxes, Library, Intake forms; calm Nothing booked light/dark with summi-blink 5s, reduced motion stays still; /start/<bad> 404 shows oops. No fixes needed.
- tsc clean after both merges; ui-shell 10 pass; patient-empty-state 5, empty-list 2, data-table 11, referrals-view 22, inbox 39, faxes-view 8, inbox-location 1 pass; browser: Inbox tasks/faxes/referrals and Patients no-match in light+dark, Clear search empties the box and restores the list; only API failure is the expected local 503 fax-not-configured.
- Codex second opinion (gpt-6.1-sol medium) found one real issue: paused or reduced-motion sign-in kept the render loop running after a pointer move (parDone compared to the pointer target, not the eased goal). Fixed; browser count of idle frames is now 0 with reduced motion.
- Browser on :3000: week-view chips blur under the setup card in light and dark (before: sharp). Sign-in eyes follow pointer and caret in light and dark, password shuts them, paused and reduced motion keep them still, 0 idle frames. Auth tests 21 pass, schedule-calendar test passes, tsc clean, biome clean on edited files.
- Review fixes: tsc clean, biome clean on 6 files, empty-list 3, auth-stage-frame 3, public-booking dom 2 tests pass; lazy load checked on a local page (desktop 6 fetches, phone 0)
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-26T21:39:45.5065582+05:00 — Task claimed.
- 2026-10-27T15:06:46.3987381+05:00 — Mascot study artifact published: https://claude.ai/artifact/Gz9cHLVfDtvT5jyxRZoLvR (no app code changed)
- 2026-10-27T15:38:06.7232067+05:00 — Mascot study v3 republished to the same artifact link with six new Codex renders (GPT-6.1 Sol, high); still no app code changed
- 2026-10-27T16:38:06.3764649+05:00 — Study page v6 trimmed for sharing: pup Explorations tab, localhost screenshot, builder notes and branch/tool mentions removed; ten frames in one grid. Previewed light, dark and 390px: no errors, no overflow.
- 2026-10-27T17:35:43.3731915+05:00 — Plush Puff drafted with Codex (gpt-6.1-sol high) from the Summi and Puff proposal's design plus Summi's style; magenta-keyed cut-outs, paws ~11% over the edge like Summi. Size sheet in .tmp/summi-mascot/puff. No code changes.
- 2026-10-27T18:04:31.6584024+05:00 — Puff frames drawn as Codex edits of base A (wave, cheer, drizzle with o mouth, pillow, sign); measured 0 px drift, pasted back only changed pixels (2-15% of canvas), shared 560x443 crop, edge 17.61% from bottom, centre 50.14%. Files in .tmp/summi-mascot/puff/frames. No code changes.
- 2026-10-27T18:29:29.1508710+05:00 — Puff fixes: pillow z's redrawn as white felt with navy outline (readable on dark); two bigger signs, 'Welcome!' and 'Hi!', both read at 70 px, Hi! clearly. Shared crop now 560x445, edge 17.91% from bottom, centre 50.10%. Summi study page republished as v7 (shorter Summi tab) on request.
- 2026-10-27T18:32:50.1046306+05:00 — Study page v8: Puff tab added (seven frames, five scenes with Summi, six rules) and Puff beside Summi in the header. Previewed light, dark and 390px: no errors, no overflow.
- 2026-10-27T18:44:31.2873902+05:00 — Summi and Puff duo artifact published: https://claude.ai/artifact/VWZx82dpiLiz78Ny9xUudy (Summi primary, Puff assistant, frame-swap animations, eight Summit placements; Hi sign pending choice)
- 2026-10-27T18:58:25.4762729+05:00 — Two mascot approaches for team decision: A Summi leads (https://claude.ai/artifact/VWZx82dpiLiz78Ny9xUudy), B Puff in the app with Summi on website and sign-in (https://claude.ai/artifact/S2Dj86KcbCtg4LxBx3grJd); pages cross-link and list trade-offs
- 2026-10-27T21:10:05.3346926+05:00 — Summi study page v9 republished Summi only (Puff tab and header Puff removed): https://claude.ai/artifact/Gz9cHLVfDtvT5jyxRZoLvR
- 2026-10-27T22:27:46.4923950+05:00 — Team dropped Puff: plush Summi is the only mascot; study page v9 is Summi only. Branch has 15 commits, merged with origin/dev at 7f944e9f7, local only (no origin copy, no PR), 235 commits behind dev now
- 2026-10-28T18:15:00.4306036+05:00 — Task rebound: Scope changed: /ai is hidden (SDEV-464); umbrella branch from dev for errors, empty lists and sign-in. Old branch parked; bundle and worktree copy in ~/backups.
- 2026-10-28T18:27:54.1710501+05:00 — Four local commits on feat/sdev-457-summi-universal: Summi oops on 404/crash pages, EmptyList (empty=calm blink, no-match=magnifier) in DataTable, staff list empties (patients, schedule, faxes, referrals, library, team, audit, templates, admin orgs); patients EmptyState deleted. No PR yet by request.
- 2026-10-28T18:45:00.1510684+05:00 — 404/crash: wrapped in ThemeProvider (logo half-missing under OS dark mode was a dev bug: standalone documents had no theme class), card restyled as a settings tray, logo out of flow so Summi+card centre on screen. Sign-in: plush body A (fuzzy) chosen; frames look/shut/happy/oops; SVG eyes, gaze, float, sway and nope shake removed; frame picker is a pure tested function.
- 2026-10-28T21:17:32.5543637+05:00 — Schedule setup cards (attention dialog and calendar lock) now show calm Summi instead of the warning/calendar icon tile; Summi sits on a wrapper outside the scrolling dialog. Browser-checked light, dark and a 640px-tall viewport.
- 2026-10-28T21:51:50.9299031+05:00 — Merged origin/dev (12 commits, today->schedule rename) and open PR 403 branch feat/sdev-403-fax-inbox (unified fax+referral Inbox) into the umbrella at the user's request; resolved nav.ts imports, ui-shell test (/ai hidden, no /fax or /referrals nav), took the PR's deletion of referral-tracker. Split PRs must exclude PR 403's diff.
- 2026-10-28T22:04:14.8030604+05:00 — Refresh verified a clean Summi worktree at 873d77f6e on feat/sdev-457-summi-universal. Latest commit gives empty-list trays clearer search text and a way out. Live remote lookup found no branch and the open PR list has no Summi PR. Dev and the PR403 umbrella are merged into this local branch; eventual splits must exclude the PR403 changes. Existing verification remains historical; no application checks were rerun.
- 2026-10-28T22:09:32.1836131+05:00 — After screenshot (Inbox tasks empty (calm)): C:\Users\User\Pictures\demo-shots\week-of-2026-10-26\SDEV-457-after.png
- 2026-10-28T22:09:37.5311354+05:00 — After screenshot (Inbox referrals no match): C:\Users\User\Pictures\demo-shots\week-of-2026-10-26\SDEV-457-after-2.png
- 2026-10-28T22:09:44.6192755+05:00 — After screenshot (404 page): C:\Users\User\Pictures\demo-shots\week-of-2026-10-26\SDEV-457-after-3.png
- 2026-10-28T22:09:50.5116919+05:00 — After screenshot (Schedule list no match): C:\Users\User\Pictures\demo-shots\week-of-2026-10-26\SDEV-457-after-4.png
- 2026-10-28T22:09:58.4074867+05:00 — After screenshot (Schedule list Nothing booked): C:\Users\User\Pictures\demo-shots\week-of-2026-10-26\SDEV-457-after-5.png
- 2026-10-28T22:10:02.4538556+05:00 — After screenshot (Sign-in plush Summi (dark)): C:\Users\User\Pictures\demo-shots\week-of-2026-10-26\SDEV-457-after-6.png
- 2026-10-28T22:30:09.8088856+05:00 — Fixed: on the Schedule week view, appointment chips (z-index 10 plus column) painted over the setup overlays (z-10); the calendar wrapper is now isolate.
- 2026-10-29T15:57:48.0716116+05:00 — PR #509 umbrella opened; review video recorded by Codex and published (8 of 9 scenarios pass; calendar test used a wrong selector). CI check and validate green, mergeable.
- 2026-10-29T16:29:51.7859425+05:00 — Review fixes 9aa0455ef: one EmptyList with a plain icon variant for kiosk and /book (HTML byte-identical), lazy stage images and low-priority face frames on sign-in; calm Summi on the setup card kept by reply, no design change
- 2026-10-29T11:47:07Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
<!-- summit-pr-video:15f94323c824532b:start -->
### PR acceptance review
PR head: 1beef94843e45519101574d25eeb990e00025605
Result: **FAILED** · 9 scenarios · 120.0 seconds
Scope: web behavior against the shared local backend

https://github.com/user-attachments/assets/492b8e0d-2883-46c0-b620-52e8d4311b5a
<!-- summit-pr-video:15f94323c824532b:end -->

## Review video notes

- 8 of 9 scenarios pass: sign-in, 404, patients, schedule list, inbox (tasks, faxes, referrals), templates, library and admin organizations.
- The calendar scenario is marked failed because the test used the wrong button name. The setup card itself works; it was checked in the browser separately.
- Not in the video: the crash page (it needs a real render error), and Team (it has no search box, so it has no no-match state).
- Some clips open on a short loading skeleton before the page appears.

## Summary

SDEV-457: the plush Summi mascot appears where the app has nothing else to show. Staff see a friendly, consistent state instead of a bare line of grey text, and every no-match state names the search and offers a way back.

## What changes for users

- **Sign-in.** A plush Summi on the brand stage. Its eyes follow the pointer, or the caret while someone types. They close for a hidden password, smile after sign-in, and look worried after a failed attempt. Paused or reduced motion keeps the eyes still.
- **404 and crash pages.** One centred card in the settings tray style, with Summi peeking over it. Both pages now follow the light or dark theme.
- **Empty and no-match lists.** One shared tray with Summi peeking over the top, across Patients, Schedule, Inbox (tasks, faxes, referrals), Settings (team, templates, library, audit) and Admin organizations. No-match states name the search and offer "Clear search" or "Show all".
- **Schedule setup cards.** Summi sits on the "Finish schedule setup" and setup-lock cards.
- **Bug fix.** On the week calendar, appointments showed sharp through the setup overlay. The calendar is now its own stacking layer, so the overlay covers every chip.

Summi never moves. It changes only by swapping drawn frames (blink, search, oops), and the eyes on sign-in are the one exception the team asked for.

## Where to see Summi

| Route | Who | How to see it | Summi |
|---|---|---|---|
| `/signin` | Signed out | Move the mouse, type an email, click Password | Plush body; eyes follow the pointer and caret, shut for the password |
| Any unknown URL, e.g. `/no-such-page` | Anyone | Open the URL | Peeks over the "Page not found" card |
| Crash page (`global-error`) | Anyone | Any unhandled page error | Worried peek over the error card |
| `/patients` | Staff | Search a name that doesn't exist; or filter to an empty status | Search peek; "Clear search" brings the list back |
| `/patients`, Deleted tab | Staff who review deletions | Open Deleted with none deleted | Calm peek, "No deleted patients" |
| `/schedule` (List) | Staff | Search a name that isn't booked; or a day with no visits | Search peek, or "Nothing booked" / "All caught up" |
| `/schedule?view=calendar` | Staff | A clinic with setup left to do | Summi on top of "Finish schedule setup" and the setup-lock card |
| `/inbox` | Staff | Search tasks with no match, or a view with no tasks | Search or calm peek; "Clear search" / "Show all kinds" |
| `/inbox?view=faxes` | Staff | Search with no match, or no faxes | "No faxes match this view." / "No faxes yet." |
| `/inbox?view=referrals` | Staff | Search with no match, or no referrals | "No referrals match this view." with "Show all referrals" |
| `/settings/team` | Clinic admin | Show inactive with none inactive | "No inactive members." |
| `/settings/templates` | Clinic admin | Search a form name that doesn't exist | "No forms match …" |
| `/settings/library` | Clinic admin | Search with no match | "No templates match your search." |
| `/settings/audit` | Clinic admin | A clinic with no audit events | "No audit events for this clinic yet." |
| `/admin/organizations` | Platform admin | Search with no match | "No matching organizations." |

Chart, visit, kiosk and `/book` pages have no Summi.

## Review notes

- `Summi` in `components/universal/brand/summi.tsx` holds a small mood table (calm, oops, search) that maps to peek images in `public/summi`.
- `EmptyList` in `components/universal/feedback/empty-list.tsx` is the one empty state. `DataTable`'s `empty` setting changes from text to `EmptyList` props, so all its callers change together.
- The sign-in stage swaps whole frames for shut, happy and oops faces. The open face is an eyeless body with two eye images on top. Its render loop stops once the background and eyes settle.
- `global-error` and `global-not-found` are standalone documents. They now wrap a `ThemeProvider`, because the logo followed the OS theme while the page tokens did not.

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/509?autoLogin=true&ref=codesmith_pr_footer"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v3.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3-3x.png" width="162" height="28"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1795860019&installation_model_id=432349&pr_number=509&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F509&signature=1cdb89ccb1039fc0b7c42debceae3e520b85b9bfafc8d8d09f1b6efa025c60b3"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark-3x.png" width="190" height="28"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->



<!-- engineering-memory:change-description:end -->
