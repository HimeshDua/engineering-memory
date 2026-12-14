<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "INFRA-CF-OPS",
  "title": "Trace sampling, DLQ and an account settings script",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "infra/cloudflare-ops",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/infra-cf-ops",
  "claimId": "4faa4577-0214-4b99-bb8b-3677afafb32c",
  "startedAt": "2026-12-14T16:59:53.5973609+05:00",
  "updatedAt": "2026-12-14T13:38:26Z",
  "completedAt": "2026-12-14T13:38:26Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Infra audit 2026-12-14 fix on its own files; open launch PRs 715-719 and older records cover other code",
  "changeRequest": {
    "provider": "github",
    "id": "726",
    "url": "https://github.com/marzigo/marzigo/pull/726",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "infra/cloudflare-ops",
    "title": "Infra savings: sampled traces, first-report dead letters, monthly restore check and a Cloudflare ops script (D1126, D1127, D1133)",
    "updatedAt": "2026-12-14T13:38:28Z",
    "mergedAt": "2026-12-14T13:38:26Z",
    "closedAt": "2026-12-14T13:38:26Z"
  }
}
engineering-memory:metadata:end -->

# INFRA-CF-OPS: Trace sampling, DLQ and an account settings script

## Summary
<!-- engineering-memory:summary:start -->
Cloudflare costs drop: traces are sampled, first-report failures land in their own dead-letter queue, AI answer files get an expiry prefix, the weekly restore check runs monthly, and one dry-run-first script applies the account settings.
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
- D1126: trace sampling 0.1 production, 0.05 staging; first-report DLQ per environment with its consumer.
- D1127: AI raw answers move to ai-raw/<org>/ for a lifecycle rule; scripts/infra/cloudflare-ops.sh (dry run by default) sets R2 lifecycle, Preview queue retention, DLQ queues and GitHub merge settings.
- D1133: restore check on the first Sunday of the month only; every Sunday still exports.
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
- Opus high review: no P1; nothing reads org/<org>/ai/ by prefix; runbook order and missing-value exit fixed; backup, queue-names and dead-letter tests 16 passed; dry run exit 0.
- Rebased on 78c489afe; own diff identical.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-14T16:59:53.5973609+05:00 — Task claimed.
- 2026-12-14T16:59:54.2912623+05:00 — Unplanned: not tied to a project goal
- 2026-12-14T17:44:39.2233517+05:00 — Local branch infra/cloudflare-ops ready for a draft PR; BLOCKER: create the two first-report DLQ queues (cloudflare-ops.sh --apply queues) before merge; owner picks the webhook retention window.
- 2026-12-14T18:38:14.0463586+05:00 — The two first-report dead-letter queues were created in Cloudflare (staging and production) before merge; merged to main with a merge commit after a main merge (logs and a separate runbook line); check job green on 0c26f34ee.
- 2026-12-14T13:38:26Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Before merge
Create the first report dead-letter queues, or the next staging deploy fails:
`bash scripts/infra/cloudflare-ops.sh --apply queues` from this branch's worktree (see `docs/runbooks/cloudflare-ops.md`).

## Why
Cloudflare spend and stored data grew with no limits (infra audit CF-02, CF-03, CFR-01, CFR-02, CFR-06, CFR-07, CFR-08).

## What changed
- Trace sampling: 10 percent in production, 5 percent in staging.
- First report failures land in their own dead-letter queue per environment, with a consumer and an ops alert.
- AI visibility raw answers move from `org/<org>/ai/` to `ai-raw/<org>/`, so a lifecycle rule can expire them. Nothing reads the old prefix.
- The weekly backup still exports every Sunday; the restore check into a scratch database runs on the first Sunday of the month only.
- `scripts/infra/cloudflare-ops.sh` (dry run by default, `--apply` per part) sets R2 lifecycle rules, Preview queue retention, the dead-letter queues and the GitHub merge settings. It never deletes.
- Runbooks: `cloudflare-ops.md`, leftovers in `marzigo.md`, and "What Previews do not test" in `e2e-staging.md`.
- D1126, D1127, D1133.

## How to test
- `bash scripts/infra/cloudflare-ops.sh` prints every check and change and changes nothing.
- `apps/jobs` backup, queue-names and dead-letter tests pass; `packages/core` visibility tests pass.

## Owner check
- Pick the webhook body retention window (the script defaults to 90 days).

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/726?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
