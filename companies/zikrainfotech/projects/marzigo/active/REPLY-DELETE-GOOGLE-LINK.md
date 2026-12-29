<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "REPLY-DELETE-GOOGLE-LINK",
  "title": "Removing a review reply opens the Google sign-in",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/reply-delete-google-link",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/determined-montalcini-4823aa",
  "claimId": "ac441bcb-eafa-4a2e-a0db-1aba769ef94b",
  "startedAt": "2026-12-29T23:14:30.9336887+05:00",
  "updatedAt": "2026-12-29T23:18:01.3149703+05:00",
  "completedAt": null,
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "Name matches only: no unmerged branch changes connections.ts or the business-profile tools or tests, and PR 599 changes app-shell.tsx. This is the follow-up of STAGING-CONNECT-LINK-CHECKS (PR 917, merged).",
  "changeRequest": null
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
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-29T23:14:30.9336887+05:00 — Task claimed.
- 2026-12-29T23:14:32.5755677+05:00 — Unplanned: not tied to a project goal
- 2026-12-29T23:14:45.0228715+05:00 — Task rebound: The planned worktree was never created; the work runs in this session's own worktree.
- 2026-12-29T23:18:01.3149703+05:00 — Committed locally on fix/reply-delete-google-link; waiting for Himesh to say yes to the push and a draft pull request.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
