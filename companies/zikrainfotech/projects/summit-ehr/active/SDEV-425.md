<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-425",
  "title": "Persist table filters and pagination in the URL across Summit EHR",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-425-table-url-state",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-425-table-url-state",
  "claimId": "c3b87850-a803-4456-af82-737df086c2a4",
  "startedAt": "2026-10-21T19:43:35.6772756+05:00",
  "updatedAt": "2026-10-21T22:11:20.0592748+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "User corrected SDEV-426 to SDEV-425 and expanded its scope. SDEV-426 is superseded; retain its local commit as the implementation base without rewriting history.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-425: Persist table filters and pagination in the URL across Summit EHR

## Summary
<!-- engineering-memory:summary:start -->
Table filters, sorting and pagination now come from the URL across Patients, Encounters, libraries, Team, Organizations, Audit and patient-chart lists, restoring linked and history state.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Not recorded yet.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- User corrected the ticket from SDEV-426 to SDEV-425 and expanded the scope. Preserved the prior patient-filter commit and created feat/sdev-425-table-url-state from it. Shared query edits preserve unrelated keys and fragments; native history integrates with Next without server navigation. Chart keys are namespaced. Cursor feeds, calendars and picker dialogs are outside route-table scope.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Shared and patient regressions: 36 tests passed across 8 files. Clinical list/library checks: 51 distinct tests passed. Settings/chart checks: 44 tests passed across 9 files. Changed-file Biome check passed for 39 TypeScript files. DOM tests model Next history; no real browser, typecheck, build, dev server or full suite was run.
- Committed 847ef7876. Final targeted run: 77 tests across 16 files, 308 assertions, all pass. Biome checked all 42 changed TypeScript files; diff whitespace check passed. No typecheck, production build, full suite or browser interaction checks run. Independent review fixes verified with regression tests. Library view switches intentionally preserve active search/status; a typing burst erased back to its original value can retain one identical history entry. Awaiting user review and approval before repository push or PR.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-21T19:43:35.6772756+05:00 — Task claimed.
- 2026-10-21T20:24:57.6118720+05:00 — Independent Claude review completed in two rounds. Fixed synchronous search input and router-driven navigation, grouped typing history, restored footer visibility, removed unused query serializers, and fixed missing-clinic patient loading and result guards. Targeted regression tests reproduce and verify these fixes. Preview container summit-sdev425-web serves this worktree at http://localhost:3100 with HTTP 200; existing port 3000 remains running.
- 2026-10-21T20:31:28.1836250+05:00 — User requested patient filters separated into groups. Added four collapsible groups, opening active groups by default and revealing invalid ages; draft values survive collapse. Reused existing Collapsible and FieldValues primitives. Ten focused UI tests and targeted Biome checks pass. Preview login fixed by adding localhost:3100 to the running local Medplum origin and browser-client callback allowlists; API, Medplum CORS and synthetic login-origin checks pass.
- 2026-10-21T20:41:28.4088929+05:00 — Polished grouped filter menu: compact 12px rows with icons, closed groups show their current value, animated expand and chevron, focus moves into a group on open, Reset clears the draft, shared ageLabel for chips and groups. Four filter UI tests, UI policy tests and Biome pass.
- 2026-10-21T20:48:26.5831871+05:00 — Smoothed filter group opening (focus without scroll inside the growing panel, softer 250ms curve), hid group summaries while open, indented panels under labels, City and State side by side, shorter Missing and Age labels with full screen reader names. Filter UI and UI policy tests, Biome and web typecheck (apart from a pre-existing visits test error) pass.
- 2026-10-21T20:51:38.1655856+05:00 — Colour pass on filter menu: measured all token pairs (all pass AA in light and dark), open group gets a muted tint, groups holding a value get a primary icon, patient Filter button now shares the FilterCount badge with FilterMenu. Filter UI and UI policy tests, Biome and web typecheck pass.
- 2026-10-21T21:00:46.0920610+05:00 — User asked to undo the colour pass; reverted it with a revert commit, code now matches the motion and layout commit.
- 2026-10-21T21:04:10.1061597+05:00 — Replaced Gender and Missing information checkboxes with rounded toggle pills (existing ToggleGroup, tick icon when on, screen reader names unchanged, is-not gender kept), opened spacing (w-80, 36px group rows, wider panel insets), removed the now-unused FieldValues hideHeading/export. Five filter UI tests (new gender pill test), UI policy tests, Biome and web typecheck pass.
- 2026-10-21T21:06:19.4636401+05:00 — User found pills clashing with inputs; switched Gender and Missing information to plain checkboxes in the same two-column grid as the Age and Location inputs, and limited open-time autofocus to text fields so no focus ring lands on options. Five filter UI tests, UI policy tests, Biome and web typecheck pass.
- 2026-10-21T21:19:21.8881838+05:00 — Added one-click age ranges (0-1, 2-12, 13-17, 18-64, 65+) above the Minimum and Maximum inputs; a range fills both inputs, a second click clears it, typed ranges still work. Six filter UI tests (new age range test), UI policy tests, Biome and web typecheck pass.
- 2026-10-21T21:21:43.9302154+05:00 — Removed the Minimum and Maximum age inputs; age is set only by the five range buttons (custom ages from old links still show in the summary and chip, invalid ones still block Apply until a range or Reset). Returned the menu to the compact scale (288px, 32px group rows, 28px checkbox rows). Six filter UI tests rewritten for ranges, UI policy tests, Biome and web typecheck pass.
- 2026-10-21T21:24:50.3175773+05:00 — Location group now uses inline labels (City, State, ZIP code beside full-width inputs in one aligned column) instead of a ragged two-column grid; the start-of-word hint sits under the inputs and is linked as the group description. Filter UI and UI policy tests, Biome and web typecheck pass.
- 2026-10-21T21:53:18.4539661+05:00 — Location filters: each field strips what it cannot hold as typed and when read from the URL (ZIP digits only, max 5; city/state letters, spaces, . apostrophe hyphen), fhirLiteral removed as redundant, one update() replaces two draft setters. State search adds the USPS code or name only when it cannot prefix-match another state. Codex second opinion (gpt-6.1-sol medium) found two real issues, both fixed: cross-state prefix leaks from added codes, and non-breaking spaces being deleted. 29 filter tests, UI policy tests, Biome and web typecheck pass.
- 2026-10-21T22:01:22.4335083+05:00 — Shared ListFooter: numbered page buttons with ellipsis, first-last of total range, screen reader page status, page size change keeps the first visible row; patient footer shows only the selection count. Patient list counts _total once per clinic and search and reuses it while paging; reload recounts; export and bulk delete still count. Codex second opinion found one real race (stale request overwriting the cached total), fixed. Focused tests pass; two order-dependent failures (patient-search retry test, edit-patient-dialog module mock) also fail without this change and pass alone.
- 2026-10-21T22:11:20.0592748+05:00 — Fixed three test problems: visits URL-state test used an invalid exact option on getByRole (typecheck error from this branch); patient-filter-query mock of medplum-client leaked into later files without browserMedplumConfig (now spreads the real module); the patient-search retry test exposed a real bug: the browser Medplum client caches a failed search for 60s, so Try again did nothing. usePatients now invalidates Patient searches on failure; tests pin cacheTime and cover the hook. Web typecheck clean; 170 and 124 test groups pass in the orders that failed before.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Persist table filters and pagination in the URL across Summit EHR. Table controls now read their applied state from the URL across Patients, Encounters, ready-made and intake/template libraries, Team, Organizations, Audit and chart Visits, Activity and Billing. Shared query patches preserve unrelated parameters and fragments. User edits create history entries; filter, sort and size changes reset paging atomically, while history restores the destination. Shared controlled pagination handles unavailable pages after loading. Patient search requests remain debounced without a second applied search state. Includes previously requested patient missing-information, age and location filters. Targeted regression and lint checks passed; real browser, typecheck and build checks were not run under the requested limits.
<!-- engineering-memory:change-description:end -->
