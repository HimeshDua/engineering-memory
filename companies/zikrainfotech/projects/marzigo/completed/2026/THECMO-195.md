<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-195",
  "title": "Get started redesign",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-195-get-started-redesign",
  "worktree": "/home/hems/projects/marzigo/.worktrees/thecmo-195-get-started",
  "claimId": "10a6de2f-a0aa-4246-afa6-13bccd9665c4",
  "startedAt": "2026-12-07T21:57:10.8621474+05:00",
  "updatedAt": "2026-12-09T15:07:32.8148905+05:00",
  "completedAt": "2026-12-09T15:07:32.8148905+05:00",
  "fixCount": 5,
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
- Activity redesign (artifact VC9CQaqvofcxpWddnRq5JF v10, owner approved) builds on stacked branch feat/thecmo-195-activity-redesign; the API gains from/to day ranges and a per-day summary breakdown (read-only) so the page can show 7 and 30 days, change vs previous period and per-day charts
- Activity redesign plus from/to day ranges and byDay in the summary; comparison is a second client call (D991).
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Fix pass ad932a774: step swap restore, live grants drive status and Continue, drafts kept across steps, late replies checked against the active visit, 900 px shared breakpoint, drawer focus to heading, dark logo ink, label-name fixes
2. Always-on skill folded into the connector steps as the last numbered step with one-click buttons; empty connected AIs list hidden; Z360 logo full size (D989)
3. Backend review (Sonnet) found one real P2: projected business usage counted twice in byDay; fixed by leaving those rows out of toolsMicro.
4. Frontend review (Codex Sol) found 11 issues (month clamp, short-month compare, stale summary, approval label, fold sheets, e2e locators, waiting text, legacy fallback, midnight runs, live region, budget expiry); all fixed.
5. Phone header at 375px: View pill kept at 40px, person pill capped at 200px on desktop.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Codex gpt-6.2-sol medium review of the fix pass found 4 real issues (Continue gate, website draft, heading focus, clipboard fallback); all fixed
- web tsc, Biome, getting-started vitest 24 of 24 passed; screenshots light, dark and 375 px; e2e not rerun after the last edits
- web tsc and tests tsc, app and core tsc, web vitest 108 passed, app pages.test 40 passed, core spend and filters 9 passed; screenshots desktop and 375px light and dark. e2e not run.
- After main merge: apps/web tsc passed locally; CI on c93bc32b3 watched before merge
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-07T21:57:10.8621474+05:00 — Task claimed.
- 2026-12-07T22:09:42.4304527+05:00 — Branch feat/thecmo-195-get-started-redesign cut from the Base UI branch, then fast-forwarded onto main at 439300ee0 after PR 642 merged,Slice 1 done: brand button variant in packages/ui (blue face, black primary kept),Slices 2 and 3 in progress: two Codex Sol workers build the sidebar shell and the Get started stepper page; nothing committed yet,Dev stack runs from this worktree on 8787; it serves the Base UI build until apps/web is rebuilt
- 2026-12-08T14:16:10.3169649+05:00 — Fix pass and setup-step rework committed locally as ad932a774; not pushed
- 2026-12-08T17:56:54.9360180+05:00 — Activity redesign committed locally as 254af8d29 on feat/thecmo-195-activity-redesign; not pushed.
- 2026-12-08T18:13:15.7342038+05:00 — Started feat/thecmo-195-app-redesign on top of Activity: redesign every app page one at a time to the Get started and Activity look, each checked by screenshots in light, dark and 375px.
- 2026-12-08T23:05:28.6881937+05:00 — Himesh asked to merge 650 (Get started) and 651 (Activity) into main; 656 (all-pages redesign) stays open. Main merged into 650 as e6e69f03f (docs logs kept both sides),Library file sheet and uploads card restyled to the shell look on 656 as 891a04988
- 2026-12-09T14:36:43.8981920+05:00 — Merged origin/main into PR 656 (only docs/decisions.md conflicted: kept D998 follow-up and D1000/D1001), retargeted 656 to main for merge at owner request
- 2026-12-09T15:07:26.9393394+05:00 — PRs 650 (Getting started and app shell), 651 (Activity) and 656 (remaining app pages) all merged into main; 656 merged 2026-12-09.
- 2026-12-09T15:07:32.8148905+05:00 — Task closed as completed: PRs 650, 651 and 656 merged into main
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
