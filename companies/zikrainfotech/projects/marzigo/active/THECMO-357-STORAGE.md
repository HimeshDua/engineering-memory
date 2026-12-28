<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-357-STORAGE",
  "title": "Charge storage from the first GB",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-357-storage-pricing",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-357-storage",
  "claimId": "f8d6bbeb-2f60-4451-96f0-5c2e104e5e9a",
  "startedAt": "2026-12-28T21:45:06.8738499+05:00",
  "updatedAt": "2026-12-28T23:48:19.8175782+05:00",
  "completedAt": null,
  "fixCount": 3,
  "relatedTaskIds": [],
  "overlapDecision": "Only finished historical records match by keyword. Checked by hand on 2026-12-28: no active record and no open pull request changes forms intake, storage billing or the rate card.",
  "changeRequest": {
    "provider": "github",
    "id": "895",
    "url": "https://github.com/marzigo/marzigo/pull/895",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "feat/thecmo-357-storage-pricing",
    "title": "THECMO-357: Charge storage from the first byte",
    "updatedAt": "2026-12-28T18:38:51Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-357-STORAGE: Charge storage from the first GB

## Summary
<!-- engineering-memory:summary:start -->
Every business now pays for storage from the first byte at $0.015 per GB a month, and a business with no credit can still save files up to 5 GB.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Sami asked to remove the free 5 GB and charge at cost. The free number also drove the wallet check, a guard against charging, the vendor cost and the page texts, so changing it alone would have charged nobody or locked out empty wallets.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
One constant, BUSINESS_USAGE_ALLOWANCES library.storage, held two facts: where charging starts and where the 30-day wallet check starts.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1418: allowance 0, wallet check stays at 5 GB as STORAGE_COVER_FROM_BYTES
- D1418: the low balance alert compares whole cents, because a new wallet holds exactly the $5.00 line
- Staff counts of paid work leave out the daily storage charge
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Storage is charged from the first byte
2. A $5.00 wallet gets no false low balance email or auto top-up after a tiny charge
3. The pricing page and the Billing page say the new price
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/core/src/billing/business-usage.ts and storage-day.ts
- packages/core/src/ledger/events.ts
- packages/core/src/admin/team.ts, queues.ts and console.ts
- packages/catalog/rate-card.csv and generated files
- apps/www pricing page and apps/web Billing page
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Typecheck passed for packages/core with its tests, packages/catalog, apps/web, apps/www and the end-to-end tests
- Biome and the docs check passed
- Independent review by a second model found no blocking problem; four wording points fixed
- No tests were run locally, by the owner rule; CI runs them after the push
- Pull request 895: typecheck, lint, tests and build passed in CI on the first run. Preview and end-to-end tests run only when it is marked ready.
- Pull request 895 at 743eb8e78: typecheck, lint, unit tests, build, Preview, MCP Inspector and end-to-end tests all passed in CI on 2026-12-28.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-28T21:45:06.8738499+05:00 — Task claimed.
- 2026-12-28T21:45:07.7101431+05:00 — Unplanned: not tied to a project goal
- 2026-12-28T22:01:06.0417162+05:00 — Committed on the branch, not pushed. Waits for the owner to approve the push and a draft pull request.
- 2026-12-28T22:01:06.7718305+05:00 — Before release: customer email about the price, and a decision on library.import_gb, which pays one month up front.
- 2026-12-28T22:55:22.3867649+05:00 — Himesh approved the draft: rebased on main, pushed, draft pull request 895 opened. CI runs the tests for the first time.
- 2026-12-28T23:48:19.8175782+05:00 — Himesh approved the merge when green. Before the next release: email customers that storage is no longer free, and get the answer from Sami on the up-front month for cloud copies over 100 MB. Before and after screenshots are still owed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

Storage was free up to 5 GB. It now costs $0.015 per GB a month from the first byte, which is what Marzigo pays (D1418, asked by Sami).

- **Who pays what:** a business with 2.5 GB pays about $0.04 a month. The most a business under 5 GB pays is $0.075 a month.
- **Nobody gets locked out:** up to 5 GB, a new file still saves with an empty wallet. Past 5 GB the wallet must hold 30 days of storage, as before (D182).
- **No false alert:** a new wallet holds exactly $5.00 and the low balance line is $5.00. The alert now compares whole cents, so a tiny storage charge sends no email and starts no auto top-up.
- **Staff pages:** counts of paid work leave out the daily storage charge.
- **Words:** the pricing page and the Billing page say the new price. An unpaid storage amount under one cent is not shown.

No migration. Existing businesses pay from the next UTC day after the release.

## How to test

1. Open the pricing page, "Other costs". The card "Leads, emails and storage" gives the price.
2. Open Settings, Billing. The Storage line reads "1.2 GB stored. $0.015 per GB a month, charged each day."
3. On staging, wait for the next UTC day. A business with one small file gets one charge for that day.

Tests cover the daily price at 0 bytes, 1 byte, 100 MB, 1 GB and 5 GB, two racing daily runs, two racing saves at 5 GB with an empty wallet, and the same answer from the check in code and in SQL.

## Before the release

- **Tell customers by email.** The terms promise an email before a change that matters, and they name no storage fee yet.
- **Decide on cloud copies.** A file over 100 MB copied from a cloud drive already pays one month of storage up front (`library.import_gb`). With no free 5 GB, that month is paid twice.

## Follow-ups

- The Team dashboard's "active this week" already counted the daily storage row of every business. This change does not touch it.

## Plan updates

- `plan/product/rate-card.csv` and `plan/product/PRD.md`: storage has no free allowance.
- `plan/architecture/billing.md`: the wallet check starts at 5 GB, charging starts at the first byte.
- `plan/architecture/tool-contracts/library.json` and `plan/design/prototype/catalog.js`: remove "5 GB free".

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1801072483&installation_model_id=444514&pr_number=895&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F895&variant=show_it_working&signature=618d66477ba451de44df0d82a7bcfe5e0dc251764fede230ac99d108ca75aebc"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/895?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
