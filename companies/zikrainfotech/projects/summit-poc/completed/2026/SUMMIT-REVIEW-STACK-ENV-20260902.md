<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "SUMMIT-REVIEW-STACK-ENV-20260902",
  "title": "Document review stack environment requirements",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "codex/memory-review-stack-env-20260902",
  "worktree": "C:\\Users\\User\\Programming\\zikrainfotech\\summit-poc\\.worktrees\\memory-review-stack-env-20260902",
  "claimId": "5a0549f7-effe-4002-b9df-760477ddf82a",
  "startedAt": "2026-09-02T17:53:43.9978614+05:00",
  "updatedAt": "2026-09-02T17:54:26.4441333+05:00",
  "completedAt": "2026-09-02T17:54:26.4441333+05:00",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Memory-only operational clarification for the delivered stack; no code changes and distinct from the active reputation funnel task.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SUMMIT-REVIEW-STACK-ENV-20260902: Document review stack environment requirements

## Summary
<!-- engineering-memory:summary:start -->
Recorded the runtime environment requirements and live base-chain rules for the 13-PR review-management stack.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The stack was being treated as if every branch needed a separate environment and as if it introduced no new environment variables.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The branch count was conflated with deployment count, while the three Google Business Profile OAuth and token-encryption variables added by PR 3 were overlooked.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- One development environment is sufficient when the stack is tested sequentially; do not deploy multiple branches concurrently to the same Convex development deployment.
- Every worktree may reuse the same local values, but each worktree must be able to load its own ignored .env.local configuration.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Recorded GOOGLE_BUSINESS_CLIENT_ID, GOOGLE_BUSINESS_CLIENT_SECRET, and GOOGLE_BUSINESS_ENVELOPE_SECRET as the three new stack variables.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Google Business Profile connection, synchronization, and public review replies require the new variables. Summit reviews and most workspace UI do not.
- Existing NEXT_PUBLIC_APP_URL, GOOGLE_GENERATIVE_AI_API_KEY, GOOGLE_PLACES_API_KEY, and Telnyx variables are reused rather than newly introduced.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Verified the three additions from the review-stack-02 to review-stack-03 .env.example diff and traced later branch diffs for new environment reads.
- Verified live GitHub bases: PR 39 targets dev and PRs 40, 41, and 44 through 51 form the remaining immediate-predecessor chain.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-09-02T17:53:43.9978614+05:00 — Task claimed.
- 2026-09-02T17:54:20.4421544+05:00 — PRs 1 and 2 are merged into dev. PR 3 currently targets dev; PRs 4 through 13 target their immediate predecessor. Agents must verify the live PR base before syncing feedback fixes.
- 2026-09-02T17:54:26.4441333+05:00 — Task closed as completed: Environment and stack-base guidance recorded; no repository changes were required.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Document one reusable sequential development setup, three new Google Business Profile variables, reused existing service variables, and current branch-base discovery rules.
<!-- engineering-memory:change-description:end -->
