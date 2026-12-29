<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-374-RULE-ALERTS",
  "title": "Send ad rule alerts to the business that picked the ad account",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-374-ad-rule-alerts",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-374-ad-rule-alerts",
  "claimId": "19deb9d2-05c9-4a14-b7fc-44d7e9a631c1",
  "startedAt": "2026-12-29T15:18:57.6963263+05:00",
  "updatedAt": "2026-12-29T15:34:32.3816116+05:00",
  "completedAt": null,
  "fixCount": 3,
  "relatedTaskIds": [],
  "overlapDecision": "THECMO-374 (PR 899) lists ad rules on a page; this routes the ad_rule.triggered webhook. THECMO-373 edits the same files for Meta holds on ad.status_changed, a different event; own worktree and branch.",
  "changeRequest": null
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
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-29T15:18:57.6963263+05:00 — Task claimed.
- 2026-12-29T15:18:59.6241254+05:00 — Unplanned: not tied to a project goal
- 2026-12-29T15:34:29.8808726+05:00 — Committed locally on fix/thecmo-374-ad-rule-alerts. Not pushed, no PR: waits for the owner's yes.
- 2026-12-29T15:34:31.0819241+05:00 — Follow-ups: other ad events that name a connection may have the same shared login problem; a large alert may count ads still in the rule's cooldown.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Planned: THECMO-374: Send ad rule alerts to the business that picked the ad account. Draft PR to main; body covers the cause, who hears, the new email, tests and follow-ups.
<!-- engineering-memory:change-description:end -->
