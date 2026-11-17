<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-577",
  "title": "Show friendly time zones and 12-hour times on Settings Hours",
  "status": "change_open",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-577-hours-row",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-577-hours-row",
  "claimId": "65478fe4-df37-4525-a2a2-3e50793e689e",
  "startedAt": "2026-11-17T20:56:49.1426337+05:00",
  "updatedAt": "2026-11-17T16:00:14Z",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Only the Settings Hours summary row; open PRs 730/828/875 and merged SDEV-578 do not change it",
  "changeRequest": {
    "provider": "github",
    "id": "889",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/889",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "fix/sdev-577-hours-row",
    "title": "SDEV-577: Settings hours read 9 AM–5 PM and Central Time",
    "updatedAt": "2026-11-17T16:00:14Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# SDEV-577: Show friendly time zones and 12-hour times on Settings Hours

## Summary
<!-- engineering-memory:summary:start -->
Settings > Hours shows clinic hours as 9 AM–5 PM and the time zone as Central Time, not 17:00 and America/Chicago.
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
- 2026-11-17T20:56:49.1426337+05:00 — Task claimed.
- 2026-11-17T20:58:36.1127489+05:00 — Verified SDEV-578 PRs 870/871 fixed booking and Clinic info; only the Settings > Hours summary row still used 24-hour times and the raw zone id.
- 2026-11-17T20:58:39.3674481+05:00 — Fix 1: settings-workspace.tsx Hours row uses clockTime and zoneName; fixture test asserts 9 AM–5 PM · Eastern Time. Checks: fixture test 18 pass, biome check, tsc apps/web clean.
- 2026-11-17T20:58:43.5908060+05:00 — Deferred: time zone picker options still list IANA ids; shared with patient booking, needs its own design call.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
SDEV-577 (A-5). Settings → Hours read "Mon – Fri 09:00–17:00 · America/Chicago". The Clinic hours row now reads "Mon – Fri 9 AM–5 PM · Central Time".

## What changed

- The Clinic hours row in `settings-workspace.tsx` formats times with `clockTime` and names the zone with `zoneName`. These are the helpers the booking page and Clinic info already use (#870, #871), so all three read the same way.
- A clinic with no time zone still reads "Timezone not set".

## Review notes

- Clinic info's Today card and the hours editor's time wheel were already on a 12-hour clock. This row was the last place on Settings with 24-hour times and a raw zone ID.
- Out of scope: the time zone picker still lists IDs such as "America/Chicago". Patient booking shares that picker, and several zones share one spoken name, so it needs its own design call.
- The Settings page test now checks for "9 AM–5 PM · Eastern Time" and that "America/New_York" is gone.

<!-- codesmith:footer -->
---
<a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1797523214&installation_model_id=432349&pr_number=889&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F889&signature=64e53b6350e2baa8cf9aae87564f9a1b06a5b499988841b187b633fd6e78c681"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark-3x.png" width="190" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/889?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
