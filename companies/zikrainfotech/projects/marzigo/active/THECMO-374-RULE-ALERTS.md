<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-374-RULE-ALERTS",
  "title": "Send ad rule alerts to the business that picked the ad account",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-374-ad-rule-alerts",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-374-ad-rule-alerts",
  "claimId": "19deb9d2-05c9-4a14-b7fc-44d7e9a631c1",
  "startedAt": "2026-12-29T15:18:57.6963263+05:00",
  "updatedAt": "2026-12-29T17:12:50.9481213+05:00",
  "completedAt": null,
  "fixCount": 3,
  "relatedTaskIds": [],
  "overlapDecision": "THECMO-374 (PR 899) lists ad rules on a page; this routes the ad_rule.triggered webhook. THECMO-373 edits the same files for Meta holds on ad.status_changed, a different event; own worktree and branch.",
  "changeRequest": {
    "provider": "github",
    "id": "902",
    "url": "https://github.com/marzigo/marzigo/pull/902",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "fix/thecmo-374-ad-rule-alerts",
    "title": "THECMO-374: Send ad rule alerts to the business that picked the ad account",
    "updatedAt": "2026-12-29T11:48:40Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-374-RULE-ALERTS: Send ad rule alerts to the business that picked the ad account

## Summary
<!-- engineering-memory:summary:start -->
An ad rule alert now emails every business that picked the ad account, also when the rule was made through another business's connection, and a rule that only raises an alert is no longer silent.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Ad rule alerts from the ads supplier never reached the owner: 21 arrived from 2026-12-24 to 2026-12-29 and all were stored as ignored, 20 of them under the business whose connection made the rule instead of the one that owns the ad account.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The v2 webhook picked the business from the connection the rule was made on, and one ads login can serve several businesses; the planner also told only about a rule that paused something, so an alert with no action was dropped.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1432: an ad_rule.triggered event goes to every business that picked the ad account (D260), one copy for each connection with its own event id (D1283), never to one that only owns the connection.
- D1432: an alert with no action, or a change other than a pause, now sends an email under the existing ad.rule_paused setting; a check whose every action was skipped or failed stays quiet.
- No new alerts.set event, so no catalog or contract change.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. The webhook reads the rule's connection only for its ad network, then runs one copy for each connection whose business picked the ad account.
2. New alert message and email for a rule that flagged something without a pause; the pause email no longer calls the rule yours or says the AI can turn it off.
3. A rule event too large to send is read with the run's own action words (ads.pause, applied, notify.send), so its pauses and alerts are no longer lost.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/adapters/zernio/webhook-v2.ts, packages/adapters/zernio/ads-events.ts
- packages/core/src/ads/events.ts, packages/core/src/alerts/types.ts, deliver.ts, mail.ts
- apps/app/src/zernio/alerts.ts, routes.ts; apps/web/src/lib/automations.ts (one label); docs/runbooks/zernio-webhooks.md
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- One independent review of the diff by a Claude Opus subagent, by reading only: no routing leak and no blocker; three findings fixed (counts of a large alert, a mixed run, wording), one recorded in D1432, one left as a follow-up.
- No tests, typecheck or lint ran on the laptop, and CI has not run yet.
- git merge-tree showed no conflict with PRs 899, 900 and 901, checked before the review fixes.
- CI check job on PR 902: first run failed at lint (one test title over the line limit), fixed in df5b5487f; the second run passed on df5b5487f.
- PR 902 at db4fc9952 (main merged in, with PRs 899, 900 and 901): check job, Preview, MCP Inspector and e2e all green; e2e 54 passed, 1 skipped. No review comments.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-29T15:18:57.6963263+05:00 — Task claimed.
- 2026-12-29T15:18:59.6241254+05:00 — Unplanned: not tied to a project goal
- 2026-12-29T15:34:29.8808726+05:00 — Committed locally on fix/thecmo-374-ad-rule-alerts. Not pushed, no PR: waits for the owner's yes.
- 2026-12-29T15:34:31.0819241+05:00 — Follow-ups: other ad events that name a connection may have the same shared login problem; a large alert may count ads still in the rule's cooldown.
- 2026-12-29T15:37:03.5202512+05:00 — Pushed and opened draft PR 902 with the owner's yes. First CI run started; not marked ready, not merged.
- 2026-12-29T15:57:30.5227987+05:00 — PR 902 is still a draft and not merged. The Preview, MCP Inspector and e2e run only after it is marked ready. Clean up wrong ad account picks before release.
- 2026-12-29T17:12:50.9481213+05:00 — Marked ready and merged with the owner's yes given on 2026-12-29. Before a release: clean up wrong ad account picks. After a release: check one real ad rule alert in production.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

An ad rule's alert now reaches every business that picked the ad account. Before this, it reached no one.

There were two causes:

- **Wrong business:** Marzigo chose the business from the connection the rule was made on. One ads login can serve several businesses, so the alert was filed under a business that never picked that ad account, and dropped.
- **Silent alerts:** Marzigo told people only when a rule paused something. A rule that only raises an alert was ignored.

What happens now:

- **Who hears:** each business that picked the ad account, and never one that only owns the connection. The webhook reads that connection only for its ad network, then runs one copy for each business's own connection, each with its own event id. This is the same way ad account status events already work (D1283).
- **What they hear:** a new email says what the rule flagged and whether it changed anything. It uses the existing ad rule alert setting, so anyone who turned that off stays opted out. The paused email no longer calls the rule "yours", because another business's connection can have made it.
- **Still quiet:** a check whose every action was skipped or failed, and an ad account nobody picked.
- **No repeats:** a resent event, or the same check under a new event id, sends nothing new.
- **Large alerts:** an event too large to send is read from its run. A run uses other words for its actions, so a pause in one was lost before. That is fixed too.

Decision: D1432. It extends D1283 and revises D940.

## How to test

Automated:

- `apps/app/test/social/zernio-webhook-v2.test.ts`: a shared login, two businesses that both picked the ad account, an ad account nobody picked, a resent event, and a refused queue.
- `apps/app/test/social/zernio-ad-events.test.ts`: an alert with no action, and a check that paused one ad and changed another.
- `packages/adapters/test/zernio-webhook-v2.test.ts` and `packages/adapters/test/zernio-ad-events.test.ts`: reading the event, and large alerts.
- `packages/core/test/ad-event-alerts.test.ts` and `packages/core/test/email-layout.test.ts`: the emails and the setting.

**Not proven yet:** a real alert. After a release, check in production that the next ad rule alert is stored as processed for the business that picked the ad account. Staging gets no events from the ads supplier.

## Before release

- **Clean up wrong picks first.** An alert now goes to every business that picked the ad account. A business that has other clients' ad accounts picked would get emails about those clients' ads. Fix those picks before this reaches production.
- **CI is the only check.** No tests, typecheck or lint ran on the laptop.

## Screenshots

No screen layout changes. One label on the Automations page now reads "An ad rule flags or pauses something".

## Follow-ups

- Rejected ads, delivery problems and spent budgets also choose the business by connection. Check whether alerts get lost there too.
- A very large alert may count ads the rule already flagged and still holds in its cooldown. One real case would settle it.

## Spec questions

None.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1801132611&installation_model_id=444514&pr_number=902&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F902&variant=prove_it_works&signature=39f9e3ca6abb498e70ee3765ddd4809ce425046e3ae30ac7063c23309adcf045"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/902?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->

<!-- engineering-memory:change-description:end -->
