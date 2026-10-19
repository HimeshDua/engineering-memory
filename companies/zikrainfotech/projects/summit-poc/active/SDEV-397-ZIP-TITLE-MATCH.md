<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "SDEV-397-ZIP-TITLE-MATCH",
  "title": "Restore ZIP lookup for custom form titles like 'ZIP / postal code'",
  "status": "change_open",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "fix/sdev-397-zip-title-match",
  "worktree": "/home/hems/projects/summit-poc/.worktrees/sdev-397-zip-title-match",
  "claimId": "c0ab26f1-fbad-4822-a65a-0f7de8366fac",
  "startedAt": "2026-10-19T17:19:40.5966777+05:00",
  "updatedAt": "2026-10-19T13:49:53Z",
  "completedAt": null,
  "fixCount": 3,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up to merged PR 142: regression found in stage review; no open PR touches field-rules title matching",
  "changeRequest": {
    "provider": "github",
    "id": "146",
    "url": "https://github.com/Summit-EHR/summit-poc/pull/146",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "fix/sdev-397-zip-title-match",
    "title": "fix(intake): match ZIP, city and state titles by words again (SDEV-397)",
    "updatedAt": "2026-10-19T13:49:53Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# SDEV-397-ZIP-TITLE-MATCH: Restore ZIP lookup for custom form titles like 'ZIP / postal code'

## Summary
<!-- engineering-memory:summary:start -->
ZIP lookup fills city and state again on custom forms whose ZIP field is titled like 'ZIP / postal code' or 'Patient ZIP code'.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
On custom intake forms (field names question_N), ZIP lookup no longer filled city/state when the ZIP title was 'ZIP / postal code', 'Patient ZIP code' or 'Post code'. Found in the stage review of PRs 141-143.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
PR 142 replaced substring title matching with exact compact titles (TITLE_ROLES) to stop 'Statement of consent' matching state; that also dropped valid multi-word titles.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Match titles by whole words.
- Title must end in a role word; leading words form the group prefix like field names do.
- Skip sentences (more than 2 prefix words) and combined 'City, State, ZIP' fields.
- Join 'post code' into postcode; any other trailing 'code' is noise.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. getTitleRole in src/lib/intake/field-rules.ts replaces exact TITLE_ROLES matching.
2. 2. Tests for builder titles, group separation, sentences and 'Post code'.
3. Title role words looked up in a Map so 'constructor' or 'toString' cannot match via Object.prototype. Commit 87a6e7a9.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Intake wizard ZIP to city/state prefill on custom forms.
- src/lib/intake/field-rules.ts, src/lib/intake/field-rules.test.ts
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- field-rules + zip-address-prefill tests: 25 pass.
- Biome and typecheck pass.
- Codex gpt-6.1-sol review found 'Post code' regression; fixed and retested.
- External AI review: 'Constructor ZIP' returned no binding - reproduced and fixed; 26 tests + typecheck pass. Rejected: 'State code' and 'City code' mis-binding (correct or harmless).
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-19T17:19:40.5966777+05:00 — Task claimed.
- 2026-10-19T17:29:40.7586731+05:00 — Found in stage review of PRs 141-143 (Codex Sol + browser); reproduced: pairZipFields returned [] for title 'ZIP / postal code' with question_N names.,Root cause: PR 142 replaced substring title matching with exact titles (TITLE_ROLES) to stop 'Statement of consent' matching state.,Fix: getTitleRole reads titles as words; must end in a role word; leading words become group prefix; sentences and combined City/State/ZIP fields rejected. Commit c65e00e2.,Checks: field-rules + zip-address-prefill tests 25 pass; biome; typecheck pass.
- 2026-10-19T17:45:21.0011964+05:00 — Codex Sol review found 'Post code' no longer matched (trailing 'code' dropped leaving 'post'); fixed by joining post+code; amended to 38b77857; 25 tests + typecheck pass.
- 2026-10-19T18:28:50.4758898+05:00 — Handoff: PR 146 open into dev, awaiting review. No browser check; needs a custom form with a 'ZIP / postal code' field on staging after merge.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Summary

Follow-up to #142 (SDEV-397), found while reviewing stage. ZIP lookup stopped filling city and state on custom forms. Form builder fields have generic names (`question_N`), so they pair by title. #142 made titles match exactly, which dropped titles such as "ZIP / postal code", "Patient ZIP code" and "Post code".

## Changes

| # | Fix | Where |
|---|---|---|
| 1 | Titles are read as words. A title must end in a role word (ZIP, postal, city, town, state); the words before it are the address group | `src/lib/intake/field-rules.ts` |
| 2 | Tests for builder-style titles, group separation and sentences | `src/lib/intake/field-rules.test.ts` |

## Notes for review

- #142's guards still hold: "Statement of consent" and "Country (United States)" never match, and "Employer ZIP" never borrows the patient's city.
- Sentences ("Which ZIP did you live in as a child") and combined "City, State, ZIP" fields are skipped.
- Checks: field-rules and zip-address-prefill tests (25 pass), Biome, typecheck. Independent Codex review found the "Post code" case, now fixed and tested.

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-poc/pr/146?autoLogin=true&ref=codesmith_pr_footer"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v3.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1795006612&installation_model_id=432349&pr_number=146&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-poc&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-poc%2Fpull%2F146&signature=bcb8e233834b0bae1378e1d013e7adfece439051d96f83ea4b2758d334992963"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
