<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-403-DEDUPE",
  "title": "Deduplicate fax and referral stack helpers",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "refactor/sdev-403-dedupe",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-403-dedupe",
  "claimId": "8cc52074-f23b-4daf-9354-cd2536d6cbb1",
  "startedAt": "2026-10-27T14:37:29.1396115+05:00",
  "updatedAt": "2026-10-27T15:32:05.7141406+05:00",
  "completedAt": null,
  "fixCount": 3,
  "relatedTaskIds": [],
  "overlapDecision": "User explicitly requested dedupe of PRs 457-469 and 473-481. This follow-up starts at the verified stack tip and preserves all existing branches and worktrees.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-403-DEDUPE: Deduplicate fax and referral stack helpers

## Summary
<!-- engineering-memory:summary:start -->
Frontend, API and shared code now reuse existing helpers and contracts across the 22-PR fax and referral stack, reducing drift while preserving clinical and access behavior.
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
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-27T14:37:29.1396115+05:00 — Task claimed.
- 2026-10-27T14:43:37.0925674+05:00 — Local feature branch prepared for review; no product push or PR creation authorized. No visible product changes or screenshots required.
- 2026-10-27T14:47:59.5862136+05:00 — Task resumed.
- 2026-10-27T15:16:02.3899856+05:00 — Comprehensive frontend/backend dedupe committed locally as cce2ae408 after initial e89d6f71f. Working tree clean. Report and 233-path coverage ledger saved in ignored preview and archived locally. Existing PR branches unchanged; no product push, PR creation or merge. Ready for user review.
- 2026-10-27T15:18:48.4437546+05:00 — User approved pushing everything. Pushed both dedupe commits e89d6f71f and cce2ae408 to origin/refactor/sdev-403-dedupe and set upstream. Existing 22 PR branches unchanged; no new PR or merge performed.
- 2026-10-27T15:22:03.8158448+05:00 — User authorized updating all 22 existing PRs with the completed dedupe. Fresh GitHub metadata confirms every audited head is unchanged. Preparing per-layer fixes with parent merge propagation so all updates fast-forward and existing history and PR scope remain intact.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
