<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "KIOSK-STALE-PACKETS",
  "title": "Kiosk switch fails on saved packets that are no longer published",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/kiosk-switch-stale-packets",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/kiosk-switch-stale-packets",
  "claimId": "85a022dd-8b1b-4e4b-af03-3d6470ff65bd",
  "startedAt": "2026-11-11T21:43:16.1470621+05:00",
  "updatedAt": "2026-11-11T18:11:26Z",
  "completedAt": "2026-11-11T18:11:26Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "602 is a python dependency bump; SETTINGS-CLINIC-SETUP does not touch the Public pages kiosk switch save; this fixes only that save",
  "changeRequest": {
    "provider": "github",
    "id": "699",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/699",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/kiosk-switch-stale-packets",
    "title": "Kiosk switch: turn on past packets no longer published",
    "updatedAt": "2026-11-11T18:11:28Z",
    "mergedAt": "2026-11-11T18:11:26Z",
    "closedAt": "2026-11-11T18:11:26Z"
  }
}
engineering-memory:metadata:end -->

# KIOSK-STALE-PACKETS: Kiosk switch fails on saved packets that are no longer published

## Summary
<!-- engineering-memory:summary:start -->
Turning the kiosk on from Public pages no longer fails when a saved intake packet has since been unpublished.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Kiosk switch on Settings > Public pages showed 'Kiosk couldn't be turned on or off' and never turned the kiosk on.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The switch re-sent all saved kiosk settings; the API refuses enabling with any packet the clinic no longer publishes (400 'Choose published intake packets from this clinic.'), and the toast hid that 400.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- UI-only fix: keep only packets the clinic still offers when turning on; with none left and paperwork on, say to choose packets in Kiosk settings. API check unchanged.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Settings > Public pages kiosk switch; files public-links-page.tsx and its dom test
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Reproduced on :3000 (Northstar: PUT /v1/kiosk 400, 1 of 5 saved packets still published); public-links tests 16 pass; web tsc and biome lint clean. Fix not run in a browser (stack serves the settings branch).
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-11T21:43:16.1470621+05:00 — Task claimed.
- 2026-11-11T22:54:26.8375953+05:00 — Live check 2026-11-11 22:55: PR 699 open against dev, CI green, mergeable, no review yet.
- 2026-11-11T18:11:26Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
https://docs.google.com/videos/d/1vhgVYErmWy9s3mqWejHkA7yQBqj_Cr2_CQTFMIVIhCY/play?usp=sharing


Turning the kiosk on from Settings › Public pages failed with "Kiosk couldn't be turned on or off" whenever the kiosk still held an intake packet the clinic no longer publishes.

**Why it failed**

The switch re-sends every saved kiosk setting with only `enabled` changed. When the kiosk is on with paperwork, the API checks each saved packet and refuses the whole save with 400 "Choose published intake packets from this clinic." (`apps/api/src/kiosk/service.ts`). One stale packet, from a packet unpublished or deleted after it was chosen, was enough. The toast showed only the generic fallback, because that 400 isn't marked as words for the reader.

Seen locally: Northstar's kiosk had 5 saved packets, of which 1 was still published.

**What changes**

- Turning the kiosk on keeps only the packets the clinic still offers (the kiosk read already lists them), so a stale choice no longer blocks the switch. Kiosk settings already marks such packets as missing.
- With none left while paperwork is on, the switch doesn't call the API and says "Choose intake packets in Kiosk settings first."
- Turning the kiosk off sends the settings as before.

**Review notes**

- UI only; the API's check stays as it is.
- Two new tests in `public-links-page.dom.test.tsx`. The test now mounts the `Toaster`, so a toast's words can be read.

<!-- codesmith:footer -->
---
<a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1797007541&installation_model_id=432349&pr_number=699&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F699&signature=8d2e671252577e2e8d69c9b24ce6444732da7165ee652a1bbe0c7cf288a235e6"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark-3x.png" width="190" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/699?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
