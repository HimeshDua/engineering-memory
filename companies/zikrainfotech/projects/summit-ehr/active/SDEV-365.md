<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-365",
  "title": "Command Search UX fix",
  "status": "change_open",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "ui/command-search-ux",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-365-command-search",
  "claimId": "23620544-c99d-422e-8995-171a72397bae",
  "startedAt": "2026-10-06T17:49:10.5315087+05:00",
  "updatedAt": "2026-10-06T12:57:59Z",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Command menu (command-menu-02.tsx) fix only. PR 245 (SDEV-304 notification patient screens) does not touch the command menu files; PR 182 is a dependabot bump, PR 7 docs drafts, PR 82 the ignored ai-chat umbrella; UI-MIRA-REVIEW and SDEV-314 are completed history.",
  "changeRequest": {
    "provider": "github",
    "id": "247",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/247",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "ui/command-search-ux",
    "title": "Command Search UX fix: close, filter and navigate reliably",
    "updatedAt": "2026-10-06T12:57:59Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# SDEV-365: Command Search UX fix

## Summary
<!-- engineering-memory:summary:start -->
Not recorded yet.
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
- None recorded.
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
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Blueprint milestone

SDEV-365 Command Search UX fix: the Ctrl+K menu closes after you pick a page, and search, arrow keys and Enter work every time.

- **Search drew the wrong list.** The menu rendered the unfiltered groups while Base UI moved the highlight through its own filtered list. Typing left every page on screen, and the arrows and Enter pointed at the wrong row or none. `ComboboxList` now renders the filtered groups Base UI hands it, so what you see is what the keys move through.
- **Picking a page never closed the menu.** Base UI deliberately skips selection for link items ("let the link handle the click"), so `onValueChange` never fired. The menu stayed open and Recent was never saved. Activating an item now records it and closes the menu. A Ctrl/Cmd/Shift click opens a new tab and keeps the menu open for another pick.
- **The search could reset itself.** Every open-state report from the dialog or combobox cleared the query. It now resets only when the menu actually opens; Ctrl+K toggling is unchanged.
- **Highlight.** The first match is highlighted while typing (Base UI `autoHighlight`). Right after opening nothing is highlighted until you type or press an arrow; Base UI's public `Combobox.Root` type does not offer highlight-on-open.

## Verification

- [x] Tests were added or updated first: `command-menu-interaction.test.tsx` covers filtering, Enter, clicks, modified clicks and arrow keys; 3 of its 4 tests fail on the previous component
- [x] Narrow test command and result are listed below
- [ ] Fresh `make check` passes: not run
- [x] Review findings are resolved or explicitly deferred
- [x] Documentation reflects command, configuration, or architecture changes
- [x] No secrets, PHI, production identifiers, or unredacted logs are included
- [x] Lifted code has provenance headers, an immutable source revision, a ledger row, and direct tests

- `bun test --isolate apps/web/src/components/universal/layouts tests/stack/ui-policy.test.ts tests/stack/ui-shell.test.ts`: 46 pass, 0 fail
- `tsc -p apps/web/tsconfig.json --noEmit`: passes
- `biome lint` on the edited files: clean
- No browser check was run; behaviour was reproduced and verified in DOM tests.

## Architecture and security impact

- Client-side menu behaviour only. Destinations still come from the permission-filtered navigation, so the menu shows nothing new.
- No API, tenancy, authorization, clinical-data or deployment change.

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/247?autoLogin=true&ref=codesmith_pr_footer"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v2.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v2.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v2.svg"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1793883479&installation_model_id=432349&pr_number=247&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F247&signature=74cdaffc8619d120830bafc757a8bbadca0802635b291c5fcabbfb018fd969f6"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need. Autofix is disabled.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
