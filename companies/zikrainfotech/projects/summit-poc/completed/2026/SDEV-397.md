<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "SDEV-397",
  "title": "Frisco Feedback Phone Field Bug",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "fix/sdev-397-frisco-date-field",
  "worktree": "/home/hems/projects/summit-poc/.worktrees/sdev-397-frisco-date-field",
  "claimId": "487cc1ce-fca8-4031-82bc-74729a32963d",
  "startedAt": "2026-10-16T17:43:09.2806731+05:00",
  "updatedAt": "2026-10-19T23:10:27.6267373+05:00",
  "completedAt": "2026-10-19T23:10:27.6267373+05:00",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "New ticket SDEV-397 (date field bug); listed items are other tickets or generic branches/PRs, none about this date field",
  "changeRequest": {
    "provider": "github",
    "id": "140",
    "url": "https://github.com/Summit-EHR/summit-poc/pull/140",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "fix/sdev-397-frisco-date-field",
    "title": "[Umbrella – do not merge] fix(intake): phone typing and intake field hardening (SDEV-397)",
    "updatedAt": "2026-10-19T10:51:27Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# SDEV-397: Frisco Feedback Phone Field Bug

## Summary
<!-- engineering-memory:summary:start -->
Patients can type full phone numbers in intake again, and ZIP, date, whitespace and keyboard problems in the intake fields are fixed. (Ticket retitled Frisco Feedback Phone Field Bug.)
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Not recorded yet.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
toE164 read a half-typed +1 number with 10 digits as a national number, doubling the country code and scrambling the phone input at the 9th digit.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- None recorded.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. PR 142 follow-up commit 67a8db4e requests a decimal keyboard and removes the conflicting 10,000-character autosave cap. Form-specific browser length validation, structural response checks and submit-time phone/email/date checks remain. Unrelated PDF edits and all umbrella branches were left untouched.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Biome clean; 278 targeted tests pass; typecheck exit 0; no browser check,Second opinion (Codex Sol/medium) found 4 real issues, all fixed
- PR 142 follow-up: decimal keyboard and long-answer regressions failed before the fix and passed afterward. Nine targeted intake, ZIP, date, phone, navigation, consent and backend test files passed. Biome passed for all seven changed files. Native Sol review found no defects after external Claude review was blocked by automatic approval. No browser, full build or full typecheck ran.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-16T17:43:09.2806731+05:00 — Task claimed.
- 2026-10-16T18:53:04.7785774+05:00 — Committed ea1c9bb7 (phone fix) and 53a9ae65 (intake hardening + ZIP refill); not pushed
- 2026-10-16T18:58:07.4560723+05:00 — Split umbrella PR 140 into PR 141 (phone typing fix) and PR 142 (intake field audit fixes); 140 kept open as umbrella
- 2026-10-16T19:17:24.5372839+05:00 — Task resumed.
- 2026-10-16T19:20:05.2075717+05:00 — PR 142 follow-up: user authorized decimal keyboard and long-answer autosave fixes, commit and push on the same PR. Edits are isolated in the existing sdev-397-audit worktree, preserving the umbrella task binding. Both regressions failed before and passed after the fixes.
- 2026-10-16T19:23:46.2943480+05:00 — Handoff: ready for lead review. PR 141 (phone typing fix) and PR 142 (intake field audit fixes) are open against dev; PR 140 stays open as the umbrella and does not merge,Open: real-browser check of phone field and both ZIP refill flows (intake wizard, consent form); after screenshot not yet taken
- 2026-10-19T15:27:12.7021193+05:00 — PR 142 review fixes pushed (d8e6d093): shared answer-rules module for wizard and submit, stricter DOB detection, ZIP overwrite restored on ZIP change, tooltip overlay fix, optional-form skip restored, allowNegative removed.,Checks: Biome clean, typecheck exit 0, 379 targeted tests pass. Codex review (gpt-6.1-sol/medium) found one real stale-lookup race, fixed before commit.
- 2026-10-19T23:10:27.6267373+05:00 — Task closed as completed: Split PRs 141 and 142 verified merged into dev on GitHub on 2026-10-19; umbrella 140 was review-only.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Summary

Patients could not type a full phone number in the intake form: at the 9th digit the number rewrote itself (`+1 (512) 555-018` became `+1 (151) 255-5018`). This PR fixes that, and fixes other problems found in the intake fields while auditing them.

Ticket: SDEV-397 (Frisco Feedback Phone Field Bug)

## Root cause

`toE164` read a half-typed `+1512555018` (10 digits, including the country code) as a complete national number. It added `+1` again, and the phone input then shifted every digit.

## Changes

| # | Fix | Where |
|---|---|---|
| 0 | Phone typing: a number that starts with `+` must be `+1` plus 10 digits | `convex/lib/phone.ts` |
| 1 | Enter and Escape no longer fire on buttons, the calendar or popovers | `src/components/intake/typeform-keyboard.ts`, `typeform-renderer.tsx` |
| 2 | Whitespace-only text no longer passes "required" | `src/lib/intake/not-applicable.ts` |
| 3 | Dates must be real and 1900 or later. Date of birth cannot be in the future. Local-time parsing | `src/lib/intake/field-rules.ts`, `typeform-renderer.tsx`, `src/lib/date-input-value.ts` |
| 4 | Server checks phone, email and dates on submit. Autosave stays lenient | `convex/lib/intakeAnswerValidation.ts`, `convex/intakeSessions.ts`, `convex/lib/requiredFormAnswers.ts` |
| 5 | ZIP fills only the city and state of its own address group. Retyping the same ZIP refills cleared fields | `src/lib/intake/zip-address-prefill.ts`, `field-rules.ts`, `typeform-renderer.tsx`, `src/components/signing/digital-consent-flow.tsx` |
| 8 | Mobile keyboards and autofill hints. Number fields block `e`, `+`, `-` and wheel changes | `src/lib/intake/field-rules.ts`, `typeform-renderer.tsx` |
| 9 | Email and regex checks ignore surrounding whitespace | `typeform-renderer.tsx` |

## Checks run

- Biome: clean on edited files
- Targeted tests: 278 pass (phone, field rules, ZIP, keyboard, save navigation, server validation, consent flow)
- Typecheck: passes
- Independent review (Codex): 4 findings, all fixed. They were ZIP autofill ownership, a forged age hiding server checks, optional forms blocking submit, and cross-pairing of home/mailing ZIPs
- Not done: no real-browser click-through

## Notes for review

- The server checks run at submit, not autosave. Half-typed values still save.
- Regex validators are not run on the server, to avoid ReDoS from form-author patterns.
- A text-type date of birth field (not the date picker) is not validated in the browser.

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-poc/pr/140?autoLogin=true&ref=codesmith_pr_footer"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v3.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1794750885&installation_model_id=432349&pr_number=140&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-poc&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-poc%2Fpull%2F140&signature=1677a9547d915a55f5678b8f804d3a59bca987f55999330873604af4e1899bb5"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
