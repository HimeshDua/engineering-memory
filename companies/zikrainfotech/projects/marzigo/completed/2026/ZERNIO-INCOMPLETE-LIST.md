<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "ZERNIO-INCOMPLETE-LIST",
  "title": "Stop when Zernio's account list is incomplete",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/zernio-incomplete-account-list",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/agitated-turing-990b9e",
  "claimId": "977b6937-5d50-4429-8daa-8d07f12de500",
  "startedAt": "2026-12-30T20:41:58.0969940+05:00",
  "updatedAt": "2026-12-30T16:42:54Z",
  "completedAt": "2026-12-30T16:42:54Z",
  "fixCount": 5,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up named in PR 927 (THECMO-361): the account list readers drop the more-pages flag. No earlier or open task changes that; the lead session confirmed that THECMO-360, 367 and 369 do not touch these files.",
  "changeRequest": {
    "provider": "github",
    "id": "933",
    "url": "https://github.com/marzigo/marzigo/pull/933",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/zernio-incomplete-account-list",
    "title": "Keep connected accounts when the supplier sends only part of the list",
    "updatedAt": "2026-12-30T16:42:56Z",
    "mergedAt": "2026-12-30T16:42:54Z",
    "closedAt": "2026-12-30T16:42:54Z"
  }
}
engineering-memory:metadata:end -->

# ZERNIO-INCOMPLETE-LIST: Stop when Zernio's account list is incomplete

## Summary
<!-- engineering-memory:summary:start -->
A connected social or ad account can no longer be lost because the supplier sent only part of the account list.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
An account missing from a cut account list was marked removed, and the daily clean-up then disconnected it at Zernio.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
listAllPages reports more rows left, but the three account readers dropped that flag, so a cut list read as a complete one.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1461: an account list not read to its end, or a reply with no list, is an error and never a shorter list.
- A failed list read (timeout or HTTP error) keeps the D1456 fallback to the health check in the daily job.
- Known limit, left as is: two sign-ins of one account at once, a sync between their writes and a Zernio list that drops the account could still mark it removed. MAX(updated_at, now) in both mailbox writes would close it.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. The three account list readers stop with an error on a cut list.
2. A sync reads all its lists before it stores anything, and keeps accounts filed after its read began.
3. The daily check ends for that business on a cut list, so no charge changes.
4. An ads return reads the posting list before it files and charges, and stamps the account at the time of the write.
5. The member and areas writes after a Google or Microsoft connect keep the newer time, so a running sync does not remove the account.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/adapters/zernio/accounts.ts and ads-manage.ts
- apps/app/src/zernio/routes.ts
- apps/jobs/src/zernio.ts
- packages/core/src/social/store.ts and packages/core/src/ads/store.ts
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Two read-only Codex reviews found real gaps. Most were fixed; the rest are listed as known limits in PR 933.
- No tests, typecheck or lint ran locally. They run in GitHub CI on PR 933.
- GitHub CI green on 382394da6: typecheck, lint, tests, build, Preview, MCP Inspector and e2e.
- Not tested against the live Zernio service or in production.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-30T20:41:58.0969940+05:00 — Task claimed.
- 2026-12-30T20:42:00.6632524+05:00 — Unplanned: not tied to a project goal
- 2026-12-30T20:42:20.7665343+05:00 — Task rebound: Work happens in the desktop session's own worktree
- 2026-12-30T20:54:06.1722001+05:00 — Draft PR 933 opened. Waiting for CI. Not merged.
- 2026-12-30T21:21:54.1871870+05:00 — Himesh approved the merge of PR 933 once every check is green.
- 2026-12-30T21:42:42.0486025+05:00 — All checks green. Merging PR 933 to main. Not released.
- 2026-12-30T16:42:54Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

A connected account can no longer be lost because the supplier sent only part of the account list.

Before, a list that was cut short read as "these accounts are gone":

1. A sync marked each missing account as removed.
2. Within about a day, the daily clean-up disconnected those accounts at the supplier.

The clean-up alone could also disconnect a network's other ad connections when the cut list missed the one in use. No case was seen in production. The independent review of PR 927 found this older problem.

Now:

- The three readers of a business's account list stop with a "try again" error when the list was not read to its end, or when the reply holds no list.
- A sync reads all its lists before it stores anything.
- The daily check skips that business until the next day and logs it, so no charge changes and nothing is disconnected.
- An account filed while a sync is reading is not marked removed by that sync.
- An ads connect reads the posting list it needs before it files and charges the ad account.
- The owner sees: "The full list of connected accounts did not load. Try again in a minute."

Each of these lists is for one business, so an error stops only that business. Decision: D1461. No migration.

## How to test

The tests cut the list in four ways: more rows but no cursor, a repeated cursor, more than 10 pages, and no list at all.

- `apps/app/test/social/incomplete-account-list.test.ts`: a cut list changes no stored account, and the next clean-up disconnects none. A whole list still removes an account that is gone.
- `apps/jobs/test/zernio.test.ts`: the daily check changes no charge and removes nothing.
- `apps/app/test/connections/connect-return.test.ts`: an ads return files and charges nothing.
- `packages/core/test/social.test.ts` and `ads.test.ts`: an account filed during the read stays.

Tests, typecheck and lint were not run locally. They run in CI.

## Known limits

- A business with more than 1,000 accounts in one profile could not sync until the page cap is raised. On 30 December 2026 all businesses together had 197.
- The daily check still falls back to the health check alone when the account list fails with an error, such as a timeout. An account the supplier calls healthy is then charged again. That is the rule from D1456 (a working account is always charged), left as it was.
- The "filed while a sync is reading" guard compares times. The store tests cover the guard itself. No test runs a real sign-in and a real sync at the same moment.
- Some connects (Discord, OpenAI ads, an ads account that is already connected) save the account first and refresh the list after. If that refresh fails, the owner sees an error although the account is connected. This is older behavior.

## Follow-ups

- The nightly parking check (`parkedAccountIds`) lists accounts across all businesses. Past 1,000 parked or 1,000 disconnected accounts it would skip every night. It changes nothing then, but its log line is not an error.

## Spec questions

None.

<!-- engineering-memory:change-description:end -->
