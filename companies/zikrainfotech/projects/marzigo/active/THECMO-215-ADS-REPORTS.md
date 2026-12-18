<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-215-ADS-REPORTS",
  "title": "Zernio v2: ads reports, lead forms, conversions, commerce",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/zernio-v2-f-ads-reports",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/zernio-v2-ads-reports-4a7d27",
  "claimId": "7ba6426b-a82e-4621-b158-ce65998555fe",
  "startedAt": "2026-12-18T00:18:03.7327586+05:00",
  "updatedAt": "2026-12-18T14:08:46.4582566+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Wave 2 group 6 of THECMO-215: ads-insight, lead-forms, conversions, commerce files only. Ad create and boost sessions own ads.ts and ads-manage.ts.",
  "changeRequest": {
    "provider": "github",
    "id": "797",
    "url": "https://github.com/marzigo/marzigo/pull/797",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "feat/zernio-v2-f-ads-reports",
    "title": "THECMO-215 (6): Zernio v2 ads reports, lead forms, conversions and commerce",
    "updatedAt": "2026-12-18T08:49:30Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-215-ADS-REPORTS: Zernio v2: ads reports, lead forms, conversions, commerce

## Summary
<!-- engineering-memory:summary:start -->
Zernio ads reports, lead forms, conversion destinations and the store tools now use API v2, so they keep working after v1 ends on 2027-03-07; users see no change.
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
- D1255 store job still running reads as status_unknown, not deferred
- D1256 pre-move undo plans refused
- D1257 conversion destination connectable, id read from tracking destinations
- D1258 blog ownership read first
- D1259 validateCreate stays on v1, moves in THECMO-215 (5)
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
- ads.test.ts passes 246 of 246
- Adapters zernio tests, app store, ads, ads-insight, conversion, watch and zernio-run tests, core store-orders and site tests pass; pnpm contracts shows no drift
- apps/app typecheck not run: worker-configuration.d.ts is missing in this worktree
- Independent review (reviewer subagent): no double send, money unit or tenancy defect; 4 fixes pushed (search terms limit 100, tree count from first page, ad review read not fatal, no connectionId on ads list); 2 left open: O(P squared) tree page reads, unowned day rows kept
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-18T00:18:03.7327586+05:00 — Task claimed.
- 2026-12-18T00:18:04.5930932+05:00 — Serves goal G4: Move every Zernio call from API v1 to v2
- 2026-12-18T00:18:08.1352236+05:00 — Task rebound: Desktop session worktree; claimed with a never-created planned path first
- 2026-12-18T13:49:33.0366774+05:00 — Merged origin/main (after 796) at 181d1b2af; ads-insight, shared fake and docs conflicts resolved, affected tests pass, pushed
- 2026-12-18T13:49:58.0853373+05:00 — Work now sits under ProjectOS ticket THECMO-291 Complete Migration of Zernio from v1 to v2 (PR titles keep THECMO-215). PR 796 merged at 8a38ac5f9 and main is merged into this branch; head 181d1b2af. Merge order: 795, 797, 799. Handoff: PR 797 is a draft, waiting for green CI and Himesh's ready.
- 2026-12-18T14:08:46.4582566+05:00 — PR 795 merged at c1809ee10; main merged into this branch, head 929582bf8, conflicts only in docs and two test imports, affected tests pass, pushed. Still a draft.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed
- Ads reports and reads (`ads-insight.ts`): targeting, reach, bid and supply estimates, keyword ideas, recommendations, previews, the campaign tree, timeline, analytics, platform queries (Google GAQL and Meta), search terms, ad review checks, audiences, tracking events, tags, destinations, Facebook Page and catalog ids now call v2.
- Lead forms and leads (`lead-forms.ts`) call v2.
- Conversion destinations (`conversions.ts`): a credential connect is `POST /v2/connections`; the destination id is the value the owner gave, or the first row of `GET /v2/tracking/destinations?accountId=` for Klaviyo, Attentive and Impact. `DestinationInfo.connectPath` became `connectable` (two one-line caller edits).
- Store tools (`commerce.ts`, `core/store/service.ts`, `blog.ts`): `/v2/stores/{accountId}/...` and `/v2/blogs/{blogId}/...`. Store jobs (state changes, collection products, catalog syncs) are followed with `followJob`.
- Fixtures: the shared Zernio fake and the commerce fake now answer v2 shapes (unwrapped items, `{data, pagination}`, v2 errors, 202 jobs).
- Decisions D1255 to D1259, one progress line. No tool contract changed (`pnpm contracts`: no drift, 272 tools).
- `validateCreate` and `pauseMadeByDryRun` moved to v2 in THECMO-215 (5) (merged); the v1 grep for this group is now clean (D1259).

## Rules held
- Money stays integer micro-USD (test pins 12.345678 + 1.1 = 13,445,678).
- Cursor paging keeps today's caps (10 pages for audiences, tag ids and destinations, counted by a test).
- Every write sends once, with its key; a write with no key is refused before it is sent. A lost reply is `status_unknown`, never resent.
- Store jobs still running after the wait read as `status_unknown` (D1255), no charge is held for store tools.
- Blog reads and writes check the store owns the blog (D1258).

## How to test
- `cd packages/adapters && npx vitest run test/zernio`
- `cd packages/core && npx vitest run test/store-orders.test.ts test/site/site.test.ts`
- `cd apps/app && npx vitest run test/tools/store.test.ts test/tools/store-blogs.test.ts test/tools/store-composio.test.ts test/tools/ads-insight.test.ts test/tools/conversion-destinations.test.ts test/tools/watch.test.ts test/tools/ads.test.ts` (one file at a time)
- `pnpm contracts`
- `git grep -nE "[\"\`']/v1/" -- packages/adapters/zernio/ads-insight.ts packages/adapters/zernio/lead-forms.ts packages/adapters/zernio/conversions.ts packages/adapters/zernio/commerce.ts packages/core/src/store` prints nothing.

## Performance Max pause
v2's campaign list has no channel type, so `isPerformanceMax` (`apps/app/src/tools/ads.ts`) now reads the channel once through `adTree({campaignId})` for any Google campaign with an unknown channel (it dropped `&& campaign.row`). `ads.test.ts` passes in full (246 of 246).

## Live checks only Himesh can run (needs the Zernio key)
1. Staging: connect one credential destination (Attentive or Awin), confirm an account and a destination id come back, and that a wrong key says "did not accept that key".
2. One ads report read on a connected Meta or Google ad account: tree, timeline (compare totals with the Zernio dashboard), and a GAQL insight.
3. One lead form list and one `GET /v2/leads` read.
4. On a test Shopify store: product list, one product edit, one state change (watch the job finish), one stock change, and one blog read for the right store and a refused read for another store's blog id.
5. Catalog ids read needs the Meta `catalog_management` permission; check the account has it.

## Spec questions
- Does `POST /v2/connections` accept an `Idempotency-Key` for credential connects? The spec says none; we send no key and never resend.
- Conversion destination ids: Klaviyo, Attentive, Impact read the first row of `GET /v2/tracking/destinations?accountId=`. Is that the id `POST /v2/tracking/events` wants?
- Tracking tag list, create and install take a "Zernio ad account" id per the spec; we pass the network id as given.
- The `review-checks` reply shape is open in the spec; we parse the v1 keys plus `effectiveStatus`.
- LinkedIn lead-form questions are sent as `{kind:"text", name, question}`; the "engagement" audience sends only `retentionDays`; the Facebook Page is the default row of `GET /v2/accounts/{id}/destinations`.
- Does a product state `product-operations` job that fails for some products return `failed:[{productId, reason}]` with a succeeded job? We read both a failed job and a partial result.
- Timeline: the v2 op takes a Zernio ad account id, so we read the whole connection by day and keep rows whose `platformAdAccountId` matches.

## Follow-ups
- Wave 3: `zernio-run/*` and `spec.ts` still name v1 operation strings.
- The campaign tree reads page N by following N cursors, so a full 20-page read costs about 210 calls (P(P+1)/2). A cursor-passing or single-walk reader would cut it; the callers are in `apps/app/src/tools/ads.ts`.
- Old daily rows with no ad account are kept in an ad account's timeline (dropping them would under-report a single account); a connection with two ad accounts and such rows could count one day twice.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1800132302&installation_model_id=444514&pr_number=797&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F797&variant=show_it_working&signature=b6d7708c5ba9ba1f4e67623e53002de31e2034d8a1f97719f2b0af6b85579344"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/797?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->


<!-- engineering-memory:change-description:end -->
