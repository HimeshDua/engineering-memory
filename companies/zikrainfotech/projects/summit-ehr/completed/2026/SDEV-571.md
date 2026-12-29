<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-571",
  "title": "Copy the default templates to a new clinic",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-571-new-clinic-templates",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-571",
  "claimId": "ee231255-f294-4093-96a0-a24cf3b0d3d9",
  "startedAt": "2026-11-17T16:51:46.4568398+05:00",
  "updatedAt": "2026-12-29T22:26:21.6724375+05:00",
  "completedAt": "2026-11-17T22:07:44.4216362+05:00",
  "fixCount": 7,
  "relatedTaskIds": [],
  "overlapDecision": "No open PR touches default-template copying or clinic-setup's templates step; matches are older merged work in the same area.",
  "changeRequest": {
    "provider": "github",
    "id": "868",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/868",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/sdev-571-new-clinic-templates",
    "title": "Get started tells a new clinic to add intake paperwork from the Library",
    "updatedAt": "2026-11-17T17:02:40Z",
    "mergedAt": "2026-11-17T17:02:35Z",
    "closedAt": "2026-11-17T17:02:35Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-571: Copy the default templates to a new clinic

## Summary
<!-- engineering-memory:summary:start -->
A new clinic's Get started now has an Intake paperwork step that sends it to the Library's Primary care set and then to Visit types, so the empty packet picker no longer leaves clinics stuck.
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
- Dedupe: core intake/packet-contract.ts isPublishedPacket, used by api kiosk/catalog.ts, scheduling/booking-intake.ts, web settings-forms.tsx and use-setup-data.ts.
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
- 2026-11-17T18:52:01.1333157+05:00 — After screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-11-16\SDEV-571-after.png
- 2026-11-17T19:03:07.0435186+05:00 — Ready for review: PR 868 open against dev, waiting on reviewers
- 2026-11-17T22:07:16.4132696+05:00 — PR 868 merged into dev on 2026-11-17 with CI green; task complete.
- 2026-11-17T22:07:19.6705846+05:00 — Follow-up, not in scope: once a clinic has one own packet nothing links to the Primary care set; the Library banner and Starter sets menu entry show only with 2+ sets. Proposed: show the Add the rest banner with one set. Needs a product call.
- 2026-11-17T22:07:44.4216362+05:00 — Task closed as completed: PR 868 merged into dev
- 2026-12-29T22:26:21.6724375+05:00 — Change request state refreshed: open to merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
A new clinic's Get started now has an **Intake paperwork** step. It sends the clinic to the Library to add packets, and then to Visit types to pick one. Ticket: [SDEV-571](https://projects.z360.cloud/summit-ehr/browse/SDEV-571/).

The ticket said a new clinic has no templates. It does: setup copies Summit's defaults as locked copies. But the visit type picker shows only the clinic's own packets, so a new clinic saw an empty list and no hint why. As agreed with Maryam and Abdullah, the clinic now adds its own packets from the Library, and Get started tells it to.

## Screenshots

Get started for a clinic just made in the console. Intake paperwork is step 5 of 7:

<img width="1280" alt="Get started for a new clinic with the Intake paperwork step: No intake packets yet" src="https://github.com/user-attachments/assets/066faed2-80e1-42b5-916d-9ae358fd3a71" />

The step opens the Library's Primary care set, which adds every packet and form at once:

<img width="1280" alt="Library Primary care starter set with seven packets, none added yet" src="https://github.com/user-attachments/assets/67e67b48-c12e-450e-b8f9-5385d505f626" />

The console's setup step is renamed to say what it does:

<img width="576" alt="New clinic dialog with the step Fill the template Library" src="https://github.com/user-attachments/assets/986dd6bc-ddca-449b-ad7a-6811e4337f60" />

## What changed

- **New Get started step, Intake paperwork.** It is done once an active visit type sends a published packet. Until then it says what is missing:
  - no packets of the clinic's own: **Add from Library**, opening the Primary care set;
  - no visit types: **Add a visit type**;
  - packets but none picked: **Pick a packet**, opening Visit types.
- **Archived packets don't count.** A visit type whose packet was archived since does not finish the step, because booking would refuse it.
- **The console's list counts it too.** A clinic shows as set up only when this step is done (7 steps, was 6).
- **Console wording.** "Copy default templates" is now "Fill the template Library", with matching failure text.
- **One "published packet" rule.** Booking, the kiosk, the visit type picker and Get started now share one core check: active, with a url and version.

## Review notes

- **Try again.** Each read keeps its last answer while it reloads, so Get started waits for every read of a reload before it calls setup finished. Only the newest Try again can finish it. Without this, an old packet list could mark setup done.
- **Locked default copies stay hidden from the picker.** This PR keeps that rule. It only tells the clinic how to get packets of its own.
- **Clinics set up before this PR** may now show 6 of 7 until a visit type sends a packet.

<!-- codesmith:footer -->
---
<a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1797515500&installation_model_id=432349&pr_number=868&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F868&signature=3c3afef153235d93e352eee87a4e71d98c53a2821261cfebe821945f8d40ec5b"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark-3x.png" width="190" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/868?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
