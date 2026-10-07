<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "SUMMIT-REPUTATION-REQUEST-FUNNEL-20260831",
  "title": "Add feedback request lifecycle funnel to reputation dashboard",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "memory/reputation-request-funnel-20260831",
  "worktree": "C:\\Users\\User\\.engineering-memory\\historical\\summit-ehr\\reputation-request-funnel-20260831",
  "claimId": "03404989-cf45-4e4a-a284-4b6d3db30858",
  "startedAt": "2026-08-31T23:14:44.0309856+05:00",
  "updatedAt": "2026-10-07T22:26:19.8562328+05:00",
  "completedAt": "2026-10-07T22:26:19.8562328+05:00",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Planned follow-up on the open review-stack PR 51. This memory-only handoff does not claim the existing branch or committed layout-header work; it records the unfinished user-requested funnel implementation.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SUMMIT-REPUTATION-REQUEST-FUNNEL-20260831: Add feedback request lifecycle funnel to reputation dashboard

## Summary
<!-- engineering-memory:summary:start -->
Planned follow-up for review-stack-13-ai-reply-ui: add a bottom-most feedback-request lifecycle panel without changing the existing top four Reputation stats. No funnel implementation has been delivered yet.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Staff need counts and drilldowns for feedback links that were not opened, opened without a submission, or submitted. The All Reviews page cannot represent non-submitters because those patients have no review row.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Feedback request lifecycle fields and partial pipeline calculations already exist, but the dashboard does not render an actionable mutually exclusive lifecycle view.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Place the panel as the bottom-most lower-priority section on the main Reputation dashboard; preserve the current top four summary cards.
- Classify lifecycle state server-side in mutually exclusive order: submitted, canceled, expired, opened without submission, not opened, then pending.
- Lifecycle rows may open a bounded filtered request drilldown; return safe display fields only and never expose request tokens, raw documents, email, or phone.
- 2026-09-07 clarification, verified against feat/reputation-lifecycle-insights at 49544a6c: lifecycle states classify feedbackRequests, which exist before a patient opens or submits feedback. The main Reputation dashboard has a Feedback requests panel below Delivery operations; these controls do not filter All Reviews. Only not_opened, opened_without_submission, and submitted are selectable. Rows show recipient name, channel, and sent/opened/submitted time, with no review-content action. Expired and canceled are separate footer counts; pending has no selectable group. No change is needed for the concern that unsubmitted reviews cannot be viewed; the panel displays request metadata. This conclusion does not establish that the entire branch is bug-free.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Planned touchpoints: Reputation dashboard page, reputationFeed getRail/railStats lifecycle projection, a bounded lifecycle drilldown query, and focused regression tests. No files changed yet.
- Planned touchpoints: Reputation dashboard page, reputationFeed getRail and railStats lifecycle projection, a bounded lifecycle drilldown query, and focused regression tests. No files changed yet.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Repository paths and existing lifecycle ownership were traced in the source conversation. No implementation tests, typecheck, build, server, or browser validation were run because the implementation did not complete.
- 2026-09-07 read-only clarification: inspected requestLifecycle.ts classification, queries.ts listReputationRequestLifecycle reading feedbackRequests and returning safe metadata, railStats.ts state counts, and feedback-request-lifecycle-panel.tsx with overview placement. No code changes, tests, build, typecheck, server startup, or browser validation. See completed SUMMIT-REP-LIFECYCLE-EXTRACT-20260904 and SUMMIT-REP-LIFECYCLE-DELIVERY-20260904 for later implementation and delivery history; the original planned-work summary predates those records.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-08-31T23:14:44.0309856+05:00 — Task claimed.
- 2026-09-01T12:36:41.4204744+05:00 — User explicitly requested implementation after choosing bottom-most placement; the prior task ended before any funnel code or verification was completed. Resume as planned work, not as delivered work.
- 2026-10-07T22:26:19.8562328+05:00 — Task closed as completed: Closed on user request 2026-10-07: old task with no PR on its branch; no further work planned.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Add a lower-priority feedback request lifecycle funnel to the bottom of the Reputation dashboard, with exclusive counts and safe filtered drilldowns for not opened, opened without feedback, and submitted requests.
<!-- engineering-memory:change-description:end -->
