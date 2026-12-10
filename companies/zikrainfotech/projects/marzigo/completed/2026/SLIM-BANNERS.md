<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "SLIM-BANNERS",
  "title": "Slim page banners and context card fixes",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "ui/slim-banners",
  "worktree": "/home/hems/projects/marzigo/.worktrees/slim-banners",
  "claimId": "3b7ddddd-2705-494f-ac51-919addd57024",
  "startedAt": "2026-12-10T17:16:09.7339843+05:00",
  "updatedAt": "2026-12-10T16:47:42Z",
  "completedAt": "2026-12-10T16:47:42Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Shared page banner (hero-parts, hero.module.css) and context page only. ACTIVITY-POLISH-UI changes activity pages, router, core usage; no shared code files, only append-only docs. PR 682 is skills routing, PR 537 website edits.",
  "changeRequest": {
    "provider": "github",
    "id": "693",
    "url": "https://github.com/marzigo/marzigo/pull/693",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "ui/slim-banners",
    "title": "Slim page banners with actions beside what they change",
    "updatedAt": "2026-12-10T16:47:48Z",
    "mergedAt": "2026-12-10T16:47:42Z",
    "closedAt": "2026-12-10T16:47:42Z"
  }
}
engineering-memory:metadata:end -->

# SLIM-BANNERS: Slim page banners and context card fixes

## Summary
<!-- engineering-memory:summary:start -->
Page banners are half as tall with no buttons inside, each action sits beside what it changes, and Contacts no longer shows a stuck loading card.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Not recorded yet.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The Contacts banner window treated a missing person as loading, so a filter matching nobody showed the skeleton forever. It now reads the unfiltered first page.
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
- apps/web tsc --noEmit passed.,pnpm test --filter @cmo/web: 85 files, 681 tests passed.,biome check on changed files: no errors; warnings match main.,No e2e, dev server or browser check run.
- Local: web typecheck, 681 web tests; page e2e pass; memory overnight and wallet fail on main too,Codex gpt-6.2-sol review found seven real issues, all fixed in 33e924eba
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-10T17:16:09.7339843+05:00 — Task claimed.
- 2026-12-10T17:42:08.4906123+05:00 — Commits on ui/slim-banners (local, not pushed): d4c8eb1df slim banners, c099fd018 context card fixes, 7165add1c Library test fix, 7a1a08791 banner skeleton fix.,Decision D1040 logged; progress line added.
- 2026-12-10T16:47:42Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed
- Every page with the shared banner gets a slim banner: about half the height, no buttons or pills inside, the main count in bold in the first line.
- Each action moved beside what it acts on: Library Upload beside Search, Forms and Leads tabs above the grid, Contacts saved lists and Memory kinds in their cards, Settings section pills under the banner, Context's business card under the banner, Automations "Show the first" on its needs-a-look note.
- Banner windows show a skeleton only while loading, and pick from unfiltered data (Contacts showed a skeleton forever when a filter matched nobody).
- Context section footer shows the AI app's logo with "Updated 2 weeks ago" (the name stays for screen readers); Show more and Show less animate the height and honor reduced motion.
- D1053.

## How to test
Open Library, Forms, Contacts, Memory, Automations, Context and Settings. No button sits inside a banner, and each action still works. On Contacts, pick "Customers" with no customers: the banner window shows a person, not a skeleton.

## Checks
- Web typecheck, 681 web tests, biome on changed files.
- e2e locally: automations, connections views, context, library uploads, forms all-leads, catalog, memory and settings pass. `memory/overnight` and `settings/wallet-per-business` fail the same on main locally. Some forms files hit the local sign-in rate limit (429).
- Codex review: seven findings, all fixed.
- Not checked: dark mode and 375 px screenshots of each page.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/693?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
