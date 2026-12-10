<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "SITE-PROOF-VALUES",
  "title": "Prove website previews by rendered values, not source lines",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/site-proof-values",
  "worktree": "/home/hems/projects/marzigo/.worktrees/fix-site-proof-values",
  "claimId": "ae671771-fd3e-44ad-b777-28fef45f9989",
  "startedAt": "2026-12-10T22:05:42.3514247+05:00",
  "updatedAt": "2026-12-10T22:09:23.3325834+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Historical records only; fixes the D1001 v0.2.88 marker regression found in the 2026-12-10 prod audit",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SITE-PROOF-VALUES: Prove website previews by rendered values, not source lines

## Summary
<!-- engineering-memory:summary:start -->
Not recorded yet.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Since v0.2.88 (D1001, live 2026-12-09 21:05 UTC) every site.publish was refused no_preview (4 of 4): stored markers are source-code lines from Astro data files, checked against rendered page text.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
markerForEdit tests newness against the source file; proveContent looks for it in pageText, which drops code and attributes; fold lowercases so case-only edits get no marker.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Later problems tracked in .tmp/plans/2026-12-10-website-edit-fixes.md: base-commit baseline and preview-head binding, PR base check before publish, route binding for data files, repeated edits A to B to C, stored drafts, large drafts over 8 edits,Later problems: site search drops unreadable files silently, old values left in other places (JFH schema sameAs), drafts stuck in publishing, site_status crash and missing auto bug report (needs Worker logs), skills scope, cloudflare.run latent bypass, site.add_image for images,403 rate limit vs access mapping belongs to PR 686 (THECMO-219); finding sent to that session on 2026-12-10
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
- 2026-12-10T22:05:42.3514247+05:00 — Task claimed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
