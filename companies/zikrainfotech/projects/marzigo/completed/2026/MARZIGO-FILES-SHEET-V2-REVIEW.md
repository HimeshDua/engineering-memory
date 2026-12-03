<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "MARZIGO-FILES-SHEET-V2-REVIEW",
  "title": "Files sheet: visible focus on the share panel and Details tab e2e (PR 570 review follow-up)",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "files/sheet-v2-review",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/files-sheet-review",
  "claimId": "0ee8f310-7143-4bb9-946b-d09efd63f749",
  "startedAt": "2026-12-03T20:45:53.6427613+05:00",
  "updatedAt": "2026-12-03T16:42:21Z",
  "completedAt": "2026-12-03T16:31:24Z",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up to merged PR 570 (THECMO-19, MARZIGO-FILES-SHEET-V2 closed): two review P2s only; open PRs touch perf, Cloudflare, video and GitHub, not the Files sheet focus or its e2e",
  "changeRequest": {
    "provider": "github",
    "id": "593",
    "url": "https://github.com/marzigo/marzigo/pull/593",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "files/sheet-v2-review",
    "title": "Files sheet: visible focus on the share panel, Details tab in the e2e (PR 570 review)",
    "updatedAt": "2026-12-03T16:31:28Z",
    "mergedAt": "2026-12-03T16:31:24Z",
    "closedAt": "2026-12-03T16:31:24Z"
  }
}
engineering-memory:metadata:end -->

# MARZIGO-FILES-SHEET-V2-REVIEW: Files sheet: visible focus on the share panel and Details tab e2e (PR 570 review follow-up)

## Summary
<!-- engineering-memory:summary:start -->
Keyboard users now see where focus goes in the file sheet's share panel after Make link or Turn off link, and the Files e2e checks the Details tab on desktop and phone.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
PR 570 merged with two review points open: the share panel had outline-none while code moved focus to it, and the Files e2e switched to Versions before its layout and axe checks, so the Details tab's folder list had no check.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The share panel sections take focus (tabIndex -1) with outline-none and no focus-visible style; the e2e tapped Versions before any check despite its comment saying it checks both tabs.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- None recorded.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. c4f67b8c: focus-visible ring (3px, ring/40) on both share panel states; the Files e2e checks Details first (Folder list, tab highlight, no sideways scroll, axe light and dark) at 1440 and 375, then Versions.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/web/src/pages/files.tsx (share panel focus)
- tests/files/files.e2e.ts (Details tab checks)
- docs/progress.md
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- tsc apps/web and tests clean; Biome clean on the edited files.
- PR 593 check job (typecheck, lint, test and build) passed on d4f82150. The e2e did not run before merge at the owner's request.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-03T20:45:53.6427613+05:00 — Task claimed.
- 2026-12-03T20:47:34.9779211+05:00 — Share panel sections get focus-visible ring (3px, ring/40) since focus moves there after Make link or Turn off; files e2e checks Details tab (Folder list, highlight, no side scroll, axe both themes) at 1440 and 375 before Versions. Committed c4f67b8c on files/sheet-v2-review, not pushed.,Checks: tests and web tsc clean; Biome clean; e2e not run locally.
- 2026-12-03T16:07:17Z — PR 593 opened.
- 2026-12-03T16:31:24Z — Change request merged.
- 2026-12-03T16:31:24Z — Before merge: docs/progress.md conflicts resolved twice, both sides kept (054fc44d after PR 592; d4f82150 after PRs 591 and 571); tsc web and tests clean.
- 2026-12-03T21:31:36.9563910+05:00 — PR 593 merged 2026-12-03 16:31 UTC after the check job passed; owner said not to wait for Preview, so its e2e did not run before merge.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Follow-up to [PR 570](https://github.com/marzigo/marzigo/pull/570) (THECMO-19, D873). Two review points from PR 570 that were still open when it merged.

## What changed

- **Visible keyboard focus on the share panel** (`apps/web/src/pages/files.tsx`). After Make link or Turn off link, the button that was used goes away, so the code moves focus to the share panel. The panel had `outline-none`, so keyboard users could not see where focus went. Both panel states (shared and not shared) now show the app's usual focus ring: `focus-visible:ring-[3px] focus-visible:ring-ring/40`. A mouse click shows no ring.
- **The Details tab in the Files e2e** (`tests/files/files.e2e.ts`). The test said it checked both tabs, but it switched to Versions before any check, so the Details tab's folder pick list had no layout or axe check. It now checks Details first, at 1440 and 375 wide: the folder list shows, the tab highlight is on Details, no sideways scroll, and axe passes in light and dark. Versions is checked after, as before.
- One line in `docs/progress.md`.

## How to test

- `pnpm exec e2e run tests/files/files.e2e.ts`
- In the Files sheet, tab to Make link and press Enter. Focus moves to the share panel and a ring shows around it.

## Checks run

- `tsc` clean in apps/web and tests.
- Biome on the edited files: clean.
- e2e not run locally. The Preview runs it.

## Follow-ups

- None.

## Spec questions

- None.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/593?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
