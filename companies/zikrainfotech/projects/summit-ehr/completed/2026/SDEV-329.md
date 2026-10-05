<!-- engineering-memory:metadata:start
{
    "schemaVersion":  1,
    "companyId":  "zikrainfotech",
    "projectId":  "summit-ehr",
    "taskId":  "SDEV-329",
    "title":  "Use theme-aware blurred overlays",
    "status":  "completed",
    "repositoryKey":  "github.com/summit-ehr/summit-ehr",
    "branch":  "codex/light-modal-backdrops",
    "worktree":  "\\\\wsl.localhost\\Ubuntu\\home\\hems\\projects\\summit-ehr\\.worktrees\\codex\\light-modal-backdrops",
    "claimId":  "d713235d-c345-4fb8-bf84-82961304d6e9",
    "startedAt":  "2026-09-29T14:45:13.9465701+05:00",
    "updatedAt":  "2026-09-30T10:16:33Z",
    "completedAt":  "2026-09-30T10:16:33Z",
    "fixCount":  5,
    "relatedTaskIds":  [

                       ],
    "overlapDecision":  "Focused shared overlay component change is distinct from SDEV-314 scheduling implementation.",
    "changeRequest":  {
                          "provider":  "github",
                          "id":  "158",
                          "url":  "https://github.com/Summit-EHR/summit-ehr/pull/158",
                          "state":  "merged",
                          "isDraft":  false,
                          "sourceBranch":  "codex/light-modal-backdrops",
                          "title":  "SDEV-329: Use theme-aware blurred overlays",
                          "updatedAt":  "2026-09-30T10:16:35Z",
                          "mergedAt":  "2026-09-30T10:16:33Z",
                          "closedAt":  "2026-09-30T10:16:33Z"
                      }
}
engineering-memory:metadata:end -->

# SDEV-329: Use theme-aware blurred overlays

## Summary
<!-- engineering-memory:summary:start -->
Lighten shared modal backdrops with the theme background token and stronger blur.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Dialog and Sheet use black at 80% opacity and Alert Dialog uses a dark muted backdrop, making light-mode overlays too dark.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Use the existing background token at 70% opacity with blur-sm; this follows the active theme and keeps light-mode backdrops light.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. Updated Dialog, Sheet and Alert Dialog shared backdrops; added subtle shadows to Dialog and Alert Dialog popups.
2. 2. Added a design rule, provenance note and regression coverage for the three backdrops.
3. 3. Restored preset backdrop-blur-xs on all three shared overlays in commit bd161a07 and updated the regression test and provenance.
4. 4. Addressed PR #158 review feedback in commit c7f054cc: replaced file-wide overlay class checks with rendered backdrop assertions for Dialog, Sheet, and Alert Dialog; resolved the review thread.
5. Review feedback: marketing Sheet overlay (apps/web/src/marketing/components/ui/sheet.tsx, used by the marketing mobile menu) switched from bg-black/80 to bg-background/70; destinationSha256 re-recorded in docs/landing-source-manifest.json; mira-overlays test now renders the marketing Sheet too.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Focused Bun suite passed: 19 tests across Mira migration, UI policy and component behavior.
- Web TypeScript check, focused Biome lint and git diff --check passed.
- After blur revision: 22 focused Bun tests, focused Biome lint and staged diff check passed.
- Focused rendered overlay, Mira component, migration, and UI policy tests: 21 passed. Focused Biome lint and git diff check passed. No typecheck, build, or browser validation was run for this follow-up.
- New marketing-sheet overlay test fails on the old file and passes on the fix; full test:unit 1826 pass 0 fail; typecheck clean; repo biome lint has warnings only.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-09-29T14:45:13.9465701+05:00 — Task claimed.
- 2026-09-29T14:48:30.5228644+05:00 — Committed 03eda3fa with himesh@summit-ehr.com as author and himeshdua22@gmail.com as co-author; pushed branch codex/light-modal-backdrops.
- 2026-09-29T15:25:13.0607935+05:00 — Task resumed.
- 2026-09-30T15:13:47.7433968+05:00 — Merged dev; only PROVENANCE.md conflicted (components/ui row): kept dev field-border wording and re-appended the backdrop sentence. test:unit 1872 pass 0 fail, typecheck and lint clean; PR 158 mergeable.
- 2026-09-30T10:16:33Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Use the existing background theme on backdrop

<!-- engineering-memory:change-description:end -->
