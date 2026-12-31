<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "SDEV-362",
  "title": "System Default Access to Super admin",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "feature/sdev-362-system-default-access",
  "worktree": "/home/hems/projects/summit-poc/.worktrees/sdev-362-system-default-access",
  "claimId": "574b9b84-58c0-412c-9475-8e0dfd910682",
  "startedAt": "2026-10-06T16:25:08.2292468+05:00",
  "updatedAt": "2026-12-31T23:30:12.6054437+05:00",
  "completedAt": "2026-10-07T10:43:37Z",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Open PRs and active records touch packets/consents for other reasons; none changes the system-default archive/delete guards",
  "changeRequest": {
    "provider": "github",
    "id": "112",
    "url": "https://github.com/Summit-EHR/summit-poc/pull/112",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feature/sdev-362-system-default-access",
    "title": "feat(template-library): let admins archive and delete system defaults (SDEV-362)",
    "updatedAt": "2026-10-07T10:43:37Z",
    "mergedAt": "2026-10-07T10:43:37Z",
    "closedAt": "2026-10-07T10:43:37Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-362: System Default Access to Super admin

## Summary
<!-- engineering-memory:summary:start -->
Admins and super admins can archive or delete the system default forms, consents, intake packets and encounter templates, and anything still in use stays protected.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Admins and super admins could not archive or delete system default (seeded) forms, consents, intake packets, or encounter templates.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Each archive/remove mutation and the UI action policies refused any row with a seedSlug, on top of the template-library.manage capability check.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Drop the seedSlug guards and reuse the custom-row safety checks; template-library.manage already limits this to admin and super_admin.,Packet delete now blocks when an appointment type uses the packet as its default, and strips it from the kiosk packet list.,Published clinical templates still cannot be hard-deleted; they can be archived.
- Packet archive is also blocked while an appointment type uses the packet as its default (review finding).,Seed re-run leaves archived defaults out of seeded packets and never rewrites a packet to zero forms; dev seed reactivates defaults before seeding.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Review feedback: seeded packets with no form are created as drafts and not bound to appointment types (1a9741e0).
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- convex/forms.ts, convex/intakePackets.ts, convex/templates.ts, convex/model/settings/clinical/templates/consentTemplates.ts,src/components/settings/template-library action policies and tests,content/guides/forms-templates/preview-duplicate-archive-templates.mdx
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- bun test: systemDefaultLifecycle, templates, templateReferenceLifecycle, intakePackets, forms, consentTemplates, template-library UI suites all pass,bun run typecheck passes; biome check clean on changed files
- Two review passes by subagents; all findings fixed. 428 backend tests and template-library UI suites pass; typecheck exit 0.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-06T16:25:08.2292468+05:00 — Task claimed.
- 2026-10-06T16:43:21.8173388+05:00 — Committed 1661a900 on feature/sdev-362-system-default-access (local only, not pushed). Next: user approval to push and open PR to dev.
- 2026-10-07T10:43:37Z — Change request merged.
- 2026-12-31T23:30:12.6054437+05:00 — Summary edited after the task closed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
https://www.loom.com/share/961040b8a4cb463d83c000ffe1079683


## Summary
SDEV-362: admins and super admins can now archive and delete **system default** forms, consents, intake packets, and encounter templates.

- Removed the `seedSlug` guards in the archive/remove mutations and UI action policies. `template-library.manage` (admin + super_admin only) still gates both.
- Defaults now go through the same safety checks as custom rows: an item used by active packets, intake sessions, or signed evidence can't be deleted. Published clinical templates can only be archived.
- Packet archive/delete is blocked while an appointment type uses the packet as its default, so bookings never silently skip intake. Packet delete also removes the packet from the kiosk list.
- Re-running "Seed default templates" keeps archived defaults out of seeded packets and never leaves a seeded packet with no form. Dev seed reactivates defaults before rebuilding packets.
- Packet action errors now show the plain server message.
- User guide updated.

<!-- engineering-memory:change-description:end -->
