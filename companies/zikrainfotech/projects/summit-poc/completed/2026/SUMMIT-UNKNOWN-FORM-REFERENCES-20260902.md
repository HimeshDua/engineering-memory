<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "SUMMIT-UNKNOWN-FORM-REFERENCES-20260902",
  "title": "Remove archived or deleted forms from intake packet templates",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "codex/fix-form-template-references",
  "worktree": "C:\\Users\\User\\Programming\\zikrainfotech\\summit-poc\\.worktrees\\fix-form-template-references",
  "claimId": "35afca7a-c470-4027-aa7e-899be747792c",
  "startedAt": "2026-09-02T17:03:28.4442528+05:00",
  "updatedAt": "2026-12-31T23:30:34.4765525+05:00",
  "completedAt": "2026-09-02T17:41:29.2130124+05:00",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Reviewed PR 41 notification plumbing, PR 54 dependency maintenance, and the active intake-session creation record. None owns form lifecycle cleanup in intake packet templates; shared intake terms are incidental.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SUMMIT-UNKNOWN-FORM-REFERENCES-20260902: Remove archived or deleted forms from intake packet templates

## Summary
<!-- engineering-memory:summary:start -->
Archiving a form or consent also removes it from intake packets, so packets no longer show Unknown items, and an active packet cannot lose its last form.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Archiving forms or consent templates leaves intakePackets.items references that render as Unknown and may remain assignable; form-version publishing also leaves packets on the archived parent. Empty forms can be published, and the form delete dialog contains mojibake.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Template lifecycle mutations changed or deleted source rows without maintaining intake packet references. Form version publish also archived the old row without retargeting packets. Consent signing incorrectly treated archived session snapshots as unavailable, and hard delete ignored intake session history.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Reconcile packet references transactionally at lifecycle boundaries. Auto-detach consent archives and safe form archives; block form archive when an active packet would lose its last form; retain hard-delete blocking for non-archived packets; replace parent IDs during version publish; validate packet writes; preserve intake-session snapshots.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. Archive detaches form and consent references from packet definitions, with atomic blocking when an active packet would lose its last valid form. 2. Form version publish retargets packet definitions to the new version. 3. Packet create, update, publish, restore, and runtime resolution validate active same-organization references. 4. Existing session snapshots remain usable, including archived consent signing, and hard delete blocks session-referenced rows. 5. Form publish now requires an answerable SurveyJS element in backend and UI. 6. Lifecycle dialogs and mojibake were corrected.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Convex form, consent, intake packet, resolver, and signing lifecycle behavior. Template-library form and consent archive/delete dialogs. Form publish controls and shared form-schema detection.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Targeted Bun suites passed 183 tests across lifecycle, resolver, forms, consent, preview, and flow. Broader intake packet, intake session, and scheduling intake suites passed 202 tests. Biome passed on 18 touched files. git diff --check passed. Independent review findings were fixed and sent for re-verification. No typecheck, build, browser validation, or dev server was run.
- Independent re-review passed with no remaining material findings. Fresh verifier checks passed 385 tests across 9 affected suites, Biome on 18 changed files, git diff --check, and a decorative-element probe.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-09-02T17:03:28.4442528+05:00 — Task claimed.
- 2026-09-02T17:23:03.5945320+05:00 — Task resumed.
- 2026-09-02T17:41:29.2130124+05:00 — Task closed as completed: Implemented and independently verified locally. No commit or push was requested.
- 2026-12-31T23:30:34.4765525+05:00 — Summary edited after the task closed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
