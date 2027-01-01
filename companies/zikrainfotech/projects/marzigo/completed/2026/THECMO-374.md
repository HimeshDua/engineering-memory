<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-374",
  "title": "Why Marzigo isn't showing automations while Zernio is showing some",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-374-show-zernio-ad-rules",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-374",
  "claimId": "390585dc-c2a4-405a-939e-ecd110c1f1ab",
  "startedAt": "2026-12-29T14:45:15.0457916+05:00",
  "updatedAt": "2027-01-01T21:34:50.1716001+05:00",
  "completedAt": "2026-12-29T10:49:48Z",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "New ticket: a read-only investigation of Zernio ad rules missing from the Automations page. Open PRs 884, 883, 870, 599 and 537 were listed with gh and are about failure summaries, legal wording, connect links and website edits. THECMO-363 is privacy warnings. The ad rule records (THECMO-187, THECMO-215) are finished work this ticket follows.",
  "changeRequest": {
    "provider": "github",
    "id": "899",
    "url": "https://github.com/marzigo/marzigo/pull/899",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/thecmo-374-show-zernio-ad-rules",
    "title": "THECMO-374: Show ad rules on the Automations page",
    "updatedAt": "2026-12-29T10:49:51Z",
    "mergedAt": "2026-12-29T10:49:48Z",
    "closedAt": "2026-12-29T10:49:48Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-374: Why Marzigo isn't showing automations while Zernio is showing some

## Summary
<!-- engineering-memory:summary:start -->
The Automations page now lists the ad rules on a business's ad accounts, with what each rule does and whether it is on, so a business with running ad rules no longer reads that nothing is set up. Reported by: Sami.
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
- D1425: ad rules are read live by picked ad account on their own route, never by connection or profile,A rule says On only when the supplier switches were read; otherwise it shows no state
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. New read-only Ad rules group on the Automations page, from GET /api/automations/ad-rules,A shared ad account is read by each stored supplier id, because the network id is refused when it matches more than one,Conversion destinations such as Klaviyo are left out of the picked ad accounts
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
- Sub-agent review, two passes (Opus high, read only): 1 P1, 1 P2 and 8 P3 found, all fixed; no serious finding left,Live supplier read not checked yet: proven only against the fake built from the published API description
- CI check job passed on ec4ad2867: install, typecheck, lint, build and the full test suite
- CI on b749d2b4f: typecheck, lint, test and build passed; Preview, MCP Inspector and e2e passed (152 passed, 10 skipped)
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-29T14:45:15.0457916+05:00 — Task claimed.
- 2026-12-29T14:45:15.9485427+05:00 — Unplanned: not tied to a project goal
- 2026-12-29T14:47:32.5287103+05:00 — Investigation finished. Next: ask Rizwan and Sawera who added the rules on 23 December, then decide whether to show Zernio ad rules on the Automations page.
- 2026-12-29T14:47:33.8125396+05:00 — For the fix: list rules by picked ad account id (adAccountId), not by connection or profile, or Divot Board Google rules are missed. Divot Board has 8 Google ad accounts picked and 7 are other clients, so clean up the picks first or their rules would show too.
- 2026-12-29T15:12:49.4358003+05:00 — PR 899 open; Himesh asked to merge it once all checks are green
- 2026-12-29T15:26:11.2853758+05:00 — Made a private design artifact for a new Automations page: https://claude.ai/artifact/8iJK342SdnaTtNLRaFNajZ, not built in the product
- 2026-12-29T10:49:48Z — Change request merged.
- 2026-12-30T16:24:33.1025237+05:00 — Summary edited after the task closed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

The Automations page now lists the ad rules on a business's ad accounts. An ad rule checks ads on a schedule, then raises an alert or changes them. Before this, a business with many running ad rules and nothing else set up read "Nothing is set up yet".

Each rule shows what it does, how often it checks, its ad account, and whether it is on.

- **Which rules show:** the rules on the ad accounts the business picked. They are never looked up by connection, because one agency login can serve several businesses. An ad account that two businesses connected is read under each of its stored ids, because the ads service refuses the shared one.
- **On, paused or off:** the ads service has switches that hold rules while each rule still says "active". The page reads those switches. If they can't be read, or the rule has no next check, it shows no state.
- **Slow or failed reads:** the rules load after the page, on their own route. A failure shows "Try again" in that group only.
- **Read only:** the page says the AI can't change these, because no tool does (D1267).

Decision: D1425.

## How to test

1. Open Automations for a business with a picked ad account that has ad rules. The Ad rules group sits under Always on.
2. Open it for a business with no ad account. The page is as before, and no ad rules request is sent.
3. Automated: `apps/app/test/schedule/automations-ad-rules.test.ts`, `packages/adapters/test/zernio-ad-rules.test.ts`, `apps/web/src/pages/automations.test.tsx` and `tests/automations/`.

**Not proven yet:** the live read. The tests use a fake built from the supplier's published API description. Check it on staging with a real ad account before a release, and with one that two businesses connected.

## Screenshots

The e2e run saves them: `automations-ad-rules-375-light`, `automations-ad-rules-375-dark` and `automations-ad-rules-desktop`.

## Follow-ups

- Alerts that a rule raises are dropped, or filed under the business whose connection made the rule. They belong to the business that owns the ad account.

## Spec questions

None.

<!-- engineering-memory:change-description:end -->
