<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "SITE-PUBLISH-RATE-LIMIT",
  "title": "Site publish: rate limit is not a missing picture; prove large drafts by pages",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/site-publish-rate-limit-proof",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/landing-medspa/.tmp/wt-site-publish",
  "claimId": "579e41f1-2c40-4966-88b6-1ece5e45cd3b",
  "startedAt": "2026-12-17T22:58:02.5175805+05:00",
  "updatedAt": "2026-12-17T23:21:39.9592127+05:00",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Overlaps are keyword hits only: 786 Zernio, 791 audit wait, 537/599 old site and link PRs. None touches buildOf, owner pictures or the proof cap.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SITE-PUBLISH-RATE-LIMIT: Site publish: rate limit is not a missing picture; prove large drafts by pages

## Summary
<!-- engineering-memory:summary:start -->
Website drafts no longer get stuck as 'will not publish' after a short GitHub slowdown, and bulk alt-text changes on a few pages are proven without the owner's picture check.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
2026-12-17 SustainMD alt-text drafts refused with no_picture: a GitHub secondary rate limit (one shared installation for all client sites) made buildOf read 'no checks', so after pictures were never taken and site_status told the AI to give up; drafts over 8 edits also skipped the preview proof entirely.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
buildOf treated any non-200 reply as 'no checks' and afterPictureAddress errors were swallowed, so a rate limit became a permanent no_picture; proveContent returned nothing for drafts over CHECK_CAP=8 edits.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- None recorded.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. buildOf and the Workers Builds comment read throw rate_limited; ownerPictures saves taken pictures then rethrows; missing-picture note says poll again 3 times,Proof and live check cap pages read (8) instead of edits (now 40); an edit stops after its first proving page; pages parsed once,Published build watch skips a rate-limited poll and still reads the live page; D1239, release note, site_publish description and contracts
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- biome on changed files; tsc core and app (src and test); vitest packages/core test/site 132 passed; apps/app site-tools 41 passed; catalog 1907 passed; pnpm contracts no drift,New tests fail on old code and pass on the fix; Opus high read-only review: no safety hole, 4 findings fixed with tests
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-17T22:58:02.5175805+05:00 — Task claimed.
- 2026-12-17T22:58:04.4078588+05:00 — Unplanned: not tied to a project goal
- 2026-12-17T23:21:31.9302263+05:00 — Committed 4124d6c15 on fix/site-publish-rate-limit-proof in .tmp/wt-site-publish; not pushed, no PR yet (waiting for Himesh). Recheck D1239 is free before push.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
