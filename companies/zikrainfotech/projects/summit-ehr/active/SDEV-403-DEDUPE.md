<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-403-DEDUPE",
  "title": "Deduplicate fax and referral stack helpers",
  "status": "change_open",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "refactor/sdev-403-dedupe",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-403-dedupe",
  "claimId": "8cc52074-f23b-4daf-9354-cd2536d6cbb1",
  "startedAt": "2026-10-27T14:37:29.1396115+05:00",
  "updatedAt": "2026-10-27T16:28:44.9361305+05:00",
  "completedAt": null,
  "fixCount": 6,
  "relatedTaskIds": [],
  "overlapDecision": "User explicitly requested dedupe of PRs 457-469 and 473-481. This follow-up starts at the verified stack tip and preserves all existing branches and worktrees.",
  "changeRequest": {
    "provider": "github",
    "id": "459",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/459",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "feat/sdev-403-03-api-fax-jobs",
    "title": "[3/22] SDEV-403: work received faxes as Inbox jobs and record missing pages",
    "updatedAt": "2026-10-27T11:15:51Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# SDEV-403-DEDUPE: Deduplicate fax and referral stack helpers

## Summary
<!-- engineering-memory:summary:start -->
All 22 existing fax and referral PRs now include the reviewed frontend, API and shared-code dedupe, with commit history and stack bases preserved.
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
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
The fax API starts working received faxes as Inbox jobs. Filing a fax checks the caller's own job. A fax with pages missing becomes a "Request missing pages" job, which staff record and resolve. Users see no change yet. The Inbox uses these endpoints from part 18.

Review order

- Part 3/22 of SDEV-403. Umbrella: #403.
- Core (1) → API (2–5) → shared web parts (6–7) → Tasks tab (8–9) → Faxes tab (10–13) → Referrals tab (14–17) → filing (18–19) → patient chart (20) → remove the old pages (21–22).
- Base branch: `feat/sdev-403-02-api-people` (#458).
- Read `packages/core/src/fax/service-policy.ts` and `filing.ts` first. Then `apps/api/src/fax/jobs.ts`, `scope.ts`, `missing-pages.ts`, `filing.ts`, `inbox-jobs.ts` and `routes.ts`. The tests follow.

Review notes

- New routes: `POST /v1/fax/inbound/:id/missing-pages` marks a fax as missing pages. `POST /v1/fax/missing-pages-jobs/:id/record` notes that the sender was asked again. `.../resolve` names the fax that brought the pages.
- A job change happens once. Its new note carries the request's key, so a retry is told where the job stands and changes nothing.
- Every job write is guarded: it must be the caller's claimed job, at the version they read. The caller may work it when it is theirs, when they are the clinic's admin, or when their work roles reach its roles, as the access policy does. Each change is audited in the same transaction.
- Filing a fax as a referral now names the sender from the clinic's fax directory and opens a triage job. Filing a report closes "Call for report" (`chase-result`) and opens "Sign off report" (`review-result`).
- Every job is one of #470's work Tasks, made once for its key (`workTaskKey`). A job someone dropped stays dropped: the create checks the key in any status, so a repeated event never brings it back.
- A job is closed with #470's moves. Someone else's taken job is closed as it was, with the filer's note and a `done-by` output naming them.
- `jobs.ts` also holds helpers that parts 4 and 5 use for sends and referral jobs. They are here because filing uses part of the same file.
- The API's service identity gains `faxServiceRules()`, applied through `scripts/seed-medplum.mjs`. On work Tasks it makes only the fax and referral jobs, closes any work as it was, and puts a fax job on hold as it was for the person it checked (`workTaskServiceConstraint`). It changes nothing else of anyone's work. It takes effect when access policies are applied again: `make seed` locally, and the staging deploy's policy step.
- `.env.example` notes that Telnyx serves received PDFs from `s3.amazonaws.com`, so that host must be allowed.
- One id pattern, `FAX_RESOURCE_ID`, now lives in core `fax/constants.ts`. Every fax schema and route uses it.

Dedupe follow-up

Share document URL normalization between filing and replacement pages; reuse fax-role and policy-test helpers. Move the API output-system caller to the existing core constant.

Review follow-up

- Junking or discarding the last pages closes missing-page work in the same transaction; the File job records why it finished.
- Fax-only jobs require fax-capable roles in the UI, API and Medplum policy, including already-owned work. Ordinary paper and shared clinical jobs keep their existing reach.
- The service can hold fax filing jobs and referral call jobs focused on their tracking Task, while unrelated lab and visit jobs remain protected.
- Filing and missing-page resolution share normalized versioned writes; job searches, scope names and status checks use their existing owners.

Stack and merge order

- Merge parts 1–22 in order. Use a merge commit or rebase-and-merge for intermediate parts; do not squash them. Only part 22 may be squashed.
- Each part bases on the one before it. #403 stays open as the whole-diff review and is not merged.

<!-- engineering-memory:change-description:end -->
