<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "LOCAL-AUTH-SVG-EDGES-20260820",
  "title": "Fix white edges on auth ridge illustration",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "fix/svg-edges",
  "worktree": "C:\\Users\\User\\Programming\\zikrainfotech\\summit-poc\\.worktrees\\fix\\svg-edges",
  "claimId": "8972e7b0-b56f-4da8-81ef-ac9ddb30f9fd",
  "startedAt": "2026-08-20T23:44:12.3996746+05:00",
  "updatedAt": "2026-08-28T19:40:49.9851223+05:00",
  "completedAt": "2026-08-28T19:40:49.9851223+05:00",
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "Analytics dashboard record touches dashboard reputation surfaces only; this task is scoped to the auth-group ridge illustration edges.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# LOCAL-AUTH-SVG-EDGES-20260820: Fix white edges on auth ridge illustration

## Summary
<!-- engineering-memory:summary:start -->
Auth brand-panel ridge illustration had white fringes at the left, right, and bottom edges. Branch fix/svg-edges lives at .worktrees/fix/svg-edges and is pushed to origin. No pull request yet.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The layered ridge illustration behind every auth-group page showed white fringes along the left, right and bottom borders of the brand panel.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
SummitRidges applies a grain filter whose feDisplacementMap uses scale 14, shifting pixels by up to seven user units. Ridge geometry stopped exactly at x=0, x=W and y=H, so the warp sampled transparent space beyond the paint and exposed the page background at those edges.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Do not create, edit, or push .changeset files unless the user explicitly asks.
- Worktree path is .worktrees/fix/svg-edges, not worktrees/svg-edges.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Bleed the ridge geometry one BLEED (two STEP units) past the viewBox on the left, right and bottom so the displacement filter always has paint to sample; crest sampling and layer colours are unchanged inside the viewBox.
2. Removed the BLEED comments from summit-ridges.tsx after the user asked for no added comments.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- src/app/(auth)/_components/summit-ridges.tsx
- Worktree C:\Users\User\Programming\zikrainfotech\summit-poc\.worktrees\fix\svg-edges
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Biome check clean on the edited file. Rendered before and after ridge markup side by side in a browser with the real brand tokens: unbled showed white dashes along the bottom border and a seam at the right border, bled rendered clean with an identical silhouette. Full dev-server run of the auth pages not performed.
- User asked to skip verification on the comment-removal commit. Earlier biome check and typecheck passed on the bleed change; visual before/after confirmed the white edge was gone.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-08-20T23:44:12.3996746+05:00 — Task claimed.
- 2026-08-21T12:46:38.1050398+05:00 — Moved worktree to .worktrees/fix/svg-edges. Branch and uncommitted ridge bleed fix unchanged.
- 2026-08-21T13:01:33.3494540+05:00 — Committed 3a7a8474 and pushed origin/fix/svg-edges. convex/_generated/api.d.ts left unstaged.
- 2026-08-21T15:03:00.4432709+05:00 — Pushed origin/fix/svg-edges through 481abe6a. History: 3a7a8474 bleed fix, 27766247 drop changeset, 481abe6a remove comments. Local leftover only: unstaged convex/_generated/api.d.ts from convex dev. No PR opened.
- 2026-08-21T16:12:47.3595117+05:00 — Task rebound: Corrected stale memory binding from the non-hidden worktrees/svg-edges path to the registered canonical .worktrees/fix/svg-edges checkout.
- 2026-08-21T16:12:50.5354859+05:00 — Corrected the stored worktree path to .worktrees/fix/svg-edges after verifying it is the registered Git worktree for branch fix/svg-edges.
- 2026-08-28T19:40:49.9851223+05:00 — Task closed as completed: Auth ridge bleed fix was visually verified and pushed through 481abe6a; no pull request was requested.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Bleed ridge geometry past the SVG viewBox so the displacement filter samples paint at the borders. Do not add a changeset. Do not change ridge colors or silhouette.
<!-- engineering-memory:change-description:end -->
