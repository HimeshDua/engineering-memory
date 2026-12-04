<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "ONBOARDING-PR2-WEBSITE-PLATFORM",
  "title": "Website platform: route website edits by what the site runs on",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "site/website-platform",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/website-platform",
  "claimId": "c57320c5-ffa7-47c9-b666-695525f3924e",
  "startedAt": "2026-12-04T21:22:20.9422391+05:00",
  "updatedAt": "2026-12-04T22:20:20.3330716+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "PRs 537 and 620 and the sibling onboarding branches touch other files; PR 2 of the four-PR onboarding plan owns disjoint files",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# ONBOARDING-PR2-WEBSITE-PLATFORM: Website platform: route website edits by what the site runs on

## Summary
<!-- engineering-memory:summary:start -->
A website owner whose site runs on a builder such as WordPress is no longer sent a GitHub connect link once they say what the site runs on.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
A builder site (WordPress, Wix) on its own domain reads as not_started, so marzigo_start and site.get offer a GitHub connect link it cannot use.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The connection resolver only sees a builder from its own address or a connected builder app; nothing stored what the owner said the site runs on, and an old GitHub sign-in outranked builder evidence.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- website_platform is a nullable context_profile column with a CHECK on 8 values, saved with context.update like industry (D965),Migration 0089 is one ALTER TABLE ADD with a column CHECK, not the drizzle table rebuild, so the 0042 clinic guard triggers survive,The resolver reads the saved platform after the GitHub link and removal trail, before the sign-in branch; custom falls through to the connect link,apps/app/src/tools/context.ts and context/index.ts were touched though the plan omitted them: the handler maps fields one by one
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
- 2026-12-04T21:22:20.9422391+05:00 — Task claimed.
- 2026-12-04T22:14:38.3002598+05:00 — Tasks 1 to 3 committed on site/website-platform, rebased on origin/main 938c9a94; migration regenerated after rebase,Targeted checks: context.test.ts 26 pass, site-connection.test.ts 18 pass, offline skill evals 1008 of 1008, skills tests 48 pass, contracts no drift, tsc and biome clean,Two host restarts stopped pnpm check (all typechecks passed before the stop), the reviewer and the first Codex run; reruns are sequential to save RAM
- 2026-12-04T22:20:20.3330716+05:00 — Reviews: Codex gpt-6-astra high found a real defect (saved custom still lost the connect link to a guessed builder); the reviewer subagent found no code bug and one real skill gap (no way to change a saved answer). Both fixed in 366128b6 with a new test; Codex recheck found no defects,Catalog search terms from the new enum left as a follow-up: context.update is pinned and industry already adds enum terms
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
