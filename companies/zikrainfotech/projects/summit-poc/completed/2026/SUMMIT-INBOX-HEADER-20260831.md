<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "SUMMIT-INBOX-HEADER-20260831",
  "title": "Rename inbox page header from Notifications to Inbox",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "fix/inbox-header",
  "worktree": "C:\\Users\\User\\Programming\\zikrainfotech\\summit-poc\\.worktrees\\fix\\inbox-header",
  "claimId": "4a67eb0b-d9be-495e-8860-c0f1354d5fa4",
  "startedAt": "2026-08-31T22:13:16.5561851+05:00",
  "updatedAt": "2026-08-31T23:05:07.9277518+05:00",
  "completedAt": "2026-08-31T23:05:07.9277518+05:00",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Distinct narrow UI copy change on the inbox page; provider changes 31, 32, 41, 44, 46, and 49 do not modify the inbox page header.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# SUMMIT-INBOX-HEADER-20260831: Rename inbox page header from Notifications to Inbox

## Summary
<!-- engineering-memory:summary:start -->
Renamed the inbox page heading from Notifications to Inbox across desktop and mobile heading sources, committed as 10d486b9, and pushed origin/fix/inbox-header.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The inbox route displayed Notifications as its page heading even though the product surface is named Inbox.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The desktop global header derives its visible label from the breadcrumb segment map while the mobile inbox pane owns a separate heading; both still used the older Notifications label.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Keep notification-specific action and descriptive copy unchanged; rename only page-level Inbox headings so domain terminology remains accurate.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Renamed the desktop breadcrumb heading, page metadata title, and mobile pane heading from Notifications to Inbox while retaining notification-specific action copy.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- src/components/layout/breadcrumb-nav.tsx; src/components/layout/header.tsx; src/app/(dashboard)/dashboard/[orgSlug]/inbox/_components/inbox-mobile-view.tsx
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- bunx biome check on all three touched files passed; git diff --check passed; exact rendered heading strings were inspected.
- Committed as 10d486b9 with Himeshz360 author and committer identity; pushed origin/fix/inbox-header; git ls-remote matched the local head exactly.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-08-31T22:13:16.5561851+05:00 — Task claimed.
- 2026-08-31T22:15:30.2287433+05:00 — Implemented locally on fix/inbox-header in .worktrees/fix/inbox-header; not committed or pushed.
- 2026-08-31T22:18:56.9306416+05:00 — Delivery complete: clean local worktree tracking origin/fix/inbox-header at 10d486b9.
- 2026-08-31T23:04:43.8088198+05:00 — Manual PR link prepared against dev; no PR was created automatically.
- 2026-08-31T23:05:07.9277518+05:00 — Task closed as completed: Implementation committed and pushed; manual PR link prepared against dev.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Manual PR creation link targeting dev: https://github.com/Summit-EHR/summit-poc/compare/dev...fix/inbox-header?expand=1
<!-- engineering-memory:change-description:end -->
