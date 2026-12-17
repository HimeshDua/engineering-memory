<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-215-ADS-CREATE",
  "title": "Zernio v2 ad create, boost, ads connect and product sets",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/zernio-v2-ads-create",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/zernio-v2-ads-create-49418c",
  "claimId": "05dca854-6ca1-46d5-9904-b70cd70247a1",
  "startedAt": "2026-12-18T00:17:08.1317375+05:00",
  "updatedAt": "2026-12-18T01:14:23.4087113+05:00",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Wave 2 group 1 of THECMO-215: ad create, boost, ads connect and product sets files only; sibling sessions own reports/analytics; merged groups are done",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-215-ADS-CREATE: Zernio v2 ad create, boost, ads connect and product sets

## Summary
<!-- engineering-memory:summary:start -->
New ads, boosts and catalog ads keep working after Zernio ends API v1 on 2027-03-07; a create the network is still building settles later, held paused, never sent twice.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Ad create, boost, call/message ads, ads connects, the ad connection list and product set create still called Zernio v1, which stops on 2027-03-07; v2 makes ads in jobs and has no product set create.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1252: v2 ad creates are jobs; a running job is saved in ad_create_job, the call answers creating (deferred), a 5-minute cmo-jobs step and ads_launch settle it, record and confirm PAUSED; never sent again,D1253: catalog ads take an existing product set from the checked catalog (whole-catalog default); a set id outside the list is refused,D1254: ads connects on POST /v2/connections (no-login ask first for login-always networks); unheld clean-up keeps every ad row of a network the business holds
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. Ad create, boost, call/message ads and the ad dry run moved to v2 jobs and checks; running jobs settle via ad_create_job,2. Catalog ads take an existing product set of the checked catalog,3. Ads connects and the ad connection list moved to POST /v2/connections and GET /v2/accounts; unheld guard keeps sibling ad rows,4. Review fixes: replay only from a pre-existing row; settle re-pauses pause_unknown rows; failing settles age out; launch settle reads once; Meta business re-sign-in on v2 reconnect_required
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/adapters/zernio/ads.ts, ads-manage.ts, index.ts,packages/core/src/ads/create-jobs.ts (new), packages/core/src/social/unheld.ts,apps/app/src/tools/ads.ts, apps/jobs/src/ads.ts and index.ts,packages/db ad_create_job table, migration 0100; packages/catalog product_set description; packages/testing Zernio fake and create fixture
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- tsc src and test: app, jobs, core, adapters, testing, db, catalog clean; biome clean on changed files; v1 grep on ads.ts and ads-manage.ts empty; pnpm contracts no drift,vitest: adapters 182, core 257, jobs 11, catalog contracts 1691, db schema 61, app 27 ads/connect/social/tools files 1351 (watch filter fixed, 32 pass); Opus high review: no P1, P2s fixed
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-18T00:17:08.1317375+05:00 — Task claimed.
- 2026-12-18T00:17:08.9077801+05:00 — Serves goal G4: Move every Zernio call from API v1 to v2
- 2026-12-18T00:17:14.5519583+05:00 — Task rebound: Desktop session worktree is the working path; planned path never created
- 2026-12-18T01:14:23.4087113+05:00 — Local commits done and checks green; waiting for parent session and Himesh to push and open the PR
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Planned PR: THECMO-215 (5): Zernio v2 ad create, boost, ads connect and product sets. Body in worktree .tmp/pr/thecmo-215-5-body.md; 3 local commits cd4262237, 974e548de, 9c9918867; not pushed.
<!-- engineering-memory:change-description:end -->
