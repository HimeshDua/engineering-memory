<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "SEO-BACKLINK-LABELS",
  "title": "Label backlink numbers clearly and show the links behind them",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "seo/backlink-labels",
  "worktree": "/home/hems/projects/marzigo/.worktrees/seo-backlink-labels",
  "claimId": "2082e566-f5d4-46b1-b5bc-7267428a5177",
  "startedAt": "2026-12-11T20:09:38.8508437+05:00",
  "updatedAt": "2026-12-11T15:59:43Z",
  "completedAt": "2026-12-11T15:59:43Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "PR 537 is website edits and touches none of the backlink adapter, seo tool, catalog or skills files; historical SHARE-SANDBOX-LINKS is unrelated",
  "changeRequest": {
    "provider": "github",
    "id": "706",
    "url": "https://github.com/marzigo/marzigo/pull/706",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "seo/backlink-labels",
    "title": "Label backlink numbers clearly and show the links behind them",
    "updatedAt": "2026-12-11T15:59:43Z",
    "mergedAt": "2026-12-11T15:59:43Z",
    "closedAt": "2026-12-11T15:59:43Z"
  }
}
engineering-memory:metadata:end -->

# SEO-BACKLINK-LABELS: Label backlink numbers clearly and show the links behind them

## Summary
<!-- engineering-memory:summary:start -->
SEO users see every backlink number with a clear label, scale and source, and can page and filter the links behind each score.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
SEO team compared Marzigo with Moz on feelgoodtx.com (rank 0 vs DA 8, spam 54 vs --); unlabelled scores, hidden links and no metric definitions led Claude to claim our rank equals Moz DA.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Pages stay at 100 rows with one charge each: one unit caps the charge at 27,600 micro-USD (call.ts:1282), a 1,000-row page costs 60,000.,No Bulk Ranks: own rank comes from domain_from_rank on each link.,Keep all existing output fields; only add. Overview is a section in marzigo-seo-baseline. D1071 reserved.,Astra gpt-6.2-astra medium plan review found real issues (billing cap, field compatibility); plan revised before build.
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
- Adapter dataforseo 62/62, app dataforseo 115/115, catalog 1904/1904, pnpm contracts no drift, tsc app+adapters+catalog, biome touched files, offline skills eval 153/153 routing 66/66.,Not run: full pnpm check, MCP Inspector on Preview, live skills eval, live DataForSEO calls.,Codex gpt-6.2-sol medium review: round 1 found 7 real issues (next routing, lost filter status, UTC day filters, null values, labels); round 2 on the fix commit found 5 (empty next, loose token schema, anchor cap, test masking, 5-digit year). All fixed.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-11T20:09:38.8508437+05:00 — Task claimed.
- 2026-12-11T20:42:02.3518118+05:00 — Draft PR 706 pushed at a1ca3a0f3; waiting for owner review before ready.
- 2026-12-11T20:59:13.9172737+05:00 — Check job green on a1ca3a0f3; main merged with log-only resolution (D1071 beside D1072) and merged without a second run per owner rule. Preview, e2e and MCP Inspector did not run before merge.
- 2026-12-11T15:59:43Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

SEO users compared Marzigo with Moz on a client site (authority 0 vs DA 8, spam 54 vs "--") and stopped trusting the data. Our numbers were mostly right, but they had no labels and the links behind them were hidden. The AI then claimed our rank "measures link strength the same way as Moz DA".

`seo_backlinks` now explains every number and shows the links behind it:

- **Labels on every number.** Each mode returns a `metrics` block (label, what it rates, scale, source, `not_comparable_to`) and `as_of`. The AI no longer has to guess what a number means.
- **Two spam scores, kept apart.** `spam_score` (the pages linking in) and the new `site_spam_score` (the site's own pages), each with DataForSEO's band: low 0-30, medium 31-60, high 61-100.
- **`authority_100`.** Worked out from `totals.rank` with DataForSEO's documented curve, `sin(rank / 636.62) x 100`. There is no extra vendor call, and `totals.rank` stays 0 to 1000.
- **Per link:** `rank_passed` and `spam_score` are added.
- **Backlinks mode** takes these new inputs:
  - `scope`: `per_site` (the default, today's behaviour) or `all`.
  - Up to 8 `filters`: follow, spam score, lost, first seen, anchor.
  - An opaque `next` token for paging. Past offset 20,000 it switches to `search_after_token`.
- **Missing data stays missing.** A missing value comes back as `null` and is never shown as 0.
- **Domain overview.** A new section in `marzigo-seo-baseline` sets how an overview reads: each number with its label and source, the links as labelled samples, and a plain answer to "is this the same as Moz DA?" (no).
- **Skill fix.** `marzigo-link-building` now converts 30 out of 100 to about 194 on the 0 to 1000 scale, not 300.

Every existing output field keeps its name and value. Pages stay at 100 rows and one charge, so the rate card and billing do not change. See D1071.

## How to test

- `pnpm test --filter @cmo/app -- dataforseo` covers: null, missing and measured-0 spam scores; `authority_100` at 0, 300 and 1000; paging and `next`; 9 filters refused; one charge per page.
- `packages/adapters` dataforseo tests cover filter translation and the `search_after_token` switch.
- `pnpm contracts` shows no drift.
- `pnpm skills:eval -- "seo and ai search" marzigo-link-building --offline` passes, with routing at 100%.
- **Preview:** use MCP Inspector to call `seo_backlinks` in modes summary and backlinks, and check the new fields.

## Checks run locally

- Adapter tests: 62/62 pass.
- App dataforseo tests: 115/115 pass.
- Catalog tests: 1904/1904 pass.
- Skills package tests: 74/74 pass.
- `pnpm contracts`: no drift.
- `tsc` passes for app, adapters and catalog.
- Biome passes on the touched files.
- Skills eval: 153/153, routing 66/66.
- One independent review by Codex (gpt-6.2-sol, medium) found 7 issues. All 7 are fixed in 5844d6ba6:
  - Strict page token checks.
  - `next` alone continues in backlinks mode with the same page size.
  - The lost filter now finds lost links.
  - Whole UTC days for `first_seen`.
  - `null` for missing values.
  - Each mode has its own labels.
  - The overview offers a next page only when one exists.
- A second Codex review of that fix commit found 5 more issues. All 5 are fixed in a1ca3a0f3:
  - An empty `next` is refused.
  - The token is checked with a strict schema.
  - Anchor text is capped at 300 characters.
  - The tampered-token tests now vary one field at a time.
  - Dates past year 9999 are refused.
  - Cursor pages repeat every parameter, as DataForSEO's docs require: "all other parameters should be identical to the previous request".
- The page token is not signed. It holds only public query settings and grants nothing a caller cannot request directly, and every page is still charged (recorded in D1071).
- Not run locally: full `pnpm check`, MCP Inspector, the live skills eval.

## Screenshots

None. No screen changed.

## Follow-ups

- Spam flags per link, spam campaign grouping, keep/watch/disavow lists and spike alerts. These need a list the SEO team checks by hand first.
- Moz shows 730 linking domains and we show 98. Test whether Moz also counts lost links.
- `first_seen` filters use the documented date format but have not been tried against the live API.

## Spec questions

None.

<!-- engineering-memory:change-description:end -->
