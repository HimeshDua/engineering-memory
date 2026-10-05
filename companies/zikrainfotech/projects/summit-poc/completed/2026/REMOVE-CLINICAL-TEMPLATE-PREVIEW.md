<!-- engineering-memory:metadata:start
{
    "schemaVersion":  1,
    "companyId":  "zikrainfotech",
    "projectId":  "summit-poc",
    "taskId":  "REMOVE-CLINICAL-TEMPLATE-PREVIEW",
    "title":  "Remove duplicated read-only preview from clinical template editor",
    "status":  "completed",
    "repositoryKey":  "github.com/summit-ehr/summit-poc",
    "branch":  "fix/clinical-template-duplicate-preview",
    "worktree":  "C:\\Users\\User\\Programming\\zikrainfotech\\summit-poc\\.worktree\\clinical-template-duplicate-preview",
    "claimId":  "4d239708-64d0-4edd-97b8-dc3a75ff5a4f",
    "startedAt":  "2026-08-18T22:34:57.1859821+05:00",
    "updatedAt":  "2026-08-18T22:39:00.3000496+05:00",
    "completedAt":  "2026-08-18T22:39:00.3000496+05:00",
    "fixCount":  1,
    "relatedTaskIds":  [

                       ],
    "overlapDecision":  "Distinct from PR #5 / PUBLIC-CLINIC-EDITOR-BUNDLE (public clinic editor bundle split) and PR #6 (analytics dashboard). This task only removes the duplicated read-only prompt preview on the clinical template editor.",
    "changeRequest":  null
}
engineering-memory:metadata:end -->

# REMOVE-CLINICAL-TEMPLATE-PREVIEW: Remove duplicated read-only preview from clinical template editor

## Summary
<!-- engineering-memory:summary:start -->
Removed the mirrored read-only conversation/synthesis preview from the AI pre-visit clinical template editor so simple-text prompts are edited in one place.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The clinical template editor shows the same conversation and synthesis prompt text twice: a read-only preview column and an editable textarea. Clinical templates are simple text, so the extra preview is redundant and worse UX.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The editor layout reuses a two-column review/preview pattern suited to richer template types. For clinical/AI pre-visit templates, preview just mirrors the prompt fields already visible while editing.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Remove the duplicated read-only preview for AI pre-visit / simple-text clinical templates so staff edit prompts in a single column. Keep encounter-note, referral, and AVS split previews because those are not plain mirrored text.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Replaced ClinicalTemplateSplitEditor on the AI pre-visit template editor with a single edit column and deleted AIPreVisitPreview / PreviewText.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- src/components/settings/template-library/ai-pre-visit-template-editor.tsx; src/components/settings/template-library/__tests__/ai-pre-visit-template-editor.test.tsx
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- bun test focused template-library editor tests: 6 pass, 0 fail. Biome check --write on the two touched files passed.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-08-18T22:34:57.1859821+05:00 — Task claimed.
- 2026-08-18T22:38:30.6941480+05:00 — Implementation complete on fix/clinical-template-duplicate-preview. Left uncommitted for local review; no push or commit.
- 2026-08-18T22:39:00.3000496+05:00 — Task closed as completed: Duplicated clinical template prompt preview removed on a local worktree; no commit or PR requested.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Remove the duplicated read-only conversation/synthesis prompt preview from the clinical template editor. Simple-text templates should be edited in place without a second mirrored reviewer pane.
<!-- engineering-memory:change-description:end -->
