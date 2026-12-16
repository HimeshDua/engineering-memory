<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-215-SPLIT",
  "title": "Zernio v2 first group: land split PRs 769, 770, 771",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/zernio-v2-a-client-inbox",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/zv2-inbox",
  "claimId": "d8a2f497-9d43-4ccd-a3c7-7f6a6b0cc910",
  "startedAt": "2026-12-16T15:13:29.6887807+05:00",
  "updatedAt": "2026-12-16T10:22:01Z",
  "completedAt": "2026-12-16T10:22:01Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-on of completed THECMO-215: carries its split PRs 769, 770, 771 to merge; parent record is read-only",
  "changeRequest": {
    "provider": "github",
    "id": "769",
    "url": "https://github.com/marzigo/marzigo/pull/769",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/zernio-v2-a-client-inbox",
    "title": "THECMO-215 (1 of 3): Zernio v2 client and inbox",
    "updatedAt": "2026-12-16T10:22:05Z",
    "mergedAt": "2026-12-16T10:22:01Z",
    "closedAt": "2026-12-16T10:22:02Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-215-SPLIT: Zernio v2 first group: land split PRs 769, 770, 771

## Summary
<!-- engineering-memory:summary:start -->
Follow-on of THECMO-215 (read-only): lands the Zernio v2 first group as draft PRs 769 (client and inbox), 770 (posts) and 771 (v2 webhook); owners see inbox search by contact and Google review links once 769 ships.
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
- Union of the 3 splits: typecheck 6 packages, biome clean, contracts no drift, tests adapters 544, core 280, jobs 31, app 810; split A alone 1064 tests incl. main v1 posts and webhook tests; B 628; C 320
- PR 769 at 5fb4d0f94: check job, Preview, e2e and MCP Inspector all pass; merged with a merge commit per the owner rule
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-16T15:13:29.6887807+05:00 — Task claimed.
- 2026-12-16T15:13:31.3958087+05:00 — Unplanned: not tied to a project goal
- 2026-12-16T15:14:17.1425697+05:00 — Task rebound: Split work lives in the existing split A worktree
- 2026-12-16T15:14:54.6686085+05:00 — Umbrella PR 764 split into 769 (base main), 770 and 771 (base 769); cleanup pass removed about 50 lines and 2 duplicate tests; umbrella merged back and equals the 3 together,Owner rule 2026-12-16: merge each split PR as soon as every check is green (check job, Preview, e2e), merge commit only, 769 first, 764 never merges
- 2026-12-16T10:22:01Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

THECMO-215, split 1 of 3 of umbrella #764 (review copy, never merges). This PR merges first. #770 and #771 build on it.

- **Client layer:** a `/v2/` path goes to `https://api.zernio.com`, and other paths stay on v1. v2 errors give the same tool errors as v1. Required Idempotency-Keys are enforced. Cursor pages are read up to the existing caps. A 202 job is followed for 8 s at most, and a job that may have run reads as status_unknown (D1192).
- **Inbox:** comments, messages, reviews and mail run on v2.
  - Stored ids keep their v1 shape, so done marks and auto-reply keys survive (D1193). LinkedIn bare ids are rebuilt as the v1 URN.
  - Search also matches contacts by name, username and phone. Message text is searched over 31 days, the v2 limit (D1194). The `query` limit of 2 to 200 characters is checked in the adapter, and the contract is unchanged.
  - Google reviews keep their Maps link and location name.
- Posts and the webhook stay on v1 until their own PRs. `main`'s v1 posts and v1 webhook tests pass unchanged on this branch.

## How to test

- `pnpm contracts`: no drift.
- Adapter tests `packages/adapters/test/zernio*.test.ts`, core `inbox-zernio-reader` and `social-rules`, app `tools/social-inbox` and `tools/business-profile`.

## Live checks (a person runs these; Claude makes no live Zernio calls)

1. One LinkedIn comment, read through v1 and v2: is v2 `platformCommentId` a bare id or the URN, and is the thread part `urn:li:share` or `urn:li:activity`?
2. One Facebook review reply: does the write id `{accountId}:{v1 id}` work?

## Follow-ups

- Facebook review links stay empty until one URL shape is checked live.

## Plan updates

None. No price changed.

Release note: `changes/feat-zernio-v2-a-client-inbox.md`.

<!-- engineering-memory:change-description:end -->
