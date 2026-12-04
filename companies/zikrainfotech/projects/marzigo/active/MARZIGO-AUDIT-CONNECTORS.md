<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "MARZIGO-AUDIT-CONNECTORS",
  "title": "Connector audit fixes: all connectors except Z360 and Plunk",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/connector-audit",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/connector-fixes",
  "claimId": "0458d5c2-501a-42d5-870c-86bcfb1ecc74",
  "startedAt": "2026-12-04T17:50:40.8840059+05:00",
  "updatedAt": "2026-12-04T18:48:16.7214419+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "New 2026-12-04 audit findings still open after THECMO-187 PRs 594 to 617 merged; no live PR touches them",
  "changeRequest": {
    "provider": "github",
    "id": "620",
    "url": "https://github.com/marzigo/marzigo/pull/620",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "fix/connector-audit",
    "title": "Connector audit fixes: Zernio, vendors and platform tools",
    "updatedAt": "2026-12-04T13:47:43Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# MARZIGO-AUDIT-CONNECTORS: Connector audit fixes: all connectors except Z360 and Plunk

## Summary
<!-- engineering-memory:summary:start -->
Not recorded yet.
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
- Targeted vitest per area, typecheck catalog/core/adapters/testing/app, contracts no drift, compat clean; no full check or e2e
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-04T17:50:40.8840059+05:00 — Task claimed.
- 2026-12-04T18:01:55.7680350+05:00 — Tier 1 done: social.reply suppression key, ads.create/boost active-state note, store stock pinned in approval
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Fixes the tool-call breaks and catalog mismatches from the 2026-12-04 connector audit, for every connector except Z360 and Plunk (another PR). No new capabilities: where the honest fix was a new feature, the promise is now honest and the feature is listed under Follow-ups. Decisions D946 to D962.

## What changed
**Consent and money**
- `social.reply` checks the suppression list (D125), so a deleted contact's opt-out still blocks a DM.
- `ads.create` and `ads.boost` no longer say "paused" after a failed corrective pause: they say it may be spending and point to `ads_pause`.
- `store.products_update` pins the resolved variant and location in the approval. No yes is asked when the stock cannot be read.

**Wrong data shown as right**
- Zernio: `social.analytics` scope and YouTube dates; inbox and review reads say which accounts failed or were cut short; interrupted 2xx bodies are errors; Facebook review replies are no longer promised as replace or undo; the default DM read never asks for the X account; ad-account picker matches each advertiser to its split connection and fails honestly on a partial save (25-id cap); X Ads and TikTok send their posting account.
- Vendors: `ads.forecast` keeps the campaign total row; `seo.local_grid` stops matching another branch; Anthropic search error inside a 200 is not charged; Pexels malformed success not cached, retries counted; `research.store_products` marks partial summaries; Graph `inbox.list` paging; TikTok ad keyword and status; localized Yelp and Tripadvisor hosts; in-flight video capacity; untimed transcripts refused.
- Platform: `github.run` uncertain writes are `status_unknown`; `site.write` no longer keeps a draft without a PR; `site.status` shows a failed production build and the saved screenshot; Plane unreadable 201 is not retried; `web.read` malformed reply is an error; `web.pdf` honors `paper`.

**Permission gate (D961, D962)**
- A key without write or spend can run `apps.run` read actions, `email.plunk_call` GETs and the free YouTube, inbox and calendar reads. Writes and paid calls are still refused before anything runs. The call is judged from the server-pinned arguments.

**Catalog and contracts**
- `zernio.run` pointers, `ads.audiences` (drops `remove_people`), `ads.boost` (drops `interests`), `ads.catalog`, `local.profile`, `research.*`, Slack, Drive, calendar, Bing, rate-card notes and error lists now match the handlers. `pnpm contracts` has no drift. The two removed fields are in the compat allowances (the handlers always refused them).

## How to test
`pnpm test --filter @cmo/catalog`, `pnpm contracts`, `node scripts/contract-compat.ts`, and the new tests named D946 to D962 in `apps/app/test`, `packages/core/test`, `packages/adapters/test`. Each fix has a test; the tier 1 tests were shown to fail before the fix.

## Follow-ups (not built)
- Edit a scheduled post; remove people from an ad audience; boost interests; Zernio shared negative-keyword lists.
- Slack `post_at` scheduling and binary file upload on the managed route.
- Cloudflare Web Analytics in `analytics.site_traffic`; `web.search` freshness filter; `web.pdf` schema-level source check.
- Plane reconcile by report id; idempotent Library save for concurrent `ads.forecast` reads; `extra-rates.ts` hold row for business profile posts.
- Bing submit through the Composio connection; Docs, Sheets and Slides rows to `coming_soon`.
- `zernio.run`, `github.run` and `cloudflare.run` GETs still need write scope (same gate bug, left out to keep other tools identical).
- Account-scoped dashboard totals need a Zernio filter. Paging across several DM accounts when X is connected.
- `plan/product/rate-card.csv` still says 1,024 tokens for the Claude visibility row (plan is read-only here).
- ScrapeCreators YouTube handle pattern is still ASCII-only.

## Spec questions
- Should the Reddit text on `research.conversations` be reverted once Zernio restores organic Reddit?
- Plan contracts (`plan/architecture/tool-contracts`) differ from the new descriptions and fields; allowances are in `packages/catalog/test/contracts.test.ts`.

## Checks run
Targeted Vitest per touched file and area (app, core, adapters, catalog, contracts packages), typecheck for catalog, core, adapters, testing and apps/app (src and test), Biome on edited files, contracts and compat. Not run: full `pnpm check`, build, e2e, apps/jobs typecheck (generated worker types missing in this worktree).

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1798984063&installation_model_id=444514&pr_number=620&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F620&variant=prove_it_works&signature=14150bda1842f64766a721ba39b512207a3154989079a894605fa39d372a9d51"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/620?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
