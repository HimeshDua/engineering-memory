<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "MESSAGES-BASE",
  "title": "Comments and DMs: tables, off switches and the one-sender guard",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/messages-base",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/messages-base",
  "claimId": "0e440586-d37c-4425-bfef-e07cb84ce286",
  "startedAt": "2026-12-31T18:44:53.9666022+05:00",
  "updatedAt": "2027-01-01T12:30:06Z",
  "completedAt": null,
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "New work on comment and DM automations. PR 941 adds ad account tables and shares only the migration number and the table lists, which are renumbered at merge; no active task edits comment rules.",
  "changeRequest": {
    "provider": "github",
    "id": "964",
    "url": "https://github.com/marzigo/marzigo/pull/964",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "feat/messages-base",
    "title": "Comments and messages: switches per business, and one place for new features",
    "updatedAt": "2027-01-01T12:30:06Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# MESSAGES-BASE: Comments and DMs: tables, off switches and the one-sender guard

## Summary
<!-- engineering-memory:summary:start -->
New comment and message features can be turned on for one business at a time, so a mistake in one never reaches every customer. Part of the comments and messages plan that Sami's request started; Himesh chose to build it.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Six new features had to be built at the same time and tried on one business first, and there was no shared way to do that.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The release switch worked for everyone at once only, and every feature would have edited the same webhook code.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1521: a switch is a row in release_flag, for everyone or for one business, and an off row always wins.
- Features join through one list of hooks. A hook that fails loses only its own effect.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Switches per business for tools, tool texts and web pages.
2. Don't contact me and don't text me now count as a stop.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/core/src/messages (hooks, switches), packages/core/src/catalog (view, release), tools/call.ts.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- An independent Opus 5.6 review at extra high effort, its findings fixed, then a recheck.
- The reviewers' and builders' own scripts ran the real modules. Formatter, generators and bundles are clean. No tests, typecheck or lint ran on the laptop: GitHub runs them on PR 964.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-31T18:44:53.9666022+05:00 — Task claimed.
- 2026-12-31T18:44:55.0625079+05:00 — Unplanned: not tied to a project goal
- 2026-12-31T23:31:28.5385429+05:00 — No code on feat/messages-base yet. The build plan is in the main checkout, in .tmp/plans/2026-12-31-comments-build/plan.md.,The first fixes to automatic answers shipped on their own: PR 948, merged 2026-12-31, not released (record ANSWER-BUGS).
- 2027-01-01T15:06:25.6662848+05:00 — Task resumed.
- 2027-01-01T17:31:16.5082030+05:00 — PR 964 is stacked on PR 962. Parts 965 to 969 and lost events sit on it.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
The next comment and message features need two things first: a safe way to turn each one on for one business, and one place where they join in. This adds both. It sits on top of #962.

## What changed for people
One thing: a direct message that says "don't contact me" or "don't text me" now counts as a stop, as "stop" already does. Before, that person could still get an automatic message. "You never text me back" and "don't text me before 9" do not count.

## How it works
- **Switches (D1521).** Each new feature is off until a person turns it on, for one business or for everyone. A 0 for everyone always wins, so one row stops a feature at once, with no deploy.
- **One place for new features.** Each new comment or message passes through it. A feature that fails loses only its own step. The comment's answer, a "stop" and the other features still go through.
- **One business only.** A tool that is on for one business does not show or run for another business of the same person, in search and timed jobs too.

## How to test
Unit tests cover the switches, a feature that breaks in three ways, and the stop words. I also ran the real code on a local database: with one feature broken, the answer, the stop and the other feature all landed.

No screenshots: no screen changed. No migration.

## Follow-ups
The features, each in its own pull request: the weekly report, a public reply with a private message, the follow-up in quiet chats, an email when someone waits, lost events, and review requests.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1801396859&installation_model_id=444514&pr_number=964&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F964&variant=prove_it_works&signature=78bd09f7f22d1ba3a67f6f940868decbecc3d3d98d909d31dd74c2fc8631589b"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/964?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
