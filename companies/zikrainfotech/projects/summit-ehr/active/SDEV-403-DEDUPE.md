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
  "updatedAt": "2026-10-27T15:46:36.9504207+05:00",
  "completedAt": null,
  "fixCount": 3,
  "relatedTaskIds": [],
  "overlapDecision": "User explicitly requested dedupe of PRs 457-469 and 473-481. This follow-up starts at the verified stack tip and preserves all existing branches and worktrees.",
  "changeRequest": {
    "provider": "github",
    "id": "481",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/481",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "feat/sdev-403-22-remove-referrals-page",
    "title": "[22/22] SDEV-403: Remove the old Referrals page",
    "updatedAt": "2026-10-27T10:45:45Z",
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
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
The old Referrals page is gone, and with it the last of the old fax and referral screens. Referrals live in the Inbox's Referrals tab and in the patient's chart. An old `/referrals` link opens the Referrals tab and keeps its `?referral=` query. After this part, the split equals #403, apart from import-order churn the split leaves out.

Review order

- Part 22/22 of SDEV-403. Umbrella: #403.
- Core (1) → API (2–5) → shared web parts (6–7) → Tasks tab (8–9) → Faxes tab (10–13) → Referrals tab (14–17) → filing (18–19) → patient chart (20) → remove the old pages (21–22).
- Base branch: `feat/sdev-403-21-remove-fax-page` (#480).
- Read `next.config.ts` first, then `nav.ts` and `use-navigation-context.ts`. The rest is removal: the `(staff)/referrals` page and its hook, the old step writes in `lib/fax/medplum-referrals-*.ts`, the old view helpers in `referral-view.ts`, `fax/detail-parts.tsx`, and their tests.

Review notes

- The old step writes ran in the browser. Referral moves now go through the Inbox jobs and the API from parts 5 and 16.
- `medplum-referral-writes.test.ts` keeps only the draft tests. The tests for the old step writes go with them.
- `staff-work-closing.ts` stops exporting `openStaffWork`. Only the old step writes imported it.
- The nav loses its Referrals entry, and `ui-shell.test.ts` loses its check.
- Squashing this part is fine. It is the last one.

Dedupe follow-up

Remove the unused referral-stage alias after legacy callers disappear, plus one exactly repeated navigation assertion. Retain every test case.

Stack and merge order

- Merge parts 1–22 in order. Use a merge commit or rebase-and-merge for intermediate parts; do not squash them. Only part 22 may be squashed.
- Each part bases on the one before it. #403 stays open as the whole-diff review and is not merged.

<!-- engineering-memory:change-description:end -->
