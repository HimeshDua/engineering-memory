<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-215-ANALYTICS",
  "title": "Zernio v2: analytics, Google data, Business Profile, CRM, calendar, research",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/zernio-v2-d-analytics",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/zernio-v2-analytics-a11a0e",
  "claimId": "db3c789e-5032-4080-972f-7e00c68f00e5",
  "startedAt": "2026-12-18T00:17:35.6373920+05:00",
  "updatedAt": "2026-12-18T13:47:29.0347934+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Sibling group of THECMO-215 (wave 2): analytics, Google data, Business Profile, CRM, calendar, research; other groups own different adapter files",
  "changeRequest": {
    "provider": "github",
    "id": "795",
    "url": "https://github.com/marzigo/marzigo/pull/795",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "feat/zernio-v2-d-analytics",
    "title": "THECMO-215 (7): Zernio v2 analytics, Google data, CRM, calendar and research",
    "updatedAt": "2026-12-17T21:52:57Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-215-ANALYTICS: Zernio v2: analytics, Google data, Business Profile, CRM, calendar, research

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
- None performed yet.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-18T00:17:35.6373920+05:00 — Task claimed.
- 2026-12-18T00:17:36.3876817+05:00 — Serves goal G4: Move every Zernio call from API v1 to v2
- 2026-12-18T00:17:43.4656893+05:00 — Task rebound: Session worktree replaces the planned path that was never created
- 2026-12-18T13:47:29.0347934+05:00 — Work sits under ProjectOS ticket THECMO-291 Complete Migration of Zernio from v1 to v2 (PR titles keep THECMO-215),Merged main after PR 796 into the branch (head dfd978dec); PR 795 check job passed on b72c4fb96,The parent marks PR 795 ready once its check job passes and merges it when fully green (Himesh approved); PR 799 updates the Business Profile fake after PR 795 merges
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

Seven groups of Zernio calls move from API v1 to v2, so they keep working after 2027-03-07. Tool names, inputs and outputs stay the same, except Reddit (below).

| Area | v2 calls | Notes |
|---|---|---|
| Analytics (`analytics.ts`) | `/v2/metrics/posts`, `/accounts`, `/insights`, `/inbox`, `/accounts/{id}/stories`, external-posts sync | Dashboard is 5 reads. Best time, content decay and posting frequency are rebuilt from grouped reads (D1260) |
| Google data (`google-data.ts`) | `/v2/metrics/platform-queries/google-analytics`, `google-search-console` (+ `sitemaps`, `url-inspections`) | Offset and start row kept by reading the window from the start and slicing (D1264). Unused pending-pick functions deleted |
| Business Profile (`business-profile.ts`) | `/v2/accounts/{id}/destinations`, `.../locations/{l}/*`, `/v2/metrics/insights` | The owner's picked location is in every path (D264, D1261) |
| CRM (`crm.ts`) | `/v2/crms/{id}/contacts`, `deals`, `owners`, `.../activities`, `/v2/accounts/{id}/settings` | Stable Idempotency-Key from a hash of the call (D1262) |
| Calendar (`calendar.ts`) | `/v2/calendars`, `/v2/calendars/events` | Same |
| Posting reads (`posting-reads.ts`) | `/v2/accounts` (Pinterest default board) | Cursor paging, 100 per page, 10 pages |
| Research (`research.ts`) | `/v2/ad-library`, `/v2/accounts/{id}/sounds` | Reddit removed (D1263) |

Decisions D1260 to D1264 are in `docs/decisions.md`. Fakes are rebuilt from the v2 spec's examples.

## What the AI and owners lose (Reddit)

- Zernio API v2 has no Reddit search or comments call, and v1 already answers 503 for them (owner answer 2026-12-15).
- `research_conversations` stays listed. It answers `not_built` for source `reddit` and for source `x`, with a hint to use the AI app's own web search. It makes no request and charges nothing.
- Owners lose nothing they could use today: Reddit search already failed, and a Reddit account cannot be connected any more (D832).
- The tool no longer needs a connected Zernio account to give that answer, so it is out of the Zernio readiness list (`apps/app/src/zernio/deps.ts`).
- `pnpm contracts` diff: only the description of `research.conversations` and its `source` field changed. No input or output field changed.

## How to test

```bash
pnpm contracts
cd packages/adapters && npx vitest run test/zernio-inbox.test.ts test/zernio-analytics.test.ts test/zernio-business-profile.test.ts test/zernio-crm.test.ts test/zernio-accounts.test.ts test/zernio-commerce.test.ts test/posting-reads-d817.test.ts test/zernio-errors-d921.test.ts
cd apps/app && npx vitest run test/tools/social-inbox.test.ts test/tools/crm.test.ts test/tools/calendar-accounts.test.ts test/tools/business-profile.test.ts test/tools/store.test.ts test/tools/watch.test.ts test/google/account-route.test.ts
```

New tests pin: v2 errors map to the right `AdapterError`; cursor paging stops at the pages asked for; received attribution stops at 92 days; the inbox window stops at 90; a lost reply to the external sync is never resent; the Business Profile `locationId` comes from the stored pick; a write with a lost reply is `status_unknown`; Reddit answers `not_built` with no request.

## Live checks only Himesh can run (needs the Zernio key)

1. `GET /v2/metrics/posts`, `/accounts`, `/insights` and `/inbox` for one staging profile, once with `accountId` and `profileId` together (the adapter sends both for a single account; the spec says to send one scope, and names no conflict error): confirm it answers 200 and the numbers match what `social_analytics` showed on v1 for the same dates.
2. Google Business: one `GET /v2/metrics/insights` read for a picked location (daily performance, and `groupBy=keyword`). The spec does not name the metric keys, so the row shapes are a guess (see questions).
3. One GA4 report and one Search Console query (standard, then page 2 by offset / start row) on a staging data account.
4. `GET /v2/accounts/<a stored id>` answers 200 (plan live check), including for a login with several ad accounts.
5. One CRM note and one calendar event: send the same call twice and confirm the second replays the first (same Idempotency-Key).

## Spec questions

- Metric keys in `/v2/metrics/insights` rows are not in the spec for: Google Business (`CALL_CLICKS` and the rest), keywords, demographics, retention, online followers and Instagram stories. The adapter reads a row's first number, and the fake uses the same guess.
- `postAge` bucket names (`0-6h`, `6-12h`, `12-24h`, `1-2d`, `2-7d`, `7-30d`, `30d+`) are read from the spec's wording. Confirm on a live read.
- `meta.dataDelay` and `meta.propertyQuota` for GA are optional in the spec. The adapter passes them on when they are present.
- A post row with `postId: null` is read as made outside Marzigo, and its `externalPostId` becomes the id. Confirm that on a live read; the meaning of `isOwner` on those rows is not in the spec.
- Best time merges four 92-day windows by weighting each slot's engagement by its post count. That is right only if `metrics.engagement` in a `dayOfWeek,hour` row is an average per post, not a sum. Confirm on a live read.
- Sound rows (`research_trending_audio`) pass through with v2 field names (`audioId`, `displayArtist`; `commercialMusicId`, `name`), unlike v1's `audio` and `tracks` lists. The output field is a loose object, so no contract changed.
- Business Profile `isVerified` now comes from `metadata.hasVoiceOfMerchant`. It can differ from v1 for a suspended listing. An extra `GET .../verifications` read would give exact parity.

## Follow-ups (not in this PR)

- `packages/core/src/zernio-run/*` (wave 3): the policy and tiles tests still name v1 paths (`/v1/analytics/google*`, `/v1/accounts/{}/gmb-*`, `/v1/reddit/*`). `apps/app/src/apps/routes.ts:618` and `apps/app/test/apps/connections-page.test.ts:348` seed a `zernio_operation` with `/v1/analytics/instagram/account-insights`; the network on those rows comes from words in the path, so wave 3 must map the v2 paths.
- `skills/marzigo-link-building/SKILL.md` still tells the AI to use `research.conversations` for Reddit threads. The tool now says `not_built` and gives a hint. Changing the skill needs a version bump and an index rebuild, so it waits for its own PR.
- This PR edits `packages/core/src/store/research.ts` (the Reddit branch) although the card said to leave `packages/core/src/store/` alone: it was the only caller of the removed function.

## Plan updates

None. No price or rate card change.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1800132296&installation_model_id=444514&pr_number=795&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F795&variant=show_it_working&signature=296b861fd5fdd4f67d55f1dc02a887005a9b9a25b0ba53eb2ce75ed3373b5c05"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/795?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
