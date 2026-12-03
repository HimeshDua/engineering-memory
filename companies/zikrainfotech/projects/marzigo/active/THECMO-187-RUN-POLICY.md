<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-187-RUN-POLICY",
  "title": "zernio.run policy: block refunds, order edits, leads, tracking sites, payment settings, partnerships",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/zernio-run-policy",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/zernio-run-policy",
  "claimId": "da1e7b7d-3539-41a1-ab00-202c1bffa780",
  "startedAt": "2026-12-03T21:31:10.3137603+05:00",
  "updatedAt": "2026-12-03T21:41:44.5497497+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "No open PR changes packages/core/src/zernio-run or adapters/zernio; overlaps are keyword matches on perf and Cloudflare work",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-187-RUN-POLICY: zernio.run policy: block refunds, order edits, leads, tracking sites, payment settings, partnerships

## Summary
<!-- engineering-memory:summary:start -->
zernio.run can no longer refund, cancel or edit store orders, add priced variants, make leads or tracking sites, turn on sales forwarding, or grant partnership access with a plain yes.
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
- 2026-12-03T21:31:10.3137603+05:00 — Task claimed.
- 2026-12-03T21:37:12.2610366+05:00 — Root cause: OFF_LIMITS is a denylist by path shape; Zernio added order, lead, tracking-site, sales-settings and partnership paths the list did not name.,Fix (D920): orders and draft-orders rule before MONEY, new-variant rule, leads and tracking-sites rules, -settings by allowlist (OPEN_SETTINGS = bluesky), partnership(-x)+ in ACCESS.,Checks: classify diff over every spec operation, 20 writes now off_limits, no GET changed; core policy 176, app zernio-run 93, jobs zernio-catalog 6, core context and browser-connect 51 pass; tsc and biome clean.,Commits on fix/zernio-run-policy: b16b5dbd failing tests, b648d2a9 fix. Not pushed.
- 2026-12-03T21:41:44.5497497+05:00 — Codex review (gpt-6-astra high) found one real issue: POST products/{productId}/options with createVariants made new variants. Fixed in checkArguments (any value but false or absent refused), commit 7a2393b7. Core policy 177 and app zernio-run 93 pass; tsc and biome clean.,PR planned: Card-style title "zernio.run policy: close money, forwarding and access writes (D920)". Not pushed; waiting for the owner.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
