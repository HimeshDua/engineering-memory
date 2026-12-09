<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-211-COMPOSES",
  "title": "Remove duplicate CSS copies from cross-file composes",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "codex/thecmo-211-composes",
  "worktree": "/home/hems/projects/marzigo/.worktrees/thecmo-211-composes",
  "claimId": "8c306287-eb19-4fdd-b2c8-3ab796824bc6",
  "startedAt": "2026-12-09T20:52:19.1986903+05:00",
  "updatedAt": "2026-12-09T16:54:37Z",
  "completedAt": "2026-12-09T16:54:37Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up to the THECMO-211 cleanup stack (all merged). Only CSS composes added by PR 659. Zero UI change.",
  "changeRequest": {
    "provider": "github",
    "id": "669",
    "url": "https://github.com/marzigo/marzigo/pull/669",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "codex/thecmo-211-composes",
    "title": "THECMO-211: Replace cross-file CSS composes with shared classes",
    "updatedAt": "2026-12-09T16:54:37Z",
    "mergedAt": "2026-12-09T16:54:37Z",
    "closedAt": "2026-12-09T16:54:37Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-211-COMPOSES: Remove duplicate CSS copies from cross-file composes

## Summary
<!-- engineering-memory:summary:start -->
Removed all 20 cross-file CSS composes so shared button and panel styles load once; the Library Turn off link button no longer turns gray after visiting other pages.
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
- D1007: apply shared CSS Module classes in TSX, never composes from another file,Kept main first-load look for the form detail preview and the Leads Filters button; Leads tint is a follow-up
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
- No cross-file compositions remain. The web and test typechecks passed, Biome reported zero errors, and Vitest passed 642 tests.
- The Vite build contains one CSS asset per shared module. Generated CSS preserves the baseline Library button after loading Forms and the baseline Leads filter appearance.
- The other-family review did not run. A read-only Codex reviewer found no actionable first-load regression.
- web and tests tsc, biome, web vitest 658/658, vite build: each shared module in one CSS asset,Two rounds of 3 Astra xhigh reviews: round 1 two P1s fixed, round 2 no P1,CI check job green on 026865e05; Preview, e2e and MCP Inspector not run before merge
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-09T20:52:19.1986903+05:00 — Task claimed.
- 2026-12-09T20:56:13.1496542+05:00 — Task resumed.
- 2026-12-09T21:04:18.2104579+05:00 — Local implementation and requested checks complete. Changes remain unstaged for handoff.
- 2026-12-09T21:21:46.4854362+05:00 — Finished the six remaining CSS conversions for PR 669, restored the first-load Forms styles, and added a Library radius regression check. Both typechecks passed, Biome reported zero errors, all 658 web unit tests passed, and the build emitted one asset per shared CSS module. Browser and e2e checks were out of scope. Local changes are unstaged.
- 2026-12-09T16:54:37Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

`main` had 20 CSS `composes: X from "<other file>"` lines in Connections, Library, Forms, Setup, account pages and the confirm link page. Vite copies a composed module into every page stylesheet that composes it. Today `surface.module.css` ships in 5 CSS files, and `art-panel` and `empty-panel` ship in 3 each.

That causes one known bug and a load-order risk:

- Open Library, then Forms, then Library again. The drawer's "Turn off link" button loses its 10px radius and red text and becomes a gray pill. Forms injects a fresh copy of `.btn` and `.ghost` after Library's `.rb` and `.turnOff`, which have the same specificity.

This PR deletes the 14 lines and puts the shared class on each element in TSX, next to the page class, so every element still gets every shared class and every class a selector uses. Empty local alias classes with no other selector (Setup `.outline`, `.small`, `.ghost`, `.tab`; Confirm `.btn`, `.outline`; account page aliases) are removed, so a few elements carry fewer class tokens with no style effect. Each shared stylesheet is now emitted once. Decision D1007.

Two elements looked different on `main` only because of the same duplicate copies. They keep `main`'s first-load look:

- Form detail preview: `.bigForm` now states the card's gap, padding, radius and shadow, which used to win through the late copy.
- Leads "Filters" button: the "filters on" tint never showed on Forms (it does on Contacts). The class is dropped there to keep that look.

The Library e2e test now goes Library, Forms, Library through the sidebar and checks the button's radius and text color stay the same.

## Review

Two rounds of 3 read-only Astra xhigh reviews. Round 1 found 2 P1s (six new `composes` from THECMO-212, the form preview look); both fixed. Round 2: no P1; the test gap is fixed and the two differences above are documented.

## How to test

- `pnpm --filter ./apps/web exec tsc --noEmit -p .`: passed
- `npx tsc -p tests --noEmit`: passed
- `npx biome check` on changed files: no errors
- `apps/web` Vitest: 82 files, 658 tests passed
- `vite build`: each shared module appears in exactly one CSS asset
- Manual: Library, then Forms, then Library. Open a published file's drawer. "Turn off link" keeps its radius and red text.

## Known differences from main

- Leads "Filters" button, keyboard only: tab to it and hold Space. On `main` the press shadow replaced the focus ring; now the 3px focus ring stays. Kept for keyboard users.
- Old `/app/leads?form=<id>` link: on a cold load it redirects to form detail. On `main` that path loaded styles in a different order, so the preview had the form's own spacing. Now it matches a direct form-detail load.

## Follow-ups

- Decide whether the Leads "Filters" button should show the same "filters on" tint as Contacts. It is one class.

No release note: the only visible change is the bug fix above.

<!-- engineering-memory:change-description:end -->
