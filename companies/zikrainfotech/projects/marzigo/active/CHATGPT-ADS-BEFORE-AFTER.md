<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "CHATGPT-ADS-BEFORE-AFTER",
  "title": "ChatGPT ads show before and after on ad edits",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/chatgpt-ads-before-after",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/objective-sinoussi-4c9208",
  "claimId": "d7f45eb9-ff52-4f6a-8284-8c3384915f70",
  "startedAt": "2026-12-17T22:28:33.4509745+05:00",
  "updatedAt": "2026-12-17T23:14:46.4909296+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Plan B of goal 3: ads.edit before/after preview rows only; budget (plan A) and UTM (plan C) run in sibling sessions",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# CHATGPT-ADS-BEFORE-AFTER: ChatGPT ads show before and after on ad edits

## Summary
<!-- engineering-memory:summary:start -->
Owners see an ad bid or rename's value now and after before they approve; a tap after the value moved is refused by name.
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
- D1245 untrusted_changes rows from pinned values only,D1246 bound_shown carry; validate names a moved value before the gate,D1247 confirm labels drop untrusted_ mark,D1248 ads.edit dev/Preview stub for e2e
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
- typecheck app web catalog tests; biome; contracts no drift,vitest web 800, app ads+approvals+connector 408, OpenAI block 109, preview unit 8,e2e tests/confirm 7 of 7 locally at 375 light and dark,Opus reviewer: 1 medium fixed (network text in refusal), 2 low noted in PR
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-17T22:28:33.4509745+05:00 — Task claimed.
- 2026-12-17T22:28:34.2556531+05:00 — Serves goal G3: Improve the first business setup flow
- 2026-12-17T22:28:47.8880940+05:00 — Task rebound: Desktop session worktree is the working tree
- 2026-12-17T23:13:31.1605040+05:00 — Two local commits on feat/chatgpt-ads-before-after; waiting for Himesh's yes to push and open a draft PR; plan A not merged, not rebased on it
- 2026-12-17T23:14:26.8279692+05:00 — Task resumed.
- 2026-12-17T23:14:46.4909296+05:00 — Ticket THECMO-290, part 2 of 3 (lands after part 1, budget changes); PR title: THECMO-290 (2 of 3): ChatGPT ads show before and after on ad edits
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
