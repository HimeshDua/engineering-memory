<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "LOCAL-SUMMIT-ANONYMITY-CONSENT-20260827",
  "title": "Separate anonymous kiosk feedback from public sharing consent",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "feat/summit-in-app-review-replies",
  "worktree": "C:\\Users\\User\\Programming\\zikrainfotech\\summit-poc\\.worktrees\\feat\\summit-in-app-review-replies",
  "claimId": "4b3bcb27-06fe-42eb-9cf7-2de44572e703",
  "startedAt": "2026-08-27T23:18:17.9219577+05:00",
  "updatedAt": "2026-12-31T23:29:28.3695558+05:00",
  "completedAt": "2026-08-27T23:45:14.4193159+05:00",
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "Distinct follow-up correcting anonymity semantics in the existing user-owned worktree.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# LOCAL-SUMMIT-ANONYMITY-CONSENT-20260827: Separate anonymous kiosk feedback from public sharing consent

## Summary
<!-- engineering-memory:summary:start -->
Staff see the real reason they cannot reply to a piece of feedback: feedback from a named patient is no longer described as anonymous kiosk feedback.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Named, request-linked Summit feedback appeared with an anonymous-kiosk no-reply explanation in the reputation workspace.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Live Robert fixture is isAnonymous=false, source appointment_completed, patient/request linked, and has no public consent. Consent is correctly isolated to public publication. Dev seed created zero portal access rows, so compact reply state became not_eligible, while review-workspace hard-coded anonymous kiosk copy for every not_eligible state. Two fixture rows also modeled impossible anonymous appointment-request responses.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- None recorded.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Modeled development reputation fixtures as explicit identified_request or anonymous_kiosk states. Identified no-consent feedback now has patient, request, submitting portal account, and active organization access linkage. True anonymous fixtures are kiosk-only and contain no identity or request linkage. Cleanup removes only marked fixtures plus dependent reply and inbox records.
2. Changed the Summit review workspace to load the exact server eligibility reason instead of labeling every unavailable internal review as anonymous kiosk feedback. Public consent remains independent from staff visibility and private reply eligibility; production authorization and delivery gates were not weakened.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- TDD red run: 11 passed and 4 failed before implementation. Final focused run: 15 passed, 0 failed, 154 assertions. Broader reputation suite: 96 passed, 0 failed, 372 assertions. Scoped Biome checked 6 files with no fixes. git diff --check passed; no unmerged files or conflict markers.
- Convex dev sync completed on beloved-reindeer-818 with typecheck disabled. Development seed repair produced 14 marked requests, 10 identified no-consent responses, and 2 identity-free anonymous kiosk responses. Robert replacement row is identified, request-linked, portal-linked, and has one active access row.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-08-27T23:18:17.9219577+05:00 — Task claimed.
- 2026-08-27T23:18:21.7591683+05:00 — Task rebound: Bind the claimed follow-up to the user-requested feature worktree and branch.
- 2026-08-27T23:30:42.7483816+05:00 — Task resumed.
- 2026-08-27T23:45:14.4193159+05:00 — Task closed as completed: Root cause fixed, malformed development fixtures replaced, scoped and broader tests passed, and live development data verified.
- 2026-12-31T23:29:28.3695558+05:00 — Summary edited after the task closed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
