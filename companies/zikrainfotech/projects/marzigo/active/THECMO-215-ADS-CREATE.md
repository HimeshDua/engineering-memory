<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-215-ADS-CREATE",
  "title": "Zernio v2 ad create, boost, ads connect and product sets",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/zernio-v2-ads-create",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/zernio-v2-ads-create-49418c",
  "claimId": "05dca854-6ca1-46d5-9904-b70cd70247a1",
  "startedAt": "2026-12-18T00:17:08.1317375+05:00",
  "updatedAt": "2026-12-17T20:44:58Z",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Wave 2 group 1 of THECMO-215: ad create, boost, ads connect and product sets files only; sibling sessions own reports/analytics; merged groups are done",
  "changeRequest": {
    "provider": "github",
    "id": "796",
    "url": "https://github.com/marzigo/marzigo/pull/796",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "feat/zernio-v2-ads-create",
    "title": "THECMO-215 (5): Zernio v2 ad create, boost, ads connect and product sets",
    "updatedAt": "2026-12-17T20:44:58Z",
    "mergedAt": null,
    "closedAt": null
  }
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
## What changed

Zernio API v1 stops on 2027-03-07. This moves the ad creation calls to v2, so new ads keep working after that date. It is a money path: a lost or doubled create spends a client's money.

- **Ad dry run** (`ads_draft`): `POST /v2/ad-accounts/{id}/ads/validations`, which makes nothing. Only a 200 that lists the checked nodes counts; a reply that names a made ad is still paused at once.
- **Ad create, boost, call and message ads** now use v2 (`POST /v2/ad-accounts/{id}/ads`, `/boosts`, `/messaging-ads`). Each one runs as a job. They are still created PAUSED with an Idempotency-Key (D1252).
  - A job that ends within the 8 s wait is recorded and confirmed PAUSED, as before.
  - A job still running is saved in a new `ad_create_job` table (migration 0100). The call answers `status: "creating"` through callTool's deferred path. Ads tools cost $0, so no money is held.
  - A cmo-jobs step every 5 minutes settles each pending job. `ads_launch` also settles one when it cannot find the campaign. Each job is read once per run:
    - a made ad is recorded, then confirmed PAUSED;
    - a refused one is marked failed;
    - one Zernio cannot vouch for (unknown outcome, or objects the job made) is marked unknown;
    - one still running after 3 days is marked unknown.
  - Nothing is ever sent twice: a repeat of the same key gets the first job back. A campaign row saved before the call counts as a replay, and is never paused a second time.
  - Only a campaign row saved before the call counts as a replay. v2's replay header is not enough: the first answer may have deferred before anything was paused.
  - A settle pauses again a row whose earlier pause was cut off (`pause_unknown`). A job whose settle keeps failing moves behind the others, and is marked unknown after 3 days.
  - A boost sends no gender (v2 boost targeting has none). Microsoft places are sent as `{ key }` objects.
- **Catalog ads** take an existing product set, because v2 has no product set create (D1253). `ads_catalog` lists the sets of the catalog it checked:
  - a `product_set_id` outside that list is refused as not the business's own;
  - with no id given, it uses the whole-catalog set;
  - if there is no whole-catalog set, it asks for a set id and lists the sets.
  - The only contract change: `product_set` gets a description.
- **Ads connects** use `POST /v2/connections` (D1254). Google, Reddit, TikTok, X, Microsoft and Snapchat first reuse a working connection; they open a sign-in only when there is none. Meta, LinkedIn and Pinterest send `hostedSelection`. OpenAI and Trade Desk keys go only in the request body. The ad connection list reads `GET /v2/accounts?category=ads`.
- **Meta business login re-sign-in** (D1254): v2 answers 409 `reconnect_required`, so the connect route now treats that code as a possible business login re-sign-in too. It still asks for Connect your business only when the profile holds an unhealthy business login.
- **Clean-up guard** (D1254): v2 lists one account per ad account of one login. The D181 clean-up of accounts no business holds now keeps every ad connection of a network while the business holds one of that network.
- **Fakes and fixtures**: the MSW fake answers the v2 ad routes with jobs (`adJobMode`, `finishAdJobs`), product sets and the ads connects. The v1 handlers of this group are removed; `POST /v1/ads/create` stays for ads-insight's dry run. The create fixture is rebuilt from the v2 spec's 202 example and its `FinishedAdCreateJob` schema.

## How to test

- `pnpm --filter @cmo/adapters exec vitest run test/zernio-ads.test.ts test/zernio.test.ts test/zernio-ads-insight.test.ts test/zernio-rejections.test.ts`
- `pnpm --filter @cmo/core exec vitest run test/ad-create-jobs.test.ts test/ads.test.ts`
- `pnpm --filter @cmo/jobs exec vitest run test/ads.test.ts`
- `pnpm --filter @cmo/app exec vitest run test/tools/ads.test.ts test/connections/connect-return.test.ts`
- `pnpm contracts`: shows only the `product_set` description.
- `git grep -nE "[\"'\x60]/v1/" -- packages/adapters/zernio/ads.ts packages/adapters/zernio/ads-manage.ts` prints nothing.

## Live checks (Himesh, with the Zernio key)

These need a real Zernio account and cannot run in CI.

1. `node scripts/zernio-paused-ads-check.ts --network metaads --account <id> --ad-account <act_id>`: the ad comes back PAUSED. If the job is still running after 2 minutes, the script prints its `job_id`.
2. Run `ads_create` twice with the same `idempotency_key`. Zernio should list one campaign.
3. Run `ads_catalog` on a real Meta catalog. Check that the default set is the whole catalog (see spec question 1).
4. Connect Google Ads on a profile that already has it: the connect should answer "connected" with no sign-in.
5. Connect a Meta ads login that reaches two ad accounts. Check how `GET /v2/accounts?category=ads` lists them, and that the hourly clean-up removes neither.

## Spec questions

1. Does a v2 product set carry `filter`, and which set is the whole catalog? The spec says only "as Meta returns it, normalized". Marzigo treats a set with no filter (or an empty one) as the whole catalog, or the only set when there is one.
2. Is `gender` really gone from v2 boost targeting? Marzigo now refuses a one-gender boost.
3. How are the per-ad-account rows of one ads login grouped in `GET /v2/accounts`? Nothing documented ties them together, so the clean-up guard works per network.
4. Do ad ids from v1 creates carry over to v2 reads?
5. A catalog read may answer 403 while Meta reviews `catalog_management`. How should Marzigo word that?

## Follow-ups

- A create that answered "creating" and then failed, or ended unknown, is only in the `ad_create_job` table and the logs. The AI cannot see it: `ads_report` lists campaigns only. Showing pending, failed and unknown creates needs an output field in `ads_report` (a contract change), so it is left for its own card. Until then the "creating" note tells the AI to tell the owner when nothing shows after 15 minutes.
- Decision ids D1250 and D1251 are used on `feat/chatgpt-ads-utm` (THECMO-290), so this PR uses D1252 to D1254. That branch also edits `ads.create` in `apps/app/src/tools/ads.ts`, so expect a merge conflict there.
- `pnpm worktree:env` found no local secrets file in the main checkout. The tests do not need it.

## Plan updates

- No price changed.
- `plan/architecture/tool-contracts/` for `ads.catalog`: `product_set` should gain the description above (D1253). Until then `packages/catalog/test/contracts.test.ts` lists it as a known difference.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1800132298&installation_model_id=444514&pr_number=796&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F796&variant=prove_it_works&signature=a720714d5bdc0252418d02a3b5b2cfdddb011196baec3daf5bd0657cf2fcbef2"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/796?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
