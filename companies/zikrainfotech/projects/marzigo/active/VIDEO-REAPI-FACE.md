<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "VIDEO-REAPI-FACE",
  "title": "reAPI Seedance 2.5 face model for real people with consent",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/reapi-seedance-face",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/reapi-seedance-face",
  "claimId": "ddc693f2-6e46-41be-a74e-a689bef913d5",
  "startedAt": "2026-12-15T16:09:32.4220155+05:00",
  "updatedAt": "2026-12-15T17:03:20.5106121+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "No open PR adds a video supplier; fix/seedance-face-guidance (D968) only changed skill guidance and is merged; open PRs 537, 599 are site edits and connect links",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# VIDEO-REAPI-FACE: reAPI Seedance 2.5 face model for real people with consent

## Summary
<!-- engineering-memory:summary:start -->
THECMO-258 part 3: users can make Seedance 2.5 clips with real people's faces through reAPI after confirming consent.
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
- 2026-12-15T16:09:32.4220155+05:00 — Task claimed.
- 2026-12-15T16:09:33.3533717+05:00 — Unplanned: not tied to a project goal
- 2026-12-15T16:39:31.8293417+05:00 — Built on feat/reapi-seedance-face: video supplier registry by model, reAPI adapter (poll only, content_filter always true, signed links, cdn host check), model reapi/seedance-2.5-face on three rows charged on credits, consent forced via the asks hook with a fixed line, refused before any hold without REAPI_API_KEY; decision D1178.,Builder checks passed: typecheck of adapters, core, workflows, catalog, testing, app, jobs; reapi adapter 9, jobs reapi 3, app reapi 3, race test in core media.test; existing media suites; pnpm contracts no drift. Open: REAPI_API_KEY line in .dev.vars.example needs Himesh (file guard).
- 2026-12-15T17:03:20.5106121+05:00 — Two Opus high reviews (consent and money; regressions): no blocker, no regression. Fixed in ff8fa5539: status read takes id or task_id; credits read on their own and rounded up; download refuses any redirect and needs https plus cdn.reapi.ai; wrapped submit id read, missing id logged; media_cost_missing logged for face rows; Seedance 2.5 guidance no longer names the dark face model; face options sit after the capped media_models page.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
