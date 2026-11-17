<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-571",
  "title": "Copy the default templates to a new clinic",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-571-new-clinic-templates",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-571",
  "claimId": "ee231255-f294-4093-96a0-a24cf3b0d3d9",
  "startedAt": "2026-11-17T16:51:46.4568398+05:00",
  "updatedAt": "2026-11-17T17:17:36.9170815+05:00",
  "completedAt": null,
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "No open PR touches default-template copying or clinic-setup's templates step; matches are older merged work in the same area.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-571: Copy the default templates to a new clinic

## Summary
<!-- engineering-memory:summary:start -->
A new clinic now starts with Summit intake forms and packets as its own, so Visit types and other pickers have packets on day one.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Creating a clinic reports the default templates as copied, but the new clinic has nothing to pick: the Visit types packet picker is empty.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The setup step works (local clinics got all locked default copies at creation), but commit 2cb0f0b97 on 13 Nov made pickers offer only the clinic own templates, which a default becomes only once added from Settings > Library; a new clinic holds only hidden locked copies.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Setup adds the Primary care set (all default intake forms and packets) as clinic-own, published; note templates stay opt-in (Himesh chose this 2026-11-17).
- Console Update default templates stays provision-only; existing clinics keep their own Library choices.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. New default-templates/starter.ts addStarterTemplates, called by the clinic setup templates step after provision.
2. 2. Optional internal guard hook in lifecycleForm and mutatePacket, run after the clinic read, so the already-added check and the write are atomic under the clinic ifMatch.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/api default-templates/starter.ts, management/clinic-setup.ts, management/default-templates.ts, forms/service.ts+types.ts, intake-packets/service.ts+types.ts, and tests.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- biome check and tsc clean; 220 API tests pass (default-templates, forms, intake-packets, clinic-setup, organizations, app); race tests fail without the guard.
- Live local Medplum: one run added 19 forms and 7 packets in 3.9 s, rerun added 0; two runs at once added 26 and 0 with 26 distinct origins.
- Codex second opinion: first review found a real concurrent double-add (fixed); re-review approved with no findings.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-17T16:51:46.4568398+05:00 — Task claimed.
- 2026-11-17T17:17:36.9170815+05:00 — Committed f4ce2bd57 on fix/sdev-571-new-clinic-templates; not pushed, no PR yet (awaiting approval).
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
