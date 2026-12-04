<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-187-RULE-EMAIL",
  "title": "Email the team when a pause ad rule pauses an ad",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "zernio/rule-pause-alert",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/rule-pause-alert",
  "claimId": "01ef8d24-38e5-4a4b-a8ec-c3fcf69443ea",
  "startedAt": "2026-12-04T14:46:06.4348013+05:00",
  "updatedAt": "2026-12-04T15:40:35.4881345+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "VALUE2 and staging signup are unrelated finished work; zernio/rule-pause-email is an empty branch from this session.",
  "changeRequest": {
    "provider": "github",
    "id": "616",
    "url": "https://github.com/marzigo/marzigo/pull/616",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "zernio/rule-pause-alert",
    "title": "Pause ad rules email the team when they pause something (D940, THECMO-187 follow-up)",
    "updatedAt": "2026-12-04T10:39:50Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-187-RULE-EMAIL: Email the team when a pause ad rule pauses an ad

## Summary
<!-- engineering-memory:summary:start -->
Owners and admins now get one email when a pause ad rule made through zernio.run pauses something.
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
- 2026-12-04T14:46:06.4348013+05:00 — Task claimed.
- 2026-12-04T15:40:16.3451351+05:00 — D940: bare notify allowed and added to pause rules; notify with send stays closed.,ad_rule.triggered parsed separately, D260 pick check, one email per rule run, ad.rule_paused alert.,Codex Astra high review found a real race (two events for one run); fixed by keying the email on the run.,Card reviewer found the old ad switch off case; fixed with a test.,Checks: touched core, adapters, app, jobs tests pass; contracts no drift; skills check; full pnpm check timed out on load only.,Draft PR 616 opened. Old worktree rule-pause-alert still bound; needs owner OK to remove.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

When a pause rule made through `zernio.run` (D937) pauses something, the business's owners and admins now get one email from Marzigo's own alert path. Before, nobody was told. Decision D940 extends D937.

- **Policy** (`packages/core/src/zernio-run/policy.ts`): a pause rule may carry one bare `{type: "notify"}`. Zernio's `notify` with `send` (Slack, or a mailbox to any address) stays refused for good. So do a notify with any other field, a notify with no pause, and two notifies. A send would skip the yes for each send (hard rule 6) and the consent check (hard rule 8).
- **Marzigo adds the notify** (`withRuleNotify`, called in `service.ts`): every new rule, and every change that sends `actions`, goes out with the bare notify. It is added before the request is pinned, so the owner approves the body that is sent.
- **Webhook** (`parseAdRuleEvent` in `packages/adapters/zernio/ads-events.ts`): `ad_rule.triggered` has its own parser. It is not added to the D208 `AD_EVENTS`. It keeps ids, names, and only the objects whose pause is `done` (at most 20 named). Condition values and the network's reasons stay with Zernio. A body missing its account, rule, ad account or run gets a 400.
- **Who is told** (`handleAdRuleEvent`, `planAdRuleEvent`): the business that holds the ads connection and its profile. It is told only if it picked `rule.platformAdAccountId` (D260).
- **One email per rule run:** three guards stop duplicates:
  - the event id claim stops a redelivery;
  - a `rule_run:` mark stops the same run under a new event id;
  - the `notification` UNIQUE, keyed on the run, stops a queue retry or two events arriving at once.
- **Alert** (`alert.ad_rule_paused`, `adRulePausedMail`, `deliverAdRulePaused`): a new `ad.rule_paused` alert event. It is in the `alerts_set` enum (contracts regenerated) and has a web label. The ad alerts switch mutes it. A business that turned that switch off before this change gets no email either.
- **Skill:** `marzigo-ads-review` (1.2.1) tells the owner about the email when it offers a pause rule.

Zernio sends every event to each webhook endpoint, so no subscription change is needed.

## How to test

```bash
pnpm --filter @cmo/core exec vitest run test/zernio-run-policy.test.ts test/ad-event-alerts.test.ts test/alert-page.test.ts test/email-layout.test.ts
```

```bash
pnpm --filter @cmo/adapters exec vitest run test/zernio-ad-events.test.ts
```

```bash
pnpm --filter @cmo/app exec vitest run test/social/zernio-ad-events.test.ts test/tools/zernio-run.test.ts test/tools/schedule-alerts.test.ts
```

## Reviews

- Codex (gpt-6-astra, high), read-only: found that two events for one rule run at the same moment could both send an email. Fixed: the email is keyed on the rule run.
- Project `reviewer` subagent: found the same race, plus a business that had turned the ad alerts switch off before this change would still get the email. Both are fixed, with tests.

## Follow-ups

- Rules made before this change have no notify, so they stay silent. Nothing is live yet.

## Spec questions

None.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1798972789&installation_model_id=444514&pr_number=616&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F616&variant=run_proof&signature=b8026cd0e3b1d5814990403075ebffaab1e4cc19cf24ca25af7fae949e9b0077"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-run-proof-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-run-proof-v2-light.svg"><img alt="Run Proof" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-run-proof-v2-dark-3x.png" width="102" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/616?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
