<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "INFRA-TEST-DATA",
  "title": "Remove old test data on staging and Previews",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "infra/test-data-hygiene",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/infra-test-data",
  "claimId": "8c0f36b9-ed63-418a-a8e0-00a7037a9a76",
  "startedAt": "2026-12-14T17:00:12.3422763+05:00",
  "updatedAt": "2026-12-14T12:50:41Z",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Infra audit 2026-12-14 fix on its own files; open launch PRs 715-719 and older records cover other code",
  "changeRequest": {
    "provider": "github",
    "id": "727",
    "url": "https://github.com/marzigo/marzigo/pull/727",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "infra/test-data-hygiene",
    "title": "Infra savings: staging removes old test businesses and the large-video e2e deletes its uploads (D1128, D1129)",
    "updatedAt": "2026-12-14T12:50:41Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# INFRA-TEST-DATA: Remove old test data on staging and Previews

## Summary
<!-- engineering-memory:summary:start -->
Staging stops piling up test data: an hourly staging-only job removes test businesses unused for 7 days, and the large-video e2e deletes its 300 MB of uploads.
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
- D1128: staging or Preview only; every member must have an e2e+ test address; age by creation and last sign-in; caps of 50 businesses and 1,000 sessions a run; first business delete in the product; tracking sets of removed businesses are stopped; only test sessions are swept.
- D1129: the large-video e2e deletes its uploads through library.delete and the owner's confirm link (a key always gets one, D87).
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
- Staging read-only count: 2,201 of 2,207 businesses older than 7 days match the marker; test-data test 10 passed, 3 new tests fail on the old code; Opus high review P1 (afterAll never deleted) fixed.
- Rebased on 78c489afe with one cron conflict resolved; jobs cron tests 4 passed, tsc 0.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-14T17:00:12.3422763+05:00 — Task claimed.
- 2026-12-14T17:00:12.9373776+05:00 — Unplanned: not tied to a project goal
- 2026-12-14T17:45:53.7532642+05:00 — Local branch infra/test-data-hygiene ready for a draft PR; the e2e confirm-link path is typechecked, not yet run on a Preview.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Why
Staging kept every business the e2e tests signed up (2,895 against 55 in production), and every per-business sweep read them each minute. The large-video e2e left about 300 MB in the Library bucket each run.

## What changed
- `packages/core/src/auth/test-data.ts` removes test businesses on staging and Preview only. Every member must have an `e2e+...@zikrainfotech.com` address, the business must be older than 7 days, and no member may have signed in within 7 days. The marker is checked in the SQL, in code and again inside the DELETE.
- Runs at most 50 businesses and 1,000 sessions an hour, from cmo-jobs on staging only.
- This is the first business delete in the product. Member, invitation and outreach rows cascade; other org rows stay as orphans that `checkPolicy` refuses. Rank and AI visibility tracking sets of a removed business are stopped. Only test people's expired sessions are swept.
- The large-video e2e deletes its uploads through `library.delete` and the owner's confirm link.
- D1128, D1129.

## How to test
- `packages/core` `test/auth/test-data.test.ts`: 10 pass; 3 of them fail on the first version.
- Read-only count on staging (2026-12-14): 2,201 of 2,207 businesses older than 7 days match the marker.

## Notes
- The e2e confirm-link path is typechecked; it runs for the first time on this pull request's Preview.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1799844641&installation_model_id=444514&pr_number=727&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F727&variant=show_it_working&signature=ff58d6ad6be320daa17c1f4fecd0ab410320e6f224e2d0a9d709817344f49822"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/727?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
