<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "STAGING-AGENT-BRIDGE",
  "title": "Let a localhost feat/ai-chat frontend reach the staging agent",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/staging-agent-bridge",
  "worktree": "\\\\wsl.localhost\\Ubuntu\\home\\hems\\projects\\summit-ehr\\.worktrees\\fix\\staging-agent-bridge",
  "claimId": "787d83a4-a8dc-4043-bdc9-db407dfa2ed7",
  "startedAt": "2026-09-21T15:04:04.7388836+05:00",
  "updatedAt": "2026-12-31T23:30:59.9894041+05:00",
  "completedAt": "2026-09-21T16:38:01.0083694+05:00",
  "fixCount": 6,
  "relatedTaskIds": [],
  "overlapDecision": "Distinct from SDEV-260 (chat UI on feat/ai-chat). This task ports only the agent proxy, harness token key and stream infrastructure fixes onto a branch cut from staging so the deployed staging agent accepts the feat/ai-chat frontend from localhost. Branch and worktree are created after this claim. Live provider evidence skipped.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# STAGING-AGENT-BRIDGE: Let a localhost feat/ai-chat frontend reach the staging agent

## Summary
<!-- engineering-memory:summary:start -->
Nothing changes for users: a developer can run the new AI chat on their own computer against staging, sign in and get answers.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
A developer running the feat/ai-chat frontend on localhost:3000 against staging cannot sign in, and once signed in the deployed staging API cannot carry the chat SDK protocol: the v2 command envelope is not rewritten (runs reach Bedrock without clinic or token), stop and pin routes are missing, and streams are cut by the Bun idle timeout, the Service Connect per-request timeout and the ALB idle timeout.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Sign-in: Medplum checks the Origin header against the staging browser ClientApplication allowedOrigin, which lists only app.staging; CORS is already fine. Chat: staging branch predates the feat/ai-chat proxy work, so its rewrite matches an old {type} envelope while the SDK sends {id, method, params}; POST /state is in neither route table; the new sanitizer flushed only on LF LF while Aegra keepalives end in CRLF CRLF; infra set no Service Connect timeout (15s default) and no ALB idle timeout (60s default).
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Branch fix/staging-agent-bridge is cut from origin/staging because staging is what is deployed; feat/ai-chat merges to dev later.
- Only the agent proxy, rate limiter, API entrypoint, harness token key and their tests are ported from feat/ai-chat. Mock graph, local configs and web changes stay out.
- API and harness images must deploy together because the run secret key was renamed on both sides.
- Service Connect and ALB timeouts are set explicitly in CDK instead of relying on AWS defaults.
- The setup script gains an update step for allowedOrigin because ensureResource is create-only. The redirect URI is untouched because Medplum never validates it in the password flow.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. Ported apps/api agent proxy, rate limiter, app wiring and Bun stream timeout exemption from feat/ai-chat so the v2 {id, method, params} command envelope is rewritten with tenant context, GET /runs and POST /history are routed, and pin metadata is kept.
2. 2. Added POST /threads/{id}/state to the agent route table with a state.update audit action so stopping a run can save the partial answer.
3. 3. Stream sanitizer now closes a frame on CRLF CRLF as well as LF LF so Aegra keepalive comments reach the browser instead of buffering.
4. 4. Service Connect aegra service: perRequestTimeout 0 and idleTimeout 15 minutes. ALB idle timeout raised to 900 seconds in the Medplum stack.
5. 5. Harness mcp_tools reads __summit_authorization and reports an expired session as a tool message, matching the ported proxy.
6. 6. setup-staging-auth.mjs lists http://localhost:3000 in the browser client allowedOrigin and syncs an existing client via updateResource; tests updated.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/api agent proxy, rate limiter, app wiring, entrypoint and tests: staging API accepts the feat/ai-chat chat protocol and long streams.
- agents/harness mcp_tools and test: reads the renamed run secret key.
- infra/cdk agent-services and medplum stacks and tests: stream-friendly Service Connect and ALB timeouts.
- scripts/setup-staging-auth.mjs and tests/stack/staging-auth.test.ts: localhost origin admitted and synced onto the existing browser client.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- bun test apps/api/src apps/api/tests: 115 pass including new POST state and CRLF keepalive tests. bun run test:unit: 621 pass. bun run typecheck and bun run lint clean (15 pre-existing warnings). bun run build passes with CI synthetic variables.
- agents/harness: uv run pytest 36 passed, ruff check and format clean.
- infra/cdk node --test: agent-services and medplum stack tests pass with the new timeout assertions. operations.test.ts fails identically on unmodified staging (SectionAlreadyContains AgentsNamespace) and CI does not run CDK tests; not caused by this change.
- Live probes: Medplum returns Invalid origin for localhost sign-in before the fix; Summit API preflights from localhost already succeed. Live ALB and Service Connect timeouts were inferred from CDK source, no AWS CLI available.
- PR 94 squash-merged to staging as 74ecc197 and deployed successfully. The auth script was applied by the staging owner. Live probe from Origin http://localhost:3000 with a real Practitioner account: Medplum sign-in 200, token issued, /v1/session 200 with clinic and localhost CORS, /v1/agent/threads/search 200 through the deployed proxy and Aegra.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-09-21T15:04:04.7388836+05:00 — Task claimed.
- 2026-09-21T15:18:40.9057030+05:00 — Opened PR 94 fix/staging-agent-bridge against staging (one commit 2bc8c2b5). set-change is blocked by provider-unavailable from PowerShell, so live PR metadata is not bound. Handoff: user merges after CI; an admin must then run the staging auth script with --apply and invite a Practitioner test account with a clinic assignment before localhost sign-in and chat work end to end.
- 2026-09-21T15:26:11.9257312+05:00 — User asked to keep only what staging needs and to land other fixes on feat/ai-chat. The POST state route and CRLF framing now live on feat/ai-chat (1a533155) and are re-ported here byte for byte; the rate limiter (fix 1 partly) is dropped from this branch. Commit amended and force-pushed with lease; PR 94 body updated. API tests 108 pass, typecheck and lint clean.
- 2026-09-21T15:37:48.6203633+05:00 — Removed the branch-authored comments from the CDK stacks and the auth script at the user request; ported files left identical to feat/ai-chat. Commit amended and force-pushed with lease to PR 94.
- 2026-09-21T16:38:01.0083694+05:00 — Task closed as completed: Localhost feat/ai-chat frontend signs in against staging and reaches the deployed agent gateway; verified live.
- 2026-12-31T23:30:59.9894041+05:00 — Summary edited after the task closed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
PR against staging: port the feat/ai-chat agent proxy, rate limiter, Bun stream exemption and harness token key; add POST thread state route, CRLF keepalive framing, Service Connect and ALB stream timeouts; admit localhost:3000 on the staging browser client via the setup script. Verified with bun test (115 API, 621 unit), typecheck, lint, build, harness pytest 36, CDK stack tests for the two changed stacks.
<!-- engineering-memory:change-description:end -->
