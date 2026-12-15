<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "GBP-IMAGE-FETCH-LABEL",
  "title": "Post failure labels: media fetch reads as retryable, honest refusal text, network checks on bulk posts",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/post-failure-labels",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/post-failure-labels",
  "claimId": "1afc5495-faf7-4339-9538-9267841c14f1",
  "startedAt": "2026-12-15T18:30:51.0217485+05:00",
  "updatedAt": "2026-12-15T14:30:32Z",
  "completedAt": "2026-12-15T14:30:32Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "748 is web shell CSS, 758 is video media; neither touches Zernio failure labels or social previews",
  "changeRequest": {
    "provider": "github",
    "id": "762",
    "url": "https://github.com/marzigo/marzigo/pull/762",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/post-failure-labels",
    "title": "Post failures: a file the network could not load reads as a retry, bulk posts warn per row (D1190)",
    "updatedAt": "2026-12-15T14:30:37Z",
    "mergedAt": "2026-12-15T14:30:32Z",
    "closedAt": "2026-12-15T14:30:32Z"
  }
}
engineering-memory:metadata:end -->

# GBP-IMAGE-FETCH-LABEL: Post failure labels: media fetch reads as retryable, honest refusal text, network checks on bulk posts

## Summary
<!-- engineering-memory:summary:start -->
Failed posts whose image a network could not load now read as a retry with honest words, and bulk posts warn per row before the yes.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Not recorded yet.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
classifyFailure read Google's INVALID_ARGUMENT as content_not_allowed (change_post, phone hint) even when Google's detail was 'Fetching image failed.'; bulk_post never ran previewWarnings.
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
- zernio adapter tests 365/365 pass,social tool tests 348/348 pass (12 files),app and adapters typecheck exit 0,skills:check up to date; contracts regenerated
- Sonnet reviewer: no blockers; fixed refused-file words and handle false positives; tests rerun 15/15 and 2/2
- Opus high review: 3 must-fix (4xx after full stop, account/media categories, skill retry on change_post) fixed with tests,PR 762 CI all green at 784c7b6: check job, Preview, MCP Inspector, e2e
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-15T18:30:51.0217485+05:00 — Task claimed.
- 2026-12-15T18:30:51.7795374+05:00 — Unplanned: not tied to a project goal
- 2026-12-15T19:30:19.5448285+05:00 — Ready event started no run because main had moved and docs conflicted; merged main twice, then CI ran,Merged PR 762 with a merge commit after all checks green; the eight Dec 14 posts still need reposting by the team
- 2026-12-15T14:30:32Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

- A post whose image or video a network could not load at publish time now reads as `media_not_fetched` with `retry`, on every network. Before, Google's "Fetching image failed." (inside INVALID_ARGUMENT) was labelled `content_not_allowed` with a phone number hint, and a plain retry was refused. A 4xx still reads as `media_link_broken`, and a refused, too large or unsupported file still reads as `media_invalid`.
- Google's `content_not_allowed` text names a phone number, email address or social media handle only as a condition ("if the text has").
- The single post preview warns on any contact detail Google's posts policy names (phone, email, handle).
- `social.bulk_post` runs the single post warnings on every row before the yes. Rows with the same warning share one line that names them (at most 12, the rest counted).
- `marzigo-social-post` (1.8.2) and `marzigo-gbp-posts` (1.1.5) say only the cause `last_error` names. They treat many posts failing together with one reason as one shared cause, so retry one first.

Why: on 2026-12-11 and 12-14, nine Business Profile posts for eight clinics failed with Google "Fetching image failed." The images loaded fine the next day. Marzigo's label sent an audit after phone numbers. See D1190.

## How to test

- `cd packages/adapters && npx vitest run test/zernio-failures.test.ts` (uses the real error shape, with a fictional address)
- `cd apps/app && npx vitest run test/tools/social.test.ts -t "phone number|D1190"`

Checks run locally: Zernio adapter tests 365/365, social tool tests 348/348, app and adapters typecheck, Biome on changed files, `skills:check`, `contracts`. A reviewer pass found no blockers; its two small gaps are fixed in the second commit.

## Follow-ups

- The eight Dec 14 posts keep their old label. The team reposts them as they are.

## Spec questions

None.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/762?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
