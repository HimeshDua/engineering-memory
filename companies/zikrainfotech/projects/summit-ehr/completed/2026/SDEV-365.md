<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-365",
  "title": "Command Search UX fix",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "ui/command-search-ux",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-365-command-search",
  "claimId": "23620544-c99d-422e-8995-171a72397bae",
  "startedAt": "2026-10-06T17:49:10.5315087+05:00",
  "updatedAt": "2026-12-31T23:30:48.7054057+05:00",
  "completedAt": "2026-10-06T14:06:14Z",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Command menu (command-menu-02.tsx) fix only. PR 245 (SDEV-304 notification patient screens) does not touch the command menu files; PR 182 is a dependabot bump, PR 7 docs drafts, PR 82 the ignored ai-chat umbrella; UI-MIRA-REVIEW and SDEV-314 are completed history.",
  "changeRequest": {
    "provider": "github",
    "id": "247",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/247",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "ui/command-search-ux",
    "title": "Command Search UX fix: close, filter and navigate reliably",
    "updatedAt": "2026-10-06T14:06:17Z",
    "mergedAt": "2026-10-06T14:06:14Z",
    "closedAt": "2026-10-06T14:06:14Z"
  }
}
engineering-memory:metadata:end -->

# SDEV-365: Command Search UX fix

## Summary
<!-- engineering-memory:summary:start -->
The Ctrl+K menu closes after a choice, Enter, search and arrow keys work again, and recent pages are remembered.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Ctrl+K command menu: clicking a page navigated but left the menu open; Enter, search and arrow keys sometimes did nothing; Recent destinations never saved.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
1) The list was drawn from unfiltered groups while Base UI navigated its own filtered list, so arrows and Enter pointed at the wrong or no row. 2) Base UI skips selection for link items (lets the link handle the click), so onValueChange never fired: the menu never closed and Recent never saved. 3) updateOpen reset the query on every open report, not only on a real open.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- User asked to remove command-menu-interaction.test.tsx; removed in 5d6ff1eb and pushed. The menu's behaviour fixes now have no dedicated regression test.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. ComboboxList renders Base UI's filtered groups (empty groups dropped); ComboboxEmpty moved beside the list.,Item onClick records Recent and closes the menu; modified clicks keep it open; onValueChange removed (never fired for link items).,updateOpen is idempotent via openRef, so the query resets only on a real open; Ctrl+K uses it.,Kept typed autoHighlight (true); 'always' works at runtime but is not in the public Root type.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- DOM regression tests (4) in command-menu-interaction.test.tsx; 3 fail on the old component. Targeted: 46 layout/policy/shell tests pass; web tsc clean; biome lint clean. No browser check.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-06T17:49:10.5315087+05:00 — Task claimed.
- 2026-10-06T14:06:14Z — Change request merged.
- 2026-12-31T23:30:48.7054057+05:00 — Summary edited after the task closed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
My wording: Fixed Command Component

https://www.loom.com/share/81b3273b23074ce4bf8cffd549d828b2

Claude's Wording:

SDEV-365 Command Search UX fix: the Ctrl+K menu closes after you pick a page, and search, arrow keys and Enter work every time.

- **Search drew the wrong list.** The menu rendered the unfiltered groups while Base UI moved the highlight through its own filtered list. Typing left every page on screen, and the arrows and Enter pointed at the wrong row or none. `ComboboxList` now renders the filtered groups Base UI hands it, so what you see is what the keys move through.
- **Picking a page never closed the menu.** Base UI deliberately skips selection for link items ("let the link handle the click"), so `onValueChange` never fired. The menu stayed open and Recent was never saved. Activating an item now records it and closes the menu. A Ctrl/Cmd/Shift click opens a new tab and keeps the menu open for another pick.
- **The search could reset itself.** Every open-state report from the dialog or combobox cleared the query. It now resets only when the menu actually opens; Ctrl+K toggling is unchanged.
- **Highlight.** The first match is highlighted while typing (Base UI `autoHighlight`). Right after opening nothing is highlighted until you type or press an arrow; Base UI's public `Combobox.Root` type does not offer highlight-on-open.


<!-- engineering-memory:change-description:end -->
