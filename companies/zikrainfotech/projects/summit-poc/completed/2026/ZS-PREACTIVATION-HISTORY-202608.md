<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "ZS-PREACTIVATION-HISTORY-202608",
  "title": "Document pre-activation project history",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "memory/preactivation-history-202608",
  "worktree": "C:\\Users\\User\\.engineering-memory\\historical\\zscribe-v2\\preactivation-202608",
  "claimId": "afac7cd6-3079-48f6-a9da-d2170f0d3993",
  "startedAt": "2026-08-28T19:36:48.4003971+05:00",
  "updatedAt": "2026-08-28T19:39:43.2739313+05:00",
  "completedAt": "2026-08-28T19:39:43.2739313+05:00",
  "fixCount": 10,
  "relatedTaskIds": [],
  "overlapDecision": "Supplemental detail for ZS-CODEX-RETRO-20260815-18. This historical documentation does not claim live product work.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# ZS-PREACTIVATION-HISTORY-202608: Document pre-activation project history

## Summary
<!-- engineering-memory:summary:start -->
Detailed historical ledger for meaningful ZScribeV2 Codex work completed from 2026-08-15 through 2026-08-18 before Engineering Memory was fully active. Delivery states were checked against live Git and GitHub on 2026-08-28.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Several completed, merged, open, local-only, and development-only tasks existed in Codex history but were absent from the ZScribeV2 project memory.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The engineering-memory registry was activated during this period, after the earlier tasks had already started or finished.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Keep this record historical and separate from live branch ownership. Record each task with its verified delivery state and do not duplicate existing COLORFUL-CARDS or ignored-seeder copy records.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Recovered the development Convex deployment after featureFlags frontend/backend drift by wiping only dev:tough-gerbil-644, synchronizing functions, and verifying featureFlags:getMyFeatures was public; no reseed or persistent source change.
2. Completed staff and patient messaging integration while preserving send-time authenticated uploads and attachment-only messages through dev conflict resolution; PR 258 merged.
3. Completed microsite trust and conversion work, including portal feature-flag gating, privacy, provider visibility, timezone handling, truthful booking actions, and semantic dev merges; PR 262 merged.
4. Completed E18 feedback integrity and compliance with duplicate-send fencing, reconciliation validation, immutable expiry, audit privacy, truthful kiosk ratings, and merge repair; PR 270 merged.
5. Completed E18 audit observability integration while preserving audited document access and the newer authenticated attachment flow; PR 273 merged.
6. Fixed majority-transition notification ownership so multiple guardian access rows produce one patient-level staff fallback when clinic email is unavailable; PR 264 merged.
7. Cleaned and hardened early-access admin listing coverage and added an explicit safe Convex pagination return validator; PR 286 merged.
8. Improved the analytics dashboard by removing brittle tests and comments, preserving legitimate zero values, hiding empty panels and tabs, and adding a restrained whole-range empty state; PR 287 remains open.
9. Added and exercised the ignored full clinic seeder with 10 patients, 3 providers, 3 support staff, broad linked data, idempotence, provenance, cleanup, and bounded verification; codex/full-clinic-seeder remains local-only at f1c3a4ee.
10. Added Cursor-local ignore rules directly to dev in commit 51e91cf1 and diagnosed the local Settings 404 without unsupported attribution or a product change.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Convex development deployment; messaging; public microsite; feedback delivery; audit logs; guardian majority reminders; early-access admin queries; analytics dashboard; repository ignore rules; and local ignored seeding tools.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Current-state audit on 2026-08-28 used git worktree list, a date-bounded git log, and GitHub PR queries. Historical task evidence includes focused and full tests, Biome, diff checks, and selected user-authorized typechecks.
- No product tests, typecheck, build, server, or browser validation were run for this memory-only backfill.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-08-28T19:36:48.4003971+05:00 — Task claimed.
- 2026-08-28T19:39:35.2027835+05:00 — Backfilled pre-activation ZScribeV2 Codex work and cross-checked live delivery states without touching product code, live branches, commits, or pull requests.
- 2026-08-28T19:39:43.2739313+05:00 — Task closed as completed: Pre-activation ZScribeV2 work is documented with current delivery states.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
