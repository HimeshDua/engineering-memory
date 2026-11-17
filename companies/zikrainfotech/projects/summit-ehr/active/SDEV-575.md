<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-575",
  "title": "Fix the red Patient texts Failing tile",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-575-texts-tile",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/fix/sdev-575-texts-tile",
  "claimId": "e959e41e-2e9b-44e5-a5cb-8342ab95b063",
  "startedAt": "2026-11-17T20:37:02.4442780+05:00",
  "updatedAt": "2026-11-17T20:41:56.3021475+05:00",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "No open PR touches admin health or the Telnyx transport; possible overlaps are unrelated branches",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-575: Fix the red Patient texts Failing tile

## Summary
<!-- engineering-memory:summary:start -->
The admin console no longer shows Patient texts as Failing when Telnyx refuses made-up or foreign patient numbers.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
A-11: admin dashboard showed Patient texts 0.0% delivered, Failing on staging.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Staging texts went to fake or foreign numbers (+1 453, +1 555, +1 246). Telnyx refused them at submit; the transport stored SMS_PROVIDER_REJECTION, which health counts as a service failure.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Map Telnyx 4xx codes 40309, 40310, 40319 to SMS_DESTINATION_UNSUPPORTED; keep key, sender and 10DLC refusals as service failures. Keep PROVIDER_UNAVAILABLE counted as failing (missing config is an outage).
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. Telnyx number refusals recorded as SMS_DESTINATION_UNSUPPORTED; staff see a check-the-number reason.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- bun test telnyx, admin-health, delivery-history pass; new transport test fails without the fix; biome check and api/web tsc clean.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-17T20:37:02.4442780+05:00 — Task claimed.
- 2026-11-17T20:41:26.2039985+05:00 — Committed 613b148fa on fix/sdev-575-texts-tile; not pushed, awaiting approval.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
