<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-215",
  "title": "Zernio API v1 to v2 migration",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/zernio-v2",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/zernio-v2",
  "claimId": "8b79c93e-5b97-49da-8920-4594743018d5",
  "startedAt": "2026-12-15T14:57:36.5083714+05:00",
  "updatedAt": "2026-12-15T17:56:58.2371382+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "All matching branches are merged PRs (594 to 617, 387, 592, 593) from the THECMO-187 audit and other work; none moves Zernio calls from v1 to v2",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-215: Zernio API v1 to v2 migration

## Summary
<!-- engineering-memory:summary:start -->
Marzigo's Zernio calls move from the deprecated v1 API to v2, so posting, inbox, ads and reports keep working after v1 support ends on 2027-03-07.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Every Zernio call in Marzigo (about 203 paths in packages/adapters/zernio) uses API v1, which Zernio supports only until 2027-03-07; v2 also unlocks account parking.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Full move to Zernio v2, no lasting v1 exception list (Himesh, 2026-12-15).,Catalog ads reuse product sets already in the checked catalog, whole-catalog set by default; Marzigo stops making a new set per ad, since v2 has no create-product-set call (Himesh, 2026-12-15).,Mapping uses the v2 spec field x-replaces-v1 (spec 2.20261215); the zernio-api skill lags the spec, so the spec wins on conflict.
- Keep the existing idempotency key derivations (posts: business plus approval token; ads: business plus arguments); keys from the call id would let a second call with the same yes post twice.,A v2 job still running takes the deferred path in callTool, never status_unknown, whose hold the reaper returns after 24 hours.,Telegram connect needs no change: v2 POST /connections still answers a 15-minute access code without chatId (the skill note was wrong).
- Plan revision 4 approved by Himesh on 2026-12-15 with the recommended answers to its open questions.,Reddit search and comments are removed in the migration (they answer 503 PLATFORM_DISABLED on v1 today).,Dates: client layer, posts, inbox and webhooks by 2026-12-31; ads, connect and zernio.run by 2027-01-31.,Before the first group merges, a person runs GET /v2/accounts/<stored id> with an ads login that has several ad accounts, plus the pending GET /v2/usage check; Zernio is asked about the catalog permission date and a v2 product set create.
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
- Plan revision 4 reviewed read-only by Opus (high effort) against code and the v2 spec 2.20261215: 4 P1, 5 P2, 1 P3 findings; the 4 P1s were re-checked in code and spec and all 10 are fixed in the plan. No code changed, no tests run.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-15T14:57:36.5083714+05:00 — Task claimed.
- 2026-12-15T14:57:37.1781270+05:00 — Serves goal G4: Move every Zernio call from API v1 to v2
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Planned: one client with a version per call; each adapter group moves to v2 in its own PR; plan revision 4 at .tmp/plans/zernio-v2/2026-12-15-zernio-v2-migration-rev4.md in the Marzigo repo.
<!-- engineering-memory:change-description:end -->
