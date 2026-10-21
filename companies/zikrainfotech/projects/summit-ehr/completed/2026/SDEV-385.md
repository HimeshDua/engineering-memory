<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-385",
  "title": "Faxes and referrals prototype",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-385-fax-referrals-prototype",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-385-fax-referrals",
  "claimId": "4a16188e-3397-4e67-9650-0651bfec663d",
  "startedAt": "2026-10-13T20:53:20.7237780+05:00",
  "updatedAt": "2026-10-21T17:05:57Z",
  "completedAt": "2026-10-21T17:05:57Z",
  "fixCount": 3,
  "relatedTaskIds": [],
  "overlapDecision": "Possible overlaps are unrelated visit-agent and intake PRs; this is a new fax/referral prototype",
  "changeRequest": {
    "provider": "github",
    "id": "379",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/379",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/sdev-385-fe-4-pages",
    "title": "SDEV-385 FE4: Fax and Referrals pages",
    "updatedAt": "2026-10-21T17:06:00Z",
    "mergedAt": "2026-10-21T17:05:57Z",
    "closedAt": "2026-10-21T17:05:57Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-385: Faxes and referrals prototype

## Summary
<!-- engineering-memory:summary:start -->
Needs human review: updated all four frontend PRs after Maryams backend merged; preserved resend safety and timestamp regressions, resolved the test conflict, and pushed each layer in order. Zero unresolved comments; fresh CI is running.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Clinics cannot send, receive or file faxes or track fax referrals in Summit; the frontend half (Himesh) must be built against a shared contract while Maryam builds the backend.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Shared zod contract in packages/core/src/fax drafted by Himesh per plan v3 section 5; tests in packages/core/tests/fax.
- Frontend uses apps/web/src/lib/fax/dummy-api.ts with the same shapes and error codes as the planned API; each part is deleted when its backend PR merges.
- Session fax.enabled is optional; the nav falls back to the dummy store until the API sends it.
- Second web container summit-fax on :3002 with a Caddy proxy (:4311 API, :8104 Medplum) rewriting Origin, so the running stack on :3000 is untouched.
- Prototype Sent filter uses a placeholder sender label (use-fax-viewer.ts); the real API filters reception's sends server-side.
- No fax or referral list shape in packages/core: plan reads go browser to Medplum, so list views are web-only view models.
- Open for Maryam: per-page title and printed name (auto-select, cover skip) have no source in the planned records; needs OCR/page index or the helpers go.
- Fax page minimal restyle (5e69e09a7) reverted in 3536e70dc: user preferred the previous layout.
- 2026-10-19: align with the plan and Maryam's PRs, not the Summit Next demo. Her packages/core/src/fax is the source of truth; merged origin/faxes&referrals-inbound-referral (B1a-B5) into the frontend branch.
- Split works on her contract alone: local savedDirectoryEntrySchema, fax-not-configured matched by her 503 message, accept/decline/book/call as direct Task writes per plan (only close/seen/cancel audited); our backend fixes 42832dd5e, ac66509b2, c8e6f2e50 stay on the umbrella for Maryam
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Shared fax contract in packages/core/src/fax (a080d64b8).
2. Settings → Fax page, dummy fax API, nav gating and Fax/Referrals page guards (e3dae76dd).
3. Settings → Fax interface pass: icon tiles, outgoing number on its row, live cover sheet preview, shared save bar, 11 interface-review fixes; referral prototype date field on DatePicker (ae761e413).
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/core/src/fax, contracts/documents.ts, contracts/session.ts; apps/web settings/fax, lib/fax, nav.ts, use-navigation-context.ts, fax and referrals pages.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- tsc --build clean; biome lint (error level) clean on edited files; bun tests: core fax 21, dummy API 5, settings fax 6, ui-shell 10 pass; :3002 serves /settings/fax, /fax, /referrals with 200; Sonnet review fixed (draft key, copy, trimmed save, error text).
- Interface review (6 better-* domains, Sonnet) at 320/390/1024/1440, light and dark: 2 HIGH + 9 others fixed; tsc clean, biome clean, settings fax dom tests 7 pass, ui-policy 12 pass; rendered check on :3002.
- Fax pass: tsc build, biome lint on edited files, fax-referrals + ui-policy + ui-shell tests (29 pass); screenshots at 1440/390/320 as clinic-admin and receptionist on :3002.
- Dummy API pass: tsc build, biome lint on 19 files, 89 fax/referral/core/ui-policy/ui-shell/settings tests pass; browser on :3002: resend on Fax and Fax again on Referrals, reception Sent, first-patient page selection, bar in light/dark/390.
- Fax page redesign: tsc build, biome lint (errors) on fax-inbox.tsx, ui-policy test 12 pass; playwright shots at 1440 light/dark and 390, no horizontal scroll.
- Fax/Referrals layout match: tsc build, biome lint on 3 edited files, ui-policy + ui-shell + lib/fax tests 54 pass; playwright 1440 light/dark and 390, no horizontal scroll.
- Button cleanup: tsc OK, biome lint clean on 4 files, ui-policy/ui-shell/lib-fax 54 pass, screenshots of Send fax empty and picked, inbox, New referral, Referrals waiting on :3002.
- Alignment: tsc --build clean (after bun install for pdf-lib); biome check on 18 edited files; 98 tests pass (lib/fax, core fax, settings fax dom, ui-policy, ui-shell). No browser check: the :3002 container is stopped.
- After review fixes: tsc clean, biome on 6 files, 99 tests pass (lib/fax, core fax, settings fax dom, ui-policy, ui-shell).
- 42832dd5e: tsc clean, biome on 11 files, 122 tests pass incl. apps/api fax directory/send/settings tests.
- 74 distinct targeted tests passed; changed-file typecheck and lint passed; independent fax and referral reviews completed and actionable findings fixed. No live delivery or browser check; local fax API remains blocked by missing Telnyx configuration.
- Final browser-fix checks: 63 targeted tests passed; six-file lint and scoped web/API typechecks passed. Fax settings/send/file/junk/PDF and report close remain unverified in browser because fax configuration and active line are missing. Synthetic screenshot and full coverage matrix are in ignored .tmp/sdev-385/browser/ and browser-verification.md.
- PR stack review fixes: 156 targeted tests pass; Biome lint and format pass across 30 changed files. No typecheck, build, browser, dev server or full-suite run. Independent Claude Opus review found stale linked-cache behavior, duplicate directory reads and two UI details; all fixed, with a focused Claude Sonnet follow-up reporting no remaining findings.
- CI follow-up starting PR377: all three validation jobs failed TS2375 on performer undefined in the inbound referral fixture. Replaced it with an empty performer list; five targeted tests, one-file Biome check and whitespace check pass. Fix 609791258 merged forward to PR378 and PR379; fresh CI will be watched in T3.
- Per fix: targeted DOM tests, scoped typechecks and lint; browser loop on the isolated preview; Codex and Sonnet reviews of PRs 376-379 fixed. E2E and full suite left to CI.
- Feedback regression tests reproduced errors before fixes. Initial layer checks: #376 43 targeted tests; #377 28; #378 25; #379 inbox/tracker/step/writes 39, all passed with targeted lint. After backend integration, settings API/core 14 and DOM16 passed; filing/core/web writes42 plus send/outbound/pages34 passed. Final merged inbox14, tracker14, send6 passed. PDF test initially exposed teardown race; awaited rendering and async cleanup, then 3/3 passed with targeted Biome check. Independent Sonnet5.5 medium and focused merge review found no actionable issues. No local full suite/build/typecheck/browser run. Latest pushed heads: #376 289d57418 (both CI checks green), #377 b2756494c, #378 125c91c9e, #379 606b4c556 (remaining CI pending).
- CI follow-up: #376 green. #377 failed two stale fixtures using stopped after backend adopted not-done for failed Communication. Corrected both fixtures in 46a14b5b9, preserving expected failed-send labels; 18 targeted tests and two-file Biome check pass. Fix merged/pushed through #378 and #379. All 14 GitHub review threads verified resolved; remaining CI watched in T3.
- CI follow-up on 46a14b5: full tests passed, typecheck found the visit-letter test fixture missing PatientReferral.stage. Added draft stage; focused letter approval test (1 test, 5 assertions), one-file Biome check and whitespace check pass. Correction propagated through PRs 377-379. Needs human review; CI monitoring continues.
- Final live GitHub verification: validate and check both SUCCESS on #376 289d57418, #377 dd3756eb5, #378 ebdbcb9f7, #379 5be768a54. All fixes pushed; 14 feedback threads resolved. Needs human review, not merged. PR monitoring stopped at handoff.
- New feedback round targeted checks: PR376 20 DOM plus 16 API/core tests; PR377 33 read/write/paging tests; PR378 one audited-hook regression; PR379 15 send, 10 fax read, 11 referral read, 16 tracker DOM and one real-dialog DOM tests pass. Changed-file lint passes. Sonnet independent reviews completed for PR376 and PR379; timestamp-format finding fixed with failing-then-passing test. No local full build, typecheck, browser or full suite. CI caught exact-optional test metadata error; fixed in dfb3dd26f and propagated. Current heads f136d4d1e, dfb3dd26f, 9ba480b49, a28744874; zero unresolved threads on all four.
- Post-backend merge round: 155 targeted tests passed across settings (36), reads/writes/paging (33), shared workflows (16), send/outbound (32), and tracker/dialog/reads (38). Biome check passed for the two fax-send files; whitespace checks passed. Independent Sonnet5.5 medium review found no merge issue. Its retry concern was disproved by releaseRequest retaining the claim row, which returns again=true, plus conditional Communication creation. No local typecheck, full suite, build or browser run. Pushed heads #376 baa8ea035, #377 7b7656fa2, #378 0b35b3804, #379 2c33af983. All mergeable, zero unresolved threads. Fresh validate jobs running.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-13T20:53:20.7237780+05:00 — Task claimed.
- 2026-10-13T21:05:32.5874460+05:00 — Prototype committed 288f43d0b on feat/sdev-385-fax-referrals-prototype: /fax and /referrals pages, shared in-memory store, nav items
- 2026-10-13T21:05:36.1591273+05:00 — Checks: tsc apps/web, biome on edited files, ui-policy/ui-shell/ui-foundation/ui-review-regressions tests (39 pass), store tests (5 pass), lint:css
- 2026-10-13T21:05:40.2001221+05:00 — Not pushed; no browser check run
- 2026-10-14T20:22:27.7371708+05:00 — Task resumed.
- 2026-10-14T20:38:44.8303365+05:00 — Contract committed; F1 Settings → Fax page, nav gating and page guards built on dummy data; independent review running.
- 2026-10-14T20:43:20.5441061+05:00 — Next F2: rebuild the fax inbox on the contract with role gating (reception: no Filed tab, no referral controls, own sends only) — review finding deferred from F1.
- 2026-10-14T21:45:03.0323507+05:00 — Referrals page interface pass committed (d9098ec9b): exception-only chips, late-report title, toasts, per-tab empty states, mobile scroll.
- 2026-10-14T21:45:09.0890843+05:00 — Fax page review fixes committed (fc2831822): stacked layout below lg, reception gating (no Filed, no referrals, own sends, intake-only attachments), null patient start, cover preview from settings, resend form, formatting and copy.
- 2026-10-14T22:07:18.0764818+05:00 — Before screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-10-12\SDEV-385-referrals-before.png (and -before-panel.png)
- 2026-10-14T22:07:20.7765436+05:00 — Referral detail redesign committed (cfae1f68b): connected progress steps with dates, tray panels for Details/Activity/Faxes/Attachments, Activity timeline.
- 2026-10-14T22:32:35.4747878+05:00 — Fax and Referrals moved onto the dummy fax API (a6c1f0119): reads mimic planned Medplum searches into web-only view models, writes mimic apps/api routes and codes; prototype banner, reset and demo button removed; progress bar is one connected bar.
- 2026-10-14T22:37:35.9492124+05:00 — Fax filing explained on the page (cover sheet apart, steps line, filed-to stamps, patient on the button). Before screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-10-12\SDEV-385-fax-before.png
- 2026-10-14T22:50:37.1846801+05:00 — Send fax dialog fits the screen (fixed height, one document list, note in the cover card). Before screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-10-12\SDEV-385-send-fax-before.png
- 2026-10-14T23:14:00.0427494+05:00 — Fax page made quieter: underline tabs plus Send fax in one bar, two-line rows with coloured status text, pastel sent-status blocks; checked 1440 light/dark and 390.
- 2026-10-14T23:39:59.4298593+05:00 — Fax page rebuilt on the Referrals layout (icon-tile rows, header with one quiet action, trays on the right); both pages trimmed of repeated wording; shared fade and sticky side column.
- 2026-10-15T14:34:10.5117410+05:00 — Fax and Referrals show only usable buttons per step; hints name the missing step (Send fax empty state, File/Resend/Save draft hidden until ready, Select all/Clear toggle, single next step is primary).
- 2026-10-15T16:57:45.1690518+05:00 — Fax and Referrals trays use the intake editor pastels by purpose (build=act, patient=paper out/in, record=on file); Send fax cover preview is read-only, note is a field under it.
- 2026-10-15T17:44:47.1266865+05:00 — Fax page explained in place: Explain toggle with numbered plain-English notes (page and Send fax dialog); always-visible page breakdown, info tips on Answers a referral and Not confirmed; first folder renamed Inbox with a per-folder line. Referrals guide next, once Fax is approved.
- 2026-10-15T17:55:38.7258125+05:00 — Referrals explained in place (guide notes, list hints, info buttons); fax page previews now look like real faxed documents; New referral dialog has a fixed header and footer; info icons stay beside their text on phones. Uncommitted.
- 2026-10-15T18:36:57.2558850+05:00 — Committed e15c07ce4 (failed referral faxes now show under Needs action, with a test) and 9bc0ce08e (Referrals guide, realistic fax pages, cover preview drawn as paper, fixed dialog header and footer). Not pushed.
- 2026-10-15T19:35:09.5864474+05:00 — Committed 11a3c753d: two bug hunts (Fax 15, Referrals 15) fixed, independent review found 8 more (incl. next patient's page filed to the previous patient), all fixed; shared cover sheet drawing; directory dialog specialty pick list. 65 targeted tests pass. Not pushed.
- 2026-10-15T20:06:08.8957295+05:00 — Committed 782baa865 (full-width list tabs with count chips; draft referral explains its page count) and b02b2fcda (self-review UI fixes on both pages). Not pushed.
- 2026-10-15T20:47:42.0718877+05:00 — Committed 88b4192c7 (save to a chart wording, misleading Cancel/Clear labels fixed) and 1e9ced9d1 (Explain walkthrough removed at the user's request, guide.tsx deleted; full-width primary list buttons). Not pushed.
- 2026-10-15T20:52:53.4201050+05:00 — Committed 6365968f4: referral attachment preview (read-only dialog, cover sheet first, opens at the clicked attachment; Preview beside Send fax on drafts; edited letter shown). Not pushed.
- 2026-10-15T21:07:19.0256048+05:00 — Late-report banner and Log a call show the office phone (tel link); logged calls keep the note separate with time, mirroring Task.note; backend plan has no storage for calls yet, recommend Task.note via JSON Patch
- 2026-10-15T21:28:15.7096980+05:00 — Fax page: sent and fully saved faxes show one column (status, details, page list grouped by document) with a page preview dialog; inbox faxes with pages to tick keep the page grid
- 2026-10-15T21:40:14.2069432+05:00 — Fax page: inbox ticks pages in a list with Save under it; sticky large page viewer on lg+ (prev/next, eye moves it), dialog on narrow screens
- 2026-10-15T21:45:57.1678573+05:00 — Fax page: removed the page viewer at the user's request; pages list left, Save/Details/Saved right, eye opens the page dialog
- 2026-10-15T21:47:05.6357769+05:00 — Fax page: right side shows one card (Save to a chart while pages wait, else Saved to charts or sent Details)
- 2026-10-15T22:06:16.9413385+05:00 — Fax page: one column (sent: status, details, pages; inbox: cover, pages, save; saved: saved to charts, pages)
- 2026-10-15T22:15:23.3983368+05:00 — Fax page: header and cards share one centred max-w-3xl column; tighter card gaps
- 2026-10-15T22:21:10.5442231+05:00 — Fax page declutter: Delivered chip in header; one-line header; cover sheet as a page-list line; Tick all in tray header (Tray gained an action slot); folder hints and repeated help lines removed; full-width Save
- 2026-10-15T22:28:21.3435286+05:00 — Fax filing: name-mismatch warning with 'Use <name>' and a per-selection confirm that gates Save (also guarded in file()); fax detail full width
- 2026-10-15T22:41:19.3876378+05:00 — Reverted the Fax page layout experiments (one column, page list, viewer, chip, declutter) to the page-grid layout at the user's request; kept the name-mismatch save guard
- 2026-10-15T22:48:16.2267218+05:00 — Fax page grid: soft cropped page previews (PagePreview) with title and printed name as text, full-size PageDialog with prev/next; faxPageInfoSchema.image is the seam for rendered PDF pages (pdf.js or server thumbnails)
- 2026-10-15T22:51:03.5516503+05:00 — Fax page previews: back to page proportions (8.5x11), whole page scaled to fit, two per row on phones
- 2026-10-15T22:53:34.1543006+05:00 — Removed repeated help text on Fax and Referrals (tab hints, tick instruction, 'fax doesn't change', 'matches the page', pages info tip, outgoing/incoming tip, 'patient has been seen', New referral description); kept warnings, due-date rule, next steps
- 2026-10-15T23:00:00.6827293+05:00 — Fax pages: Pages heading row matches the Save to a chart tray (title and first row line up); ticked-page outline no longer sticks out past the column.
- 2026-10-19T23:20:39.9148017+05:00 — Merged Maryam's backend (fe3bd4187), dropped the frontend's draft core fax files, and moved the web app onto her contract (4651e9a43): faxAccess, her 7 extra error codes, dummy API fails like her routes, fax page ids now fax.page. Backup tag backup/sdev-385-pre-align.
- 2026-10-19T23:20:42.8306784+05:00 — For Maryam: a bad typed fax number inside the send 'to' union returns 400 invalid-request, not 422 invalid-fax-number (parseFaxBody reads only top-level issue messages); directoryEntrySchema leaves id optional on listed entries.
- 2026-10-19T23:27:03.7749998+05:00 — Codex review (gpt-6.1-sol, medium) found real gaps, fixed in d21048654: referral letter needs basedOn (Fax page resend now sends it; Fax again on a late report removed per plan), send/filing check order and codes match the API, directory body refuses id. Not fixed: dummy checks permission before body/path validation (only matters for malformed requests).
- 2026-10-19T23:39:24.7400366+05:00 — Fixed on our branch (42832dd5e), in Maryam's B1a code: fax number inside the send to-union now 422 invalid-fax-number; SavedDirectoryEntry with required id; directory create returns the new id (was missing). Belongs in PR #332; tell Maryam, don't comment on her PR.
- 2026-10-20T14:40:49.7754639+05:00 — Stack rebuilt from the frontend worktree (user asked). Fax nav now shows with a real or dummy line (session.fax.enabled is false locally: SUMMIT_FAX_ENABLED unset, no real line); remove the dummy half at F1.
- 2026-10-20T15:11:55.8428880+05:00 — F1 committed as f4040f76c: settings use authenticated API and navigation uses session fax.enabled. Ten targeted DOM tests and lint passed; independent Claude Sonnet 5.5 review found no actionable bugs.
- 2026-10-20T15:34:37.6706992+05:00 — Committed F1 f4040f76c, F2/F3 8d2cc070c, F4/F5 1df663f6a. Working tree clean. User approved dummy-file removal; nine files archived in ignored .tmp/sdev-385/obsolete-dummy-modules.tar.gz before deletion. No push, PR or merge. Recommend synthetic Medplum seeds for local reads.
- 2026-10-20T16:16:54.9617483+05:00 — GPT-6.1 Sol high browser loop reproduced referral audit409 after clinical writes. Fixed explicit lifecycle audit actions with scoped Task evidence and stale chart footer in c8e6f2e50; independent review found no blocking issues. Browser retests passed Accept, Seen, Decline, Book, Call, Cancel, chart status and Provider/Reception route gates. Five isolated synthetic referrals retained with IDs in ignored browser-verification.md. Fix committed locally, not pushed.
- 2026-10-20T16:32:02.4389212+05:00 — Committed ac66509b2 for explicit disabled-fax configuration messaging with 26 targeted tests, scoped typechecks and lint passing; root browser verified the real disabled state. Committed 367b0c8bb for empty referral attachment guidance; 7 DOM tests, scoped web typecheck, lint and real browser verification passed. Local test-only preview requested and in progress; real fax remains blocked by missing Telnyx configuration.
- 2026-10-20T16:50:48.0028576+05:00 — Committed 8b89af142 isolated local frontend preview. Fresh Playwright context renders real Settings Fax, Fax and Referrals against synthetic in-memory responses; real backend and external operations blocked. Three-screen smoke including PDF rendering, cover save and referral accept passed with 89 mocked requests and zero errors. Four fixture tests, scoped typecheck and lint pass. Independent Sonnet review found no isolation blockers. Interactive mode requires desktop display and was not run here. Failed proxy experiment preserved in ignored temporary folder. Branch clean; changes not pushed.
- 2026-10-20T17:24:06.9958934+05:00 — Split the frontend into 4 stacked local branches on Maryam B5 (faxes&referrals-inbound-referral), web only, each under 3000 lines: fe-1-settings 1701, fe-2-data 2783, fe-3-shared 1887, fe-4-pages 3000; worktree .worktrees/sdev-385-split; not pushed
- 2026-10-20T17:26:31.9141508+05:00 — Pushed and opened stacked frontend PRs 376 (FE1 Settings, base faxes&referrals-inbound-referral), 377 (FE2 data), 378 (FE3 hooks and Send fax), 379 (FE4 pages); merge after Maryam 332-348, no squash
- 2026-10-20T18:19:02.5435330+05:00 — Implementing reviewed PR stack 376-379 in existing sdev-385-split worktree. Settings draft isolation and inbound office hydration fixed with regressions. Shared referral Task construction removes web/API duplication. Changes committed to owning branches and merged forward without rewriting history.
- 2026-10-20T18:33:25.8241253+05:00 — Change-request branch mismatch accepted: The original umbrella is retained; reviewed implementation is the four-PR frontend stack 376-379 in sdev-385-split, with 379 as its top.
- 2026-10-20T18:34:04.2787975+05:00 — Pushed review fixes without force or history rewrite: PR376 01749c0c5, PR377 f02f45366, PR378 42a02536f, PR379 7f8ddc46b. All four descriptions updated and PRs linked in T3. Existing umbrella preserved; split worktree clean. After screenshot requested, not received.
- 2026-10-20T20:56:20.0880651+05:00 — 18:41 local: fixed a test that used an invalid empty referral performer list (609791258) and merged FE2 into FE3 into FE4 locally; stack tips now match origin.
- 2026-10-20T23:06:39.0959140+05:00 — Status 2026-10-20: stack 376-379 open, none merged, tips match origin, worktrees clean. Merge after Maryam PRs 332-348, no squash. After screenshot still owed.
- 2026-10-20T23:09:40.7027339+05:00 — Ready for review and merge (2026-10-20): stack 376-379 reviewed, fixes pushed, checks green in T3 review thread. Merge after Maryam PRs 332-348, no squash. After screenshot still owed.
- 2026-10-21T17:20:17.4734350+05:00 — 2026-10-21: Reviewed PR comments sequentially and committed/pushed each layer: 6520d2d5f (#376), 8b89fb20f (#377), f4e469919 (#378), 06d9b6937 (#379). All 14 review threads replied/resolved. Sonnet 5.5 medium independent read-only review found no actionable issues. CI exposed missed referral-view formatter import and newer backend error codes; integrated backend c79e052e9, added missing error copy, corrected import in FE2, and propagated normal merges. Separate read-only merge-resolution review found no issues. No force push or history rewrite.
- 2026-10-21T17:25:23.2843794+05:00 — Handoff: Needs human review. All 14 review threads are resolved and fixes are pushed across PRs 376-379. Remaining work is final CI verification and human approval; no merge requested. Engine lifecycle remains change_open because the PRs are open; needs_review is reserved by reconciliation for closed, unmerged PRs.
- 2026-10-21T17:57:07.9583490+05:00 — New feedback round: PR376 pushed f136d4d1e with independent settings updates and shared resilient refresh; 36 targeted tests and lint pass, independent Sonnet review found no actionable issues. PR377 pushed 7ffe825a2 fixing draft dates, revoked declines and fax sort keys; 33 targeted tests pass. PR378 pushed 5f17d518d auditing declines; targeted hook regression passes. CI376 green; CI377/378 found an exact-optional test fixture issue to correct. PR379 fixes under independent review.
- 2026-10-21T20:48:14.7936514+05:00 — Merged dev 75091bb90 forward through PR376-379 with normal merge commits. PR379 test conflict combined request-identifier lookup with the saved-send recovery fixture; removed obsolete part-of search mock. No history rewrite or topology changes. PR376 diff now 1921 additions across 24 files instead of the backend-inclusive 10638 additions across 80 files. No new unresolved feedback existed in this round.
- 2026-10-21T17:05:57Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Blueprint milestone

SDEV-385: the Fax and Referrals pages.

- Fax: received faxes to save to a chart (in parts) or junk, and sent faxes with their status, retry and resend.
- Referrals: each referral from draft through send and delivery to its report, plus inbound referrals (accept, decline, mark seen) and New referral.
- The menu shows Fax in a clinic with an active line, and Referrals to those with referral access.
- The patient chart's Referrals section points to the Referrals page.

## Review fixes

Deep links open the requested fax, including reception’s own sent faxes. Unknown outcomes stay unconfirmed. Deferred changes report failures after navigation, and unsupported referral resend actions are hidden.

## Verification

- Fax inbox DOM tests: 12 passed; referral tracker DOM tests: 13 passed.
- Targeted Biome lint passed.
- Typechecking, builds, browser checks and the full suite were not run for these review fixes.

## Architecture and security impact

- Fax shows only when the session says the acting clinic has an active line (`session.fax.enabled`).
- No dummy data: every list comes from Medplum or the API.

## Stack and merge order

Frontend for SDEV-385, stacked on Maryam's backend stack. Merge in this order, with a merge commit or "rebase and merge", never squash:

1. Backend: #332 (B1a) → #336 (B1b) → #345 (B2) → #346 (B3) → #347 (B4) → #348 (B5)
2. Frontend: #376 (FE1 Settings) → #377 (FE2 Data) → #378 (FE3 Hooks and Send fax) → #379 (FE4 Pages)

FE1 and FE4 contain web changes. FE2 shares the referral Task builder through core; FE3 adds the booking audit contract and API validation. Once the backend merges into `dev`, FE1 is retargeted to `dev`.

<!-- engineering-memory:change-description:end -->
