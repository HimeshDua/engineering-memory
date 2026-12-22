<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-328",
  "title": "Check which version our Plunk email server runs",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "chore/thecmo-328-plunk-version",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/thecmo-328",
  "claimId": "bda7cee8-c90f-4f72-9d8d-83dbf76cc2fb",
  "startedAt": "2026-12-22T21:54:04.4058731+05:00",
  "updatedAt": "2026-12-22T22:00:07.3919833+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Read-only version check and migration plan. No active task or open PR touches Plunk: PRs 537 and 599 are site edits and connect links, and THECMO-296 (Plunk templates) is merged and completed.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-328: Check which version our Plunk email server runs

## Summary
<!-- engineering-memory:summary:start -->
Our Plunk email server runs v0.20.0, newer than the 0.16.0 that automation emails need, so welcome emails can go out; a four-part plan moves Marzigo's own code from Plunk 0.16 to v0.20 and removes the old send path.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
PR 818 (released in v0.2.103 on 2026-12-21) made Plunk send automation emails itself and asked for a server version check first; no record showed it was done. Marzigo's Plunk client is still written for 0.16.0.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Version verdict: new enough. The public /config has authProviders.authentik (only in v0.20.0 source), the dashboard holds text from 2026-12-11 commits, and /config lacks the mcp field added 2026-12-20. Inferred, since the server prints no version number.,No server upgrade ticket is needed.,Migration order: 1 speak v0.20, 2 remove the old send path, 3 drop its columns and table in a later release, 4 respect a Plunk snooze if the owner agrees.,The consent callback, owner webhook steps, the minute clock for schedules, three text-matched refusals and self-paging of the sent feed look old but stay.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/adapters/plunk, packages/core/src/email, apps/app/src/email/routes.ts, packages/testing/src/handlers/plunk.ts, packages/db core email tables, docs/runbooks/email-plunk.md and supplier-check.md (planned, not changed yet)
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Production read-only totals on 2026-12-22: 13 active Plunk projects, all in direct mode on our server, 0 managed; 2 automations, both webhook mode and off; 0 plunk_automation_recipient rows.,Staging read-only totals on 2026-12-22: no Plunk projects and no automations.,Compared the client with Plunk source v0.16.0 to v0.20.0. No tests ran and no code changed. No test email, contact or automation was created on the server.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-22T21:54:04.4058731+05:00 — Task claimed.
- 2026-12-22T21:54:05.2563773+05:00 — Unplanned: not tied to a project goal
- 2026-12-22T21:58:29.5101264+05:00 — Version check done and migration plan written in .tmp/plans/2026-12-22-plunk-0-20-migration.md; waiting for the owner's go-ahead on part 1.
- 2026-12-22T22:00:07.3919833+05:00 — Overview artifact created (private): https://claude.ai/artifact/71RfUWcLnnAeCqVDNAXhWa
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
