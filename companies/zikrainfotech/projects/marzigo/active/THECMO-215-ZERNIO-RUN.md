<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-215-ZERNIO-RUN",
  "title": "Zernio v2 zernio.run, spec loader and spend rules",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/zernio-v2-zernio-run",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/zernio-v2-zernio-run-0ea511",
  "claimId": "7f43986d-925e-4912-a71d-03fa19d9aefb",
  "startedAt": "2026-12-18T01:53:45.4389946+05:00",
  "updatedAt": "2026-12-18T09:31:09Z",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Wave 3 part 1 of THECMO-215: only zernio.run policy, spec loader and catalog job; sibling wave-2 tasks own the adapter files, PR 792 is unrelated date filters",
  "changeRequest": {
    "provider": "github",
    "id": "799",
    "url": "https://github.com/marzigo/marzigo/pull/799",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "feat/zernio-v2-zernio-run",
    "title": "THECMO-215 (8): Zernio v2 zernio.run, spec loader and spend rules",
    "updatedAt": "2026-12-18T09:31:09Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-215-ZERNIO-RUN: Zernio v2 zernio.run, spec loader and spend rules

## Summary
<!-- engineering-memory:summary:start -->
The AI keeps finding and running Zernio actions after v1 ends, now on v2, and every spend change still goes through an approving named tool.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Zernio API v1 ends 2027-03-07; zernio.find and zernio.run read the v1 spec and call v1 paths, and the policy is written for v1 groups.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1265 Ads and Tracking open on v2 with spend routed by body and a default-deny write list,D1266 v2 spec only; hasOperations counts /v2 rows so the retry sync refills after deploy,D1267 v2 group map; ad rules (D937) and one-object reads with no scope are closed,D1268 committed v1 deny map; one exception tracking/destinations,D1269 picks prove {adAccountId} and {locationId}; v2 ownership reads unwrapped
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Spec loader v2 only with /v2 prefix,Policy, tenancy wall, tiles, seed and guard check on v2 groups and paths,connectionId is the ads account scope,Profile lookups and hashtag search kept,Review fixes: metrics jobs is an ads path, team results settings closed, connectionId fills alone; queue ownership read
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- tsc src and test clean in core, adapters, testing, app, jobs,vitest: policy+browser-connect 69, spec 14, app zernio-run+connections 155, jobs catalog 7, all pass,pnpm contracts no drift; biome clean except 3 old warnings,Opus reviewer: no spend leak; 3 findings fixed
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-18T01:53:45.4389946+05:00 — Task claimed.
- 2026-12-18T01:53:46.5232740+05:00 — Serves goal G4: Move every Zernio call from API v1 to v2
- 2026-12-18T01:54:02.7038847+05:00 — Task rebound: Desktop session may edit only its own worktree; planned path was never created
- 2026-12-18T02:33:19.9627201+05:00 — Seven local commits on feat/zernio-v2-zernio-run, not pushed; PR body in side-session notes pr-body-thecmo-215-8.md
- 2026-12-18T13:32:18.3504868+05:00 — Pushed by the parent session after Himesh said yes; draft PR 799 open; merge order 796, 795, 797, then 799
- 2026-12-18T13:47:37.5743305+05:00 — Work sits under ProjectOS ticket THECMO-291 "Complete Migration of Zernio from v1 to v2"; PR titles keep THECMO-215,PR 799 first check job failed on a 5 s timeout in apps/jobs schedule.test.ts (Facebook review poll, not touched by 799; runner setup took 497 s); the parent reran it,PR 799 now has a docs-only conflict with main and merges last, after 795 and 797,Next: merge main into the branch and point the zernio-run fake at the v2 location list route; no code pushed yet
- 2026-12-18T14:31:21.2369466+05:00 — Merged main after 795 and 797 (docs kept both sides); fake answers the v2 destinations location list; checks pass; pushed head 4d307486a
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

`zernio.find` and `zernio.run` move from Zernio API v1 to v2, so they keep working after 2027-03-07. Tool names, inputs and outputs stay the same (`pnpm contracts`: no drift).

| Area | Change |
|---|---|
| Spec loader (`packages/adapters/zernio/spec.ts`) | Reads `https://zernio.com/openapi-v2.json` only. A spec whose first server path is not `/v2` throws. Each relative path is stored as `/v2/...`; any other template, or a second version segment, is refused (D1266) |
| Scope | v2 names the ads connection `connectionId` (v1 took it as `accountId`). In a query or body it is now an account scope Marzigo fills, and a caller's value must be the business's own. Without it, 55 ad account calls v1 offered would be refused (D1269) |
| Policy (`packages/core/src/zernio-run/policy.ts`) | v2 groups (the spec's tags). Every non-`/v2/` template is off limits. Ads and Tracking open with spend routed by body and a default-deny write list (D1265, D1267) |
| Tenancy wall (`service.ts`, `catalog.ts`) | `{adAccountId}` and `{locationId}` are proved by the picks (D260, D261) and filled when one is picked. Ownership reads use the v2 single-object reads. A posting queue is a new object kind, proved under the business's own profile. `hasOperations` counts only `/v2/` rows (D1266, D1269) |
| Drawer tiles (`tiles.ts`), e2e seed (`apps/app/src/apps/routes.ts`) | v2 groups and paths |
| Live guard check (`scripts/zernio-run-guard-check.ts`) | v2 reads, plus optional `--ad-account-a/-b` for the campaign area |

### Spend still needs the owner's yes

- `PATCH` or `PUT` on one campaign, ad set, ad group or ad is refused and routed by its body: status to `ads_launch`, budget or bid (any depth) to `ads_budget`, anything else to `ads_edit`.
- Bulk status changes, resumes and launches go to `ads_launch`. Shared budgets, bid strategies and reserves go to `ads_budget`. New campaigns, ad sets, boosts and copies go to `ads_create` or `ads_boost`.
- Any other Ads write runs only when `ADS_OPEN_WRITES` lists it (creatives, catalogs, uploads, labels, dismissals, a pause, a spend stop). A spend key in its body is still routed. A new Zernio ads write stays closed until reviewed.
- Caps, billing, managed accounts, staged changes (`/v2/ads/changes`) and the team-wide campaign results settings are off limits.
- A metrics report job (`POST /v2/metrics/jobs`) is an ads path, so it may name only a picked ad account.
- Every write zernio.run does send still returns an approval first and goes out once with an Idempotency-Key (unchanged).

### Every v1 refusal still holds

`packages/core/test/fixtures/zernio-v1-deny-map.json` lists each of the 984 v1 operations the v1 policy refused, with its v2 replacements from the spec's `x-replaces-v1`. The policy test checks that v2 refuses every replacement. Two exceptions on purpose (D1268):

- `GET` and `POST /v2/tracking/destinations` merge the WhatsApp dataset destination into the ads conversion destinations v1 offered. A new destination still may not be primary for a goal (D939).
- `GET /v2/accounts/{accountId}/profile-lookups` merges the Instagram business discovery v1 offered (the competitor and trends skills use it) with a LinkedIn page lookup.

## What the AI loses

Of the 339 operations zernio.run offered on v1, 290 have an offered v2 operation. The other 49:


- Ad rules (D937 pause rules): v2 moves them into Automations, which is closed.
- One post, one review or one conversation by its id: v2 takes no account on these reads, so the wall refuses them. The named tools cover them.
- Conversations, Media and Contacts stay closed, as in v1.
- Account settings reads (Stripe, store, Slack, Bluesky and others): v2 reads every app's settings in one call, and some forward sales to the ad networks (D920).
- Ids v2 moved into the path that Marzigo cannot prove yet: Business Profile media, place actions and verifications; Page and business users; campaign and ad set assets; extension asset deletes; marketing activities.
- `GET /v2/ad-accounts/{adAccountId}/keywords`, `/v2/ad-accounts/{adAccountId}` and `/v2/campaigns/{campaignId}/bidding` take no account at all.
- Reddit search and feed, and reach and frequency predictions: no v2 call.
- v2 closes two v1 gaps on purpose: the ad account monthly cap and Zernio-managed ad accounts.

## Deploy order

After the deploy, `hasOperations` is false until the first v2 sync, so `zernio_run` answers "not ready" and the 10-minute retry sync runs. That sync stores the v2 rows and marks every v1 row removed. 1,278 v2 rows against 1,529 v1 rows stays above the shrink floor (0.5).

## How to test

```bash
pnpm contracts
cd packages/adapters && npx vitest run test/zernio-spec.test.ts
cd packages/core && npx vitest run test/zernio-run-policy.test.ts test/tools/browser-connect.test.ts
cd apps/app && npx vitest run test/tools/zernio-run.test.ts test/apps/connections-page.test.ts
cd apps/jobs && npx vitest run test/zernio-catalog.test.ts
```

## Live checks only Himesh can run (needs the Zernio key)

1. Run the guard check in both directions on staging and paste the JSON lines here:
   `node scripts/zernio-run-guard-check.ts --profile-a <A> --account-a <A acct> --profile-b <B> --account-b <B acct> --ads-a <A ads> --ads-b <B ads> --ad-account-a <A act> --ad-account-b <B act> --store-a <A store> --store-b <B store> --gbp-a <A gbp> --gbp-b <B gbp> --inbox-a <A fb> --inbox-b <B fb>`.
   Every `foreign` and `reply` line must say `ok: true`.
2. On staging after the deploy: wait for the retry sync, then `zernio_find` "ad preview" and run `POST /v2/ad-accounts/{adAccountId}/previews` for a picked ad account. Confirm Zernio takes `connectionId` and answers 200.
3. `GET /v2/campaigns/<a staging campaign id>`: confirm the answer has `accountId` and `platformAdAccountId` at the top level, with no wrapper (the ownership read depends on it).

## Review

An independent reviewer (Opus) checked the policy and the tenancy wall diff, including the `connectionId` change. It found no write that raises spend, launches delivery or changes billing or access. It found three issues, all fixed in this PR: a report job could name an unpicked ad account; the team-wide results settings were on the open write list; and an operation with `connectionId` also got the connection written into `accountId`.

## Spec questions

- `GET /v2/posts/{postId}`, `/v2/reviews/{reviewId}` and `/v2/conversations/{conversationId}` take no account or profile. Zernio finds them by id across the whole key. Is that intended?
- `connectionId` is optional on ad account calls ("only needed when several connections reach the ad account"). Marzigo always sends it. Confirm Zernio acts through the named connection and does not fall back to another one.
- v2 `AdDarkPostAnswer` (one answer shape of `GET /v2/ads/{adId}`) carries no account or ad account id, so Marzigo cannot prove its owner and refuses it.

## Follow-ups (not in this PR)

- Ad rules on v2 (Automations) need their own review before they open again.
- Four skills name v1 `zernio.run` operations: `marzigo-ads-review` (`POST /v1/ads/rules`, now closed), `marzigo-competitor-profile` and `marzigo-trends` (`/instagram/business-discovery` is now `GET /v2/accounts/{accountId}/profile-lookups`; `/instagram/hashtag-search` is now `GET /v2/accounts/{accountId}/hashtags/{hashtag}`), and `marzigo-offers` (now `/v2/stores/{accountId}/discounts...`). After this ships, the v1 names are refused with "Search again with zernio_find". They need a version bump and an index rebuild in their own PR.
- Treat `{adAccountId}` alone as a scope for the three ad account calls that take no `connectionId`, if Zernio confirms it resolves the ad account through the business's own connection.
- Knock-on with THECMO-215 (7): `apps/app/src/tools/zernio-run.ts` calls `listLocations` (`packages/adapters/zernio/business-profile.ts`), which still reads v1 `gmb-locations` here. The fake in `packages/testing/src/handlers/zernio-run.ts` answers that v1 route. When (7) moves the adapter to v2, this fake needs the v2 location list route, or the "automatic pick" review test fails on an unhandled request. Whichever PR merges second fixes it.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1800174688&installation_model_id=444514&pr_number=799&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F799&variant=show_it_working&signature=7b44d6b4c2f099c4ae6eb2cbe3222dc678e51cab93cb82d4ca13e36e1b1262be"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/799?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
