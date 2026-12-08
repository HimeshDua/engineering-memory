<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-195",
  "title": "Get started redesign",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-195-get-started-redesign",
  "worktree": "/home/hems/projects/marzigo/.worktrees/thecmo-195-get-started",
  "claimId": "10a6de2f-a0aa-4246-afa6-13bccd9665c4",
  "startedAt": "2026-12-07T21:57:10.8621474+05:00",
  "updatedAt": "2026-12-08T14:16:10.3169649+05:00",
  "completedAt": null,
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "New redesign task; PR 642 (Base UI) is its base branch and PR 599 is unrelated; earlier onboarding audit is finished",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-195: Get started redesign

## Summary
<!-- engineering-memory:summary:start -->
Getting started becomes a guided stepper with illustration panels, and the app shell gets the approved sidebar (grouped pill nav, collapsible rail, phone drawer).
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
- D982: Getting started uses a brand button variant; the app keeps the black primary (white text on brand-solid fails contrast),D983 (owner): sidebar only shell, group titles back (overrides D807), no search pill (keeps D808), wallet card, 72px rail
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Fix pass ad932a774: step swap restore, live grants drive status and Continue, drafts kept across steps, late replies checked against the active visit, 900 px shared breakpoint, drawer focus to heading, dark logo ink, label-name fixes
2. Always-on skill folded into the connector steps as the last numbered step with one-click buttons; empty connected AIs list hidden; Z360 logo full size (D989)
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Codex gpt-6.2-sol medium review of the fix pass found 4 real issues (Continue gate, website draft, heading focus, clipboard fallback); all fixed
- web tsc, Biome, getting-started vitest 24 of 24 passed; screenshots light, dark and 375 px; e2e not rerun after the last edits
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-07T21:57:10.8621474+05:00 — Task claimed.
- 2026-12-07T22:09:42.4304527+05:00 — Branch feat/thecmo-195-get-started-redesign cut from the Base UI branch, then fast-forwarded onto main at 439300ee0 after PR 642 merged,Slice 1 done: brand button variant in packages/ui (blue face, black primary kept),Slices 2 and 3 in progress: two Codex Sol workers build the sidebar shell and the Get started stepper page; nothing committed yet,Dev stack runs from this worktree on 8787; it serves the Base UI build until apps/web is rebuilt
- 2026-12-08T14:16:10.3169649+05:00 — Fix pass and setup-step rework committed locally as ad932a774; not pushed
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
