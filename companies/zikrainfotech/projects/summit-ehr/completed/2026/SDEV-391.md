<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-391",
  "title": "Badge without Borders",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-391-badge-without-borders",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-391-badge-without-borders",
  "claimId": "e7bdab49-db2d-4893-870e-9c1b8bacd8c8",
  "startedAt": "2026-10-14T20:46:26.7661859+05:00",
  "updatedAt": "2026-10-16T12:44:01Z",
  "completedAt": "2026-10-16T12:44:01Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Earlier tasks touched the same chip files for other features; this one only removes chip borders",
  "changeRequest": {
    "provider": "github",
    "id": "330",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/330",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/sdev-391-badge-without-borders",
    "title": "Show status badges without borders (SDEV-391)",
    "updatedAt": "2026-10-16T12:44:04Z",
    "mergedAt": "2026-10-16T12:44:01Z",
    "closedAt": "2026-10-16T12:44:01Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-391: Badge without Borders

## Summary
<!-- engineering-memory:summary:start -->
Status badges across the staff app show only their tint, with no dark tone border.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
StatusChip and copied pills drew a 1px border in the tone's text colour, which read heavy next to the tint.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Removed the border in StatusChip and dropped its bordered prop instead of flipping the default, so no caller can bring it back by accident.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- status-chip, appointment-details, delivery-history, team-table, chart-identity, chart-rail, insurance-module, intake-review, chart-updates, patient-identity-fields
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- biome lint+format on 10 edited files clean; web tsc passes; 5 related test files 56 pass; ui-policy test 12 pass; no make check or browser check
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-14T20:46:26.7661859+05:00 — Task claimed.
- 2026-10-14T20:54:31.8947099+05:00 — In review: PR #330 handed to the team for review; branch preview runs on localhost:3003 (summit-badges compose project).
- 2026-10-16T12:44:01Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
<!-- summit-pr330-video:start -->
<!-- PR330 recording evidence: f1161903c2482d1b9a1de3e376893a2479147a0d973e89ff18e5fe8388299799 -->
### Recording · captioned version — `473983ef`

https://github.com/user-attachments/assets/e2936847-4e1a-41e9-bb56-35ff3b388c5d

**Passed:** 4 focused browser scenarios · 54.6 seconds · synthetic data verified through API and UI.

Coverage: inactive/deceased status, adult/minor age, primary insurance, and paperwork status/count. Card borders were also checked.

<details><summary>Verification scope</summary>

Tester Army recorded the actual PR head in a separate local web container. Captions and titles were added from saved test steps. Login footage is excluded. One worker, no retries, and zero framework model calls.

This is web-only evidence against the shared local backend. Scheduling details, notification delivery, team chips, flagged intake-step counts, and chart-update counts were outside these four scenarios. Backend/core differences caused by the branch lagging current dev are excluded.

</details>
<!-- summit-pr330-video:end -->

My Wording:



Claude's Wording:

## Blueprint milestone

SDEV-391: status badges drop their 1px tone border. The tint, the words and the dot (or icon) still mark the state.

- `StatusChip` no longer draws a border in any tone. Its `bordered` prop is removed, so the two places that passed it (the schedule appointment card and delivery history) are simpler.
- Six hand-made pills that copied the chip's border now match it: chart identity status, chart rail count, insurance order, intake review count, chart updates count, and the patient age badge. The insurance order pill gets the neutral `bg-muted` fill, because without a border it had no shape.
- The team table's small chip already hid its border (`border-transparent`); that override is no longer needed.
- Chips are 2px shorter without the border. This matches the borderless chips already in the schedule card and delivery history.
- Not changed: radio buttons, avatars, timeline dots, step numbers, alerts, toasts and icon tiles. They are not badges. Marketing pages are not touched.

Design preview for the team: https://claude.ai/artifact/LDfWCFHvMF5xDK6CkzU9nA

## Verification

- `bun scripts/workspace-bin.mjs biome lint <edited files> --diagnostic-level=error`: 10 files, no errors.
- `bun scripts/workspace-bin.mjs biome format <edited files>`: no changes needed.
- `tsc --noEmit -p apps/web`: passes.
- `bun test` on the 5 test files that render these components (insurance-module, chart-identity, gender-mark, refused-reads, invitation-fields): 56 pass, 0 fail.
- `bun test tests/stack/ui-policy.test.ts`: 12 pass, 0 fail.
- Not run: full `make check` and a browser check. CI runs the full suite.

## Architecture and security impact

None. Styling only, in `apps/web`. No data, auth or API changes.

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/330?autoLogin=true&ref=codesmith_pr_footer"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v3.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1794584896&installation_model_id=432349&pr_number=330&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F330&signature=0a54b50f491b7259f7c8257be5ce21b0eb694b83c7097b75311bef955f5dfda0"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
