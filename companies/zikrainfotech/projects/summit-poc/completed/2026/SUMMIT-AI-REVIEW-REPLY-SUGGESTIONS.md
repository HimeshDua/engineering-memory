<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "SUMMIT-AI-REVIEW-REPLY-SUGGESTIONS",
  "title": "AI review reply suggestions",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "feat/ai-review-reply-suggestions",
  "worktree": "C:\\Users\\User\\Programming\\zikrainfotech\\summit-poc\\.worktrees\\feat\\ai-review-reply-suggestions",
  "claimId": "673cb0fc-d93b-4af4-95c8-6d32ba479112",
  "startedAt": "2026-08-28T00:46:25.9379661+05:00",
  "updatedAt": "2026-12-31T23:30:17.6928138+05:00",
  "completedAt": "2026-08-28T03:21:59.0489094+05:00",
  "fixCount": 6,
  "relatedTaskIds": [],
  "overlapDecision": "This third branch extends the committed Google and Summit reply branches with bounded AI suggestions. Existing reputation tasks are prerequisites or separate active work, not duplicate ownership.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SUMMIT-AI-REVIEW-REPLY-SUGGESTIONS: AI review reply suggestions

## Summary
<!-- engineering-memory:summary:start -->
Built: staff can get AI suggestions for a review reply. Known names and identifiers are removed first, and a suggestion that promises a treatment result is refused.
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
- After stored Summit reply eligibility, sanitize response/request contact, the selected portal account, patient and guardian identity, and every referenced provider identity; reviews with no provider stay eligible, while unresolved or cross-organization referenced providers fail closed.
- Frontend review corrections persist initial issues per review key, allow immediate retry only for transient generation failures, show rate-limit reset guidance without an actionable retry, allocate surface sessions lazily, and use one stable complete Convex React test bridge.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Independent backend review corrections added linked identity redaction, constant safe failed-result messages, nonzero post-response failure token accounting, and atomic forbidden-commitment validation across all four variants.
2. Backend re-review corrections categorized stored identifiers as exact or Unicode-boundary name tokens and narrowed generated-output rejection to explicit forbidden commitments, completions, and treatment outcomes instead of mere topic words.
3. Final backend parity correction routes Google reviewer names through the same boundary-aware name variants while preserving full email and URL spans for heuristic redaction.
4. Added mounted remount recovery, connected Google and Summit controlled-draft coverage, shared composable Convex React mocks, and terminal issue handling while preserving stale guards and retained refresh content.
5. Rate-limited reply suggestions now stay nonactionable until resetAt, then unlock initial retry or retained-result regeneration through one issue-scoped, long-timeout-safe UI timer. Terminal unavailable and configuration failures remain nonretryable.
6. Query audit removed the redundant independently capped Google review subscription by projecting reply eligibility and existing reply text from the unified indexed feed. Summit detail reads are now scoped to the active calendar range.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Correction verification passed: 38 focused suggestion tests, 58 Google publication/feed/rate-limit regressions, Biome on 12 affected backend files, and git diff whitespace validation.
- Re-review verification passed: 40 focused source, contract, generation, and authorization tests with 235 assertions; Biome on 5 affected files; git diff whitespace validation.
- Google source parity verification passed: 12 focused source tests with 71 assertions, Biome on 3 affected files, and git diff whitespace validation.
- Correction gates passed: aggregate frontend 58 tests and 225 assertions in one Bun process; Task 4 15/56; Task 5 58/202; Task 6 11/54; connected surfaces 2/8; final 20-file Biome and diff check clean.
- Final aggregate after removing one redundant assertion: 58 tests and 224 assertions; focused Task 6 final count 11 tests and 53 assertions. Results remain fully green.
- Final rate-limit checks passed: hook/card 17 tests and 101 assertions; 11-file frontend aggregate 61 tests and 243 assertions; 20-file Biome and diff check clean. Deterministic mounted clock coverage includes pre-reset, exact reset, past reset, long-delay cap, issue change, and unmount cleanup.
- Green: 7545 tests passed with 0 failures; Biome checked 3085 files; standalone typecheck exited 0; git diff --check clean; Convex one-time development sync succeeded; browser verified overview, All Reviews, reputation settings, Google and Summit suggestions, existing Google reply edit/cancel, and fake Google reviews enabled/disabled/restored; Next production build exited 0 and generated 131 static pages.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-08-28T00:46:25.9379661+05:00 — Task claimed.
- 2026-08-28T00:54:59.5807199+05:00 — Task resumed.
- 2026-08-28T01:12:37.1727058+05:00 — Task 1 complete: closed suggestion contracts, credential-free Google reply target parity, shared visible Summit body projection, known-identifier-first sanitization, and canonical SHA-256 fingerprint. Focused source/publication/reputation tests passed 62/62; touched-file Biome and diff check passed.
- 2026-08-28T01:15:26.3751587+05:00 — Task 2 complete: one internal mutation now orders capability, stored source eligibility/sanitization, monthly budget, then the dedicated 30-per-hour organization suggestion bucket. Budget maps to unavailable/AI_BUDGET_EXCEEDED; quota retains resetAt; publication quota remains separate. Focused authorization and rate-limit tests passed 18/18; touched-file Biome and diff check passed.
- 2026-08-28T01:20:56.3038521+05:00 — Tasks 1-3 backend complete. Task 3 adds one-call structured four-tone generation, request validation, source-specific safety prompts, atomic normalization, config-after-authorization ordering, content-free non-fatal telemetry, and deterministic dependency seams. Aggregate focused verification passed 92/92 tests, 16-file Biome, and diff check. Convex codegen with typecheck disabled was attempted but blocked before writes because this isolated worktree has no CONVEX_DEPLOYMENT.
- 2026-08-28T01:50:58.8781024+05:00 — Task 4 complete: added a surface-owned reply suggestion session and stale-safe hook. Mounted Strict Mode tests prove exact-once auto generation, keyed cache reuse, stale result isolation, local tone selection, retained regeneration failures, retry, and disabled behavior. Focused gate: 14 tests and 53 assertions passed; touched-file Biome and diff check passed.
- 2026-08-28T01:55:32.9829505+05:00 — Task 5 complete: Google and Summit reply composers now consume parent-owned drafts; Google edit state is controlled so suggestion adoption can atomically enter editing. Existing publication actions, Summit versions, delivery modes, conflict preservation, and notification behavior remain covered. Mounted plus backend gate: 58 tests and 202 assertions passed; touched-file Biome and diff check passed.
- 2026-08-28T02:04:56.3069664+05:00 — Frontend Tasks 4-6 complete. Both reputation surfaces own stable suggestion sessions; a reusable accessible panel connects four keyed AI tones to controlled Google and Summit composers without changing publication. Summit detail uses a response-keyed child and preserves drafts through subscriptions/conflicts. Deterministic preview code was removed after all callers migrated. Required frontend gates passed: Task 4 13 tests/45 assertions, Task 5 58/202, Task 6 10/47; all 17 touched frontend files pass Biome and diff check.
- 2026-08-28T02:37:34.9419695+05:00 — Task 7 completed: added integrated authorization/provider isolation and publication-side-effect coverage, mounted Google and Summit confirmation workflows, and updated reputation/Gemini docs. Focused suite passed 99 tests; supplemental mounted suite passed 5 tests; scoped Biome and diff check passed.
- 2026-08-28T02:48:16.2461360+05:00 — Resolved the remaining Bun full-suite mock collision by moving the five connected mounted tests to a non-discovered isolated file and invoking it through a shell-free Bun subprocess wrapper. Story-006, story-007, the Google route registry suite, and the 183-test relevant aggregate pass together; scoped Biome and diff check pass.
- 2026-08-28T03:21:54.2172322+05:00 — Implementation and requested verification complete. No commit or push performed.
- 2026-08-28T03:21:59.0489094+05:00 — Task closed as completed: Implemented the plan, completed query audit and fixes, and all requested automated, browser, and production build gates are green.
- 2026-12-31T23:30:17.6928138+05:00 — Summary edited after the task closed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
