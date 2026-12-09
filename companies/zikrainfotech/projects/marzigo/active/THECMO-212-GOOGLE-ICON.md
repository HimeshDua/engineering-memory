<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-212-GOOGLE-ICON",
  "title": "Size the Google logo on the sign-in button",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-212-google-icon",
  "worktree": "/home/hems/projects/marzigo/.worktrees/thecmo-212-google-icon",
  "claimId": "d53e3dbf-148b-4d21-8456-1550e4a1eaf0",
  "startedAt": "2026-12-09T21:15:49.0033536+05:00",
  "updatedAt": "2026-12-09T21:22:09.3768284+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "THECMO-211-composes does not touch the .wide button rule; this fixes one CSS selector",
  "changeRequest": null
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
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Biome on the two changed files: 4 noDescendingSpecificity warnings, same as origin/main. No typecheck or e2e run yet.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-09T21:15:49.0033536+05:00 — Task claimed.
- 2026-12-09T21:17:03.0393024+05:00 — Fix committed locally on fix/thecmo-212-google-icon (d90724cd7); not pushed, no PR.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
