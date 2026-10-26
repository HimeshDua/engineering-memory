<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-457",
  "title": "Show Summi mascot on Assistant home and sidebar",
  "status": "in_progress",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "feat/sdev-457-summi-mascot",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-457-summi-mascot",
  "claimId": "b8d8f159-55c0-4f99-a86f-b1f85eb4189c",
  "startedAt": "2026-10-26T21:39:45.5065582+05:00",
  "updatedAt": "2026-10-26T23:35:59.4334538+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Keyword-only matches; no open PR touches chat-landing or the sidebar brand mark",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SDEV-457: Show Summi mascot on Assistant home and sidebar

## Summary
<!-- engineering-memory:summary:start -->
The Assistant home and sidebar now show a plush Summi mascot: it leans on the message box on the home page, and its face replaces the Summit logo in the sidebar.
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
- New SummiMark (brand/summi-mark.tsx) reuses login art; eyes moved there so sign-in and the mark share one drawing; sidebar crops body, home adds props; clinic logo still wins on home.
- User rejected the clay login art as generic; new plush Summi art (Codex imagegen) in public/summi; peek.webp leans on the composer stack (z-20 over composer z-10), face.webp in sidebar; login page untouched, restyle is a separate ticket.
- Greeting is a handwritten Caveat note beside Summi with a sketched arrow (user asked to leave the design system here); Caveat is the single scoped exception to Inter-only, via root --font-caveat (next/font cannot load in bun tests), guarded by mira-migration test and a PROVENANCE row.
- Summi's purpose: handwritten starters under the composer (find a patient, summarize a chart, draft a referral letter), each backed by a real agent tool; click fills the draft and focuses the composer; shown only while the draft is empty so it never overwrites typing.
- Starter list removed at user request: Summit is a business product, the Assistant home must not look that different from the rest of the app.
- Tried three alternative mascots in brand colours (flat vector, goat medic, abstract peak); user rejected all and kept the plush Summi as built.
- Motion is CSS only in globals.css: rise-in, note fade, arrow pen-draw, 5s breathing, tilt while a draft is typed (:has textarea not placeholder-shown, not focus, since focus may persist); reduced motion stops it. Lightning CSS drops rotate beside transform, so the tilt lives inside transform.
- CSS transform motion (breathe, tilt, rise) reverted at user request; user wants real frame animation from multiple generated images instead.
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
- Biome lint and format on edited files, web tsc, chat-ui and brand tests pass; live /ai screenshots desktop and mobile as provider on local stack.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-26T21:39:45.5065582+05:00 — Task claimed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
