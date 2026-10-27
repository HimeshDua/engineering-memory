<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "SDEV-397-ZIP-TITLE-MATCH",
  "title": "Restore ZIP lookup for custom form titles like 'ZIP / postal code'",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "fix/sdev-397-zip-title-match",
  "worktree": "/home/hems/projects/summit-poc/.worktrees/sdev-397-zip-title-match",
  "claimId": "c0ab26f1-fbad-4822-a65a-0f7de8366fac",
  "startedAt": "2026-10-19T17:19:40.5966777+05:00",
  "updatedAt": "2026-10-27T22:42:02.4490852+05:00",
  "completedAt": "2026-10-27T22:42:02.4490852+05:00",
  "fixCount": 3,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up to merged PR 142: regression found in stage review; no open PR touches field-rules title matching",
  "changeRequest": {
    "provider": "github",
    "id": "146",
    "url": "https://github.com/Summit-EHR/summit-poc/pull/146",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "fix/sdev-397-zip-title-match",
    "title": "[Don't merge] fix(intake): match ZIP, city and state titles by words again (SDEV-397)",
    "updatedAt": "2026-10-19T15:56:38Z",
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
- Parked by Himesh: custom-form ZIP lookup by title not needed yet (default forms use named zip/city/state fields; builder has no ZIP type). PR 146 set to draft and titled [Don't merge]; not closed.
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
- 2026-10-20T23:07:09.0674234+05:00 — Status 2026-10-20: PR 146 still draft ([Don't merge]) and open, branch pushed, worktree clean. Needs a staging check with a custom 'ZIP / postal code' field after merge.
- 2026-10-27T22:42:02.4490852+05:00 — Task closed as completed: Closed on user request 2026-10-27: fix judged not needed; PR 146 left as a draft marked Don't merge.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
> **Parked — don't merge.** Custom-form ZIP lookup by title is not needed yet: default intake forms use named `zip` / `city` / `state` fields, which still work, and the form builder has no ZIP type. Kept as a draft in case a clinic asks for it.

## Summary

Follow-up to #142 (SDEV-397), found while reviewing stage. ZIP lookup stopped filling City and State on **custom forms**. Form-builder fields have generic names (`question_1`, `question_2`…), so the lookup must pair them by **title**. #142 made title matching exact, so common titles like "ZIP / postal code", "Patient ZIP code" and "Post code" stopped matching. This PR reads titles as words instead.

## Real-life scenario

Frisco Family Clinic builds its own registration form in the form builder. The fields are titled **"ZIP / postal code"**, **"City"** and **"State"**.

- **Before (on stage now):** a patient types `75034`. City and State stay empty. The patient must type "Frisco" and pick "Texas" by hand, on every intake.
- **After:** the patient types `75034`. City fills with "Frisco" and State with "TX", as it did before #142.

The guards #142 added still hold:
- A field titled **"Employer ZIP"** never fills the patient's own City and State.
- A checkbox titled **"Statement of consent"** is never treated as a State field.

## What changed

| # | Change | Where |
|---|---|---|
| 1 | A title must **end** in a role word: `zip`, `postal`, `postcode`, `city`, `town` or `state`. A trailing "code" is allowed. The words before it are the address group ("Employer", "Mailing"), the same way field names work | `src/lib/intake/field-rules.ts` (`getTitleRole`) |
| 2 | "Post code" is joined into `postcode`. Any other trailing "code" ("ZIP code") is ignored | same |
| 3 | Sentences ("Which ZIP did you live in as a child") and combined "City, State, ZIP" fields are skipped | same |
| 4 | Role words live in a `Map`, so titles with words like "constructor" or "toString" can't match through `Object.prototype` | same |
| 5 | Tests for builder-style titles, groups kept apart, sentences, "Post code" and built-in object words | `src/lib/intake/field-rules.test.ts` |

## How to test

1. In the form builder, make a form with three text fields titled "ZIP / postal code", "City" and "State".
2. Open it as a patient and type `75034` into the ZIP field. City and State should fill in.
3. Rename the ZIP field to "Employer ZIP". Typing a ZIP should no longer fill the plain City and State.

## Notes for review

- Matching by field **name** still runs first. Title matching only applies when the name is generic.
- Titles that matched before this PR still match. This PR only adds back the multi-word titles #142 dropped.
- Judged and not changed: "State code" is treated as the State field. In an address group that is correct.

## Checks

- `field-rules` and `zip-address-prefill` tests: 26 pass. Biome and typecheck pass. CI passes.
- An independent Codex review found the "Post code" case, now fixed. A second external review found the "constructor" case, now fixed.
- Not done: a browser check on staging.
<!-- engineering-memory:change-description:end -->
