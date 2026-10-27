<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-403-DEDUPE",
  "title": "Deduplicate fax and referral stack helpers",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "refactor/sdev-403-dedupe",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-403-dedupe",
  "claimId": "8cc52074-f23b-4daf-9354-cd2536d6cbb1",
  "startedAt": "2026-10-27T14:37:29.1396115+05:00",
  "updatedAt": "2026-10-27T11:55:08Z",
  "completedAt": "2026-10-27T11:55:08Z",
  "fixCount": 6,
  "relatedTaskIds": [],
  "overlapDecision": "User explicitly requested dedupe of PRs 457-469 and 473-481. This follow-up starts at the verified stack tip and preserves all existing branches and worktrees.",
  "changeRequest": {
    "provider": "github",
    "id": "457",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/457",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/sdev-403-01-core-tasks",
    "title": "[1/22] SDEV-403: read fax and referral jobs as work Tasks",
    "updatedAt": "2026-10-27T11:55:11Z",
    "mergedAt": "2026-10-27T11:55:08Z",
    "closedAt": "2026-10-27T11:55:08Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-403-DEDUPE: Deduplicate fax and referral stack helpers

## Summary
<!-- engineering-memory:summary:start -->
Removed duplicated fax and referral logic, then resolved and pushed the full PR stack and umbrella while preserving the latest lab workflows.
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
- Inspected the final combined SDEV-403 stack at 18178b7b02faba01e9ea1c7e89fbd4647236cb22 and preserved all 22 existing PR branches.
- Consolidated three proven duplicate paths; retained distinct display rules and kept all existing test coverage.
- Deferred divergent referral-letter authorship and missing-version policies because consolidation would change behavior. Deferred shared attachment and patient-document file moves under the no-removal instruction.
- Completed the whole requested PR-file sweep after the first partial pass. Shared only equivalent operations; retained divergent clinical authorship, version-conflict, transaction and timezone contracts. Existing cross-feature owners already prevent copies; ownership file moves remain outside authorization.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Reused audit construction, open-job checks, upload request types, core task mutations, fax presentation and assistant-evidence removal; removed duplicate aliases and forwarding exports with all callers migrated.
2. Unified identical clinic-resource, Task-output and fax-role constants; moved Inbox people validation to the core contract and inferred response types from its schema.
3. Shared repeated upload selection and DOM setup in tests; removed one exactly repeated navigation assertion, preserving every test case.
4. PR459 feedback: junking and discard completion close missing-page jobs atomically, and claimed File jobs keep an honest closure note.
5. PR459 feedback: UI, API and Medplum policy deny fax-only work to support staff even when already owned; ordinary paper and shared clinical reach remain. Shared versioned writes, Task search, status checks and scope naming now have single owners.
6. PR459 feedback: narrowed service hold/resume while preserving referral calls on tracking Tasks. Generic lab and visit work cannot be paused by this service; existing close/create contracts remain.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Initial tests could not load missing dependencies. Pinned lockfile installation with lifecycle scripts disabled resolved this; the restored baseline passed 80 targeted tests.
- Final targeted run passed 134 tests across eight files. Biome passed all eight changed files and diff whitespace checks passed. No typecheck, build, server, browser or full suite ran.
- Independent read-only Claude Sonnet 5.5 medium review found no actionable issues. Its unexecuted test concerns were covered by the successful final run.
- Comprehensive continuation inspected all 233 target paths from all 22 PRs: 200 surviving and 33 removed or renamed. No unread target paths remain.
- Final targeted run passed 492 tests across 39 files with 3927 assertions. Biome checked all 55 cumulative changed or new files; whitespace and removed-name reference checks passed.
- Generated role, fax-service and seed policies are byte-identical before and after. No typecheck, build, full suite, server, browser or live Medplum integration run; migrated integration imports were linted only.
- Independent read-only Opus 5.5 high review found one optional-property type incompatibility in the tag helper. Fixed it with a shared private input type; focused follow-up review confirmed resolution with no new findings. No typecheck was run.
- After the type-only review fix, all 73 affected tests passed across four files and targeted lint passed.
- Prepared history-preserving heads for all 22 existing PRs. The final tree equals the reviewed dedupe tree exactly. Targeted baseline and after tests plus lint passed on all 15 layers with local dedupe changes, totaling 518 after-test executions with repeated cases across layers. All 22 ancestry, base-chain, scoped-path, no-file-deletion, whitespace and removed-symbol checks passed; checkout restored clean.
- Independent read-only Opus 5.5 high approved all 22 prepared commits. Its import-resolution comparison found no new unresolved imports at any layer. Exact original heads, parent chain, scope, authors and final tree identity were verified.
- Focused read-only Sonnet 5.5 medium review confirmed all PR-description findings resolved: no verification details or generated footer, current dev base and merge order, complete change notes, fresh-body updates and historical-error labels.
- Feedback regression baselines reproduced junk/discard, access and normalization failures. Combined targeted run passed 208 tests across 16 files before review; the policy correction then passed 84 affected tests across four files.
- Exact prepared PR459 head passed 181 tests across 12 files, plus Biome on its 16 changed files. Full follow-up diff passed Biome on all 27 files and whitespace checks. No typecheck, build, full suite, server, browser or live integration run.
- Independent Opus 5.5 high review caught a referral hold caller omitted by the initial restriction. Fixed with a tracking-Task focus boundary; focused Opus follow-up confirmed resolution with no actionable findings.
- Final live PR-attached check snapshot confirms both checks passed on all 21 PRs other than 457. PR457 still has a cancelled validation timeout, explicitly ignored at the users request. Monitoring completed and every app-owned PR watch stopped. No CI code changes or local execution checks were needed.
- Latest merge: lint passed on nine resolution files. Initial focused run passed 104 tests but two suites could not load the new lab caller of removed resumeStaffTask. Migrated that caller to core resumeWorkTask; reran only those two affected suites, with 44 tests passed. Total148 distinct focused tests passed across seven files. No duplicate review, full suite, typecheck or build.
- Sequential merge checks: PR459 96 tests/3 files, PR464 52/2, PR467 32/1, PR473 32/1, PR475 35/1, PR480 18/3, PR481 18/3; all passed. Scoped Biome checks passed with non-blocking existing warnings on Inbox files, and cached whitespace checks passed. Umbrella tree equality proved all files match the checked final stack. No duplicate review, typecheck, build, full suite, server, or browser run.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-27T14:37:29.1396115+05:00 — Task claimed.
- 2026-10-27T14:43:37.0925674+05:00 — Local feature branch prepared for review; no product push or PR creation authorized. No visible product changes or screenshots required.
- 2026-10-27T14:47:59.5862136+05:00 — Task resumed.
- 2026-10-27T15:16:02.3899856+05:00 — Comprehensive frontend/backend dedupe committed locally as cce2ae408 after initial e89d6f71f. Working tree clean. Report and 233-path coverage ledger saved in ignored preview and archived locally. Existing PR branches unchanged; no product push, PR creation or merge. Ready for user review.
- 2026-10-27T15:18:48.4437546+05:00 — User approved pushing everything. Pushed both dedupe commits e89d6f71f and cce2ae408 to origin/refactor/sdev-403-dedupe and set upstream. Existing 22 PR branches unchanged; no new PR or merge performed.
- 2026-10-27T15:22:03.8158448+05:00 — User authorized updating all 22 existing PRs with the completed dedupe. Fresh GitHub metadata confirms every audited head is unchanged. Preparing per-layer fixes with parent merge propagation so all updates fast-forward and existing history and PR scope remain intact.
- 2026-10-27T15:46:08.0013083+05:00 — User-authorized update completed for PRs 457-469 and 473-481. All 22 remote heads were updated atomically by fast-forward, with no force push, history rewrite, merge or local-branch checkout changes. All 22 descriptions updated and heads, bases and open state confirmed on GitHub. Final stack head 98b5b06b3c has exactly the reviewed cce2ae408 source tree. CI was not awaited.
- 2026-10-27T15:46:36.9504207+05:00 — Change-request branch mismatch accepted: This authorized dedupe task updates all 22 existing stack PRs from its dedicated worktree; PR 481 is the final reviewed stack head, while the task branch remains the separate dedupe branch.
- 2026-10-27T16:16:39.9199566+05:00 — User-requested PR459 feedback fixes pushed as 81635ecaa2; carried through its 18 dependents and task branch by normal atomic fast-forward. All original heads retained. The 14 verified review threads were resolved and only PR459 review notes updated. Task-branch fix commit a525a1c10 matches the final published source tree.
- 2026-10-27T16:17:06.8456768+05:00 — Change-request branch mismatch accepted: User explicitly requested review-feedback fixes on PR459, implemented in the existing claimed stack worktree and propagated to its dependent PR branches.
- 2026-10-27T16:23:10.1459715+05:00 — User requested green PR CI from 457 onward, then said to ignore the internal timeout. PR457 validation timed out after 20 minutes in the PR-video session test; no code changes or rerun made. Fresh attached checks show 14 green and seven pending: 461,462,463,464,466,468,478. Only the ignored 457 is cancelled. Continue app monitoring; no actual code failures found.
- 2026-10-27T16:34:36.0596486+05:00 — User requested fast conflict resolution for PR457 with no duplicate review/check pass. Merged dev 27237c4e7 into PR457 3d2e56585, resolved only core index exports and role-policy imports, preserving fax/work-task and new lab-requisition additions without duplicate imports/exports. One focused verification pass: Biome on two files and 61 tests across six files passed; whitespace clean. No second review, typecheck, build or full suite. Pushed aa62b69a2 immediately to feat/sdev-403-01-core-tasks, then restored the clean task branch.
- 2026-10-27T16:34:39.7775178+05:00 — Change-request branch mismatch accepted: User explicitly requested resolving and pushing PR457 conflicts from the existing claimed stack worktree; task branch remains the separate dedupe branch.
- 2026-10-27T16:48:28.3684045+05:00 — User reported remaining conflicts. PR metadata showed stale dev SHA27237c4e7, but live refs had advanced through lab sign-off, critical results and permissions to da3bdd784. Merged the actual live ref and resolved five files plus necessary lab caller/timing/classification adaptations, retaining both lab and fax workflows. Pushed 1cbf149d7; GitHub now reports MERGEABLE with matching actual dev SHA. CI state is separate and was not awaited.
- 2026-10-27T16:48:32.7823894+05:00 — Change-request branch mismatch accepted: User requested remaining PR457 conflicts resolved from the existing claimed stack worktree; task branch remains separate.
- 2026-10-27T17:07:04.9724750+05:00 — Updated and pushed all 21 downstream branches, PR458-469 and PR473-481, in order with normal merges. Manual conflicts preserved lab sign-off/printing/call release alongside fax/referral workspaces and kept removal of both legacy pages with Today navigation. Merged final stack into umbrella PR403, pushed 3c540f9c0, with exact tree equality to PR481 0fd14717e2. GitHub reports all 21 open stack PRs and umbrella MERGEABLE; PR457 is merged. CI after these pushes was not awaited. Task branch restored clean.
- 2026-10-27T11:55:08Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
The Inbox's fax and referral jobs become #470's work Tasks. Core reads any work Task as Inbox work, and reads a fax waiting to be filed as File work. The web adapter reads through it, and the role rules gain fax intake. Users see no change yet.

Review order

- Part 1/22 of SDEV-403. Umbrella: #403.
- Core (1) → API (2–5) → shared web parts (6–7) → Tasks tab (8–9) → Faxes tab (10–13) → Referrals tab (14–17) → filing (18–19) → patient chart (20) → remove the old pages (21–22).
- Base branch: `dev`. #470's adoption of work Tasks has merged.
- Read `packages/core/src/clinical/inbox-work.ts` first, then `role-policies.ts`, then the web adapter `inbox/_lib/staff-tasks.ts`. The tests follow the same order.

Review notes

- As asked in review, there is no second task model. Our staff task model, `newInboxTask`, the Inbox origin tags, our own job list and our Inbox Task rules are gone. Fax and referral jobs use #470's `newWorkTask`, its job codes and its roles.
- Job names map onto #470's codes: "Call for report" is `chase-result` and "Sign off report" is `review-result`. Retry fax, request missing pages, call for a visit date, triage a referral, send a referral and book a follow-up keep their names. `FAX_WORK_CODES` lists the jobs the fax and referral flows make.
- A fax waiting to be filed keeps its own intake Task (tag `fax-intake`), because only the API files its pages or closes it. `readInboxWork` reads it as `file-paper` work with `intake: true`, open to every role until someone routes it.
- Role rules gain one Task rule, fax intake. Staff route and claim it: who has it, its roles, waiting, notes. Every other field stays as the API wrote it. A clinic admin may also take over intake someone else holds.
- A referral's tracking Task is made only by the API. A member moves it on but never changes its tags, code or name, and never moves it to another referral or patient.
- The web adapter keeps #470's moves and adds plain moves for intake, which #470's moves refuse. `workspaceOf` says which jobs open their own workspace in later parts. It goes by job code, record and visit, never by origin tag.
- `referralFollowUp`, `addWorkingDays` and `localDate` time a referral's follow-up calls on the clinic's calendar. `localDate` moves to `lib/working-days.ts`, and its callers move with it.
- Bridge edits keep the current Inbox compiling: its job map gains the new jobs. Part 8 replaces it.
- Policy changes take effect when access policies are applied again: `make seed` locally, and the staging deploy's policy step.
- The fax service's own work rule comes in part 3.

Dedupe follow-up

Reuse the existing policy mapper, resource list, tag predicate and core take/resume/note mutations. Migrate the web and integration callers together.

Stack and merge order

- Merge parts 1–22 in order. Use a merge commit or rebase-and-merge for intermediate parts; do not squash them. Only part 22 may be squashed.
- Each part bases on the one before it. #403 stays open as the whole-diff review and is not merged.

<!-- engineering-memory:change-description:end -->
