<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-211-PILLS",
  "title": "Move surface pill buttons into packages/ui Button shell variants",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "codex/thecmo-211-pills",
  "worktree": "/home/hems/projects/marzigo/.worktrees/thecmo-211-pills",
  "claimId": "5bc1f2d4-dee7-42f3-8a8a-ad9e7b6c53a7",
  "startedAt": "2026-12-09T22:00:25.3447691+05:00",
  "updatedAt": "2026-12-09T18:17:26Z",
  "completedAt": "2026-12-09T18:17:26Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up to merged THECMO-211 composes PR 669; plan in .tmp/plans/pill-buttons.md",
  "changeRequest": {
    "provider": "github",
    "id": "673",
    "url": "https://github.com/marzigo/marzigo/pull/673",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "codex/thecmo-211-pills",
    "title": "THECMO-211: One pill button in packages/ui",
    "updatedAt": "2026-12-09T18:17:26Z",
    "mergedAt": "2026-12-09T18:17:26Z",
    "closedAt": "2026-12-09T18:17:26Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-211-PILLS: Move surface pill buttons into packages/ui Button shell variants

## Summary
<!-- engineering-memory:summary:start -->
Every redesign pill button now comes from the shared Button with one behavior, and keyboard users see a solid focus outline on every pill.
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
- D1009: shell variants and sizes on packages/ui Button, styles in one global stylesheet at single-class specificity,Owner chose consistent pills over exact parity: one focus outline, no shrink, no hover when disabled, unselectable label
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
- Computed-style harness: 704 captures vs main; exact-parity build matched, consistent build differs only in the four chosen behaviors,web and tests tsc, packages/ui tsc, biome, web vitest 658, ui vitest 162,3 Astra xhigh reviews: 3 P1s and 2 P2s fixed; fix pass no findings,CI check job green on b4b6fae3f; Preview, e2e and MCP Inspector not run before merge
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-09T22:00:25.3447691+05:00 — Task claimed.
- 2026-12-09T22:04:27.7151789+05:00 — Task resumed.
- 2026-12-09T18:17:26Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

The redesign pill buttons now come from one place: new shell variants of the `packages/ui` `Button`.

- `variant`: `shell` (main), `shell-outline`, `shell-ghost`. `size`: `shell` (38 px), `shell-sm` (32 px).
- One stylesheet, `packages/ui/src/styles/shell-button.css`, loads once with the global styles, before page CSS. Its selectors keep single-class specificity, so page rules such as Library's 10 px corner still win.
- About 90 call sites in `apps/web` changed from hand-built class lists (`cn(surface.btn, surface.outline, surface.small, c.btnRing)`) to `<Button variant="shell-outline" size="shell-sm">`. Raw `<button>`, `<a>` and `Link` sites use Button's `render` prop.
- The button rules are gone from `surface.module.css`, and the `pill()` helper and the per-page focus classes are gone too.
- `apps/web/src`: 358 added, 521 removed.

Plan: `.tmp/plans/pill-buttons.md` (owner-approved). Decision D1009.

## Visible changes (owner chose consistent pills, 2026-12-09)

Before, the same pill behaved differently depending on how a page built it. Now every pill behaves one way:

- **Keyboard focus**: a solid 2 px `--shell-focus` outline, as on Get started. On `main` the focus look depended on the page: a 3 px accent shadow where the page wrapper set `--ring` as a shadow, the browser outline or Button's ring elsewhere, and no indicator where `box-shadow: var(--ring)` met the plain color token. The shadow also disappeared in forced colors. Now it is always the outline.
- **Tight rows**: pills that were plain `<button>` or `<a>` no longer shrink in a tight flex row, like Button-based pills already didn't.
- **Disabled**: disabled pills ignore the pointer, so they show no hover color.
- **Label**: pill labels can't be selected as text.

Nothing else changes. A computed-style check covered 31 pill types (element kind, Button variant, face, size, focus class) in rest, hover, press, keyboard focus and disabled, light and dark, at 375 px and 1280 px: 704 captures against `main`. With the exact-parity version, the only differences were sub-1/255 color rounding and mid-transition timing. With this version, the only differences are the four listed above.

## Review

3 read-only Astra xhigh reviews. Fixed: Connections attention pills kept an old focus rule, staff-view disabled pills faded to 40%, the confirm button showed two focus indicators, and four mobile `flex` shorthands let pills shrink at 375 px.

## How to test

- `pnpm --filter ./apps/web exec tsc --noEmit -p .`, `packages/ui` and `tests` typecheck: passed
- Biome on changed files: no errors
- `apps/web` Vitest 658 passed; `packages/ui` Vitest 162 passed (new tests: shell variants set `data-variant` and `data-size` and add no base utilities)
- Manual: Tab through Library, Forms, Settings and Contacts. Every pill shows the outline. At 375 px, check rows with several pills (Leads toolbar, Library drawer actions) for overflow.

## Follow-ups

- `Button` types accept `size="shell-sm"` with a non-shell variant, which renders unsized. Restrict shell sizes to shell variants.
- `shell-button.css` keeps the old literal gap, padding and radius values; move them to tokens.

- Files page: `.crumbs button` and `.folderPill` focus still use `box-shadow: var(--ring)`, which draws nothing there. Same bug, outside pills.
- Two pills keep a standard face on shell geometry (`shell-button-no-face`): Activity "End budget" and the confirm page's sun button.

<!-- engineering-memory:change-description:end -->
