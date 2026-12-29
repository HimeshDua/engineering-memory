<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-425",
  "title": "Persist table filters and pagination in the URL across Summit EHR",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-425-table-url-state",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-425-table-url-state",
  "claimId": "c3b87850-a803-4456-af82-737df086c2a4",
  "startedAt": "2026-10-21T19:43:35.6772756+05:00",
  "updatedAt": "2026-12-29T22:26:37.8987198+05:00",
  "completedAt": "2026-10-22T19:51:12.5507476+05:00",
  "fixCount": 6,
  "relatedTaskIds": [],
  "overlapDecision": "User corrected SDEV-426 to SDEV-425 and expanded its scope. SDEV-426 is superseded; retain its local commit as the implementation base without rewriting history.",
  "changeRequest": {
    "provider": "github",
    "id": "414",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/414",
    "state": "closed",
    "isDraft": true,
    "sourceBranch": "feat/sdev-425-table-url-state",
    "title": "[Umbrella] SDEV-425: URL table state, patient filters and pagination",
    "updatedAt": "2026-11-18T14:33:49Z",
    "mergedAt": null,
    "closedAt": "2026-11-18T14:33:49Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-425: Persist table filters and pagination in the URL across Summit EHR

## Summary
<!-- engineering-memory:summary:start -->
Table URLs restore filters and paging while disabled patient searches and cross-route navigation stay safe.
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
- User corrected the ticket from SDEV-426 to SDEV-425 and expanded the scope. Preserved the prior patient-filter commit and created feat/sdev-425-table-url-state from it. Shared query edits preserve unrelated keys and fragments; native history integrates with Next without server navigation. Chart keys are namespaced. Cursor feeds, calendars and picker dialogs are outside route-table scope.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Review fixes: guard missing patient result in layer 3; scope shared table snapshots and writes to their route in layer 1; reuse URL updater instead of manual Encounters mutation branches in layer 4, removing 20 production lines.
2. CI follow-up: five layers failed because library-adoption test mock lacked usePathname after shared URL hook began importing it. Added the missing mock export in layer 2 and merged forward; no production behavior changed.
3. User excluded retiring /encounters page from stack: restored visits-list source exactly to pre-stack baseline and removed added visits URL-state test; retained patient-chart Visits and shared controls. Propagated to PRs420–422 and updated PR420 title/scope while preserving video and stack instructions.
4. Dedupe follow-up: reuse shared table query writer, direct pagination type owner, and existing DOM fixture; migrate duplicate paging assertions and restore real cached-failure retry coverage. Net 91 fewer lines across 16 files. Commits 0f2c56238, 813531077, 0fdac6fe5 propagated forward through PR stack 418-422.
5. Resolved 13 new review threads across PRs417-422: keep controlled footer and first-visible-row page sizing; derive library status and require controlled filters; keep clinical search local and scrub legacy URLs on history navigation; remove chart fallback controls; include all state codes and normalize mobile place-name punctuation; expire patient counts after 60 seconds, invalidate failed searches and cancel superseded search/identifier reads with safe cached-abort recovery.
6. PR418 conflict after PR417 merged: GitHub retargeted layer2 to dev, whose newer note-template Library work (99a2c4d04/70c2100c3) overlapped ready-made-library imports with SDEV425 URL/filter imports. Only ready-made-library.tsx conflicted. Resolved by retaining useTableQuery/libraryState plus useState/NotePreviewSheet/isNoteEntry; both preview and controlled-filter paths remain. Regular merge c82a34eb0 pushed; no rebase, force push or new helper. PR417 was correctly regular-merged, not squashed.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Shared and patient regressions: 36 tests passed across 8 files. Clinical list/library checks: 51 distinct tests passed. Settings/chart checks: 44 tests passed across 9 files. Changed-file Biome check passed for 39 TypeScript files. DOM tests model Next history; no real browser, typecheck, build, dev server or full suite was run.
- Committed 847ef7876. Final targeted run: 77 tests across 16 files, 308 assertions, all pass. Biome checked all 42 changed TypeScript files; diff whitespace check passed. No typecheck, production build, full suite or browser interaction checks run. Independent review fixes verified with regression tests. Library view switches intentionally preserve active search/status; a typing burst erased back to its original value can retain one identical history entry. Awaiting user review and approval before repository push or PR.
- Before fixes: two route ownership tests and disabled-search test reproduced reported failures. Native Sol/medium read-only review approved route fix and cleanup without findings. Claude review was rejected by automatic approval review because private source transmission lacked destination authorization.
- Final combined stack: 101 focused tests across 19 files passed; targeted Biome checks on all nine changed files and git diff whitespace checks passed. Every updated branch preserves its original head and contains the updated parent. No local typecheck, full build, browser, live Medplum or full suite run.
- CI follow-up: reproduced missing usePathname export locally before fix. After fix, library adoption and adjacent URL-state tests passed: 10 tests across 3 files; targeted Biome and diff whitespace checks passed. PR417 already green; awaiting fresh validation for layers 418–422.
- Encounters exclusion: before 22 focused tests passed; after 26 tests across5 files passed including existing encounter, retained chart URL and shared control coverage. Encounter source and test subtrees have zero baseline diff in layers420–422. Biome lint/format and whitespace pass. Broader Biome assist check flags baseline import order; preserved original source rather than add unrelated formatting.
- Final remote CI verification: all12 attached checks passed across PRs417–422. Heads: 417=e1af5a4, 418=0924dda, 419=5363e09, 420=b893908, 421=51d5135, 422=737fd7a. Each has validate and check SUCCESS. Monitoring stopped after verification; PRs remain open and umbrella preserved.
- Dedupe verification: 183 targeted tests across 42 files passed; Biome check passed on all 16 changed files; query equivalence check passed 17496 combinations; independent native review found no issues. Encounters source diff against pre-stack base is empty. No full build, typecheck, or browser checks run. Remote CI pending fresh push.
- Review feedback checks: 267 tests across 53 targeted files passed; final cancellation assertions and same-path scrub followups passed (15 tests across3 files, then chart runner). Biome passed on all31 changed TypeScript files, whitespace passed, top-level encounters source equals pre-stack baseline. New regressions failed before fixes. Independent native reviews found one same-path cleanup gap, fixed and retested; no unresolved code findings. Pinned Medplum5.1.36 cache/abort behavior checked. No full build, typecheck, dev server or browser run.
- Fresh review-fix CI: PR417 passed; PR418-421 failed TypeScript because the new library parser test widened valid states to string in a typed matcher. Fixed its literal array with as const in layer2 and propagated forward. Focused library test passed9 tests; Biome and whitespace passed. No local typecheck run under execution limits; awaiting fresh remote validation for418-422.
- Second CI follow-up: PR422 exposed a location-normalization test array inferred as variable-length strings under noUncheckedIndexedAccess. Preserved the cases as readonly tuples with as const in layer5 and merged forward. Patient-filter unit tests passed10 tests/111 assertions; targeted Biome and whitespace passed. Test-only correction; no production change. PR417-419 already green; fresh421-422 CI pending.
- Final review-feedback CI verified: all6 current PR heads have validate and check SUCCESS and GitHub MERGEABLE/CLEAN. Heads417=7d4430e21,418=16fb9d094,419=16a81944b,420=ba025543c,421=7e1e554b4,422=48f113583. Superseded cancelled runs remain historical only. No merge conflicts. All13 review threads were resolved; all work pushed.
- PR418 conflict resolution checks:19 targeted tests across4 Library/note-template files passed, Biome passed on merged Library page/catalog, whitespace passed and no unresolved conflict files. Broader incoming dev changes were preserved. No local full build or typecheck; fresh CI pending. Ticket still Needs review.
- Post-dev-merge stack regression:277 tests across56 targeted files passed, including Library URL state, note previews, patient filtering/cancellation, chart controls and paging. Biome passed on resolved Library page/catalog, whitespace clean, worktree clean. Top-level encounters subtree has zero diff against current dev. Fresh CI pending pushed heads; ticket stays Needs review.
- Final post-conflict CI verified: validate/check SUCCESS on heads417=7d4430e21,418=c82a34eb0,419=f9ab1816b,420=a0e63ae61,421=fa8ffc12c,422=6c177ffc1. PR417-420 now merged. PR421-422 remain open and GitHub MERGEABLE/CLEAN, with no conflicts. All monitoring stopped. Keep remaining work Needs review; no agent-initiated merges.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-21T19:43:35.6772756+05:00 — Task claimed.
- 2026-10-21T20:24:57.6118720+05:00 — Independent Claude review completed in two rounds. Fixed synchronous search input and router-driven navigation, grouped typing history, restored footer visibility, removed unused query serializers, and fixed missing-clinic patient loading and result guards. Targeted regression tests reproduce and verify these fixes. Preview container summit-sdev425-web serves this worktree at http://localhost:3100 with HTTP 200; existing port 3000 remains running.
- 2026-10-21T20:31:28.1836250+05:00 — User requested patient filters separated into groups. Added four collapsible groups, opening active groups by default and revealing invalid ages; draft values survive collapse. Reused existing Collapsible and FieldValues primitives. Ten focused UI tests and targeted Biome checks pass. Preview login fixed by adding localhost:3100 to the running local Medplum origin and browser-client callback allowlists; API, Medplum CORS and synthetic login-origin checks pass.
- 2026-10-21T20:41:28.4088929+05:00 — Polished grouped filter menu: compact 12px rows with icons, closed groups show their current value, animated expand and chevron, focus moves into a group on open, Reset clears the draft, shared ageLabel for chips and groups. Four filter UI tests, UI policy tests and Biome pass.
- 2026-10-21T20:48:26.5831871+05:00 — Smoothed filter group opening (focus without scroll inside the growing panel, softer 250ms curve), hid group summaries while open, indented panels under labels, City and State side by side, shorter Missing and Age labels with full screen reader names. Filter UI and UI policy tests, Biome and web typecheck (apart from a pre-existing visits test error) pass.
- 2026-10-21T20:51:38.1655856+05:00 — Colour pass on filter menu: measured all token pairs (all pass AA in light and dark), open group gets a muted tint, groups holding a value get a primary icon, patient Filter button now shares the FilterCount badge with FilterMenu. Filter UI and UI policy tests, Biome and web typecheck pass.
- 2026-10-21T21:00:46.0920610+05:00 — User asked to undo the colour pass; reverted it with a revert commit, code now matches the motion and layout commit.
- 2026-10-21T21:04:10.1061597+05:00 — Replaced Gender and Missing information checkboxes with rounded toggle pills (existing ToggleGroup, tick icon when on, screen reader names unchanged, is-not gender kept), opened spacing (w-80, 36px group rows, wider panel insets), removed the now-unused FieldValues hideHeading/export. Five filter UI tests (new gender pill test), UI policy tests, Biome and web typecheck pass.
- 2026-10-21T21:06:19.4636401+05:00 — User found pills clashing with inputs; switched Gender and Missing information to plain checkboxes in the same two-column grid as the Age and Location inputs, and limited open-time autofocus to text fields so no focus ring lands on options. Five filter UI tests, UI policy tests, Biome and web typecheck pass.
- 2026-10-21T21:19:21.8881838+05:00 — Added one-click age ranges (0-1, 2-12, 13-17, 18-64, 65+) above the Minimum and Maximum inputs; a range fills both inputs, a second click clears it, typed ranges still work. Six filter UI tests (new age range test), UI policy tests, Biome and web typecheck pass.
- 2026-10-21T21:21:43.9302154+05:00 — Removed the Minimum and Maximum age inputs; age is set only by the five range buttons (custom ages from old links still show in the summary and chip, invalid ones still block Apply until a range or Reset). Returned the menu to the compact scale (288px, 32px group rows, 28px checkbox rows). Six filter UI tests rewritten for ranges, UI policy tests, Biome and web typecheck pass.
- 2026-10-21T21:24:50.3175773+05:00 — Location group now uses inline labels (City, State, ZIP code beside full-width inputs in one aligned column) instead of a ragged two-column grid; the start-of-word hint sits under the inputs and is linked as the group description. Filter UI and UI policy tests, Biome and web typecheck pass.
- 2026-10-21T21:53:18.4539661+05:00 — Location filters: each field strips what it cannot hold as typed and when read from the URL (ZIP digits only, max 5; city/state letters, spaces, . apostrophe hyphen), fhirLiteral removed as redundant, one update() replaces two draft setters. State search adds the USPS code or name only when it cannot prefix-match another state. Codex second opinion (gpt-6.1-sol medium) found two real issues, both fixed: cross-state prefix leaks from added codes, and non-breaking spaces being deleted. 29 filter tests, UI policy tests, Biome and web typecheck pass.
- 2026-10-21T22:01:22.4335083+05:00 — Shared ListFooter: numbered page buttons with ellipsis, first-last of total range, screen reader page status, page size change keeps the first visible row; patient footer shows only the selection count. Patient list counts _total once per clinic and search and reuses it while paging; reload recounts; export and bulk delete still count. Codex second opinion found one real race (stale request overwriting the cached total), fixed. Focused tests pass; two order-dependent failures (patient-search retry test, edit-patient-dialog module mock) also fail without this change and pass alone.
- 2026-10-21T22:11:20.0592748+05:00 — Fixed three test problems: visits URL-state test used an invalid exact option on getByRole (typecheck error from this branch); patient-filter-query mock of medplum-client leaked into later files without browserMedplumConfig (now spreads the real module); the patient-search retry test exposed a real bug: the browser Medplum client caches a failed search for 60s, so Try again did nothing. usePatients now invalidates Patient searches on failure; tests pin cacheTime and cover the hook. Web typecheck clean; 170 and 124 test groups pass in the orders that failed before.
- 2026-10-21T22:58:06.0503033+05:00 — E2E review video for PR 414 (2026-10-21, summit-pr-video, separate worktree .worktrees/pr-e2e-414): round 1 blocked; round 2 first two attempts discarded because commits landed in the shared fax worktree during recording; a later cut (about 69 s, 8 scenarios) passed frame review and was published to PR 414. The recorded result is failed because of a ZIP-code filter defect; details are in the test agent report, not yet fixed.
- 2026-10-21T22:58:08.4577862+05:00 — CI on PR 414 (2026-10-21): check passes, validate fails with 2 tests in apps/web/src/components/templates/__tests__/library-adoption.test.tsx (dispatchEvent parameter 1 is not of type Event; 5160 other tests pass). Not yet investigated: could be test pollution from this branch or an existing flake. Check on dev before fixing.
- 2026-10-21T22:58:10.9744080+05:00 — Open: PR 414 is a draft with no reviews. Open question for the lead: should Age also get a Custom range?
- 2026-10-21T23:00:17.8889632+05:00 — E2E review (summit-pr-video, Codex gpt-6.1-sol, worktree .worktrees/pr-e2e-414): 7 of 8 scenarios passed, 68.6s video published to PR 414. It found a real ZIP bug: native maxLength=5 cut "78a7-01" to "78a7-" before stripping, leaving "787". Fixed by stripping then slicing in onChange (no native maxLength); happy-dom ignores maxLength, which is why the unit test missed it. Round 1 blocked by a wrong kit flag in the brief (2m28s); round 2 took 30m50s including retries blocked by commits in the sdev-403 worktree that owns the shared API.
- 2026-10-21T23:27:36.9756485+05:00 — PR 414 e2e round 3 (Sol 6.1, 18m56s): 9/9 scenarios passed incl. ZIP paste and search+filter 9->5->9; 70.45s video published at head 5b4a07eb0; old round-2 video still in PR body (publisher did not replace it)
- 2026-10-22T14:57:04.5957311+05:00 — Task resumed.
- 2026-10-22T15:08:52.9791603+05:00 — Umbrella cleanup committed as 34c598049: removed 173 net lines and redundant tests, reused draft URL patching and ID chunk loading, shared one history listener, skipped superseded identifier requests, and reused initial bulk-export count with no count for selected IDs. Retry uses SDK cache reload instead of global Patient cache invalidation. Pinned Medplum 5.1.36 count/cache behavior checked at cd2d4e57f2a29c247878ce01b674d37434ea3815 and installed source. Targeted validation: 85 tests across 19 files, 394 assertions, Biome on 17 files and diff whitespace passed. Same-provider independent review approved with no findings; automatic review rejected Claude delegation due to unapproved private-code egress, so no cross-provider review occurred. No typecheck, build, browser checks or full suite run. Pre-existing generated next-env.d.ts change preserved and excluded. User requested retaining the umbrella; no split branches created.
- 2026-10-22T15:19:34.4047387+05:00 — User requested smart splits after umbrella cleanup, then asked first to mark PR414 as the umbrella. Updated title and description, preserving existing video and authored sections. Prepared six-layer mapping pinned to dev6b1bfeef5 and umbrella34c598049: shared table state/numbered paging; settings/admin; initial patient filters; clinical URL state; grouped menu/location matching; patient query efficiency. Independent boundary audit confirmed historical snapshot contracts and no overlap with newer dev changes. Preparing local branches in a dedicated split worktree; publication approval will be requested after concrete branches and descriptions are ready.
- 2026-10-22T15:31:15.1988052+05:00 — Prepared six local stacked branches with one commit each: 01-table-state cb4a4b672; 02-settings-tables 5b44bc9be; 03-patient-filters cbcef6351; 04-clinical-table-state 90235ef36; 05-filter-menu 135297a05; 06-query-efficiency 93139ac58. Base dev6b1bfeef5; final committed tree exactly matches umbrella34c598049. Native independent review approved intermediate contracts, snapshots, tests and descriptions. Corrected artifact test-file counts. Per-layer tests passed 24/45/54/34/41/20 across 6/8/11/7/6/4 files respectively, with overlap; targeted lint and whitespace passed each layer. No typecheck, build, browser, full-suite or live integration checks run. Split workspace clean; original umbrella and its generated next-env change preserved. Draft descriptions and mapping archived privately; awaiting approval before new branch pushes or split PR creation.
- 2026-10-22T15:41:32.2951196+05:00 — Change-request branch mismatch accepted: User approved six split PRs for the existing SDEV-425 umbrella; this is part 1.
- 2026-10-22T15:42:09.6944772+05:00 — Change-request branch mismatch accepted: Approved SDEV-425 split part 2; the umbrella is preserved.
- 2026-10-22T15:42:47.1949736+05:00 — Change-request branch mismatch accepted: Approved SDEV-425 split part 3; the umbrella is preserved.
- 2026-10-22T15:43:18.5620952+05:00 — Change-request branch mismatch accepted: Approved SDEV-425 split part 4; the umbrella is preserved.
- 2026-10-22T15:44:02.9486446+05:00 — Change-request branch mismatch accepted: Approved SDEV-425 split part 5; the umbrella is preserved.
- 2026-10-22T15:45:13.9984044+05:00 — Change-request branch mismatch accepted: Approved SDEV-425 split part 6; the umbrella is preserved.
- 2026-10-22T15:46:27.4358410+05:00 — User approved publication. Pushed all six branches atomically and opened PR417 shared table state/paging, PR418 settings/admin tables, PR419 patient filters, PR420 clinical URL state, PR421 grouped menu/location matching, PR422 patient query efficiency. Each PR is linked to the T3 thread, based on its predecessor (417 on dev), contains one intended commit, and has the expected changed-file list; all remote heads/bases verified. Umbrella414 remains open at34c598049 with links and merge-order instructions. Parts1-5 must not be squash-merged. No code changes or tests rerun during publication; prior targeted validation and exact final-tree comparison still apply.
- 2026-10-22T15:51:30.5480399+05:00 — Change-request branch mismatch accepted: Authorized recorded umbrella demo addition to split PR 417; umbrella PR414 is preserved.
- 2026-10-22T15:51:37.5058202+05:00 — Change-request branch mismatch accepted: Authorized recorded umbrella demo addition to split PR 418; umbrella PR414 is preserved.
- 2026-10-22T15:51:44.5803674+05:00 — Change-request branch mismatch accepted: Authorized recorded umbrella demo addition to split PR 419; umbrella PR414 is preserved.
- 2026-10-22T15:51:51.6343170+05:00 — Change-request branch mismatch accepted: Authorized recorded umbrella demo addition to split PR 420; umbrella PR414 is preserved.
- 2026-10-22T15:51:59.8583571+05:00 — Change-request branch mismatch accepted: Authorized recorded umbrella demo addition to split PR 421; umbrella PR414 is preserved.
- 2026-10-22T15:52:07.3020728+05:00 — Change-request branch mismatch accepted: Authorized recorded umbrella demo addition to split PR 422; umbrella PR414 is preserved.
- 2026-10-22T15:52:43.1636417+05:00 — Added the existing recorded umbrella demo to split PR descriptions 417 through 422, labeled as the full umbrella feature. Verified each live body contains the video exactly once and preserves the expected description and stack bases. Metadata-only update; no code tests run.
- 2026-10-22T16:06:08.0645714+05:00 — Review fixes: reproduced disabled patient search crash at PR 419 and outgoing table page overwrite at PR 417; isolated fix checkout preserves umbrella local changes.
- 2026-10-22T16:14:16.4408656+05:00 — Review fixes and redundancy cleanup pushed atomically to existing PRs 417–422 without force or history rewrite. Umbrella 414 and original worktrees left untouched; final combined checkout is .worktrees/sdev-425-review-fixes on fix/sdev-425-review-top. New CI runs remain in progress.
- 2026-10-22T16:34:05.8931608+05:00 — Change-request branch mismatch accepted: User excluded retiring Encounters page from split PR420; updated its scope wording and preserved umbrella414.
- 2026-10-22T17:01:03.0474809+05:00 — Needs review: implementation and dedupe fixes are committed and pushed to PRs #417-#422. Ready for human review; do not mark the ticket complete or merge automatically. Top-level /encounters improvements are excluded. Last verified CI: #417-#420 and #422 passed; one #421 validation was still running, with no merge conflicts across the stack.
- 2026-10-22T18:36:48.4455982+05:00 — Needs review: new feedback fixes pushed to all6 PR layers using forward merges; descriptions updated and addressed threads replied to/resolved. Retiring encounters list remains excluded. Fresh remote CI must complete before claiming all green; keep ticket open for human review.
- 2026-10-22T18:52:29.8797034+05:00 — Needs review: final stack CI is green and conflict-free. Monitoring stopped for all6 PRs after verification. Keep ticket and PRs open for human review; no automatic merge. Umbrella414 and excluded encounters scope preserved.
- 2026-10-22T19:20:28.9770481+05:00 — User requested conflict prevention for remaining stack: forward-merged resolved PR418/dev through layers419,420,421,422. All4 merges completed cleanly without manual edits or history rewrite. All5 open branch heads contain their current parent and dev75139d37d; ready-made-library resolution is byte-identical throughout. No future conflict guarantee if dev changes again.
- 2026-10-22T19:48:03.4435120+05:00 — Live recheck confirms all split PRs417-422 merged with passing validate/check results. Final merges421 at2026-10-22T14:45:26Z and422 at14:45:41Z occurred after earlier open-state snapshot. Umbrella414 preserved; no branch deletion or agent-initiated merge. All watchers already stopped.
- 2026-10-22T19:51:12.5507476+05:00 — Task closed as completed: User marked complete after all split PRs417-422 merged with passing CI and conflict resolution. Umbrella PR414 remains preserved as a review record.
- 2026-12-29T22:26:37.8987198+05:00 — Change request state refreshed: draft to closed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
<!-- summit-pr-video:471418df2868ffe3:start -->
### PR acceptance review
PR head: 5b4a07eb03384804d949bb5c6bd10380e9a6b139
Result: **PASSED** · 9 scenarios · 70.5 seconds
Scope: web behavior against the shared local backend

https://github.com/user-attachments/assets/bff898b9-a846-414a-bc4b-c3e0a5e2e198
<!-- summit-pr-video:471418df2868ffe3:end -->

Claude's wording:

This is the umbrella PR for SDEV-425. It contains the complete feature for review. The work is split into the six PRs below. Only these split PRs will merge. Keep this umbrella PR and its branch open.

Patient list filters, URL state and paging (SDEV-425, with SDEV-426's filters underneath).

Split PRs — review and merge in this order

- 1/6: #417 — shared URL table state and numbered pagination
- 2/6: #418 — persist settings and admin table state
- 3/6: #419 — add patient missing information, age and location filters
- 4/6: #420 — persist patient, encounter and chart table state
- 5/6: #421 — group patient filters and refine location matching
- 6/6: #422 — avoid redundant patient counts and stale requests

Merge parts 1–5 with a merge commit or rebase-and-merge; do not squash an intermediate part. Only part 6 may be squashed.

What changes for staff
- Filters, search, sort and page live in the URL, so a refresh, a shared link or Back keeps the list as it was.
- The Filter menu groups Gender, Missing information, Age and Location into collapsible sections. A closed section shows its current value; sections with a value open on their own.
- Gender and Missing information are checkboxes on a two-column grid. Age is one click on 0–1, 2–12, 13–17, 18–64 or 65+.
- Location fields refuse characters they cannot hold as you type (ZIP digits only, up to 5). State search also matches the USPS code or the spelled-out name, but only when that cannot match another state.
- The list footer has numbered pages, a "1–25 of 65" range, and keeps your place when rows per page change. It is shared, so Visits and other tables get it too.
- Try again after a failed patient search now really asks the server again; the browser client had been returning the cached failure for a minute.

Review notes
- Server load: the patient list counts _total once per clinic and search and reuses it while paging; reload recounts. Export counts on its first page only; selected-patient checks skip totals.
- Location values are stripped to letters, spaces and . ' - (ZIP to digits), which is why the FHIR comma escaping was removed.
- Two test files were order-dependent; one exposed the retry bug above, the other was a module mock leaking into later files.

Open question
- Age is now preset ranges only. Should staff also get a Custom range?

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/414?autoLogin=true&ref=codesmith_pr_footer"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v3.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1795195241&installation_model_id=432349&pr_number=414&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F414&signature=fba13422f6a92c25f6468efead5e6b84b9914762b447f6bc7f766b71551132de"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->

<!-- engineering-memory:change-description:end -->
