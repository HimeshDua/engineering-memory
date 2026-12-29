<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-354",
  "title": "Update the med spa page so it matches the new ads",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-354-med-spa-ads",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-354",
  "claimId": "b246d2bc-5e6f-45aa-8214-0975e50c9ad0",
  "startedAt": "2026-12-29T22:11:18.7295593+05:00",
  "updatedAt": "2026-12-29T22:26:47.1664259+05:00",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "No exact match. PR 883 changes only legal pages, PRs 870 and 918 touch no public site file, and no open branch edits the med spa page.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-354: Update the med spa page so it matches the new ads

## Summary
<!-- engineering-memory:summary:start -->
The med spa page now opens with the promise the ads make, shows what ChatGPT does alone, and lets a phone visitor email themselves the sign-up link.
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
1. Headline, comparison, ad account question, phone email link and a hidden call button, all opt-in on the med spa page (D1447),The emailed link keeps the ad tags and names our own site as the referring one, so the webmail is never stored as the source
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Site build passed its page rules; looked at 320, 375 and 1440 px, light and dark: no side scroll, no serious axe issue,Independent review done, its three code findings fixed; tests, typecheck and lint not run, they run in CI after the push
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-29T22:11:18.7295593+05:00 — Task claimed.
- 2026-12-29T22:11:20.0215136+05:00 — Serves goal G1: Improve the landing page
- 2026-12-29T22:26:47.1664259+05:00 — Committed locally as af1188642, not pushed. Waiting for the booking page address and a yes on the headline.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
