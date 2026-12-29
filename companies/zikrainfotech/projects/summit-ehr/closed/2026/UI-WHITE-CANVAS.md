<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "UI-WHITE-CANVAS",
  "title": "White workspace canvas in light mode",
  "status": "superseded",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "ui/white-canvas",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/ui/white-canvas",
  "claimId": "18617b6c-5de0-4e52-b248-854ef014d58d",
  "startedAt": "2026-10-06T17:10:21.4365811+05:00",
  "updatedAt": "2026-12-29T22:26:44.4578028+05:00",
  "completedAt": "2026-10-06T17:43:55.6174587+05:00",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "New ticketless UI change after SDEV-333 (PR 242, merged): light --canvas becomes the page background. PR 82 (feat/ai-chat umbrella, ignored) and PR 50 (dependabot medplum bump) are unrelated keyword hits; SDEV-260, SDEV-329 and SDEV-339 are completed history.",
  "changeRequest": {
    "provider": "github",
    "id": "246",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/246",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "ui/white-canvas",
    "title": "Make the light workspace canvas white",
    "updatedAt": "2026-10-06T14:03:06Z",
    "mergedAt": "2026-10-06T14:03:03Z",
    "closedAt": "2026-10-06T14:03:03Z"
  }
}
engineering-memory:metadata:end -->

# UI-WHITE-CANVAS: White workspace canvas in light mode

## Summary
<!-- engineering-memory:summary:start -->
Not recorded yet.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Team feedback: light-mode main pages look blue-grey with white tables. --canvas was oklch(0.97 0.005 242.926) by a deliberate rule (grey canvas under white cards, enforced by a card-vs-canvas 1.08 token test); blue links sitting on it reached only 4.40:1.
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
1. Light --canvas set to var(--background); token test replaces the card-vs-canvas 1.08 gap with a Card outline check; text-primary rule allows canvas; design.md, PROVENANCE, fixture updated (2c27e65f).
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Targeted: 46 theme/policy/landing/shell tests pass; stylelint clean; contrast computed from tokens; no screenshots; make check not run.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-06T17:10:21.4365811+05:00 — Task claimed.
- 2026-10-06T17:43:55.6174587+05:00 — Task closed as superseded: Renamed to the ticket SDEV-363 (The Cleaniness of Frontend), which carries PR 246.
- 2026-12-29T22:26:44.4578028+05:00 — Change request state refreshed: open to merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Blueprint milestone

Team feedback: light-mode pages looked blue-grey behind white tables. This makes the workspace canvas white.

- **Cause.** `--canvas` was `oklch(0.97 0.005 242.926)` (`#F2F6F8`), a deliberate grey so white cards would stand out. A token test enforced a 1.08 colour gap between cards and canvas. Most pages are flat tables and rows, so the grey only read as a tint, and blue links placed straight on it reached 4.40:1, under the 4.5:1 text minimum.
- **Change.** Light `--canvas` is now `var(--background)`, as dark mode already was. No new variables. Sticky headers, fades and the AI chat that use `bg-canvas` follow automatically.
- **Separation.** Cards stand apart by their Mira outline (`ring-1 ring-foreground/10`). The token test now requires that outline instead of the colour gap; muted fills must still differ from cards and canvas.
- **Rules.** The `text-primary` rule now allows `canvas`; it stays off `muted`. `design.md`, `PROVENANCE.md` and the theme fixture describe the new canvas.

| On the canvas (light) | Before | After |
|---|---|---|
| Links (`primary`) | 4.40:1, Lc 66.8 | 4.80:1, Lc 72.8 |
| Secondary text | 5.48:1 | 5.98:1 |
| Field border | 3.02:1 | 3.29:1 |
| Focus ring | 4.40:1 | 4.80:1 |
| Muted fills vs canvas | 1.06 | 1.16 |

## Verification

- [x] Tests were added or updated first
- [x] Narrow test command and result are listed below
- [ ] Fresh `make check` passes: not run
- [x] Review findings are resolved or explicitly deferred
- [x] Documentation reflects command, configuration, or architecture changes
- [x] No secrets, PHI, production identifiers, or unredacted logs are included
- [ ] Lifted code has provenance headers, an immutable source revision, a ledger row, and direct tests: no lifted code changed

- `bun test --isolate tests/stack/ui-tokens.test.ts tests/stack/design-theme.test.ts tests/stack/ui-policy.test.ts tests/stack/mira-migration.test.ts tests/stack/landing-migration.test.ts tests/stack/ui-shell.test.ts`: 46 pass, 0 fail
- `bun run lint:css`: clean
- Contrast figures above were computed from the token values; no browser screenshots were taken.

## Architecture and security impact

- Theme token change only: no API, tenancy, authorization, clinical-data or deployment impact.
- The marketing landing is untouched.
- Dark mode is unchanged.

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/246?autoLogin=true&ref=codesmith_pr_footer"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v2.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v2.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v2.svg"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1793880727&installation_model_id=432349&pr_number=246&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F246&signature=6c5391b515b2fed9dd0270898237d3fc68763e5e960b6a217cdc4c1869db78d8"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need. Autofix is disabled.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
