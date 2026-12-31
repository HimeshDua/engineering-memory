<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "PR74-SAFE-WEBSITE",
  "title": "Validate patient completion website links",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "feat/sdev-223-patient-experience",
  "worktree": "C:\\Users\\User\\Programming\\zikrainfotech\\summit-poc\\.worktrees\\sdev-223-patient-experience",
  "claimId": "a0433e0e-b1d5-40a1-bced-54d6cfe07e90",
  "startedAt": "2026-09-11T21:01:53.2906722+05:00",
  "updatedAt": "2026-12-31T23:29:54.6837103+05:00",
  "completedAt": "2026-09-14T21:49:28.2660044+05:00",
  "fixCount": 4,
  "relatedTaskIds": [],
  "overlapDecision": "Focused review correction for PR 74 within the recorded SDEV-223 stack.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# PR74-SAFE-WEBSITE: Validate patient completion website links

## Summary
<!-- engineering-memory:summary:start -->
After intake, a patient only gets a clinic website link that is safe; otherwise they see the clinic's own page or contact details.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Not recorded yet.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The completion contact resolver returned the organization website directly instead of applying the repository public-link protocol allowlist.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- None recorded.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Validate configured websites with safePublicHref and fall through to the clinic microsite or existing contact fallback when unsafe.
2. Removed the unused intake progress color prop, inlined two one-caller review helpers, and removed duplicated self-implemented wizard coverage.
3. Replaced duplicate government ID and insurance document rendering branches with one data-driven group renderer inside the existing patient document component.
4. Merged current intake-orchestration base into patient-experience and resolved the intake-wizard test conflict by preserving the reduced PR74 coverage.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- The focused unsafe-link regression failed before the fix and passed afterward. All 5 completion-contact tests, touched-file Biome, and git diff --check passed. No typecheck, build, or browser checks were run.
- Two welcome tests, nine patient control tests, and fourteen review tests passed. Scoped Biome and git diff check passed.
- Document, insurance, review, and patient control suites passed 44 focused tests. Scoped Biome and diff checks passed.
- Scoped Biome passed on 3 resolved files; 143 focused tests passed; GitHub Checks passed; PR74 is mergeable.
- GitHub CI passed on PRs 82, 83, and 74 after the split; ancestry, clean worktrees, scoped checks, and original PR 74 tree identity were verified.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-09-11T21:01:53.2906722+05:00 — Task claimed.
- 2026-09-11T21:01:57.8902574+05:00 — Task rebound: Bind the focused review task to the existing PR 74 worktree.
- 2026-09-11T21:06:38.0761073+05:00 — Committed the validated completion website correction as 8ba11a0ab68e5bf664ecd025e662b3713b5065b0 and pushed normally to origin/feat/sdev-223-patient-experience. Local and remote heads match; working tree is clean.
- 2026-09-14T14:52:16.5284340+05:00 — Task resumed.
- 2026-09-14T17:22:14.1772190+05:00 — Split oversized patient-experience review into PR 82 patient shell/navigation, PR 83 documents/review, and PR 74 orchestration. Corrected the welcome-copy test prerequisite in the earliest layer and propagated the stack. Exact original PR 74 tree was preserved.
- 2026-09-14T21:49:28.2660044+05:00 — Task closed as completed: Merged into dev through PR #74 as part of the completed intake stack.
- 2026-12-31T23:29:54.6837103+05:00 — Summary edited after the task closed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
