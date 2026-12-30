<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-362",
  "title": "Sami asked: ask the owner to keep or remove accounts when a person leaves a business",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-362-leaver-accounts",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-362",
  "claimId": "43de86e3-4647-47da-9f4b-f99a85c50b94",
  "startedAt": "2026-12-30T17:07:58.7601829+05:00",
  "updatedAt": "2026-12-30T17:32:34.5750941+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Name matches only: THECMO-383 is a sticker skill, REPLY-DELETE-GOOGLE-LINK changes the review reply link. No record, branch or open PR handles a leaving person's connected accounts.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-362: Sami asked: ask the owner to keep or remove accounts when a person leaves a business

## Summary
<!-- engineering-memory:summary:start -->
When a person leaves a business, the owner will choose which of their connected accounts to keep, so the business stops paying for accounts nobody wants.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
When a person leaves a business, the accounts they connected stay connected and the business keeps paying for them, and nobody is asked.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Sami decided this feature on 2026-12-28 (point 5 of the 12 product fixes).
- Proposed, waiting for Himesh: business accounts start on Keep, the person own mailbox starts on Remove, and accounts missing from the request are kept.
- Proposed, waiting for Himesh: a person who leaves alone triggers one email to the owners, with no pop-up.
- Scope, 2026-12-30: this covers a person whom an owner or admin removes, and a person who leaves by themselves. Marzigo cannot know that somebody quit when nobody removed them.
- Out of scope, 2026-12-30: an owner who works alone and stops using Marzigo. Unpaid accounts already pause and later disconnect, and THECMO-368 will email about unused accounts that are still paid for.
- Approved by Himesh on 2026-12-30: the two proposed points above, built as D1455.,A removal the supplier is still running counts as not done, also on the Connections page, so a paid account never drops out of sight.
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
- 2026-12-30T17:07:58.7601829+05:00 — Task claimed.
- 2026-12-30T17:08:02.9476859+05:00 — Unplanned: not tied to a project goal
- 2026-12-30T17:12:46.4717585+05:00 — Interactive mock-up of the pop-up and the owner email made for review. No product code written; waiting for the go-ahead.
- 2026-12-30T17:19:58.0896025+05:00 — Ticket set to In Progress in Project OS. Before and after screenshots of removing a person on the Team page are owed for the weekly demo.
- 2026-12-30T17:26:08.8872858+05:00 — Himesh approved the plan and mock-up. Built the list and removal routes, the Team page pop-up, the owner email for leavers and their tests (D1455). Committed locally, not pushed. No tests run yet: they run in CI.
- 2026-12-30T17:32:34.5750941+05:00 — Independent high-risk review found five issues, all fixed in a second local commit: retry replayed the old refusal, a clean-up error dropped the choices, a reconnected account kept its first owner, a closed tab could stop the work, and the help article was out of date. The fixes were not reviewed again. Waiting for Himesh before the first push.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
