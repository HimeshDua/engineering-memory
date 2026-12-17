<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-284",
  "title": "Zernio v2: ads management and Google negatives fix",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "zernio-v2/ads-manage",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/zernio-v2-ads-manage-28dd69",
  "claimId": "20c85715-df92-4ccf-aa2b-74d79b59ab78",
  "startedAt": "2026-12-17T17:25:39.7251333+05:00",
  "updatedAt": "2026-12-17T20:10:40.5911847+05:00",
  "completedAt": null,
  "fixCount": 4,
  "relatedTaskIds": [],
  "overlapDecision": "Wave 1 ads management only; sibling session owns connect/accounts/files, PR 780 is account parking, THECMO-215-SPLIT merged client/posts/inbox/webhooks",
  "changeRequest": {
    "provider": "github",
    "id": "785",
    "url": "https://github.com/marzigo/marzigo/pull/785",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "zernio-v2/ads-manage",
    "title": "THECMO-284: Zernio v2 ads management and Google negatives fix",
    "updatedAt": "2026-12-17T14:49:46Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-284: Zernio v2: ads management and Google negatives fix

## Summary
<!-- engineering-memory:summary:start -->
Google negative keywords now save on campaigns built in Google Ads, and ads management runs on Zernio v2 ahead of the v1 shutdown on 2027-03-07.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Google negative keywords failed with Zernio 400 invalid keyword value on campaigns built in Google Ads; ads management also had to leave Zernio API v1 before it ends on 2027-03-07.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
changeNegatives read the whole negative list and PUT it back, so old negatives Google no longer accepts made every change fail.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Ad set status reads its own switch (platformStatus); v2 status is derived and reads paused under a paused campaign.,Ad account list reads every account; v2 selected kept as a flag; picker shows all; Marzigo picks decide use (D260).,Running negatives job answers with a note like merged post edits (D1192); no deferred settle job exists yet for free edits: raised to parent.
- Decisions renumbered D1212 to D1214 -> D1216 to D1218 (connect branch took D1210 to D1215); origin/main merged into the branch.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Google negatives_add and negatives_remove send only the changed keywords with PATCH /v2/campaigns/{id}/negative-keywords and an Idempotency-Key (D1216).
2. Ads management calls moved to v2; 10 calls marked for wave 2 (D1217).
3. Ad account list reads every account; picker shows all; Marzigo picks decide use (D1218).
4. Review fixes: PMax asset group by Zernio id, settling ad set not believed paused, pause-all sends all chunks first, partial negatives job unknown, running copy gives no id, staged negatives change never done.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/adapters/zernio/ads-manage.ts, ads.ts, ads-schedule.ts, ads-health.ts
- apps/app/src/tools/ads.ts, apps/app/src/zernio/routes.ts
- packages/testing/src/handlers/zernio.ts and ads tests in adapters, app and jobs
- docs/decisions.md, docs/progress.md, changes/zernio-v2-ads-manage.md
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Local: adapter zernio suite 559 pass, adapter zernio-ads 60, app tools/ads 246, ads-insight 67, watch 32, social/zernio-ad-events 35, jobs zernio and ads 23, core parking and account-day 57; typecheck clean (adapters, core, testing, app, jobs); biome clean; pnpm contracts no drift.
- CI on b1fad256c: Typecheck, lint, test and build pass; Preview pass; MCP Inspector and e2e pending at handoff.
- Reviews: Opus high review (7 findings fixed), Sonnet review on PR 785 (2 low findings fixed).
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-17T17:25:39.7251333+05:00 — Task claimed.
- 2026-12-17T17:25:40.5450632+05:00 — Serves goal G4: Move every Zernio call from API v1 to v2
- 2026-12-17T17:25:50.4101160+05:00 — Task rebound: Desktop session worktree; planned path never created
- 2026-12-17T18:21:15.5671981+05:00 — Ads management, keywords, ad hours, busy periods, recommendations, ad accounts, finance, health and alerts moved to Zernio v2; 9 calls stay v1 pending a scope answer (connect x5, boost, product sets, ad create, chat ad create).,Fakes and tests rebuilt on v2: adapter zernio suite 538 pass, app ads 245, ads-insight 67, watch 32, ad-events 35, jobs ads smoke 2, contracts no drift.,Decisions D1212 (THECMO-284 negatives one change at a time), D1213 (ads on v2), D1214 (ad account list and picker); release note changes/zernio-v2-ads-manage.md.
- 2026-12-17T18:37:53.5772860+05:00 — Parent scope answer: 10 calls stay v1 for wave 2 (ad create, call and message ads, boost, product sets, 5 ads connect calls), each marked // v2: wave 2.,Opus review: 7 findings fixed (PMax asset group Zernio id, settling ad set not believed, brake sends all chunks first, partial negatives job unknown, running copy gives no id, Amazon job list, removal key names keywords) plus recommendation id match.,Checks after fixes: adapter zernio 541 pass, app ads 246 (copy test added), watch 32, typecheck clean, biome clean. Branch zernio-v2/ads-manage head fe1897671, not pushed.
- 2026-12-17T19:27:21.1502800+05:00 — Draft PR 785 opened; merged origin/main again (conflict blocked CI), head 874bbd65b; check job Typecheck, lint, test and build passed in 13m50s. Not ready, not merged.
- 2026-12-17T20:09:00.8361910+05:00 — Sonnet review on PR 785: 2 low findings, both fixed (staged negatives change never read as done; removal with nothing to send says so). Merged origin/main again; head b1fad256c; check job passed.
- 2026-12-17T20:09:58.9055772+05:00 — Handoff: PR 785 ready, head b1fad256c; parent session merges when every check is green (Himesh: merge when green). After merge: reconcile, commit, tell the connect session. Open questions and live staging checks are in the PR body.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed for users

- Google Ads negative keywords now save on every campaign, including campaigns built in Google Ads itself (THECMO-284). Adding or removing one sends only that change; Marzigo no longer reads the whole list and writes it back.
- Ads management runs on Zernio API v2 ahead of the v1 shutdown on 2027-03-07 (THECMO-215): pause, launch, budget, rename, bid, targeting, Performance Max asset groups, the pause-all brake, live status, keywords, ad hours, busy periods, recommendations, ad copies, ad accounts, finance, health and alerts.
- The ad account picker shows every ad account a connection reaches again, so an owner can change the choice.
- Safer answers: a change Zernio has not finished is never reported as done; a copy still being made returns no id instead of the source ad's id; a negatives job that failed part way is reported as unknown.
- Tool contracts are unchanged (`pnpm contracts`: no drift). Decisions D1216 to D1218.

## How to test

Targeted suites (all pass locally):

```bash
cd packages/adapters && npx vitest run test/zernio
cd apps/app && npx vitest run test/tools/ads.test.ts test/tools/ads-insight.test.ts test/tools/watch.test.ts test/social/zernio-ad-events.test.ts
cd apps/jobs && npx vitest run test/zernio.test.ts test/zernio-ads.test.ts test/ads.test.ts
cd packages/core && npx vitest run test/zernio-parking.test.ts test/billing/account-day.test.ts
```

- THECMO-284: `apps/app/test/tools/ads.test.ts`, "adds negative keywords to a campaign whose old negatives Google now refuses (THECMO-284)" and the removal test before it: one v2 `PATCH` with only the changed keywords and an Idempotency-Key, no full-list write.
- Typecheck clean in adapters, core, testing, app and jobs. Biome clean on changed files.

## Calls left on v1 for wave 2 (10 calls on 9 lines)

Each carries a `// v2: wave 2 (<reason>)` comment.

| Call | Where | Reason |
|---|---|---|
| `GET /v1/connect/{platform}/ads` | `packages/adapters/zernio/ads-manage.ts:149` | Ads connections move with the shared connection helper |
| `GET /v1/connect/amazonads` | `ads-manage.ts:196` | Same |
| `POST /v1/connect/openai-ads/credentials` | `ads-manage.ts:220` | Same |
| `POST /v1/connect/tradedesk-ads/partner` | `ads-manage.ts:239` | Same |
| `GET /v1/accounts` | `ads-manage.ts:279` | Same |
| `POST /v1/ads/boost` | `ads-manage.ts:526` | A job: moves with ad create, which builds the job settle and its PAUSED check |
| `POST /v1/ads/catalogs/{id}/product-sets` | `ads-manage.ts:1506` | Moves with the catalog group |
| `POST /v1/ads/create` | `packages/adapters/zernio/ads.ts:123` | Moves with ads-insight, with the job settle and PAUSED check |
| `POST /v1/ads/call`, `POST /v1/ads/messaging` | `ads.ts:145` | Move with ad create |

## Follow-ups

- The shared fake `packages/testing/src/handlers/zernio.ts` and `apps/app/src/zernio/routes.ts` are also changed on the v2 connect branch: expect a merge conflict in the fake there.
- `pnpm check` was not run in full locally; CI runs it.

## Open questions

1. **Later check for running jobs.** Plan rev 4 says a job still running takes callTool's `deferred` path, but no job checks a free edit's job later. A running negatives change or ad copy answers `done: false` with a note, as merged post edits do (D1192). Build that later check in wave 2?
2. **Staff error logging.** Logging Zernio's scrubbed refusal detail for staff was not built, because it may conflict with D258, D921 and D701. Still open.
3. **Shared ad accounts (not confirmed).** v2 answers 400 when a network campaign id matches more than one campaign under our Zernio key. If two businesses connect the same ad account, a single-campaign pause on it fails. It fails closed (nothing is wrongly marked paused), but the brake cannot pause those campaigns.

## Live checks Himesh must run

On staging, with a Google Ads and a Meta test account:

1. On a Google campaign built in Google Ads, add a negative keyword, then remove it. Both succeed and the other negatives stay.
2. Pause and resume a campaign, an ad set and a Performance Max asset group. Each reports paused only when Google or Meta shows it paused.
3. Run pause all on a business with several campaigns. All pause, and the reply comes back in a few seconds.
4. Open the ad account picker for a Google connection. Every reachable account is listed, chosen or not.
5. Set ad hours on a Google campaign and a busy period on a Meta campaign.
6. Copy a Meta ad. The copy is created paused, and the reply gives the copy's id or says it is still being made.
7. Check the end date read on a live Meta ad (the `details` schedule shape is not documented in the spec).

Plan updates: none

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1800107782&installation_model_id=444514&pr_number=785&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F785&variant=show_it_working&signature=5e2ebd74ac2de858f6e27c92821010be95cbffb288fe5be74065e488f2f448ae"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/785?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
