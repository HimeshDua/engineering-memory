<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "PATIENT-MESSAGE-SETTINGS-LIST",
  "title": "Patient message recipient settings list",
  "status": "change_open",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "codex/patient-message-settings-list",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/patient-message-settings-list",
  "claimId": "cbb97367-ccca-46e1-a1db-542a29001523",
  "startedAt": "2026-11-27T16:28:53.9609020+05:00",
  "updatedAt": "2026-11-27T19:31:24.7928656+05:00",
  "completedAt": null,
  "fixCount": 3,
  "relatedTaskIds": [],
  "overlapDecision": "New approved provider switch and rename settings design. Historical SDEV-447 added the old workflow and SDEV-644-EDGE is patient-facing edge UI.",
  "changeRequest": {
    "provider": "github",
    "id": "1121",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/1121",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "codex/patient-message-settings-list",
    "title": "feat(settings): manage patient message recipients in a list",
    "updatedAt": "2026-11-27T12:15:12Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# PATIENT-MESSAGE-SETTINGS-LIST: Patient message recipient settings list

## Summary
<!-- engineering-memory:summary:start -->
Staff can switch providers on or off and edit the name patients see in Patient messages settings.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Patient messages settings showed only providers someone had added through an Add provider dialog, so staff could not see every provider or switch who patients may reach at a glance (issue 1125).
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not a defect: the old settings stored only published destinations, so a provider existed there only after it was added.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- A list of every clinic provider, each with a switch and a pencil to edit the name patients see; built in Codex from an approved interactive artifact.
- Public names save separately from on/off; patients can always message the care team; switching a provider off stops only new conversations.
- Renaming an enabled provider keeps its recipient ID, so the patient picker contract and existing conversations stay intact.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Destination settings API: GET and PATCH /v1/portal-messages/destinations/settings, backed by a new destination-store.ts with a per-provider row lock.
2. Settings page lists every clinic provider with a switch and an Edit name dialog; the Add provider dialog is removed.
3. Core contracts: providerDestinationSettingSchema, changeDestinationSettingSchema and an 80-character public name limit.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Settings > Patient messages for clinic admins, front desk and platform admins; the patient recipient picker is unchanged.
- apps/api/src/messaging: destination-store.ts (new), destinations.ts, recipients.ts, routes.ts, store.ts; route-table snapshot; two new API tests.
- apps/web settings/patient-messages: patient-messages-page.tsx, edit-provider-name-dialog.tsx (new), add-provider-dialog.tsx (removed), use-destinations.ts, DOM test.
- packages/core/src/messaging/contracts.ts, docs/handbook/messaging.md, changeset calm-recipient-list.md.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Targeted web DOM, API route and PostgreSQL tests, Biome, release note and diff whitespace checks passed.
- PR 1121 CI on 9be248cb0: check, validate and release-notes pass (read 2026-11-27).
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-27T16:28:53.9609020+05:00 — Task claimed.
- 2026-11-27T19:31:16.9751817+05:00 — PR 1121 opened from Codex (one commit 9be248cb0), closes issue 1125; record filled from the PR diff on 2026-11-27.
- 2026-11-27T19:31:20.7682360+05:00 — On hold: Abdullah (reviewer) wants Settings kept to moves and tidy-ups for now. If picked up later, start from a ticket and drop the old add and remove routes in the same change.
- 2026-11-27T19:31:24.7928656+05:00 — Handoff: PR 1121 stays open and unmerged; no work planned until the team picks it up.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
[Interactive settings artifact](https://summit-patient-message-recipients.ai-8503.chatgpt.site) · Closes #1125.

## Why

Staff can see every provider in Settings → Patient messages and choose who can receive new conversations from patients.

## Scope

- Replace the provider picker with a settings list. Each provider has a switch and an edit button for the name patients see.
- Save public names independently of availability. Patients can always message the care team.
- Keep the patient picker contract and existing conversations intact. Renaming an enabled provider keeps their current recipient ID.

## Verification

- Targeted settings DOM, route, and PostgreSQL tests passed.
- Targeted Biome checks, the release note check, and `git diff --check` passed.
- The full gate and browser check were outside this local verification pass.

## Screenshots

**Before** · Original Patient messages settings

![Before: Recipients section with Add provider](https://github.com/user-attachments/assets/06c959c0-abb7-464f-8e3e-509fe781cbb5)

**After** · PR settings panel rendered with synthetic providers

![After: Provider switches, public-name edit icons, and care team note](https://github.com/user-attachments/assets/21df0a08-cb48-4380-b3d5-0edf7cffb699)

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1798371684&installation_model_id=432349&pr_number=1121&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F1121&variant=run_proof_on_this_pr&signature=ef93a47678aead44dde31e53b47d1b673856100b90115348e21bae0e9baee0d7"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-run-proof-on-this-pr-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-run-proof-on-this-pr-v2-light.svg"><img alt="Run Proof on this PR" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-run-proof-on-this-pr-v2-dark-3x.png" width="168" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/1121?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
