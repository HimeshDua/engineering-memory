<!-- engineering-memory:metadata:start
{
    "schemaVersion":  1,
    "companyId":  "zikrainfotech",
    "projectId":  "summit-ehr",
    "taskId":  "AI-CHAT-DEPLOYMENT-GUIDANCE-20260925",
    "title":  "Reconcile AI chat deployment configuration guidance",
    "status":  "completed",
    "repositoryKey":  "github.com/summit-ehr/summit-ehr",
    "branch":  "dev",
    "worktree":  "\\\\wsl.localhost\\Ubuntu\\home\\hems\\projects\\summit-ehr",
    "claimId":  "8a12fdab-d3c2-429d-9567-9c4a75b8909d",
    "startedAt":  "2026-09-25T23:15:47.6541577+05:00",
    "updatedAt":  "2026-09-25T23:15:50.0242923+05:00",
    "completedAt":  "2026-09-25T23:15:50.0242923+05:00",
    "fixCount":  0,
    "relatedTaskIds":  [

                       ],
    "overlapDecision":  "Read-only deployment and developer setup guidance from the 2026-09-25 conversation. SDEV-260 owns the AI chat implementation; this record makes no code or deployment claim. Live provider overlap was skipped after the CLI validation failure.",
    "changeRequest":  null
}
engineering-memory:metadata:end -->

# AI-CHAT-DEPLOYMENT-GUIDANCE-20260925: Reconcile AI chat deployment configuration guidance

## Summary
<!-- engineering-memory:summary:start -->
2026-09-25 read-only guidance: deployed AI chat requires a connected web app, Summit API, private agent runtime, MCP, and Bedrock access. The staging agent can use AWS IAM permissions without a permanent Bedrock key in the browser. Production still needs its own agent deployment, IAM permission, service URLs, and application configuration. Local worktrees do not inherit one another's ignored .env.local files; make seed configures local services and is not a shared staging-chat switch. This was configuration analysis, not a production deployment or acceptance test.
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
- Keep make seed focused on local test data and local service URLs. Developers who want staging chat from a local web app should use an explicit staging configuration with the matching staging Medplum project/client pair and staging Summit API endpoint; local agent runs need developer AWS access.
- The deployed agent should use an environment-specific IAM role for Bedrock; AUTH_TYPE=custom uses Summit session and clinic verification. Do not infer production readiness from a working local web app pointed at staging.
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
- 2026-09-25: Reviewed the conversation findings and current PR state only. No deployment, end-to-end chat test, typecheck, build, or browser validation was performed for this guidance.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-09-25T23:15:47.6541577+05:00 — Task claimed.
- 2026-09-25T23:15:50.0242923+05:00 — Task closed as completed: Read-only deployment guidance recorded; no implementation or deployment performed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
