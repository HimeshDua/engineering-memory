<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-284",
  "title": "Zernio v2: ads management and Google negatives fix",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "zernio-v2/ads-manage",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/zernio-v2-ads-manage-28dd69",
  "claimId": "20c85715-df92-4ccf-aa2b-74d79b59ab78",
  "startedAt": "2026-12-17T17:25:39.7251333+05:00",
  "updatedAt": "2026-12-17T18:41:41.6174169+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Wave 1 ads management only; sibling session owns connect/accounts/files, PR 780 is account parking, THECMO-215-SPLIT merged client/posts/inbox/webhooks",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-284: Zernio v2: ads management and Google negatives fix

## Summary
<!-- engineering-memory:summary:start -->
Google negative keywords now save on campaigns built in Google Ads, and ads management runs on Zernio v2 ahead of the v1 shutdown on 2027-03-07.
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
- Ad set status reads its own switch (platformStatus); v2 status is derived and reads paused under a paused campaign.,Ad account list reads every account; v2 selected kept as a flag; picker shows all; Marzigo picks decide use (D260).,Running negatives job answers with a note like merged post edits (D1192); no deferred settle job exists yet for free edits: raised to parent.
- Decisions renumbered D1212 to D1214 -> D1216 to D1218 (connect branch took D1210 to D1215); origin/main merged into the branch.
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
- 2026-12-17T17:25:39.7251333+05:00 — Task claimed.
- 2026-12-17T17:25:40.5450632+05:00 — Serves goal G4: Move every Zernio call from API v1 to v2
- 2026-12-17T17:25:50.4101160+05:00 — Task rebound: Desktop session worktree; planned path never created
- 2026-12-17T18:21:15.5671981+05:00 — Ads management, keywords, ad hours, busy periods, recommendations, ad accounts, finance, health and alerts moved to Zernio v2; 9 calls stay v1 pending a scope answer (connect x5, boost, product sets, ad create, chat ad create).,Fakes and tests rebuilt on v2: adapter zernio suite 538 pass, app ads 245, ads-insight 67, watch 32, ad-events 35, jobs ads smoke 2, contracts no drift.,Decisions D1212 (THECMO-284 negatives one change at a time), D1213 (ads on v2), D1214 (ad account list and picker); release note changes/zernio-v2-ads-manage.md.
- 2026-12-17T18:37:53.5772860+05:00 — Parent scope answer: 10 calls stay v1 for wave 2 (ad create, call and message ads, boost, product sets, 5 ads connect calls), each marked // v2: wave 2.,Opus review: 7 findings fixed (PMax asset group Zernio id, settling ad set not believed, brake sends all chunks first, partial negatives job unknown, running copy gives no id, Amazon job list, removal key names keywords) plus recommendation id match.,Checks after fixes: adapter zernio 541 pass, app ads 246 (copy test added), watch 32, typecheck clean, biome clean. Branch zernio-v2/ads-manage head fe1897671, not pushed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
