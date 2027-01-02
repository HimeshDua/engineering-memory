<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "APP-SETTINGS-ROOM",
  "title": "Make room for new settings in the main app",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/app-settings-room",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/app-settings-room",
  "claimId": "83205858-520c-4421-8c8c-ab65668c6f42",
  "startedAt": "2027-01-02T02:01:05.0054487+05:00",
  "updatedAt": "2027-01-02T04:53:05Z",
  "completedAt": "2027-01-02T04:53:05Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up of APP-BINDING-LIMIT: that one removed one var, this one removes nine empty ones",
  "changeRequest": {
    "provider": "github",
    "id": "991",
    "url": "https://github.com/marzigo/marzigo/pull/991",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/app-settings-room",
    "title": "Make room for new settings in the main app",
    "updatedAt": "2027-01-02T04:53:07Z",
    "mergedAt": "2027-01-02T04:53:05Z",
    "closedAt": "2027-01-02T04:53:05Z"
  }
}
engineering-memory:metadata:end -->

# APP-SETTINGS-ROOM: Make room for new settings in the main app

## Summary
<!-- engineering-memory:summary:start -->
The main app has nine free places for new settings again, so the next one cannot stop a release halfway.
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
- 2027-01-02T02:01:05.0054487+05:00 — Task claimed.
- 2027-01-02T02:01:07.4633032+05:00 — Unplanned: not tied to a project goal
- 2027-01-02T04:53:05Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Why

Cloudflare allows 128 settings and secrets on one Worker. The main app is at 128 in production, so the next one we add would stop a release after its database changes have run, as v0.2.111 did.

## What changed

Nine settings that are empty in every environment are left out of `apps/app/wrangler.jsonc` (D1552). Production goes from 128 to 119.

- `CONTENT_DOMAIN`, `CONTENT_ORIGIN`
- `GOOGLE_ANALYTICS_CLIENT_ID`, `GOOGLE_SEARCH_CONSOLE_CLIENT_ID`, `GOOGLE_DRIVE_CLIENT_ID`
- `MICROSOFT_CLIENT_ID`, `SLACK_CLIENT_ID`, `PLUNK_API_ORIGIN`, `POSTHOG_HOST`

Nothing changes for anyone: the code reads a missing value as an empty one. The comments keep the ids to add back, and the runbooks say "add it" instead of "fill it in".

The settings test now stops at 76 settings. That keeps four places for new secrets, which the test cannot count.

## How to test

`apps/app/test/production-settings.test.ts` counts the production settings: 71 now. On the Preview, the Connections page opens, and Google Analytics, Google Drive, Slack and Outlook still offer to connect.

Types and tests run here.

## Follow-ups

- Check the number of settings plus secrets at the start of a release, before the database changes.

## Spec questions

None.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/991?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
