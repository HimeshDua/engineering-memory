<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "MARZIGO-PERF-API-CHAIN",
  "title": "Speed: shorter server chain per request",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "perf/api-chain",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/perf-api-chain",
  "claimId": "ef088531-2b6e-4983-a178-8114ca4e5605",
  "startedAt": "2026-12-03T14:31:59.0807649+05:00",
  "updatedAt": "2026-12-04T00:48:39.5988232+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Different work: PR 537 is website text edits (D789) and PR 559 is the GitHub install request (D859). Shared only docs/decisions.md, docs/progress.md and keyword matches; this is the performance sprint from the 2026-12-02 audit.",
  "changeRequest": {
    "provider": "github",
    "id": "577",
    "url": "https://github.com/marzigo/marzigo/pull/577",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "perf/api-chain",
    "title": "[1/8] THECMO-190: API answers sooner: role read beside the session, light balance read, Server-Timing",
    "updatedAt": "2026-12-03T19:39:50Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# MARZIGO-PERF-API-CHAIN: Speed: shorter server chain per request

## Summary
<!-- engineering-memory:summary:start -->
API screens answer sooner: session and role reads run together, Connections and Catalog load in one parallel wave, and every response reports Server-Timing.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The 2026-12-02 perf audit found US customers wait on serial steps, uncached reads and motion; this workstream fixes the findings mapped to WS5-api-chain.md in .tmp/perf-audit/impl-plan/assignment.json.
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
- One file at a time: app timing 3/3, membership 7/7, business passed, business-routes 7/7, pages 28/28, catalog 6/6, connections 16/16, checklist 7/7, first-report 17/17; core connections 32/32. tsc src and test pass for app and core; Biome clean.
- High-risk Astra review (180 s): 4 issues. P2 parallel role snapshot can pair a new business with an old role on writes; P2 Previews and local dev have no cron, so usage never reaches Activity after removing GET-time copies; P2 a call-detail miss copies the whole business backlog; P3 origin-refused replies lack Server-Timing. Lead decision: background projection via waitUntil on those GETs in every environment. Fixes sent.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-03T14:31:59.0807649+05:00 — Task claimed.
- 2026-12-03T14:39:54.5325934+05:00 — Plan WS5-api-chain.md written and verified at 58398752 (.tmp/perf-audit/impl-plan/); Opus high implementer started in its worktree; one commit per task, no push.
- 2026-12-03T14:53:04.5746828+05:00 — Part of parent ticket THECMO-190 (Improve the Performance of Marzigo and MCP calls).
- 2026-12-03T16:18:42.4798551+05:00 — Implementation done: 6 commits on perf/api-chain (Server-Timing on /api, GET /api/billing/status, role read beside the session read, Connections and Catalog parallel reads with one switch read, Home checklist first wave, no GET-time usage copies). API-08 left to WS6. High-risk Astra review started.
- 2026-12-03T20:43:57.8046291+05:00 — Astra xhigh review, 2 rounds: timing counts open D1 calls and marks signed-in on session accept; Activity re-reads after 3 s then every minute; one legacy-flag finding declined (permanent code for a one-deploy gap). Decisions now D877-D880. Pushed, ready.
- 2026-12-04T00:42:18.2126299+05:00 — Task resumed.
- 2026-12-04T00:48:39.5988232+05:00 — Stack cascade: merged main; this part's D877 and D878 became D926 and D927 since main took both for video; pushed f001bc92.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
THECMO-190, part 1 of 8 of the speed sprint. The umbrella #576 holds the whole change for review and never merges. The parts merge in order, 1 to 8.

## What changed
- **Role read beside the session read.** `signedInBusiness` (`apps/app/src/auth/business.ts`) starts the membership read at the same time as Better Auth's session read. This saves one D1 round trip on page access, the Connections guard and `/api/businesses`.
  - The early role counts only on GET or HEAD, only for the session and person Better Auth accepted, and only while the active business is unchanged.
  - Writes, staff views and `resolveBusiness` on its own still read the role live.
- **Light balance read.** New `GET /api/billing/status` returns `{ balanceMicroUsd }` from one read. The shell polled the whole overview (about 22 statements) for that one number. Part 5 moves the sidebar to this route. The Wallet page keeps `/api/billing/overview`.
- **Parallel reads.** Home, Connections and Catalog start their independent reads together.
- **Usage copy after the reply.** Activity and Billing GETs copy pending usage with `waitUntil`, one page of up to 100 rows. The reply no longer waits for it. The every-minute job still copies the rest.
- **Activity catches up.** Because the copy lands after the reply, Activity reads its list and totals again about 3 s after it opens, then every minute while the tab is visible.
- **Server-Timing.** Signed-in `/api` replies carry auth, db (time and call count), handler and total. Anonymous callers, 401s and `/api/auth/*` get none.

## How to test
- `pnpm --filter @cmo/app exec vitest run test/timing.test.ts test/auth/membership.test.ts test/auth/business-routes.test.ts test/billing/pages.test.ts test/catalog/catalog.test.ts test/admin/checklist.test.ts`
- `pnpm --filter @cmo/core exec vitest run test/connections.test.ts`
- E2E: `pnpm exec e2e run tests/billing`
- By hand on the Preview: sign in, open the browser's Network tab, and read the Server-Timing of any `/api` request. Signed out, the same request has none.

Decisions D926, D927, D879 and D880 in `docs/decisions.md`. Main took D877 and D878 for video, so this part's first two decisions moved to D926 and D927.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1798897211&installation_model_id=444514&pr_number=577&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F577&variant=run_proof_on_this_pr&signature=172e7bb0419d77a685d310e44238ecf39c855831f3f2cc2be0292d5559c92b3a"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-run-proof-on-this-pr-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-run-proof-on-this-pr-v2-light.svg"><img alt="Run Proof on this PR" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-run-proof-on-this-pr-v2-dark-3x.png" width="168" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/577?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->


<!-- engineering-memory:change-description:end -->
