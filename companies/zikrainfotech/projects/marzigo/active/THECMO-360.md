<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-360",
  "title": "Email the owner when their scheduled posts are turned into drafts",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-360-367-credits-emails",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-360-367",
  "claimId": "2e65873a-2d57-48a3-8170-c52ba69ee6f1",
  "startedAt": "2026-12-30T20:04:08.0054102+05:00",
  "updatedAt": "2026-12-30T20:43:52.1900865+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "New owner emails for low credits and moved posts. PR 927 (THECMO-361) changes the charge in the same files, so code waits for its merge. THECMO-369 is on other pages. PR 929 is the home page video.",
  "changeRequest": {
    "provider": "github",
    "id": "932",
    "url": "https://github.com/marzigo/marzigo/pull/932",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "feat/thecmo-360-367-credits-emails",
    "title": "THECMO-360, THECMO-367: say what stops before and after credits run out",
    "updatedAt": "2026-12-30T15:42:50Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-360: Email the owner when their scheduled posts are turned into drafts

## Summary
<!-- engineering-memory:summary:start -->
Not recorded yet.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
When credits run out, scheduled posts can go back to drafts and nobody tells the owner. Each paused account sends its own email, and none mentions the posts. Asked by Sami on 2026-12-28 (point 3 of the product fixes).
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
- 2026-12-30T20:04:08.0054102+05:00 — Task claimed.
- 2026-12-30T20:04:10.4416706+05:00 — Unplanned: not tied to a project goal
- 2026-12-30T20:05:14.5274203+05:00 — Planning. Built together with THECMO-367 on one branch and in one PR. Code waits for PR 927 (THECMO-361) to merge.
- 2026-12-30T20:19:16.7173415+05:00 — Plan and email words approved. One PR, no migration. Still waiting for PR 927 to merge before any code.
- 2026-12-30T20:34:03.2235598+05:00 — Built and committed locally as 3d814287c with THECMO-367: one email per person for a stopped wallet (D1459), a later email only for newly moved posts, moved posts in Needs a look. Tests written, none run: CI runs them. PR waits for PR 927.
- 2026-12-30T20:43:52.1900865+05:00 — Draft PR 932 opened after PR 927 merged. Independent review found real issues, all confirmed ones fixed: missing import, people missed after a mail failure, accounts still paid for named as paused. CI is running.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

**Before the credits run out (THECMO-367)**
- The low balance email says how many days the credits last, which accounts, posts and paid timed jobs stop then, and what stays.
- A second one comes below $2 (D1460). It never starts an auto top-up. A charge that crosses both lines sends one email.
- Neither is sent when the wallet is on hold, when the credits already ran out, or when new credits took the balance back over the line.

**When the credits ran out (THECMO-360)**
- One email per person for the whole wallet, no longer one per account (D1459). It names the paused accounts, the scheduled posts that are drafts now, and what to do.
- Posts moved by a later run get one short email that names only those posts. A repeated run or queue message sends nothing new.
- A wallet on hold gets its own words. They never say the credits ran out and never ask for credits.
- Automations lists the moved posts under "Needs a look" for 30 days, with the reason and a line to copy.

No amount, no money batch and no database table changes. Messages queued before the release are still delivered.

## How it works

The hourly run charges the accounts, moves the posts of paused ones to drafts, then runs a new last step, `credits_stopped`. That step finds wallets with something nobody was told about in the last 2 days, so the release emails nobody about an old stop.

## How to test

- `packages/core/test/notify-credits.test.ts` covers the emails: both lines, days left, repeats, two deliveries at once, a mail service failure, a wallet on hold, and one owner with two businesses.
- `packages/core/test/zernio-parking.test.ts` covers a move that fails halfway.
- `tests/automations/needs-look.e2e.ts` covers the page.
- By hand on staging: take a test wallet with a connected account and a scheduled post to $0.00, then wait for two hourly runs. One email comes, and the post is under "Needs a look".

## Good to know

- One wallet pays for exactly one business (`organization.wallet_id` is unique). So "two businesses on one wallet" cannot happen, and the test uses one owner with two businesses and two wallets.
- A post scheduled again with new words stays under "Needs a look" for its 30 days. The page compares the first 80 characters, the part Marzigo stores, so a newer post to the same accounts with the same opening takes it off the list.
- The email about a disconnected account no longer asks for credits when the wallet is on hold.

## Spec questions

- For Sami: when credits are added, should posts that went back to drafts be scheduled again by themselves? Today they are not, because their time may have passed. The owner picks a new time.

## Follow-ups

Both were there before this pull request:
- If the job stops right after the supplier moves a post to drafts and before Marzigo records it, Marzigo does not learn that it moved, so no email names it.
- Check whether a `balance.low` message delivered again after the auto top-up cooldown can start a second top-up. The review raised it; it is not confirmed.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1801237370&installation_model_id=444514&pr_number=932&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F932&variant=prove_it_works&signature=b9a6e11e51d671dc93b757bbfa00396c75b05782c8c582527f84634b190c762b"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/932?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
