<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-369-PART-2",
  "title": "AI apps: new list design with device and place",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-369-device-and-place",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-369",
  "claimId": "cdbaf7aa-9c77-4878-847d-088de44f72fb",
  "startedAt": "2026-12-30T22:19:11.0685277+05:00",
  "updatedAt": "2026-12-30T22:41:39.0955769+05:00",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Second part of THECMO-369, whose first part merged as PR 930.",
  "changeRequest": {
    "provider": "github",
    "id": "935",
    "url": "https://github.com/marzigo/marzigo/pull/935",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "feat/thecmo-369-device-and-place",
    "title": "THECMO-369: Show the device and place of each AI app",
    "updatedAt": "2026-12-30T17:34:57Z",
    "mergedAt": null,
    "closedAt": null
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
Not recorded yet.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1464: a connection keeps its device and place in its own record, for its own person only; a separate row keeps the newest city of each person for the team,Places are saved when the web app opens, never from an AI app call, because web AI apps call from their makers servers
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Two high-risk reviews by Codex found real gaps in how a connection ends: an app ending its own connection, a removal while the store was down, and the daily job itself; all fixed with tests
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- AI apps page, Disconnect box, GET /api/ai-apps, GET /api/ai-apps/team, GET /api/businesses, the daily unused AI apps job, migration 0114_person_place
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Nothing run on the laptop; tests, typecheck and lint run in GitHub CI
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-30T22:19:11.0685277+05:00 — Task claimed.
- 2026-12-30T22:19:13.0918843+05:00 — Unplanned: not tied to a project goal
- 2026-12-30T22:19:19.5394178+05:00 — Task rebound: Part 2 reuses the worktree of part 1, which merged
- 2026-12-30T22:28:58.0003854+05:00 — Built server and page; high-risk review running. Owed: Himesh approves the privacy text and the merge, before and after pictures
- 2026-12-30T22:35:36.8716183+05:00 — Draft PR 935 opened; waiting for CI. Owed: Himesh approves the privacy text and the merge, before and after pictures
- 2026-12-30T22:41:39.0955769+05:00 — Himesh approved the privacy text on 2026-12-30; it is in PR 935 word for word. Owed: green CI, the yes on the merge, before and after pictures, and the email to current users before the release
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
- [ ] Himesh approves the privacy policy text. It is **not** in this pull request yet, and this must not merge without it.
- [ ] Himesh approves the merge.

## How to test
1. Connect an AI app, then open AI apps: the row shows your browser, device and city.
2. An app connected before this change says "Not saved".
3. As a member, open AI apps: you see the team, with no "Manage team".
4. Disconnect an app: the box shows when, where and with what it was connected.

Migration: `0114_person_place` adds one table.

## Follow-ups
- Before and after pictures of the page.
- Edge and Samsung Internet show a plain screen, because there is no logo for them yet.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1801244097&installation_model_id=444514&pr_number=935&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F935&variant=show_it_working&signature=2a92c130ed0323085c6eb26c5bcfef64ec8ce9494e6a0a88ae72799ffe56d17b"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/935?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
