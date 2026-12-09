<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-212-GOOGLE-ICON",
  "title": "Size the Google logo on the sign-in button",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-212-google-icon",
  "worktree": "/home/hems/projects/marzigo/.worktrees/thecmo-212-google-icon",
  "claimId": "d53e3dbf-148b-4d21-8456-1550e4a1eaf0",
  "startedAt": "2026-12-09T21:15:49.0033536+05:00",
  "updatedAt": "2026-12-09T21:59:49.9026123+05:00",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "THECMO-211-composes does not touch the .wide button rule; this fixes one CSS selector",
  "changeRequest": {
    "provider": "github",
    "id": "670",
    "url": "https://github.com/marzigo/marzigo/pull/670",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "fix/thecmo-212-google-icon",
    "title": "THECMO-212: Size the Google logo on the sign-in button",
    "updatedAt": "2026-12-09T16:53:16Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-212-GOOGLE-ICON: Size the Google logo on the sign-in button

## Summary
<!-- engineering-memory:summary:start -->
The Google logo on the sign-in button shows at icon size instead of covering the sign-in card.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Not recorded yet.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
auth.module.css sized only svg inside .wide buttons; AppLogo renders the Google logo as an img, so it drew at the SVG file size.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Himesh keeps the Help link (mailto:hello@marzigo.com) that the THECMO-212 redesign added to the account pages.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Review fix: the Google logo test removes its auth-config stub in a finally block
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Biome on the two changed files: 4 noDescendingSpecificity warnings, same as origin/main. No typecheck or e2e run yet.
- tsc for apps/web and tests passed; pushed and opened draft PR 670.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-09T21:15:49.0033536+05:00 — Task claimed.
- 2026-12-09T21:17:03.0393024+05:00 — Fix committed locally on fix/thecmo-212-google-icon (d90724cd7); not pushed, no PR.
- 2026-12-09T21:59:49.9026123+05:00 — Marked ready; merging with a merge commit once the check job passes, at the owner's request
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

The Google logo on the sign-in button drew at the full size of its SVG file and covered the sign-in card.

- Cause: the wide button rule in `auth.module.css` sized only `svg` icons. The THECMO-212 redesign draws the Google logo with `AppLogo`, which renders an `<img>`, so nothing sized it. Before the redesign the page used its own `<img width={16} height={16}>`.
- Fix: `.wide :is(svg, img)` now sizes both at 17 px, with `flex: none`.
- Test: `tests/auth/logo.e2e.ts` turns Google sign-in on for the page through a stubbed `/api/auth-config`, then checks the logo is 17 by 17 px and the button is 46 px tall.

## How to test

1. Open `/app/sign-in` on the Preview with Google sign-in on.
2. The Google logo sits at icon size beside "Continue with Google".
3. Run `pnpm exec e2e run tests/auth/logo.e2e.ts`.

## Checks run

- `tsc --noEmit` for `apps/web` and `tests`: pass.
- Biome on the two changed files: no new warnings (4 `noDescendingSpecificity` warnings are the same on `main`).
- The e2e test has not run locally. The Preview runs it.

## Screenshots

Before: the Google logo covers the left half of the sign-in card. After: to add from the Preview.

## Follow-ups

None.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1799426818&installation_model_id=444514&pr_number=670&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F670&variant=show_it_working&signature=4bc0e6cb5b50800ae60c1f7c31298151c5fb6aa3096093526951a0cba319702d"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/670?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
