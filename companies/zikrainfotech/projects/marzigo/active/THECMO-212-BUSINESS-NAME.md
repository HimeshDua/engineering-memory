<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-212-BUSINESS-NAME",
  "title": "Sign-up business step starts with an empty name",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-212-business-name",
  "worktree": "/home/hems/projects/marzigo/.worktrees/thecmo-212-business-name",
  "claimId": "6e78e55d-ec95-4f25-b842-0a93e5fe093b",
  "startedAt": "2026-12-09T21:26:05.1078425+05:00",
  "updatedAt": "2026-12-09T16:59:18Z",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Only the sign-up name field's starting value changes; no other task edits business-form.tsx",
  "changeRequest": {
    "provider": "github",
    "id": "671",
    "url": "https://github.com/marzigo/marzigo/pull/671",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "fix/thecmo-212-business-name",
    "title": "THECMO-212: Start the sign-up business name empty",
    "updatedAt": "2026-12-09T16:59:18Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-212-BUSINESS-NAME: Sign-up business step starts with an empty name

## Summary
<!-- engineering-memory:summary:start -->
New owners must type their business name; a stray click can no longer save the guessed name and skip the step.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Not recorded yet.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
BusinessForm prefilled the sign-up name guess (My business), so Save was enabled; staging shows the save 6.7 s after account creation for himesh@marzigo.com.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- None recorded.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Review fix: the sign-in deep link e2e test types a business name; the BusinessStep comment no longer says prefill
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Biome clean on 3 files. No typecheck or e2e run yet.
- tsc for apps/web and tests passed; pushed and opened draft PR 671.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-09T21:26:05.1078425+05:00 — Task claimed.
- 2026-12-09T21:59:56.2481425+05:00 — Marked ready; merging with a merge commit once the check job passes, at the owner's request
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

The sign-up "Name your business" field now starts empty, and Save stays off until the person types a name.

- Problem: the field opened holding the name guessed at sign-up ("My business" for a marzigo.com email, or "<first name>'s business"). Save was already on, so one stray Enter or click saved the guess and the person landed on "You are in" without naming their business.
- Evidence on staging: an account made at 21:20:02 had its business made as "My business" at 21:20:03, and the form save ran at 21:20:09 (setup `done`, website empty). Only the form's Save writes that.
- Fix: `BusinessForm` and the sign-in preview start with an empty name. The server still names the first business at sign-up, so a business always has a name. "Add a business" already started empty.
- Test: `tests/auth/auth.e2e.ts` checks the empty field and the off button before typing.
- Decision: D1008 in `docs/decisions.md`.

## How to test

1. Sign up on the Preview with a new email.
2. On "Name your business", the name field is empty and "Save and continue" is off.
3. Type a name. Save turns on and saves that name.

## Checks run

- `tsc --noEmit` for `apps/web` and `tests`: pass.
- Biome on the three changed files: clean.
- The e2e test has not run locally. The Preview runs it.

## Screenshots

A private demo of before and after was made for review. After screenshots to add from the Preview.

## Follow-ups

None.

## Spec questions

Card 06 names the first business from the email domain. This change keeps that name on the server and stops showing it as the field's starting value. Is that the intended reading?

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1799426821&installation_model_id=444514&pr_number=671&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F671&variant=test_this_pr&signature=b1c562956fea54d420d263a510d25886a33f0eea4302905db319bb21e507d312"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-test-this-pr-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-test-this-pr-v2-light.svg"><img alt="Test this PR" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-test-this-pr-v2-dark-3x.png" width="114" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/671?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
