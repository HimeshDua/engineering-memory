<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "PR817-LONG-TERM",
  "title": "PR 817 long-term fixes: D1 checkout record, shared after-credit sends",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/pr-817-long-term",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/pr817-long-term",
  "claimId": "42f01fc0-6add-423b-b307-b6fac513d179",
  "startedAt": "2026-12-21T19:55:03.5903386+05:00",
  "updatedAt": "2026-12-21T15:37:13Z",
  "completedAt": "2026-12-21T15:37:13Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Long-term fixes on top of PR 817 head 3c57fa0 (Sami's agent pushed short-term fixes); Himesh leads; stacked on feat/meta-pixel-capi",
  "changeRequest": {
    "provider": "github",
    "id": "826",
    "url": "https://github.com/marzigo/marzigo/pull/826",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/pr-817-long-term",
    "title": "PR 817 fixes: ad checkout records in D1, one after-credit step, no Meta fallback",
    "updatedAt": "2026-12-21T15:37:17Z",
    "mergedAt": "2026-12-21T15:37:13Z",
    "closedAt": "2026-12-21T15:37:14Z"
  }
}
engineering-memory:metadata:end -->

# PR817-LONG-TERM: PR 817 long-term fixes: D1 checkout record, shared after-credit sends

## Summary
<!-- engineering-memory:summary:start -->
Meta and GA4 ad purchase tracking for Marzigo's own ads now reads checkout records from D1 at once, sends Meta nothing it cannot place, also counts staff-reprocessed top-ups, and stays off in production until the release checklist is done.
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
- core vitest ad-checkout and webhook: 15 pass,app vitest meta-conversions, ga4-conversions, admin queue-webhooks, billing: 105 pass,db vitest schema 61 pass, marzigo-move 15 pass,tsc app src and test, jobs, core, db pass; biome on changed files pass; docs check pass,Opus high reviewer: no P1 or P2; one P3 (privacy text describes Meta while ids empty) handled as a release gate note
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-21T19:55:03.5903386+05:00 — Task claimed.
- 2026-12-21T19:55:07.9491404+05:00 — Unplanned: not tied to a project goal
- 2026-12-21T20:09:32.0658729+05:00 — Local commit 6d558461c on fix/pr-817-long-term, stacked on feat/meta-pixel-capi 3c57fa002; not pushed, waiting on Himesh
- 2026-12-21T20:37:36.8590610+05:00 — PR 826 merged into feat/meta-pixel-capi as 58bf0b785 after every check passed (check job, Preview, MCP Inspector, e2e); PR 817 head is now 58bf0b785, draft, check job rerunning
- 2026-12-21T15:37:13Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Stacked on #817 (base `feat/meta-pixel-capi`). Fixes the review items that were still open after the 14:25 commits, for the long term.

## What changed

1. **Checkout records move from KV to D1.** A web app top-up's ad tracking details now live in a new core table, `ad_checkout` (migration 0103). The Stripe webhook reads them at once from any location; KV could take a minute, so a quick payment lost its record. A row past its expiry is never read, and cmo-jobs deletes expired rows each minute.
2. **No Meta Purchase without a checkout record.** An auto top-up, an emailed confirm link or an expired record sends Meta nothing, since nothing places that buyer outside the EEA, the UK or Switzerland. GA4 already worked this way. The old `system_generated` fallback with the owner's hashes is removed.
3. **One after-credit step.** The OpenAI, Meta and GA4 sends live in `sendCreditedConversions` (`apps/app/src/billing/credited-conversions.ts`). The Stripe webhook and staff's reprocess of an archived Stripe event both call it, so a reprocessed top-up counts too.
4. **Meta pixel ids stay empty in production** (`apps/app/wrangler.jsonc` `META_PIXEL_ID`, `release.yml` `PUBLIC_META_PIXEL_ID`) until the "Before release" list in #817 is done. One commit then sets both.
5. D1321, a progress note, and privacy text that matches the code.

## How to test

```bash
cd packages/core && npx vitest run test/billing/ad-checkout.test.ts test/billing/webhook.test.ts
```

```bash
cd apps/app && npx vitest run test/account/meta-conversions.test.ts test/account/ga4-conversions.test.ts test/admin/queue-webhooks.test.ts test/billing
```

```bash
cd packages/db && npx vitest run test/schema.test.ts test/marzigo-move.test.ts
```

Locally: 15, 105 and 76 tests pass. Typecheck passes in app (source and tests), jobs, core and db. Biome and the docs check pass.

## Follow-ups

- Set both Meta pixel ids in one commit once Automatic Advanced Matching is checked and the privacy text is reviewed. Do not tag a release while the privacy page describes Meta and both ids are empty.
- The `PUBLIC_META_PIXEL_ID` repository variable is still set. `release.yml` no longer reads it, so it is harmless.

## Spec questions

- Auto top-ups no longer reach Meta. Stripe still records every payment, and they carry no ad click, so Meta could barely attribute them. Confirm this trade-off.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/826?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
