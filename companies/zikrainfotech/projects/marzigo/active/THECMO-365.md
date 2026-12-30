<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-365",
  "title": "Sign out all other devices button",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-365-sign-out-others",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-365",
  "claimId": "e85884a0-5e2b-4f1f-a908-c231cc3dbdd3",
  "startedAt": "2026-12-30T17:14:30.7910723+05:00",
  "updatedAt": "2026-12-30T17:18:47.5053962+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Only finished records that share broad words. THECMO-364 is AI app connections; this is website browser sessions.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-365: Sign out all other devices button

## Summary
<!-- engineering-memory:summary:start -->
People can now sign a lost or stolen laptop out of the Marzigo website from another device, with one button in Your profile.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
A person whose laptop was lost or stolen had no way to sign it out of the Marzigo website from another device.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Sami decided to add the button (point 8 of the 12 product fixes, 28 December 2026). Himesh owns the ticket and approved the plan on 30 December 2026.,D1454: one delete of our own ends all other website sessions, in place of the sign-in library call. No confirm box, no device list, and AI apps and API keys stay connected.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Settings, Your profile: a new Other devices card with the button, the note about AI apps and the result.,POST /api/sessions/end-others in cmo-app, endOtherSessions in packages/core/src/auth/sessions.ts. auth.ts is unchanged.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- None performed yet.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-30T17:14:30.7910723+05:00 — Task claimed.
- 2026-12-30T17:14:34.3077332+05:00 — Unplanned: not tied to a project goal
- 2026-12-30T17:18:47.5053962+05:00 — Code, tests, decision, progress entry and release note committed locally. An independent security review is running. Not pushed: Himesh gives the go-ahead first. Before and after screenshots are owed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
