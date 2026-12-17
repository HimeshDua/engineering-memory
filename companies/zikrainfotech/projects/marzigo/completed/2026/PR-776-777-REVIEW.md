<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "PR-776-777-REVIEW",
  "title": "Review Maryam's PRs 776 (Activity Asked by) and 777 (no agent attribution)",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "review/pr-776-777",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/review-pr-776-777",
  "claimId": "dbaa24d3-3d81-4a55-ba39-92a5c045fce3",
  "startedAt": "2026-12-17T15:47:08.5450843+05:00",
  "updatedAt": "2026-12-17T15:49:07.0945935+05:00",
  "completedAt": "2026-12-17T15:49:07.0945935+05:00",
  "fixCount": 3,
  "relatedTaskIds": [],
  "overlapDecision": "Review-only record of Himesh's review of Maryam's PRs 776 and 777. No code written here; matches are older Activity tasks, the earlier 767-768 review and Maryam's own PR branches.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# PR-776-777-REVIEW: Review Maryam's PRs 776 (Activity Asked by) and 777 (no agent attribution)

## Summary
<!-- engineering-memory:summary:start -->
Himesh reviewed two of Maryam's PRs: 776 makes Activity's Asked by row readable (faces, the two busiest names and a count), and 777 stops agents being listed as authors in git and GitHub; both were found ready to merge.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Himesh asked for a technical review of Maryam's PR 776 (THECMO-260, Activity Asked by row) and PR 777 (THECMO-261, no agent attribution rule), so he could decide whether to merge them.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- x
- Review findings went to PR 777 as one comment, one line per item, no summary (Himesh approved posting). Nothing was posted on PR 776.
- PR 777 needs a settings change, not only a rule: Claude Code adds attribution by default, so .claude/settings.json sets attribution commit and pr to empty.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. PR 777 review comment: three findings (turn settings attribution off, remove two Generated with lines in docs/briefs, align AGENTS.md with hard rule 12).
2. Maryam fixed all three in 691d2a1e9; the re-review confirmed each fix.
3. PR 776: no technical change needed; the only gap is missing screenshots in the PR body.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- PR 776: apps/web/src/pages/activity-sources.tsx, activity.module.css, activity.test.tsx, tests/activity/polish.e2e.ts, changes/feat-thecmo-260-who-asked.md.
- PR 777: CLAUDE.md, AGENTS.md, .claude/settings.json, docs/decisions.md (D1202), docs/briefs/approvals-queue-pr.md, docs/briefs/media-quality-levels-pr.md.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- PR 776: read the diff; checked the .sr class, text-2xs token, avatar and +N sizes, release note area and the group=person request; CI green, and the e2e log shows tests/activity/polish.e2e.ts ran 6 of 6 and passed.
- PR 777: D1202 unique across all origin branches; merges cleanly into main; settings JSON valid; no agent attribution left in the repo; no em or en dashes; the fix commit has no agent trailer; CI green.
- No local checks run; both reviews were read-only.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-17T15:47:08.5450843+05:00 — Task claimed.
- 2026-12-17T15:47:09.3206924+05:00 — Unplanned: not tied to a project goal
- 2026-12-17T15:47:29.7604403+05:00 — Both reviews done: 776 ready to merge (screenshots missing from body), 777 ready after Maryam's fix commit 691d2a1e9. Himesh merges them.
- 2026-12-17T15:48:36.1230886+05:00 — The decisions entry x is a stray line from a debug run of the CLI; ignore it.
- 2026-12-17T15:49:07.0945935+05:00 — Task closed as completed: Review-only task: no code or PR of its own; both reviewed PRs are Maryam's and Himesh merges them.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
