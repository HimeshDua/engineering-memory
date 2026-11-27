<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-619-FILTERS",
  "title": "Universal instant filter for Patients and Audit log",
  "status": "change_open",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-619-instant-filter",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-619-instant-filter",
  "claimId": "40d93ecb-0b12-40f9-8152-0417d50712c5",
  "startedAt": "2026-11-27T17:44:54.2373687+05:00",
  "updatedAt": "2026-11-27T22:30:37.5273759+05:00",
  "completedAt": null,
  "fixCount": 5,
  "relatedTaskIds": [],
  "overlapDecision": "New universal instant-filter component used only by Patients and Audit; does not edit filter-bar.tsx (touched by 1122 and 1019) and leaves Inbox, Schedule, Admin and catalogs unchanged",
  "changeRequest": {
    "provider": "github",
    "id": "1132",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/1132",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "feat/sdev-619-instant-filter",
    "title": "SDEV-619: Instant filters for Patients and Audit log",
    "updatedAt": "2026-11-27T17:15:04Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# SDEV-619-FILTERS: Universal instant filter for Patients and Audit log

## Summary
<!-- engineering-memory:summary:start -->
Patients and Audit log filters apply as you pick, with the Inbox-style menu, search and chips, from one shared component.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Patient and audit log filters needed an Apply press inside a popover, so filtering felt slow and easy to get wrong; the Inbox already applied picks at once.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not a defect: the old shared FilterMenu was built around a draft-then-Apply model.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- New universal InstantFilterMenu beside the old FilterMenu; only Patients and Audit log use it, other filters stay as they are.
- No new API: Location stays City, State and ZIP code "starts with" text under one Location submenu.
- On 2026-11-27 the user kept typed Location boxes (option C) and dropped both a State checklist and typed-place matches in Add filter.
- Submenus open inline-start because the Filter button sits at the toolbar end; the button is outline with a muted fill when active.
- Inbox list-filter copies of MenuSearch, CheckBox and keepKeys left untouched at the user request; a later PR can move the Inbox onto the universal pieces.
- Reviewer asked to share Inbox copies; done with CheckBox empty shown/faint/hover so each menu keeps its look, superseding the earlier leave-Inbox-alone note.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. New universal instant filter in components/universal/data/filter-bar/instant-filter.tsx (choice, panel and group fields, Add filter search, chips, motion)
2. Patients and Audit log moved onto it; Inbox, Schedule, Admin and Settings catalogs unchanged; filter-bar.tsx untouched to avoid PR 1019
3. Dedupe: one useInstantCommit hook for typed filter values and shared keepMenuKeys (443f72c70)
4. Review fix: Inbox list-filter and display-options import MenuSearch, CheckBox, matchesQuery and SEARCH_FROM from instant-filter.tsx (6fa77eed3)
5. Review fix 6fa77eed3: the Inbox filter imports MenuSearch, CheckBox, matchesQuery and SEARCH_FROM from instant-filter.tsx; the Inbox copies are removed.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/web/src/components/universal/data/filter-bar/instant-filter.tsx (new)
- apps/web/src/app/(staff)/patients/_components/patient-filters.tsx
- apps/web/src/app/(staff)/settings/audit/_components/audit-toolbar.tsx
- Tests patient-filter-editor.dom.test.tsx and audit-filter-menu.dom.test.tsx; changeset instant-patient-audit-filters.md
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Codex focused review found 2 real debounce bugs (typed value lost on submenu switch; pending value reapplied after reset); fixed with regression tests
- biome check, tsc, 20 targeted DOM tests, ui-policy and lint:css pass
- Live :3002 screenshots after the submenu and button fix; no console errors; URL updates at once
- After dedupe: biome, tsc and 12 filter DOM tests pass
- PR 1132 CI on 443f72c70: check, validate and release-notes pass (read 2026-11-27).
- Review fix 6fa77eed3: CI green (check, release-notes, validate); local Inbox tests 89+62+31+16 and filter-bar 8 pass
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-27T17:44:54.2373687+05:00 — Task claimed.
- 2026-11-27T18:02:55.7084113+05:00 — Issue 1131 and PR 1132 opened against dev; six after screenshots uploaded to both bodies.
- 2026-11-27T18:03:00.3186455+05:00 — Submenus now open toward the page and the Filter button is outlined, after live shots showed overlap.
- 2026-11-27T18:46:42.9269781+05:00 — Dedupe pass: typed filter values share useInstantCommit; pushed 443f72c70 to PR 1132. Inbox copies left as reported.
- 2026-11-27T18:52:19.9979139+05:00 — Handoff: PR 1132 open on 443f72c70, check and release-notes pass, validate pending; Auto-fix not enabled. :3000 runs the three branch files from 1d4ed399e for the user check.
- 2026-11-27T19:32:00.8390236+05:00 — Live status 2026-11-27: PR 1132 open, all checks green, no reviews yet.
- 2026-11-27T22:15:45.0922900+05:00 — Resolved the one review thread on PR 1132 and pushed 6fa77eed3; gh watcher running on CI.
- 2026-11-27T22:30:37.5273759+05:00 — Needs review: Abdullah's 1 thread (Inbox should reuse the shared filter parts) fixed in 6fa77eed3 and resolved; PR 1132 green and mergeable, no approval yet.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Closes #1131

Patients and the Audit log now filter as you pick. There is no Apply button. The menu copies the Inbox: an "Add filter…" search, a submenu per field, and ticks that apply at once. Chips under the toolbar show what is on, flip "is" and "is not", and can be removed one by one or all with Clear.

Prototype: https://claude.ai/artifact/FrH8Vzr1aRhj27Af7s9ySU

## Review order

1. `components/universal/data/filter-bar/instant-filter.tsx`: the new universal menu, chips and debounced text field. `activeFilterParts` turns any `ActiveFilter` setup into fields and chips.
2. `patients/_components/patient-filters.tsx`: Gender, Missing information, Age (bands plus a custom range), and Location (City, State, ZIP code).
3. `settings/audit/_components/audit-toolbar.tsx`: Action and By on the new menu. The date range stays its own control and Clear keeps it.
4. Tests for both pages.

## Notes

- Scope is only Patients and the Audit log. The Inbox, Schedule, Admin and Settings catalogs keep their filters. The old `filter-menu.tsx` is untouched.
- No API change. Location is still "starts with" text, now under one Location submenu.
- Typed values (Location, custom age) apply 300 ms after typing stops. They also apply if you move to another submenu first. A reset from outside drops a pending value.
- An invalid custom age shows the error and never reaches the URL.
- Submenus open toward the page, since the Filter button sits at the end of the toolbar.
- Known gap: phones use Base UI's normal submenus, not the prototype's drill-in view.

## After

Patients: filter menu

![Patients filter menu](https://github.com/user-attachments/assets/4da59ed8-7ee9-448b-975f-85525010f6be)

Patients: Location submenu, ZIP code applies as you type

![Location submenu](https://github.com/user-attachments/assets/592c4c92-8d80-48e5-a6b9-ff16266dae6f)

Patients: "Add filter" finds any choice by name

![Add filter search](https://github.com/user-attachments/assets/a2d96b84-7523-4917-83af-11217f901167)

Patients: chips

![Patient chips](https://github.com/user-attachments/assets/d5c0c41b-b191-4a4b-8673-1c1fe0bce610)

Audit log: filter menu

![Audit log filter menu](https://github.com/user-attachments/assets/0dc63745-768a-4598-be32-216403d31cb5)

Audit log: chips

![Audit log chips](https://github.com/user-attachments/assets/80ec60b7-32a2-4fd3-a119-28a6af375d0c)

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1798376553&installation_model_id=432349&pr_number=1132&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F1132&variant=prove_it_works&signature=6f9a1426d538b4a7f3a6fd6b369d1e3bc3edad8ea1a723e45cad9b0bc3bb077b"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/1132?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
