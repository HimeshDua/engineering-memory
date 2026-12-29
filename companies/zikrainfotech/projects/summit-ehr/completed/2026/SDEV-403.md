<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-403",
  "title": "Fax and Referral Claude Suggestion as Inbox",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "dev",
  "worktree": "/home/hems/projects/summit-ehr",
  "claimId": "a6d134e0-79c6-44a9-9872-1f58be980afd",
  "startedAt": "2026-10-21T01:05:46.3123962+05:00",
  "updatedAt": "2026-12-29T22:38:36.5710621+05:00",
  "completedAt": "2026-10-29T14:34:15.4203130+05:00",
  "fixCount": 6,
  "relatedTaskIds": [],
  "overlapDecision": "SDEV-403 builds fax and referral work into the staff Inbox on top of SDEV-385 (Maryam B1a-B5, Himesh FE1-FE3) and Shahzeb's Inbox stack #375-#392; it harvests FE4 #379 into the Inbox and replaces none of them. SDEV-411 and SDEV-399 are unrelated.",
  "changeRequest": {
    "provider": "github",
    "id": "403",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/403",
    "state": "merged",
    "isDraft": true,
    "sourceBranch": "feat/sdev-403-fax-inbox",
    "title": "SDEV-403: unified fax and referral Inbox (review umbrella)",
    "updatedAt": "2026-10-29T11:47:12Z",
    "mergedAt": "2026-10-29T11:47:10Z",
    "closedAt": "2026-10-29T11:47:10Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-403: Fax and Referral Claude Suggestion as Inbox

## Summary
<!-- engineering-memory:summary:start -->
Staff can manage fax and referral work in one Inbox; all 23 implementation PRs are merged into dev.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Fax and referral work (SDEV-385) was built as separate pages while a staff Inbox (#392) now exists; the prototype puts both into the Inbox.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Separate fax and referral workflows needed the staff Inbox model; Medplum first-match policy selection and conditional transaction limits required explicit guards and atomic versioned writes.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- 21 build decisions agreed in grilling 2026-10-21; full list in .tmp/learning/sdev-403/decisions.md (gitignored).
- Removed /fax and /referrals: the Inbox owns all fax and referral code; shared hooks and dialogs moved into inbox/_components and inbox/_hooks; old URLs redirect (307) to the matching Inbox tab.
- Branch dedupe: clone finder (.tmp/sdev403/dedupe/clones.py, import lines blanked) and dead-export scan (dead.py) over the 275-file diff from 39f1ac773; two read-only reviewers split web vs API/core.
- Branch dedupe decision: fake-vs-real fax pairs merge only where the domain logic is the same (directory mapping, receipt system); the fake's vendor simulation, per-clinic policy and follow-up search stay separate.
- Branch dedupe: the visit's ReferralsView and the chart's ChartReferralsView share one section shell, but merging waits for the inbound-dialog choice (RecordReceivedDialog vs ReferralDialog inbound mode), which changes that same shell.
- Branch dedupe: the ${system}|${code} token query is the repo's idiom over one core constant, so its inline copies stay; only the twice-copied tracker read was merged.
- Branch dedupe: report only, not merged: send status Queued vs Sending (sendStatusLabel vs FAX_STATUS), referral stage tone (not-delivered warning vs destructive), upload error copy differing between the send-fax and referral dialogs, fake vs real checkPages and outbound Communication builders, referral job guard missing rejected.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 0491f33cb: deleted the old Fax and Referrals pages, their nav items, useFaxEnabled, the browser-side referral steps and the session fax.enabled flag; ReferralStepper kept; 75 files, -4431 lines.
2. dea0eea79: fax filing shows each part as one card with its pages beside its type and patient, a Ready tick, a labelled Join and larger split buttons.
3. Filing polish (1c1db6225): each part pages sit on a grey tray filling the pages column; the whole gap between pages is the split target with a dashed cut line on hover/focus; headers read Page 3 / Pages 1–2.
4. Branch dedupe (bf1fa25c9): fake fax settings use the real directory mappers; fake receipts use the policy's receipt system; missing-pages record and resolve share one job check; core INBOX_INPUT_SYSTEM.
5. Branch dedupe (bf1fa25c9): Inbox useRetryKey (3 forms), usePendingUploads (send-fax and referral dialogs), readReferralTracker (2 reads), RecordSummary (fax and referral headers), jobInput (2 readers).
6. Branch dedupe (bf1fa25c9): removed dead ApproveList and its test, useFaxViewer, web fax request type copies, FileFaxResponse, the referralStatus status fallback, the web staff-tasks test copy.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Sidebar loses Fax and Referrals; /fax and /referrals redirect to /inbox?view=faxes or referrals; /v1/session no longer returns fax.enabled.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- 364 targeted tests passed across 44 files with 1725 assertions. Scoped web/API/core typechecks, Biome112files, diff check and live synthetic API/browser flows passed. Preview web image rebuilt; web3002/API4312 and main3000/API4310 returned200. No full application build, full suite or real vendor test.
- Removal 0491f33cb: typecheck and root Biome lint clean; full unit suite 5836 pass, 58 skip, 2 fail, both fixed (referral-draft 22/22); Codex gpt-6.1-sol medium review found no defects. Redirects not checked live: the web container needs a restart.
- Filing layout dea0eea79: typecheck, root lint, file-fax 14/14 (new Ready test fails when the mark is removed), missing-pages 11/11, inbox 30/30, ui-policy 12/12, CSS lint; static HTML grid probe; Codex gpt-6.1-sol medium review no findings; no app browser check.
- Filing tray: file-fax.dom 14/14 (page-label assertions fail on the old hyphen label), ui-policy 12/12, tsc --build, root biome lint; static mock-up with the app Tailwind build checked hover cut line at 1040px.
- After make rebuild-web: /fax and /referrals return 307 to /inbox?view=faxes and ?view=referrals, keeping ?fax= and ?referral= queries; web healthy, compose watch running.
- Branch dedupe: tsc --build, Biome on 40 changed files, root lint and git diff --check clean; 24 web test files, 12 API fax test files and core staff-work test each run alone, all pass.
- Branch dedupe: Codex gpt-6.1-sol medium review of the staged diff found no defects.
- PR 457 fixes: core 779, API fax 190, web inbox tests pass; tsc core/api/web clean; biome lint clean; same checks per split part
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-21T01:05:46.3123962+05:00 — Task claimed.
- 2026-10-21T01:09:38.1761367+05:00 — Plan written: .tmp/learning/sdev-403/plan.md (umbrella, then P1-P7); poteto check-plan shows 8 deliberate deviations (no grok lanes, base dev not main).
- 2026-10-21T01:16:14.9016710+05:00 — Task rebound: User authorized full implementation and waived routine approval pauses in this conversation; move the existing planning task to its approved umbrella worktree.
- 2026-10-21T01:18:17.4664206+05:00 — Before screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-10-19\SDEV-403-before.png (Shahzeb Inbox at 79d52dee8, empty, clinic admin)
- 2026-10-21T01:54:02.0261350+05:00 — Implemented Inbox jobs and referral record views, chart stage consistency, named handoff, and atomic claim guards. Targeted web and API checks pass. Real local verification exposed missing simulator service permissions; dedicated local identity is being added without changing production management policy.
- 2026-10-21T14:50:46.9048461+05:00 — Umbrella P1-P7 implemented. Independent Opus findings resolved with real Medplum permission and lifecycle verification. Final aggregate passed 350 targeted tests; browser report filing and sign-off reached Closed. Final sweep is fixing seeded retry payload and exact filed-report PDF selection before commit.
- 2026-10-21T15:07:47.6535822+05:00 — Change-request branch mismatch accepted: The planning record remains bound to the still-active root dev checkout. The authorized implementation is in .worktrees/sdev-403-fax-inbox on feat/sdev-403-fax-inbox, verified at c9fb301ba and PR403. Preserve the root checkout.
- 2026-10-21T15:07:57.0866854+05:00 — Umbrella delivered in draft PR403 at c9fb301ba. Root and feature worktrees are clean. Review fixes, exact report PDF sign-off and successful retry delivery verified. Final source artifacts, plans and synthetic screenshots archived privately; audit schedule disabled. Separate P1-P7 PRs remain pending prerequisite merges and per-split evidence. Actual implementation worktree is .worktrees/sdev-403-fax-inbox; planning binding to dev retained by engine guard.
- 2026-10-21T15:17:51.3205944+05:00 — Task resumed.
- 2026-10-21T15:32:58.0785181+05:00 — User review follow-up committed as 8479bca2d on feat/sdev-403-fax-inbox for PR403: improved field validation, first-error focus, retained inputs, and saved-versus-uncertain recovery. 114 targeted tests, scoped web typecheck, Biome and live form checks passed. User requested no further agent reviews; no reviews were launched.
- 2026-10-21T15:33:26.3485850+05:00 — Change-request branch mismatch accepted: The existing task record remains bound to the active root dev checkout. Authorized implementation and PR403 remain in the SDEV-403 worktree at 8479bca2d; preserve the root checkout.
- 2026-10-21T15:45:06.5088284+05:00 — Fetched origin/dev e15f357d5 and merged it into the SDEV-403 branch as a6c7bc556. Resolved 14 conflicts while preserving current auth and visit changes plus Inbox behavior. 204 targeted tests, scoped web/API typechecks and conflict-file lint passed. Merge remains local; rebuilding the full default-port Docker stack with existing named volumes and local fax-demo settings.
- 2026-10-21T15:49:40.1020671+05:00 — Default-port rebuild complete after merging origin/dev e15f357d5 as local commit a6c7bc556. All 11 containers healthy; readiness passed and web 3000, API 4310, Medplum 8103 and agent 2026 returned HTTP 200. Preserved existing named volumes. Stopped obsolete SDEV-403 preview containers and switched compose watch to this feature worktree. Merge not pushed.
- 2026-10-21T16:01:43.4587366+05:00 — Fixed manual fax entry feedback: invalid input shows an immediate associated error, directory warning appears only for valid numbers, and shared fax parsing rejects letters instead of silently removing them. Added an 11-digit input cap with room for formatting. 49 targeted fax tests passed before the cap; the final form regression verifies the cap. Updated the existing default-port development containers.
- 2026-10-21T16:16:00.8802019+05:00 — Committed 2dc086d9d: newest referral opens first; tighter fax number checks (31 targeted tests pass, lint clean).
- 2026-10-21T16:54:57.0014527+05:00 — Inbox header actions moved into their views: New task beside the job search, Send fax in Faxes, New referral in Referrals; Referrals and Faxes detail polish kept
- 2026-10-21T17:06:39.5661045+05:00 — Fixed fake fax API refusing platform admins the fax directory (403); now trusts the middleware-vetted clinic like the real routes
- 2026-10-21T17:17:54.6151964+05:00 — Inbox views pane: one row style with icons, More row, resizable 160-280px (drag, arrows, double-click reset, saved per browser), no collapse
- 2026-10-21T17:22:30.1932327+05:00 — Faxes log: pill search, All/Received/Sent tabs, day headers, two-line rows with formatted numbers and patient, newest fax open beside the list
- 2026-10-21T17:42:16.3028867+05:00 — Fax history shows every send try (status mark, destination, sender, reason), Try n of m in summary, Resent marker on failed list rows; replaces Previous attempt link
- 2026-10-21T17:57:02.1648512+05:00 — UX audit of Faxes + Referrals details: worded fax rows, office call link, exception-only stage chip, overdue callout, job rows with holder, readable history dates (also at write), referral link and send outcome on faxes
- 2026-10-21T18:10:20.9555789+05:00 — Merged origin/dev (0c291d299): 25 conflicts all in Shahzeb files (stale pre-rebase copies); resolved from his rebased feat/staff-inbox, 3-way for 2 files dev changed after; web rebuilt
- 2026-10-21T18:18:13.1730246+05:00 — Follow-ups done: Referrals pill search, Logs label, send actions only for assigned staff, dialog shows real refusal reason, resize handle moved to universal layouts; make rebuild ran (api/web/mcp)
- 2026-10-21T18:30:54.0872864+05:00 — Inbox layout: views pane replaced by a view picker in the list header; list is the single resizable sub-sidebar; fax tabs removed, referral filters are chips; record panes use ruled sections instead of bordered cards
- 2026-10-21T18:47:03.4389199+05:00 — UI review round (Astra + Claude colour audit): first task previews beside the list, referrals keep the list on mobile, Mira default control sizes, job owners named not referenced, borderless open-job rows; all text pairs pass AA, resize focus fixed
- 2026-10-21T19:36:47.7193935+05:00 — Fax page thumbnails now drawn whole and sharp at the exact box size (fit contain, redraw on resize); blur and zoom removed; unit test added
- 2026-10-21T20:56:59.0763659+05:00 — Send fax can upload a PDF/PNG/JPEG into the patient chart (clinicians only, fake API POST /v1/fax-uploads), then picks it; real API endpoint needs a management policy grant, left as follow-up
- 2026-10-21T22:35:28.0282318+05:00 — Astra UX review: fixed 9 of 10 findings in cb8cd4366 (referral retry key kept on close, stale letter warning, upload blocks save, filtered auto-select, send blockers explained, PDF retry); stale fax list already invalidated
- 2026-10-21T22:35:37.5674354+05:00 — Correction: all 10 Astra findings fixed in cb8cd4366; only the stale fax list claim was dismissed (invalidation and 15s polling already exist)
- 2026-10-21T22:58:13.6602169+05:00 — Update 2026-10-21 evening: after the 22:35 record update, commits cb8cd4366 (referral and fax UX gaps from review), bee13dd4e (fax cover sheet field checks before saving), 621f1506a (upload a document from New referral), 0a78e9... see git log for the Inbox pill, search and warning-card style polish up to 481f185dc (drop repeated status badge from sent fax headers). Umbrella PR 403 is a draft and currently conflicts with dev; the shared API for the review recording runs from this worktree, so commits during a recording invalidate it. No new checks run since 8479bca2d.
- 2026-10-21T22:58:22.0679388+05:00 — Correction to the previous entry: ignore the fragment '0a78e9...'. The correct commits after 22:35 are cb8cd4366, bee13dd4e, 621f1506a, 0b079daaa (referral specialty follows the chosen office) and 481f185dc; earlier style commits (Inbox tabs, search, warning cards, chips) are in git log.
- 2026-10-22T15:25:00.0394494+05:00 — Pushed 38 commits to PR 403: Astra UX fixes, sent-fax header badge removed, motion pass, stepper fill, per-tab colour and icon on inbox tabs, instant tab response, open row tinted in tab colour.
- 2026-10-22T16:55:43.8212434+05:00 — Merged dev and Shahzeb stack (#387-#392) into the branch, pushed 8ab7f763d to PR #403 to share with Shahzeb; dev #410/#411 note templates now conflict with his #387, left for him to resolve first
- 2026-10-22T17:01:53.7076868+05:00 — Merged dev note templates (#410/#411) and transcript fix (#423), resolved 4 conflicts with Shahzeb stack, pushed 06f377e94; PR #403 conflict-free with dev
- 2026-10-22T19:04:11.4578659+05:00 — Real fax workflows: f7679f888 gives the management client fax rules (it saw 0 of 39 local faxes); 9e9134ed2 real send checks and closes its Inbox job; job snapshot moved to core. Local policy apply blocked, user to run .tmp script
- 2026-10-22T19:27:22.8647564+05:00 — Step 2b (6f94823c9): real filing closes call-for-report and request-missing-pages, makes sign-off-report and triage-referral, claim-checks file/junk via body.job; dropped conditional creates (Medplum 8-entry cap); junk of a taken unfiled fax now cancels
- 2026-10-22T19:31:33.3471630+05:00 — Step 2c (e0efd310a): real POST /v1/fax/inbound/:id/missing-pages; idempotent via a request-key note on the intake (no DB migration); schemas moved to core
- 2026-10-22T19:37:14.8221383+05:00 — Step 2d (4d2c02b16): real POST /v1/fax/referrals/:id/follow-up via new fax/inbox-jobs.ts; web calls /v1/fax path; automatic cross-clinic sweep deferred (needs a cross-tenant clinic list)
- 2026-10-22T20:02:53.8264473+05:00 — Step 3 (6fc3814d5): referral-job complete + missing-pages record/resolve on real API; retry-safe via request key on the job note
- 2026-10-22T20:02:56.8729212+05:00 — Policy fix (c127bc63b): service may finish its own patientless draft DocumentReference; live probe showed 403 before, so real filing would have failed; local policy needs re-apply
- 2026-10-22T20:02:59.8576031+05:00 — Step 4 (2547709e8): real /v1/fax-uploads and /v1/fax/referral-drafts
- 2026-10-22T20:03:02.9714076+05:00 — Step 5a (bc158eee8): faxWorkflows flag removed; reception drafts for a provider, providers send directly
- 2026-10-22T20:17:04.7085591+05:00 — Step 6: Sent on a send-referral job calls POST /v1/fax/referrals/:id/sent; service makes the referral active and creates the tracking Task (sent, due date) atomically (a97c81062)
- 2026-10-22T20:23:54.3635003+05:00 — Step 5b (fake becomes a Telnyx stand-in only) deferred to its own follow-up ticket by the user on 2026-10-22; today's fake stays for local testing
- 2026-10-22T21:05:49.7926273+05:00 — Codex deep review (2nd run, narrowed; 1st timed out on network) found 5 real issues: mark-sent job ownership, file/junk without job, draft-document policy too broad, tracking Task race, upload key reuse; all fixed in efadf8f19 with tests; policy re-apply owed
- 2026-10-22T21:10:50.6646917+05:00 — Before screenshot (Fax settings, read-only cover sheet): C:\Users\User\Pictures\demo-shots\week-of-2026-10-19\SDEV-403-before-2.png
- 2026-10-22T22:04:19.2278388+05:00 — Before screenshot (Inbox list head overflowing when narrow): C:\Users\User\Pictures\demo-shots\week-of-2026-10-19\SDEV-403-before-3.png
- 2026-10-22T22:23:19.0566109+05:00 — Before screenshot (upload row in referral and fax dialogs): C:\Users\User\Pictures\demo-shots\week-of-2026-10-19\SDEV-403-before-4.png
- 2026-10-22T22:56:50.1302111+05:00 — Status check 2026-10-22: PR #403 still open draft, mergeable, head 06f377e94 (dev's note templates and transcript fix merged in). Policy re-apply from the Codex review fixes still owed. Splits P1-P7 wait on prerequisite merges.
- 2026-10-22T22:57:10.4971885+05:00 — Gap found 2026-10-22: review-fix commit efadf8f19 is only on local tmp/sdev-403-merged-2 (worktree sdev-403-merge), not on feat/sdev-403-fax-inbox or PR #403. Bring it onto the PR branch before review; keep that worktree until then.
- 2026-10-22T23:15:11.2059641+05:00 — Tasks tab rebuilt to match Faxes/Referrals: record-style rows (icon tile, status, sender-named fax jobs, page counts), detail header with labelled actions replacing the floating icon dock, shared StepBar (extracted from ReferralStepper) replacing the three dots, History timeline with note field; Codex gpt-6-astra gave an independent design spec that matched and added sender search and tile tones
- 2026-10-22T23:33:04.8378622+05:00 — Tasks tab rebuilt to match Faxes/Referrals (commit 3204728e6 on tmp/sdev-403-merged-2): icon-tile rows, header actions row, shared StepBar, History with notes; dock, popover and state dots removed; on-screen "job"/"Task" now "task" incl. fax API errors
- 2026-10-22T23:33:07.0566513+05:00 — Codex second-opinion (gpt-6.1-sol) found 3 real issues, all fixed: two aria-current steps when a result is filed before the task is done; rows lost waiting reason and loop status; leftover "job" API messages
- 2026-10-22T23:33:09.0854424+05:00 — Checks: web+api tsc, biome on changed files, all inbox/referral web tests and apps/api fax + fax-fake tests pass; stale missing-pages test path fixed (/v1/fax-fake -> /v1/fax); desktop 1440 and 430px checked live
- 2026-10-22T23:41:58.1766458+05:00 — Fax tasks show the fax read-only before they are taken (shared FaxPages with the Faxes tab), pane titled like its row "Fax from <sender>", no "0 pages" rows (commit ebe3c7af2)
- 2026-10-22T23:43:42.8812289+05:00 — Sign-off report: whole page in a fixed frame with Enlarge page, sign-off controls in reach, buttons natural width (commit on tmp/sdev-403-merged-2)
- 2026-10-22T23:45:43.4181495+05:00 — Wording pass on Tasks tab (899a343ad): "Not taken" replaces "Unclaimed", "Resume" replaces "Take up again", toasts match buttons, clearer empty states; kept app-wide "couldnt be read" and "That wasnt..." voice
- 2026-10-23T00:25:39.5764397+05:00 — Self-review fixes committed (db0caafa4): history wording, in-field Add note, per-view empty states
- 2026-10-23T00:25:43.8045543+05:00 — Forms pass committed (c15db7a8f): Set waiting is a popover with one-click reasons; New task uses segmented rows and clearer labels; take hints say Resume or who has the task
- 2026-10-23T00:25:47.7734981+05:00 — Codex review of forms pass found one real issue (unnamed popover dialog); fixed with aria-labelledby
- 2026-10-23T00:25:52.6583090+05:00 — Checks: biome and tsc clean on edited files; 9 inbox test files pass (108 tests)
- 2026-10-23T00:25:57.2901849+05:00 — Local login fix: summit-api container missed 26 files from the dev merge; copied sources in and restarted the API container
- 2026-10-23T00:34:05.6630694+05:00 — Forms pass: Set waiting is a one-click popover with recent reasons; New task is a compact popover with segmented choices; Open chart dropped from the more menu.
- 2026-10-23T00:34:08.9940749+05:00 — Fax filing workspace redesigned: lettered page strip, preview beside fields, flat parts with Join, footer names the next missing field. Checks: biome, tsc, inbox.dom 26, file-fax 13, missing-pages 11, fax-parts 6 pass.
- 2026-10-23T00:41:37.3510565+05:00 — Filing and report sign-off now use a page-thumbnail strip (click opens the page); split/join sit between sheets; whole task fits one screen at 1280x800. Checks: biome, tsc, file-fax 13, referral-job 28, inbox.dom 26, missing-pages 11, fax-parts 6 pass.
- 2026-10-23T00:53:25.7213452+05:00 — Records vs tasks: Faxes/Referrals records show "Open tasks" with "Go to task" (was "Open jobs"/"Open"); fax record lists it under the summary. Checks: biome, tsc, faxes-view 7, referrals-view 10 pass.
- 2026-10-23T14:20:31.4295487+05:00 — Pushed 10 Tasks-tab commits (3204728e6..8a4efc16c) to feat/sdev-403-fax-inbox for PR #403
- 2026-10-23T19:35:18.5633209+05:00 — Chart Referrals tab rebuilt on the Inbox referral view: shared ReferralRecordView, rows in the Inbox words, New referral dialog with the patient fixed
- 2026-10-23T19:35:21.4734987+05:00 — Draft referrals can be edited in place (New referral dialog edit mode, versioned PUT of the draft ServiceRequest); Edit draft sits in Ready to fax in Inbox and chart
- 2026-10-23T19:35:24.3532611+05:00 — Record received rebuilt in the New referral layout; Sent another way kept as a menu item; visit workspace referrals unchanged on purpose (follow-up)
- 2026-10-23T19:35:27.5755356+05:00 — Fax, referral and task pages share one PageSheets component; Done Undo moved to a toast; assistant-drafted letters blocked from faxing until saved
- 2026-10-23T21:22:28.3257254+05:00 — Merged latest dev and PRs #430/#431 into the umbrella; pushed f0c86d3c9 to feat/sdev-403-fax-inbox; unit 5881 pass 0 fail, typecheck and lint clean
- 2026-10-23T21:22:30.4438498+05:00 — Merge decision: one fax service rule set (core faxServiceRules), #431 inline seed copy dropped; added letter-unchanged and assistant-record guards
- 2026-10-23T21:22:32.6061125+05:00 — Merge decision: referral tracking Task rule keeps code filter, takes #431 untouched first create; reception creates only other work (dev)
- 2026-10-23T21:22:34.7216152+05:00 — Local login broke mid-merge: compose watch synced conflict markers into summit-api; fixed by restarting summit-api and summit-mcp
- 2026-10-23T21:44:17.1323090+05:00 — Cross-family review (gpt-6.1-sol medium) of the merges found 2 real defects plus 1 in our draft-edit fix; all fixed with tests in a9e4a5572
- 2026-10-23T21:44:21.1750248+05:00 — Review fix: tracker lookups (Inbox loop, API send, follow-up job, chart change) now filter by task-code; staff referral jobs share the tag
- 2026-10-23T21:44:27.8887868+05:00 — Review fix: queued Inbox writes use the refreshed task version after the page is left; draft edit keeps code-only specialty/reason
- 2026-10-23T21:44:30.4936434+05:00 — Checks: typecheck, root lint, full unit suite 5883 pass 0 fail; reseed (make seed, setup-staging-auth) still owed for policy changes
- 2026-10-23T21:45:12.0858351+05:00 — Change-request branch mismatch accepted: Local merge branch tmp/sdev-403-merged-2 pushes to PR head feat/sdev-403-fax-inbox
- 2026-10-23T22:25:39.3735078+05:00 — Local reseed done: make seed, then make rebuild (stale API image lacked migration 0031); 5 test logins 200; new policy rules verified in Medplum; staging setup-staging-auth held until split PRs deploy
- 2026-10-23T22:32:24.9924996+05:00 — Afternoon UI pass (backfill): task header leads with icon tile, title and patient line (other-tasks link, due and assignee text dropped); New task lets the patient be deselected and assigns to a role or one person; a dropped or done task stays listed while open; hand-off menu keeps each name on one line
- 2026-10-23T22:32:35.1971439+05:00 — Afternoon sending pass (backfill): send dialog lists each office over its fax number; New referral fits any width; calmer upload row; letter shows as always included; button reads Send fax; Sending state checks status every 3 s; several documents at once with editable names; draft referrals show their documents and send from the Referrals tab
- 2026-10-23T22:32:42.0981707+05:00 — Afternoon ownership and wording pass (backfill): only a task's owner can take it from them or hand it on; step bar says Not taken yet and who the task is for; Assigned to or Open to replace For; Set waiting becomes Waiting on; triage choice explains each answer; time stamped when a task is taken, finished or dropped
- 2026-10-23T22:32:47.5883587+05:00 — Afternoon bug fixes (backfill): Done no longer fires on a send-referral task with an unreadable referral; a held Done saves against the latest task version; a new task keeps its full text; a leftover triage task can close once its referral is answered; a referral link in the wrong clinic offers the clinic switch
- 2026-10-23T22:32:52.7297485+05:00 — Afternoon page and motion pass (backfill): received report pages shown like fax pages, with shorter sheets so sign-off stays in view; step bar fills as one strip in the work-under-way colour, then settles into each step's colour at a steady pace; local fake fax saves uploads to the chart and logs the real error
- 2026-10-23T23:03:59.8197902+05:00 — After screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-10-19\SDEV-403-after-referrals-2.png
- 2026-10-23T23:08:18.3897335+05:00 — Removed /fax and /referrals (0491f33cb), not pushed yet. Gap: the Inbox cannot cancel a referral or mark an inbound patient seen.
- 2026-10-23T23:25:59.6454327+05:00 — Before screenshot (filing parts): C:\Users\User\Pictures\demo-shots\week-of-2026-10-19\SDEV-403-before-5.png
- 2026-10-23T23:34:58.8212042+05:00 — Filing layout committed (dea0eea79), not pushed; after screenshot of the split view still owed.
- 2026-10-23T23:47:28.8753630+05:00 — User screenshot showed the older 26rem fields column (stale tab); the container already serves the full-width 1fr version.
- 2026-10-24T00:09:52.9709659+05:00 — Change-request branch mismatch accepted: Umbrella PR head is feat/sdev-403-fax-inbox; the work is pushed there from the merge worktree.
- 2026-10-24T00:09:59.4130770+05:00 — Pushed 0491f33cb, dea0eea79, 1c1db6225 to PR 403 (page removal, filing layout, filing tray).
- 2026-10-24T00:15:17.2365957+05:00 — After screenshot (Tasks tab, dropped task with history): C:\Users\User\Pictures\demo-shots\week-of-2026-10-19\SDEV-403-after-tasks.png
- 2026-10-24T00:15:20.5242584+05:00 — After screenshot (Send fax dialog with cover sheet): C:\Users\User\Pictures\demo-shots\week-of-2026-10-19\SDEV-403-after-send-fax.png
- 2026-10-24T00:15:26.2798103+05:00 — After screenshot (Hand off menu, teams and one person): C:\Users\User\Pictures\demo-shots\week-of-2026-10-19\SDEV-403-after-hand-off.png
- 2026-10-24T00:15:30.6151959+05:00 — After screenshot (Waiting on popover): C:\Users\User\Pictures\demo-shots\week-of-2026-10-19\SDEV-403-after-waiting-on.png
- 2026-10-24T00:20:43.2761411+05:00 — After screenshot (fax filing, two parts on page trays): C:\Users\User\Pictures\demo-shots\week-of-2026-10-19\SDEV-403-after-filing.png
- 2026-10-24T00:20:48.2876150+05:00 — After screenshot (fax filing, dashed cut line on hover): C:\Users\User\Pictures\demo-shots\week-of-2026-10-19\SDEV-403-after-filing-cut.png
- 2026-10-24T00:20:53.7772807+05:00 — Live check on :3000 (3-page synthetic fax, resumed, split, then set back to Waiting juice ]; nothing filed): trays, Page 3 / Pages 1–2 labels, side-by-side fields and hover cut line render as built.
- 2026-10-24T00:54:15.6932953+05:00 — Branch dedupe committed as bf1fa25c9 (40 files, +503 -1085); not pushed to PR #403 yet.
- 2026-10-26T14:26:08.0327762+05:00 — Branch dedupe bf1fa25c9 pushed to PR #403 (fast-forward from 1c1db6225).
- 2026-10-26T14:26:17.2438359+05:00 — Change-request branch mismatch accepted: Umbrella PR #403 head feat/sdev-403-fax-inbox is pushed from worktree branch tmp/sdev-403-merged-2
- 2026-10-26T15:15:04.4001846+05:00 — Split started: 29 stacked PRs from umbrella 403 (core task model and role rules merged into one PR). PR 1 = 457, base dev, branch feat/sdev-403-01-core-tasks, worktree .worktrees/sdev-403-split.
- 2026-10-26T16:53:09.1709553+05:00 — Review fixes on #457/#458 pushed and merged up through #463: API-only referral tracking Task, core jobDoers guards, junk by filed pages, clinic-timezone follow-ups, shared practitioner name helper; care plan Task access unchanged vs dev (100/100 cases); all 7 PRs green and CLEAN
- 2026-10-26T17:27:09.3665215+05:00 — Abdullah review of #457/#458 answered: own Inbox origins (referral-work, fax-work), hand-back keeps roles, owner needs role, shared helpers, people route 503 + deleted-policy skip; pushed 6fc7e52f8 and c3cfc6f9d
- 2026-10-26T17:49:04.2166292+05:00 — Review fixes merged up through parts 3-8 and into the split source (0ed6676e0, pushed to #403); also fixed fax service policy tags, filing timezone, web referral-work checks; all 8 PRs CLEAN and green
- 2026-10-26T20:53:56.6263807+05:00 — Rebuilt on #470 (work Tasks) after Abdullah's review: dropped our staff task model; fax/referral jobs are #470 work Tasks; umbrella #403 pushed (ee78c59cc), #457 base moved to feat/work-task-adopt
- 2026-10-26T20:53:58.9872282+05:00 — Fax service work rule: closes any work as it was, puts a fax job on hold as it was (workTaskServiceConstraint); Codex deep review found 3 issues (service could edit free work, send kept a re-read job version, hand-off to reception of non-front-desk work), all fixed; focused re-check found none
- 2026-10-26T20:54:04.1934743+05:00 — Parts 1-13 (#457-#469) restacked with merge commits, each typechecked/tested/linted; CI green and mergeable on all; part 14 WIP still to redo on the new model
- 2026-10-26T21:35:01.9887130+05:00 — Split complete: parts 14-22 opened as #473-#481 on top of #457-#469; part 22 equals the umbrella except 40 planned import-order drops
- 2026-10-26T21:35:04.5436617+05:00 — Draft-edit tests moved to part 14 (#473) and merged upward; old fax page removed in 21 with detail-parts kept until 22; umbrella dropped 3 unused Inbox icons
- 2026-10-26T22:43:54.8772534+05:00 — PR 457 review fixed: fax intake Task is now API-only; faxes are worked through a file-paper work Task (made on receipt, held/resumed for missing pages, closed on file or junk); intake moves, faxIntakeWork, INTAKE_COMMAND_FIELDS and readFaxIntake removed
- 2026-10-26T22:43:57.3157440+05:00 — Result jobs open the referral workspace only when about a referral tracking Task
- 2026-10-26T22:44:00.1914215+05:00 — workingDays uses addWorkingDays, which now keeps clock time across DST change days
- 2026-10-26T22:44:05.2023695+05:00 — Codex Astra review found 2 real issues (stale File job close, DST day shift); both fixed; partial-filing race window left by design
- 2026-10-26T22:44:08.5090414+05:00 — Umbrella a2f6bbaa2 pushed; ported into all 22 parts with merge commits; tip equals umbrella except known import-order churn
- 2026-10-26T23:29:55.1246216+05:00 — Review round on #458-#469: 40 comments fixed in one commit per PR; #461 sweep deferred (needs migration + cross-clinic access rule); merging forward through the stack
- 2026-10-27T00:14:26.2106274+05:00 — Review fixes merged forward through all 22 branches and umbrella #403, pushed, 40 replies posted; CI green on all 23 PRs
- 2026-10-27T20:19:35.1618229+05:00 — Continued authorized review fixes across460-481; old459-CI record auto-completed when459 merged. Urgent467 CI fixed in000c50180, then new comments fixed in53ea8bcc1 with22 targeted tests: missing batch mock export, stable labels within access scope, single-record load reuses batch path. Propagated through480.481 now2b2b1d625 includes scoped versioned record lifecycle, tracker read-only policy, core queues and closed legacy duplicate correction. One Opus/high review found chart bypass and retry cleanup gaps; corrected and116 affected tests/7files passed. Umbrella2e6bbfc98 exactly matches481 tree. No local typecheck/build/fullsuite/server/browser. Two file cleanup operations still need permission; automatic scheduler deferred and issue485 closed per user.
- 2026-10-27T20:20:27.8799805+05:00 — Change-request branch mismatch accepted: Authorized multi-PR feedback work updated the umbrella from a detached implementation checkout; preserve existing checkout bindings.
- 2026-10-27T20:24:08.2547292+05:00 — Fresh CI exposed missing CompleteReferralJobRequest import on473+, required htmlFor on report-request radio labels from475+, and Node timer-spy type on478+. Fixed at earliest layers infffc406e1,a427a82b0,66bacc712 and propagated normally. Radio DOM33 tests and Undo1 test passed; scoped lint passed. Final481269a5b617 and umbrella555e041ea have identical files.460-466 checks green at last read; later runs restarted after fixes. T3 will monitor pending CI; no all-green claim yet.
- 2026-10-27T20:29:20.7840227+05:00 — User requested a fresh comments audit across22 stack PRs. Found23 unresolved threads:19 historical on merged457-458, scheduler follow-up461, new duplicated reader/admin check461, helper location473, unused dialog479. Fixed new461 finding forward in467316b397f3, renamed helperfaxWorkReader and reused its roles/admin;36 targeted tests/3files and scoped lint passed. Propagated normally through481fe8ccd8cf and umbrella763ff8501 with equal trees; resolved new461 thread. Remaining22 formal threads include19 historical not re-verified, deferred scheduler and2 file operations pending explicit approval. CI monitoring continues on new heads.
- 2026-10-27T20:43:10.3825343+05:00 — PR481 validation onfe8ccd8 failed only patient Door1 architecture allowlist after tracked chart lifecycle moved to the scoped API. Reproduced14pass/1fail in patients-ui.test.ts. Added only the exact referrals-module caller and /v1/fax/referrals/:id/action template to the named workflow allowlist, preserving all negative checks.15 targeted tests and scoped lint pass. Pushed4810fddaa884 and umbrellae3d523b70 with equal trees. Latest requested mergeability read found473-480 OPEN/MERGEABLE/CLEAN with both checks success;457-469 merged.481 CI reruns under T3 watch; no all-green claim.
- 2026-10-27T20:49:39.5826516+05:00 — Current umbrella CI exposed two final-layer type errors shared by481: WAITING referred to the removed ReferralViewStage alias, and a free-work fixture explicitly set optional owner to undefined. Reused existing core ReferralStage and omitted the absent owner.36 targeted tests/3files and scoped lint passed; no local typecheck. Pushed4818de1936b8 and umbrella765f6e1e2; verified equal trees. T3 monitors fresh CI on both heads.
- 2026-10-27T20:57:46.3960384+05:00 — CI monitoring complete: confirmed latest4818de1936b8 and umbrella403765f6e1e2 both passed validate and agent harness. Earlier current467-480 heads had both checks verified green. Stopped final watches; no failed monitored checks remain. Umbrella remains review-only. Review work is not fully closed: scheduler deferred461, helper move473 and obsolete dialog deletion479 need explicit user decisions;19 historical threads on merged457-458 were not reverified.
- 2026-10-27T21:36:48.1937332+05:00 — User explicitly approved the two file operations. Verified backups and hash manifest at /tmp/sdev403-approved-cleanup-backup-20261027; clean paths and all4 stashes checked. Moved referral-job-action.ts into Inbox/_lib with relative type import and migrated all test/production paths. Removed204-line unused RecordReceivedDialog after fresh backup verification and zero caller search; all tests retained. Helper tests3 passed before/after; production caller36 tests passed; keeper/chart12 tests passed before/after. Scoped lint passed. Pushed47358e5c16e3,475ef950836a,479e3cf1dd81 and propagated through48118202ada1; umbrellafddd04904 has exact same tree. Resolved473/479 review threads. Fresh CI monitoring required after these pushes; scheduler461 remains deferred and19 historical457458 threads not reverified.
- 2026-10-27T21:38:42.6397629+05:00 — Both approved cleanup review threads are resolved. The pre-change source backups were archived privately under /home/hems/work-artifacts, linked to SDEV-403: helper artifact 0f5cca7c999df1de6a86bf8e6353716b4cd85a9dfa8fd056ab7f96f964d9591c and dialog artifact 1a92e6c0625386a8afb7effbd88d20bbbd349e6a0264629bbf87cd4e14d86b21. No artifact metadata export or publication was authorized. All 48 distinct targeted tests pass, all existing tests retained, no old module/component references remain, and main checkout is clean. Fresh T3 watches will cover the nine updated stack PRs and review umbrella.
- 2026-10-27T21:46:23.5546967+05:00 — Approved cleanup CI is complete. Verified both checks passed at each current updated head: 473 58e5c16, 474 99ad62e, 475 ef95083, 476 f93b9c6, 477 bf964de, 478 7e9b0fb, 479 e3cf1dd, 480 14df186, 481 18202ad, and review umbrella 403 fddd049. All source changes are pushed and the final stack and umbrella trees match. Both cleanup threads are resolved and all watches stopped. Scheduler follow-up on461 remains deferred;19 historical threads on merged457-458 were not reverified, so no all-comments-resolved claim.
- 2026-10-27T22:08:30.6842792+05:00 — User flagged the same two473/479 cleanup threads as remaining. Read current GitHub thread bodies and exact heads; both requested source changes are already pushed:47358e5c16e3 owns helper in Inbox/_lib, old path absent;479e3cf1dd81 has no unused dialog component. Confirmed final consumer uses the relative helper import and GitHub diff reflects current files. Threads had been reopened, so resolved both again. No code edits, new commits, new pushes or executable checks were needed; existing tested heads are unchanged.
- 2026-10-28T22:04:06.8091382+05:00 — Live GitHub refresh: split parts 1-16 are merged, including PR473, PR474 and PR475 on 2026-10-28. Parts 17-22 (PR476-481) and animation follow-up PR501 remain open. Draft umbrella PR403 remains open and must be preserved. PR476 conflict-resolution head is 01296bc5d; its task is PR-476-CONFLICTS. No application checks were run for this memory update.
- 2026-10-28T22:06:21.4658724+05:00 — PR 481 follow-up feedback pass pushed as b96f2066c after the earlier PR-473 queue checkpoint completed. Six new threads resolved: shared member/support/clinic-admin/platform-admin record permission with verified project-clinic guard, original legacy sent/report due dates, optional real Undo semantics and typed correction, encoded visit-patient links, and shared action copy/versions/intent/request helpers. Typecheck and 301 distinct targeted tests pass. Biome on 33 files has zero errors and one existing unused-suppression warning; whitespace check passes. Independent Astra high review approved after fixing a support-only Add call task permission mismatch with red-first tests. PR 501 remains green without feedback; PR 481 harness passed and validation is running. No build, full test suite, browser or dev server ran.
- 2026-10-28T22:09:40.5232001+05:00 — Final live verification for the PR 481 follow-up: head b96f2066c has both checks passing, zero unresolved review threads and GitHub MERGEABLE. Related PR 501 head 1a9e33e41 also has both checks passing, zero unresolved threads and MERGEABLE. Both PRs remain open; no merge performed. Watches stopped for handoff.
- 2026-10-28T22:36:36.5504718+05:00 — Live GitHub verification confirms every SDEV-403 split part is merged into dev: parts 1-22 (PR457-469 and PR473-481) plus animation part 23 (PR501). PR481 merged at 2026-10-28T17:34:42Z; PR501 merged at 2026-10-28T17:27:08Z. This supersedes earlier open-stack and pending pill-retarget notes. Draft review umbrella PR403 remains open and must be preserved. The only remaining open authored PRs are review umbrellas 349, 393, 394, 403, 414, 441 and 489; after excluding drafts and umbrellas, none remain. No application checks were run for this memory update.
- 2026-10-29T14:34:15.4203130+05:00 — Task closed as completed: All 23 split PRs merged into dev (last: 501 on 2026-10-28); umbrella 403 is review-only
- 2026-12-29T22:38:36.5710621+05:00 — Change request state refreshed: draft to merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Blueprint milestone

SDEV-403: one Inbox for fax intake, referral work, and follow-up. Staff can split and file a received PDF, hand work to a named colleague, send and retry faxes, and follow a referral through report review and closure.

**Review umbrella — do not merge.** Preserve this umbrella and #379. The umbrella now contains the resolved stack, deduplication, and review-feedback fixes. Its files exactly match the final branch for #481.

## Stack and merge order

The implementation is split into 22 PRs: #457–#469 (parts 1–13), then #473–#481 (parts 14–22). #470 and part 1 (#457) have merged. Merge the remaining parts in order, starting with #458. Himesh owns merges.

Use a regular merge commit or rebase-and-merge for every intermediate part. Only the final part may be squashed. This preserves the history the next branch depends on.

## Resulting behavior

- Core owns job contracts and role rules. Referral tracking stays separate from actionable jobs.
- The local fake fax API persists synthetic Medplum records, PDFs, version checks, receipts, and audit events through a dedicated clinic-scoped service identity.
- New domain actions are capability-gated when the fake API is off. The existing provider fax composer keeps its real-backend path. Production vendor connection remains separate work.
- Forms show validation beside controls, focus the first error, and preserve values after failures. Uncertain sends stay locked; draft retries keep their original request and key.
- The Inbox retains the latest lab sign-off, result-call, and requisition-printing workflows alongside fax and referral workspaces.

## Architecture and security impact

Browser workflow-only claims and handoffs use authenticated Medplum. Privileged clinical operations stay in the API and commit their result, receipt, and audit together. Domain job creation and completion remain denied through direct role-policy writes. Reception can do administrative call work but cannot triage, sign off, or send a clinical referral.

<!-- engineering-memory:change-description:end -->
