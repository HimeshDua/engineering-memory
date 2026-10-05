<!-- engineering-memory:metadata:start
{
    "schemaVersion":  1,
    "companyId":  "zikrainfotech",
    "projectId":  "summit-ehr",
    "taskId":  "WORKTREES-RULE",
    "title":  "Agent worktree location rule",
    "status":  "completed",
    "repositoryKey":  "github.com/summit-ehr/summit-ehr",
    "branch":  "update/worktrees-rule",
    "worktree":  "C:\\wsl$\\Ubuntu\\home\\hems\\projects\\summit-ehr\\.worktrees\\update\\worktrees-rule",
    "claimId":  "843bfa31-3541-4d70-95ad-a59865437df3",
    "startedAt":  "2026-09-28T16:51:40.1810881+05:00",
    "updatedAt":  "2026-09-28T12:08:34Z",
    "completedAt":  "2026-09-28T12:08:34Z",
    "fixCount":  0,
    "relatedTaskIds":  [

                       ],
    "overlapDecision":  "Distinct: overlaps are dependabot bumps, the retired feat/ai-chat PR and the old docs/foundation-drafts PR; none sets a worktree location rule.",
    "changeRequest":  {
                          "provider":  "github",
                          "id":  "153",
                          "url":  "https://github.com/Summit-EHR/summit-ehr/pull/153",
                          "state":  "merged",
                          "isDraft":  false,
                          "sourceBranch":  "update/worktrees-rule",
                          "title":  "docs(agents): keep every worktree under .worktrees/",
                          "updatedAt":  "2026-09-28T12:08:36Z",
                          "mergedAt":  "2026-09-28T12:08:34Z",
                          "closedAt":  "2026-09-28T12:08:34Z"
                      }
}
engineering-memory:metadata:end -->

# WORKTREES-RULE: Agent worktree location rule

## Summary
<!-- engineering-memory:summary:start -->
AGENTS.md rule: worktrees only under repo-root .worktrees/; .gitignore ignores /.worktrees/.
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
- bun test commit-attribution + check-workspace: 3 passed; git diff --check clean.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-09-28T16:51:40.1810881+05:00 — Task claimed.
- 2026-09-28T12:08:34Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
worktree must be on the ./worktrees 
<!-- engineering-memory:change-description:end -->
