<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-369-PART-2",
  "title": "AI apps: new list design with device and place",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-369-device-and-place",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-369",
  "claimId": "cdbaf7aa-9c77-4878-847d-088de44f72fb",
  "startedAt": "2026-12-30T22:19:11.0685277+05:00",
  "updatedAt": "2026-12-31T09:39:59Z",
  "completedAt": "2026-12-31T09:39:59Z",
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "Second part of THECMO-369, whose first part merged as PR 930.",
  "changeRequest": {
    "provider": "github",
    "id": "935",
    "url": "https://github.com/marzigo/marzigo/pull/935",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/thecmo-369-device-and-place",
    "title": "THECMO-369: Show the device and place of each AI app",
    "updatedAt": "2026-12-31T09:40:01Z",
    "mergedAt": "2026-12-31T09:39:59Z",
    "closedAt": "2026-12-31T09:39:59Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-369-PART-2: AI apps: new list design with device and place

## Summary
<!-- engineering-memory:summary:start -->
AI apps shows the browser, device and city each AI app was connected from, and everyone in a business sees each teammate's AI apps and latest city. Asked for by Sami (point 12 of the product fixes); Himesh chose the design and who sees a city.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The AI apps list did not say which device or place an AI app was connected from, so nobody could spot a connection they did not make, and it showed no place for teammates
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1464: a connection keeps its device and place in its own record, for its own person only; a separate row keeps the newest city of each person for the team,Places are saved when the web app opens, never from an AI app call, because web AI apps call from their makers servers
- Everyone in the business sees a teammate city; browser and device stay with the person (Himesh, 2026-12-30),Himesh approved the exact privacy text on 2026-12-30; users get an email before the release, as the policy promises
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Two high-risk reviews by Codex found real gaps in how a connection ends: an app ending its own connection, a removal while the store was down, and the daily job itself; all fixed with tests
2. A third review by Codex of the renewal fix alone found nothing
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- AI apps page, Disconnect box, GET /api/ai-apps, GET /api/ai-apps/team, GET /api/businesses, the daily unused AI apps job, migration 0114_person_place
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Nothing run on the laptop; tests, typecheck and lint run in GitHub CI
- GitHub CI on 694bfba34: check, Preview, MCP Inspector and e2e all passed; on the final head fe0cffd3c the check, Preview and MCP Inspector passed and e2e must pass before the merge,Preview looked at with made-up data on desktop and phone, light and dark: matches the approved design after the Disconnect box and the empty page were fixed
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-30T22:19:11.0685277+05:00 — Task claimed.
- 2026-12-30T22:19:13.0918843+05:00 — Unplanned: not tied to a project goal
- 2026-12-30T22:19:19.5394178+05:00 — Task rebound: Part 2 reuses the worktree of part 1, which merged
- 2026-12-30T22:28:58.0003854+05:00 — Built server and page; high-risk review running. Owed: Himesh approves the privacy text and the merge, before and after pictures
- 2026-12-30T22:35:36.8716183+05:00 — Draft PR 935 opened; waiting for CI. Owed: Himesh approves the privacy text and the merge, before and after pictures
- 2026-12-30T22:41:39.0955769+05:00 — Himesh approved the privacy text on 2026-12-30; it is in PR 935 word for word. Owed: green CI, the yes on the merge, before and after pictures, and the email to current users before the release
- 2026-12-31T14:34:05.4629918+05:00 — Himesh approved the merge: merge 935 when green. Owed after it: the email to current users before the release, and before and after pictures for the weekly demo
- 2026-12-31T09:39:59Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
AI apps now shows where each AI app was connected, and each teammate's latest city. Second part of THECMO-369 (point 12 of Sami's product fixes). Decision: D1464.

**Your AI apps.** Each row has the app, the day it was connected, a drawn laptop or phone with the browser's logo ("Chrome on Windows", "Near Austin, Texas"), the last use, and Disconnect. The Disconnect box repeats these facts and links to signing out other devices. Only you see your device and the place of a connection.

**Your team's AI apps.** Everyone in the business sees one row per person: their latest city, their AI apps and when each was last used here. Only owners and admins can manage the team.

**No AI app yet.** The page starts with one card, "No AI app connected yet", in the look of the other empty pages.

## What is saved
- With a connection: browser, device type, city, region and country, in the connection's own record. It goes when the connection goes.
- For a person whose AI app has used Marzigo: the newest city, region and country, one row, saved when they open the web app. This also covers people who already use Marzigo, the next time they open it. **A teammate's city follows them when they travel.**
- Never the IP address, the full User-Agent or a history. Never while staff view a business.

The daily job now also deletes ended connections that a renewal wrote back, and the connections of people with no account or no business left. An AI app that ends its own connection is now recorded too, so a renewal cannot bring it back.

## Before the merge
- [x] Himesh approved the privacy policy text on 2026-12-30. It is in "Information we collect", word for word.
- [x] Himesh approved the merge on 2026-12-30, once every check is green and the preview matches the approved design.

## Before the release
- [ ] The email to current users about the new Terms and Privacy also covers this change. The policy promises an email before such a change takes effect.

## How to test
1. Connect an AI app, then open AI apps: the row shows your browser, device and city.
2. An app connected before this change says "Not saved".
3. As a member, open AI apps: you see the team, with no "Manage team".
4. Disconnect an app: the box shows when, where and with what it was connected.

Migration: `0114_person_place` adds one table.

## Follow-ups
- Before and after pictures of the page.
- Edge and Samsung Internet show a plain screen, because there is no logo for them yet.

<!-- engineering-memory:change-description:end -->
