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
  "updatedAt": "2026-11-17T18:36:28.9887548+05:00",
  "completedAt": null,
  "fixCount": 7,
  "relatedTaskIds": [],
  "overlapDecision": "No open PR touches default-template copying or clinic-setup's templates step; matches are older merged work in the same area.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-571: Copy the default templates to a new clinic

## Summary
<!-- engineering-memory:summary:start -->
Get started now has a required Intake paperwork step that sends a new clinic to the Library and then to Visit types, and the console no longer calls templates ready.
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
- Step is required; done when an active visit type sends a published packet. Console step renamed Fill the template Library.
- Superseded the auto-add plan: team (Himesh, Maryam, Abdullah) chose a Get started step; clinics choose from the Library. Auto-add commit kept on local branch backup/sdev-571-auto-add.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. New default-templates/starter.ts addStarterTemplates, called by the clinic setup templates step after provision.
2. 2. Optional internal guard hook in lifecycleForm and mutatePacket, run after the clinic read, so the already-added check and the write are atomic under the clinic ifMatch.
3. 2. use-setup-data reads the clinic published packets so an archived or removed picked packet does not count (Codex finding).
4. 3. Console create step and failure messages renamed to Fill the template Library.
5. Current fix 1: core checklist Intake paperwork step (id templates) after Visit types; Add from Library (Primary care set) when no own packet, else Pick a packet. Earlier auto-add fixes are superseded.
6. Current fix 4: use-setup-data claims completion only after the newest reload finishes (stale packets on Try again, and overlapping retries; Astra findings).
7. Dedupe (0e7fe1f0f): booking, kiosk, the visit type picker and the checklist share core isPublishedPacket; the checklist now also needs a packet's url and version, as booking does
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/api default-templates/starter.ts, management/clinic-setup.ts, management/default-templates.ts, forms/service.ts+types.ts, intake-packets/service.ts+types.ts, and tests.
- Current: packages/core clinic-setup/checklist.ts; web get-started/use-setup-data.ts, console-model.ts, clinic-create-dialog.tsx; api management/clinic-setup.ts message; tests.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- biome check and tsc clean; 220 API tests pass (default-templates, forms, intake-packets, clinic-setup, organizations, app); race tests fail without the guard.
- Live local Medplum: one run added 19 forms and 7 packets in 3.9 s, rerun added 0; two runs at once added 26 and 0 with 26 distinct origins.
- Codex second opinion: first review found a real concurrent double-add (fixed); re-review approved with no findings.
- Codex review found an archived-packet gap and a weak test (both fixed); re-review approved. No browser check run.
- Current: tsc and biome clean; 187 tests pass across core checklist, web get-started/setup-card/settings-nav/admin, and API clinic-setup/organizations/admin-clinics.
- Astra/high found the stale-reload and overlapping-retry bugs (both fixed, mutation-tested); Luna copy review had no findings. Related tests 114-188 pass, tsc and biome clean.
- Dedupe: tsc build clean; biome clean on touched files (index.ts error predates the branch); 204 related tests pass
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-17T16:51:46.4568398+05:00 — Task claimed.
- 2026-11-17T17:17:36.9170815+05:00 — Committed f4ce2bd57 on fix/sdev-571-new-clinic-templates; not pushed, no PR yet (awaiting approval).
- 2026-11-17T17:36:51.6808975+05:00 — Plan changed to Get started step; committed 82d0cfd5a on fix/sdev-571-new-clinic-templates; not pushed, no PR yet.
- 2026-11-17T18:27:44.9409746+05:00 — Commits 82d0cfd5a, 39ce90d87, 8dd3ae141 on fix/sdev-571-new-clinic-templates; branch web runs on :3000 (stack web stopped) for browser review; not pushed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
