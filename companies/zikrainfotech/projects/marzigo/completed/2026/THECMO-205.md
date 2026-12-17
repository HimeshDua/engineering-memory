<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-205",
  "title": "Zernio Leader Board and Balance Update",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "research/thecmo-205-zernio-billing",
  "worktree": "/home/hems/projects/marzigo/.worktrees/thecmo-205",
  "claimId": "54a45cf6-abb9-406d-9ca3-4cd1daa424c2",
  "startedAt": "2026-12-08T16:12:11.7550945+05:00",
  "updatedAt": "2026-12-17T22:37:02.2577604+05:00",
  "completedAt": "2026-12-17T22:37:02.2577604+05:00",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-205: Zernio Leader Board and Balance Update

## Summary
<!-- engineering-memory:summary:start -->
No user-visible change: confirmed Zernio's new monthly bill and prepaid balance split leaves Marzigo's prices correct, so no code or price change is needed.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
From 2026-12-01 Zernio bills in two parts (monthly bill on our card, prepaid balance) and added a public leaderboard; the ticket asked to confirm we charge users correctly and to get Marzigo listed.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Businesses pay Marzigo from their wallet, never Zernio; the split only changes which Marzigo pocket pays Zernio.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- No code or price change: X posts already charge the wallet at Zernio's price (x-fee.ts, D159); X reads and DMs, phone, SMS, calls, iMessage, RCS and Verify stay blocked (zernio.run policy, D253); Zernio-owned ad accounts are not used.
- Automations: comment rules run inside Marzigo and send one inbox message each, so only pause-only ad rules made through zernio.run use Zernio automation runs (2,000 free a month); Zernio's dashboard showed 0 automations on 2026-12-08.
- Leaderboard listing needs the owner's decision because it shows publicly that Marzigo runs on Zernio; the ownership check fails until a @marzigo.com login or a connected account lists marzigo.com.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- No code changed; the planned branch and worktree were never created. Explainer for Sami: https://claude.ai/artifact/KzQ8TdnT8jNt59vAohwFbf
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Read rate-card.csv, zernio-run policy.ts, social/x.ts, x-fee.ts and the comment rule sender on origin/main; read Zernio pricing docs on 2026-12-08; rendered the explainer in light, dark and phone widths; no tests run because no code changed.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-08T16:12:11.7550945+05:00 — Task claimed.
- 2026-12-08T16:12:42.2793619+05:00 — Investigation done and explainer published; waiting on the owner for the leaderboard and on a check of Zernio's card on file and balance auto top-up.
- 2026-12-17T22:37:02.2577604+05:00 — Task closed as completed: Investigation only, no code change needed; leaderboard listing stays with the owner.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
