<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "SDEV-397-ZIP-TITLE-MATCH",
  "title": "Restore ZIP lookup for custom form titles like 'ZIP / postal code'",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "fix/sdev-397-zip-title-match",
  "worktree": "/home/hems/projects/summit-poc/.worktrees/sdev-397-zip-title-match",
  "claimId": "c0ab26f1-fbad-4822-a65a-0f7de8366fac",
  "startedAt": "2026-10-19T17:19:40.5966777+05:00",
  "updatedAt": "2026-10-19T17:45:21.0011964+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up to merged PR 142: regression found in stage review; no open PR touches field-rules title matching",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-397-ZIP-TITLE-MATCH: Restore ZIP lookup for custom form titles like 'ZIP / postal code'

## Summary
<!-- engineering-memory:summary:start -->
ZIP lookup fills city and state again on custom forms whose ZIP field is titled like 'ZIP / postal code' or 'Patient ZIP code'.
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
- None recorded.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- None performed yet.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-19T17:19:40.5966777+05:00 — Task claimed.
- 2026-10-19T17:29:40.7586731+05:00 — Found in stage review of PRs 141-143 (Codex Sol + browser); reproduced: pairZipFields returned [] for title 'ZIP / postal code' with question_N names.,Root cause: PR 142 replaced substring title matching with exact titles (TITLE_ROLES) to stop 'Statement of consent' matching state.,Fix: getTitleRole reads titles as words; must end in a role word; leading words become group prefix; sentences and combined City/State/ZIP fields rejected. Commit c65e00e2.,Checks: field-rules + zip-address-prefill tests 25 pass; biome; typecheck pass.
- 2026-10-19T17:45:21.0011964+05:00 — Codex Sol review found 'Post code' no longer matched (trailing 'code' dropped leaving 'post'); fixed by joining post+code; amended to 38b77857; 25 tests + typecheck pass.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
