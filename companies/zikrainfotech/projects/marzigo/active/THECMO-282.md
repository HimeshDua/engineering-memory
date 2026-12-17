<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-282",
  "title": "Zernio: park unpaid accounts, unpark on top-up (API v2)",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-282-zernio-parking",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/landing-medspa/.tmp/wt-zernio-parking",
  "claimId": "c4cc25e6-a445-4991-af0d-2d2b01927624",
  "startedAt": "2026-12-17T16:12:55.7233025+05:00",
  "updatedAt": "2026-12-17T16:52:55.9915317+05:00",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "THECMO-205 is a no-PR research branch on Zernio spend, THECMO-231 a media key alert, THECMO-273 the setup flow; none parks accounts or touches the unpaid removal",
  "changeRequest": {
    "provider": "github",
    "id": "780",
    "url": "https://github.com/marzigo/marzigo/pull/780",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "feat/thecmo-282-zernio-parking",
    "title": "THECMO-282: Zernio parking, park unpaid accounts and unpark on top-up",
    "updatedAt": "2026-12-17T11:52:22Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-282: Zernio: park unpaid accounts, unpark on top-up (API v2)

## Summary
<!-- engineering-memory:summary:start -->
When a business runs out of credits, its social accounts can now stay connected for up to 90 days and work again after a top-up with no new sign-in, and Zernio stops billing Marzigo for them meanwhile.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Zernio bills Marzigo for every connected account, including accounts whose business stopped paying; after 14 unpaid days Marzigo removed them, so owners had to sign in to each platform again.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1205: reconcile step after the hourly charge parks paused Zernio accounts (30 days old, never capability ads) and unparks active ones; refused parks keep the reason and wait a day.,Owner call 2026-12-17: a parked account stays paused for 90 unpaid days (14 if not parked), so a top-up brings it back; only the state rule in the charge changed, no amount.,Scheduled posts move to drafts at Zernio before a park (PATCH can itself be refused once parked); Marzigo rows close with a note.,A call refused as account_parked unparks the account only if its business pays now, then resends once with key suffix :unparked; removal of a parked account unparks first.,Removal stays on v1 DELETE; nightly 04:49 UTC check logs drift between Zernio parked list and Marzigo rows.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. Removal of a parked account unparks first inside disconnectAccount (owner remove, unpaid removal, unheld cleanup).,2. One GET /v2/usage gates each run (usage-based, room above 100); a team-wide refusal ends the run, so posts are not drafted for refused parks.,3. Drafted posts rows close in a finally, even when a later move fails.,4. Parked-call hook counts not_parked as success; fresh unpark key when the row is not marked parked.,5. 30-day wait after an unpark or reparked_too_soon; nightly check makes rows follow Zernio; account sync never revokes a parked row.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/adapters/zernio (parking.ts, client.ts onParked retry, account_parked owner message),packages/core/src/social/parking.ts, billing/account-day.ts and rules.ts (90-day parked rule), notify (unpaid days in the disconnected email),apps/jobs (zernio_parking step, parked check), apps/app/src/zernio/deps.ts (hook),packages/db migration 0098 (zernio_parked_at, park_skip_reason, park_checked_at), packages/testing Zernio fake
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- 2026-12-17 all exit 0: biome on changed files; @cmo/adapters typecheck + 1762 tests; @cmo/core typecheck + 4197 tests; cmo-jobs typecheck + 402 tests; @cmo/db typecheck + 140 tests; @cmo/testing typecheck; cmo-app tsc.,Independent Opus high review: P1 and three P2s fixed and retested; multi-account drafting kept (owner decision); unparkPaidAccounts org scoping and the paused email 14-day text left as follow-ups.,Not run: e2e, MCP Inspector, live Zernio (staging has under 100 accounts, so every park is refused there).
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-17T16:12:55.7233025+05:00 — Task claimed.
- 2026-12-17T16:12:56.4712177+05:00 — Serves goal G4: Move every Zernio call from API v1 to v2
- 2026-12-17T16:32:06.0065655+05:00 — Built and committed locally (b2becec84); targeted tests pass: adapters parking 14, core parking 19, account-day 30, jobs zernio 14, db schema 69; per-package checks and an Opus review running.
- 2026-12-17T16:50:51.0525157+05:00 — Review fixes committed locally (7d4b35072); all package checks green; waiting for Himesh yes before push and draft PR.
- 2026-12-17T16:52:55.9915317+05:00 — Draft PR 780 opened (head 7d4b350); waiting for the draft check job before marking it ready.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

When a business runs out of credits, Zernio stops billing Marzigo for its social accounts, and the accounts stay connected.

- **Park after the charge.** Right after the hourly account charge, a new step parks each paused Zernio account at Zernio (API v2). It unparks each account the charge made active again.
- **Who is never parked.** Ad accounts and conversion destinations (capability `ads`). Accounts under 30 days old.
- **Posts first.** Before a park, the account's scheduled posts go back to drafts at Zernio. Their rows in Marzigo close with a note: "Moved back to drafts because this business ran out of credits. Add credits, then schedule it again."
- **Usage gate.** One free `GET /v2/usage` per run checks the plan is usage-based and counts the room above Zernio's 100-account floor. When Zernio would refuse every park, no posts move.
- **Refusals.** A refused park keeps Zernio's reason and waits a day. After an unpark, or `reparked_too_soon`, it waits 30 days.
- **90 days when parked.** A parked account stays paused for 90 unpaid days, not 14. Credits added in that time turn it back on with no new sign-in. Only the state rule in the charge changed, no amount. A race test covers it.
- **Parked calls.** A call Zernio refuses as `account_parked` unparks the account when its business pays now, then goes once more. Otherwise the owner reads: "This account is paused because your credits ran out. Add credits to turn it back on. Nothing was changed."
- **Removal.** Every removal Zernio refuses as parked unparks the account first. The owner's account sync never marks a parked account removed.
- **Nightly check.** At 04:49 UTC, Zernio's parked list is compared with Marzigo's. A difference is logged, and the rows follow Zernio.
- **Email.** The disconnected email names the real unpaid days: 14, or 90 when parked.
- **Migration 0098.** Adds `zernio_parked_at`, `park_skip_reason` and `park_checked_at` to `connection`. Expand only.

Decision D1205. Task THECMO-282.

## How to test

- `pnpm --filter @cmo/adapters test`, `pnpm --filter @cmo/core test`, `pnpm --filter cmo-jobs test`, `pnpm --filter @cmo/db test`.
- New tests: `packages/adapters/test/zernio-parking.test.ts`, `packages/core/test/zernio-parking.test.ts`, the D1205 block in `packages/core/test/billing/account-day.test.ts`, the parking block in `apps/jobs/test/zernio.test.ts`, and the column test in `packages/db/test/schema.test.ts`.
- Staging cannot prove parking: it has fewer than 100 accounts, so the usage gate stops every park there.

## After release (production only)

- `GET /v2/accounts?status=parked` matches the rows with `zernio_parked_at`.
- `GET /v2/usage/spend?groupBy=account` shows less `accounts` spend within one billing period.
- Check the Zernio Billing page shows a usage-based plan. If it does not, every run logs `held: owner_not_eligible` and parks nothing.

## Follow-ups

- The paused email still says "After 14 unpaid days, the account is disconnected." A parked account lasts 90 days. At pause time Marzigo does not yet know if Zernio will park it.
- `unparkPaidAccounts` finds rows by Zernio account id without `org_id`. It only unparks accounts whose business pays now, so it cannot turn on an unpaid account. Passing the org into `zernioFor` would scope it.
- `accountFetch` and `posting-reads.ts` call Zernio without `send`, so a parked refusal there gets no retry.
- Removal still uses v1 `DELETE /v1/accounts/{id}`. The accounts v2 move is a separate task (January 2027).
- The owner park button and AI tool go on a second card.
- A post aimed at several accounts goes back to draft as a whole when one of them is parked.

## Spec questions

- `plan/architecture/billing.md` still says an account costs $0.20 a day. The code and rate card use $0.0667 a day.

## Plan updates

None. No price changed.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1800100342&installation_model_id=444514&pr_number=780&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F780&variant=prove_it_works&signature=5bfc4841288503a7f3e6096be94a8bf86727f22c154932ba60889eabef0968a7"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/780?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
