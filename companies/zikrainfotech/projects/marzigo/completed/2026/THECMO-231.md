<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-231",
  "title": "Z360 video limit issue - billing",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-231-media-key-alert",
  "worktree": "/home/hems/projects/marzigo/.worktrees/thecmo-231",
  "claimId": "2686103e-1581-474d-8d3f-8a1c910a3d63",
  "startedAt": "2026-12-11T14:41:48.1594306+05:00",
  "updatedAt": "2026-12-17T22:37:07.1740986+05:00",
  "completedAt": "2026-12-17T22:37:07.1740986+05:00",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Matches are keyword hits; THECMO-205 is the Zernio balance, this is Marzigo's own OpenRouter key spending cap",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-231: Z360 video limit issue - billing

## Summary
<!-- engineering-memory:summary:start -->
Explains why media tools stopped for every business: Marzigo's own OpenRouter production budget ran out, not the customer's wallet; the top-up belongs to billing, and a code follow-up for a team alert is proposed.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
On 2026-12-11 a Z360 teammate could not make a video (call_01M9J6VBYA5NE9R3RY4S5ZQZAZ): Marzigo said the media tools were paused, with $87.69 in Z360 credits and $0 charged. The AI said the team was notified, but no alert path exists for this error, and the nightly key check warns only under $5 left, less than one best-quality video hold.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Marzigo uses one OpenRouter key for every business, in the Marzigo Production workspace. Its spending cap was reached, so OpenRouter answered 402 or 403 with a limit_source, which packages/adapters/openrouter/client.ts limitError maps to key_or_budget_limit (read in code, not yet confirmed in the OpenRouter dashboard). Per-business wallets never see this cap. The error only logs console.warn openrouter_rate_limited; the support fault hook runs only when a handler throws.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Billing owns the fix: raise the key limit or workspace budget (CMO Default guardrail, D204), add auto top-up, keep a cap sized to about a month of media.,Proposed code follow-up: one team alert per hour on key_or_budget_limit (pattern of team.media_over_hold, D877), hourly key check with a higher warning line, and the notify wording only when the alert is real.,Rejected: a budget check before every media call, since it adds delay and still races with calls in flight.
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
- Read the error path on origin/main in client.ts, apps/jobs/src/media.ts and the support fault hook.,Not run: production usage DB read (permission denied) and OpenRouter dashboard check (no access); the Marzigo connector does not cover Z360.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-11T14:41:48.1594306+05:00 — Task claimed.
- 2026-12-11T14:42:11.9008214+05:00 — Root cause found in code and ticket description written; handed to billing for the top-up; code follow-up not started and no branch created.
- 2026-12-17T22:37:07.1740986+05:00 — Task closed as completed: Investigation only, top-up handed to billing; the proposed team alert was never started and has no branch.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
