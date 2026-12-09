<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-212-CSS-CLEANUP",
  "title": "Remove redundant CSS and rebuilt parts from the THECMO-212 redesign",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "web/thecmo-212-css-cleanup",
  "worktree": "/home/hems/projects/marzigo/.worktrees/thecmo-212-css-cleanup",
  "claimId": "926e7155-7e92-4ac1-8432-217ddc2a8137",
  "startedAt": "2026-12-10T01:12:26.1799636+05:00",
  "updatedAt": "2026-12-09T21:08:25Z",
  "completedAt": "2026-12-09T21:08:25Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "THECMO-212 and 213 are completed and merged; this is a follow-up cleanup of the CSS and parts #665 added, on latest main after THECMO-211 #669 and #673.",
  "changeRequest": {
    "provider": "github",
    "id": "677",
    "url": "https://github.com/marzigo/marzigo/pull/677",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "web/thecmo-212-css-cleanup",
    "title": "THECMO-212: Remove redundant CSS from the account and connection page redesign",
    "updatedAt": "2026-12-09T21:08:29Z",
    "mergedAt": "2026-12-09T21:08:25Z",
    "closedAt": "2026-12-09T21:08:25Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-212-CSS-CLEANUP: Remove redundant CSS and rebuilt parts from the THECMO-212 redesign

## Summary
<!-- engineering-memory:summary:start -->
Nothing users see changes: removes about 330 lines of dead code and repeated CSS that the THECMO-212 account and connection page redesign added, and shares its art wash, dot texture, preview card, foot row and callout.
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
- None recorded.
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
- None performed yet.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-10T01:12:26.1799636+05:00 — Task claimed.
- 2026-12-10T01:29:03.5996554+05:00 — Phase 1 (3 Sonnet agents, file-scoped): deleted 8 unused vendors-kit exports, shared fade keyframe and money(), reused record Fact on confirm, moved inline sizes to classes, grouped repeated rules.,Phase 2: shared .hue, .dots, .card (art-panel) and .foot, .footEnd, .callout (new split-card.module.css); shared classes set only properties the page class does not set (D1012).,Skipped as not exact: HeroWindow, Skeleton, sr-only, AI app logos, split box, title, breakpoints, crew, mini row, pill, getting-started wash.,Astra xhigh reviews (CSS parity, code parity): P1 add-business overlay lost its fade (bare keyframe name is hashed by CSS modules), fixed with the shared variable; P2 e2e-select aliases incomplete, widened.,Checks: apps/web tsc clean, biome no new warnings, apps/web vitest 82 files 658 tests pass.
- 2026-12-10T01:56:28.9738854+05:00 — PR 677 opened (draft, then ready) after merging origin/main 60ae70447; tsc, biome and page vitest (21 files, 179 tests) passed again.,Himesh asked to merge when the check job is green; merged with a merge commit. A staging vs Preview computed-style parity run was started; if the Preview is gone after merge, that check is incomplete.
- 2026-12-09T21:08:25Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

Nothing users can see. This removes dead code and repeated CSS that the THECMO-212 account and connection page redesign (#665) added, in the style of the THECMO-211 cleanup PRs (#659, #662 to #664, #666, #667, #669, #673).

- Delete eight `vendors-kit.tsx` exports nothing imports since the connection pages moved to the connection kit (about 230 lines).
- Share instead of copy:
  - the fade keyframe, through `--marzigo-animation-fade-in`;
  - `money()` from `lib/api`, in place of a local `usd()`;
  - the record `Fact` on the confirm link page.
- Share the art wash (`.hue`, driven by `--art-hue`), the dot texture (`.dots`) and the preview card (`.card`, with `--card-gap`) from `art-panel.module.css`. Sign in, connection setup, app return and the kit skeleton use them.
- New `components/split-card.module.css` holds the foot row and callout that sign-in consent, connection setup, app return and the confirm link page each copied.
- Move inline sizes (spark bars, skeleton lines) to classes or custom properties. Remove an inline `pointerEvents` that the shell Button already sets.
- Group repeated rules in place (#666 style) and drop two tone rules nothing can trigger.
- `scripts/e2e-select.ts`: map the connection kit, vendors kit, art panel, split card, app return and record Fact to every e2e area whose pages use them. Before this, a change to the kit selected only smoke.
- D1012: a shared class next to a page class sets only properties the page class does not set, so stylesheet import order cannot change the cascade.

About 330 lines removed net. No `composes`, no new colors.

## Not done (would change looks)

These copies differ by page in at least one value, so sharing them would move pixels: split card box, title and lead, tablet and phone breakpoints, the Zeke crew rule, mini row, pill and badge, `HeroWindow` for the connection banner, the packages/ui `Skeleton`, `sr-only`, the AI app logos and the Getting started hue wash.

## Review

Two read-only Astra xhigh reviews (CSS cascade parity, code and repo-rule parity).
- P1 fixed: the add-business success overlay lost its fade, because CSS modules hash a bare keyframe name. It now uses the shared variable.
- P2 fixed: incomplete e2e area aliases.
- No other cascade, DOM, ARIA or selector change found.

## How to test

- `cd apps/web && npx tsc --noEmit`: passed
- `npx biome check` on the changed files: passed (4 warnings, all already on main)
- `apps/web` Vitest: 82 files, 658 tests passed (pages again after merging main: 21 files, 179 tests)
- Compare main and this Preview at 375 px and 1280 px, light and dark: sign in, add a business (and its success overlay), the OAuth consent page, a connection setup page and its loading state, an app return screen, and the confirm link page in each state.

Known e2e failures from main, not this PR: `tests/auth/switcher-invites.e2e.ts` ("2 invites waiting") and `tests/shell/refresh.e2e.ts` (Activity button name).

No release note: nothing visible changed.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/677?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
