<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "SUMMIT-CONSENT-TEMPLATE-DELETE-REFERENCES-20260904",
  "title": "Consent template deletion flow for referenced templates",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "fix/consent-template-deletion-references",
  "worktree": "C:\\Users\\User\\Programming\\zikrainfotech\\summit-poc\\.worktrees\\fix-consent-template-deletion-references",
  "claimId": "f98a3afb-c9e6-4fc3-b4f3-b50c272bb249",
  "startedAt": "2026-09-04T16:13:35.2056150+05:00",
  "updatedAt": "2026-09-04T17:02:50.3651451+05:00",
  "completedAt": "2026-09-04T17:02:50.3651451+05:00",
  "fixCount": 5,
  "relatedTaskIds": [],
  "overlapDecision": "Distinct follow-up from the completed form-template lifecycle work. This task owns the missing consent deletion UX, blocking packet details and links, friendly notification, and archived consent name display on a fresh origin/dev branch. The active intake-session-create-provider task has different production session creation scope.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SUMMIT-CONSENT-TEMPLATE-DELETE-REFERENCES-20260904: Consent template deletion flow for referenced templates

## Summary
<!-- engineering-memory:summary:start -->
Implemented the consent-template referenced-deletion experience on a fresh local branch from origin/dev. Users now see blocking draft and published intake packets with edit links, archived references retain their names, and deletion can be retried after packet cleanup while the existing backend foreign-key guard remains authoritative.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Deleting a consent template referenced by a draft or active intake packet exposes a raw Convex FK_REFERENCED error. The deletion UI does not identify blocking packets, and the packet editor resolves names from active consent templates only, so archived referenced templates can render as Unknown Template.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The delete mutation correctly rejected referenced templates, but the UI had no preflight blocker query and surfaced the serialized Convex error. Packet editing also filtered consent reference rows to active templates before resolving existing item names, so archived references lost their display metadata.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Shared one deletion-blocker predicate between the advisory query and authoritative remove mutation. Packet edit links open in new tabs so the reactive dialog remains available for retry. Existing archived references use all consent reference rows, while the addable palette filters to active rows.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. Added shared consent-template deletion blocker lookup used by both the public blocker query and the existing delete mutation; query returns deterministically sorted packet id, name, and draft or active status.
2. Packet builder now loads all consent reference rows for existing-item display, derives active-only addable templates, and labels archived references with their preserved name and page count.
3. 1. Added listDeletionBlockers with exact packet id, name, and draft or active status while retaining FK_REFERENCED.
4. 2. Added a blocked-deletion dialog with status badges, direct edit links, reactive retry gating, and safe error copy.
5. 3. Preserved archived consent template names and Archived page-count metadata in packet builder and preview while keeping them non-addable.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Archived consent template references now retain their names in packet builder cards and packet edit preview; archived templates remain unavailable for new additions.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Backend red-green evidence: targeted consentTemplates test first failed because listDeletionBlockers was absent; final targeted run passed 95 tests with 247 assertions. Biome passed on all three touched backend files. git diff --check passed for those files.
- Archived-reference helper test and existing packet preview test: 6 passed, 0 failed. Biome checked 4 touched frontend files. git diff --check passed. No typecheck, build, server, or browser validation run.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-09-04T16:13:35.2056150+05:00 — Task claimed.
- 2026-09-04T16:15:35.0713174+05:00 — Task resumed.
- 2026-09-04T17:02:50.3651451+05:00 — Task closed as completed: Implementation, targeted verification, and independent review completed with no remaining actionable findings.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
