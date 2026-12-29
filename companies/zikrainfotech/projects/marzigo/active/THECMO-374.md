<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-374",
  "title": "Why Marzigo isn't showing automations while Zernio is showing some",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-374-show-zernio-ad-rules",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-374",
  "claimId": "390585dc-c2a4-405a-939e-ecd110c1f1ab",
  "startedAt": "2026-12-29T14:45:15.0457916+05:00",
  "updatedAt": "2026-12-29T14:47:58.2383280+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "New ticket: a read-only investigation of Zernio ad rules missing from the Automations page. Open PRs 884, 883, 870, 599 and 537 were listed with gh and are about failure summaries, legal wording, connect links and website edits. THECMO-363 is privacy warnings. The ad rule records (THECMO-187, THECMO-215) are finished work this ticket follows.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-374: Why Marzigo isn't showing automations while Zernio is showing some

## Summary
<!-- engineering-memory:summary:start -->
Investigation only, no code yet: the Automations page shows nothing for Divot Board because Marzigo never reads ad rules from Zernio, so 23 December rules that watch its ads stay invisible to the owner.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Sami reported (2026-12-29) that Zernio lists 32 automations, with Divot Board ad rules among them, while the Marzigo Automations page for Divot Board shows none, and asked where and in which organization they were created.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The Automations page has no source for ad rules. automationsView (apps/app/src/schedule/automations-reads.ts, v0.2.108) reads only Marzigo tables and never calls Zernio GET /v2/automations?kind=ad_rule, and no table stores ad rules. The rules were made outside Marzigo: no zernio.run call names a rule or automation in the production or staging usage log, and D1267 closed the Automations group. Zernio does send the fires, but all 21 ad_rule.triggered events since 2026-12-24 are stored as ignored, because planAdRuleEvent tells the owner only when a rule paused something and these rules only notify. The 20 Google events are about Divot Board ad account 8245231589 but are filed under Feel Good Dentistry, because the rules sit on a shared Google manager login connected there and orgForAdSync matches by connection and profile.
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
- apps/app/src/schedule/automations-reads.ts, apps/web/src/pages/automations.tsx, packages/core/src/ads/sync.ts (orgForAdSync), packages/core/src/ads/events.ts (planAdRuleEvent), apps/app/src/zernio/alerts.ts (handleAdRuleEvent), packages/core/src/zernio-run/policy.ts
- Any business whose ad rules are made in Zernio, not only Divot Board.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Production D1 and R2 read with SELECT and object get only, 2026-12-29. No writes, no code changes, no tests run.
- All 21 stored ad_rule.triggered bodies opened: 8 rules, ids made 2026-12-23 18:43:39 to 18:44:00 UTC, no actions. Four id endings match the Zernio screenshot (f0fd24, 059dd8, 059dd9, f1236a).
- Not known: who made the rules. The Zernio API returns no creator field, and the Zernio dashboard was not opened.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-29T14:45:15.0457916+05:00 — Task claimed.
- 2026-12-29T14:45:15.9485427+05:00 — Unplanned: not tied to a project goal
- 2026-12-29T14:47:32.5287103+05:00 — Investigation finished. Next: ask Rizwan and Sawera who added the rules on 23 December, then decide whether to show Zernio ad rules on the Automations page.
- 2026-12-29T14:47:33.8125396+05:00 — For the fix: list rules by picked ad account id (adAccountId), not by connection or profile, or Divot Board Google rules are missed. Divot Board has 8 Google ad accounts picked and 7 are other clients, so clean up the picks first or their rules would show too.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
