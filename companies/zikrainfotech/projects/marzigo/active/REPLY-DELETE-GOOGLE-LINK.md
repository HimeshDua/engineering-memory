<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "REPLY-DELETE-GOOGLE-LINK",
  "title": "Removing a review reply opens the Google sign-in",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/reply-delete-google-link",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/determined-montalcini-4823aa",
  "claimId": "ac441bcb-eafa-4a2e-a0db-1aba769ef94b",
  "startedAt": "2026-12-29T23:14:30.9336887+05:00",
  "updatedAt": "2026-12-31T14:35:39.4601383+05:00",
  "completedAt": null,
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "Name matches only: no unmerged branch changes connections.ts or the business-profile tools or tests, and PR 599 changes app-shell.tsx. This is the follow-up of STAGING-CONNECT-LINK-CHECKS (PR 917, merged).",
  "changeRequest": {
    "provider": "github",
    "id": "936",
    "url": "https://github.com/marzigo/marzigo/pull/936",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "fix/reply-delete-google-link",
    "title": "Removing a review reply opens the Google sign-in only",
    "updatedAt": "2026-12-30T17:59:38Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# REPLY-DELETE-GOOGLE-LINK: Removing a review reply opens the Google sign-in

## Summary
<!-- engineering-memory:summary:start -->
When a business with no connected account asks to remove a review reply, the link now opens the Google sign-in and no longer a page with every network.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
reviews.reply_delete works on Google only, but its connect link opened the page with every network.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- No new decision: D1415 says a link stays general only where the code does not know the network, and here it does.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. connectNetwork names googlebusiness for reviews.reply_delete; the unit row and the staging e2e check expect that link.
2. The refusal for reviews.reply_delete names Google Business Profile only; before, it also named Facebook (found in review).
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Independent read-only review (Opus): link correct, no check weaker; its two wording findings are fixed. No tests, typecheck or lint run yet: they run in GitHub CI after a push.
- GitHub, 2026-12-31, PR 936 at 8b6703620: main check, Preview, MCP Inspector and e2e all passed. No tests ran on the laptop.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-29T23:14:30.9336887+05:00 — Task claimed.
- 2026-12-29T23:14:32.5755677+05:00 — Unplanned: not tied to a project goal
- 2026-12-29T23:14:45.0228715+05:00 — Task rebound: The planned worktree was never created; the work runs in this session's own worktree.
- 2026-12-29T23:18:01.3149703+05:00 — Committed locally on fix/reply-delete-google-link; waiting for Himesh to say yes to the push and a draft pull request.
- 2026-12-30T23:00:24.3543003+05:00 — Pushed with Himesh's yes, draft PR 936 opened. CI is running. Next: green checks, then Himesh decides on the merge.
- 2026-12-31T14:35:39.4601383+05:00 — Merging with Himesh's yes. Not released.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

When a business has no connected Google account and asks to remove a review reply, the connect link now opens the Google sign-in.

- Before: the link opened the page with every network, and the message named Facebook too.
- Now: both name Google Business Profile only, because Marzigo can remove a reply on Google only.

This follows D1415: a connect link opens one network when the call can only use one. No new decision.

## How to test

- `apps/app/test/tools/business-profile.test.ts`: `reviews.reply_delete` with no account links to `network=googlebusiness`, and its message names Google only.
- `tests/business-profile/business-profile.e2e.ts`: the staging check expects the same link.

An independent read-only review found two wording problems, both fixed. No tests ran on the laptop; they run in CI here.

## Screenshots

Not needed: no screen changed, only which existing page the link opens.

## Follow-ups

None.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1801245577&installation_model_id=444514&pr_number=936&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F936&variant=prove_it_works&signature=b78d43720b9443dfa1ba600a5d53fbd50a36ab32fd1fd2e9ba879ba2a27ece60"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/936?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
