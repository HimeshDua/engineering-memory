<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-387",
  "title": "Designed emails for every business, without Plunk",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-387-designed-emails",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-387",
  "claimId": "eb3bf5c5-f54f-4210-b86f-068b11894b1b",
  "startedAt": "2026-12-31T20:10:15.3399766+05:00",
  "updatedAt": "2027-01-01T15:05:48.8011643+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "The earlier confirmation and branded email branches are merged and are the base for this work. PRs 537 and 599 and THECMO-246 are about website editing and connect links, not emails.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-387: Designed emails for every business, without Plunk

## Summary
<!-- engineering-memory:summary:start -->
Planned, not built: any business can send a designed email after a form is filled in (photo, heading, button, cards) without a Plunk account. Reported by Talha Zubair Ansari, passed on by Khaja Samiuddin (Sami).
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Reported by Talha Zubair Ansari for a clinic client, passed on by Khaja Samiuddin (Sami) in Google Chat on 2026-12-31. Talha designed six quiz result emails and Marzigo could not send them, so the client uses plain text ones.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
A form's confirmation takes only a subject and 1,500 characters of plain text (packages/core/src/forms/confirmation.ts). brandedShell adds the logo, colors and fonts. Connecting Plunk does not change that: only a separate Plunk automation can carry HTML.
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
- 2026-12-31T20:10:15.3399766+05:00 — Task claimed.
- 2026-12-31T20:10:18.9088919+05:00 — Unplanned: not tied to a project goal
- 2026-12-31T20:11:33.4330506+05:00 — Reported by: Talha Zubair Ansari, passed on by Khaja Samiuddin (Sami), Google Chat, 2026-12-31.,Ticket created with a proposed design: five fixed blocks drawn by Marzigo, never free HTML from the AI. No code yet; branch and worktree are only planned names.,Found while reading the code: test entries send no confirmation, and plus-addresses of one mailbox share one confirmation a day, so several designs cannot be tested on one mailbox in a day.
- 2026-12-31T20:22:13.6382395+05:00 — Design preview page made: three sample businesses use the same fixed blocks, with live controls for layout, color, photo, headings, corners, cards and words. Link is on the ticket. Checked in a headless browser at five sizes. No product code yet; the build waits for approval of the look.
- 2026-12-31T21:02:29.0366557+05:00 — Plan written, not approved to build yet: one new tool that saves an email design as a draft and returns a preview link, one new skill as the recipe book, a preview page, and saved versions so a live form email changes only after the owner says yes
- 2027-01-01T15:05:48.8011643+05:00 — On hold by the owner: not building now. The team lead will discuss it and share updates first. No branch, worktree or product code exists; the preview page and the plan are ready to pick up
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
