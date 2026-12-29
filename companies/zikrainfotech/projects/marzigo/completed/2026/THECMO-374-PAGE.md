<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-374-PAGE",
  "title": "Automations page: spacing, layout fixes, preview, empty state and problem list",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-374-automations-page",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-374-page",
  "claimId": "82be6b33-2d37-492a-b01b-f9c3d3c33969",
  "startedAt": "2026-12-29T17:01:55.5010042+05:00",
  "updatedAt": "2026-12-29T12:45:40Z",
  "completedAt": "2026-12-29T12:45:40Z",
  "fixCount": 8,
  "relatedTaskIds": [],
  "overlapDecision": "New layout of the Automations page in apps/web only. PR 899 (ad rules on the page) is merged and is the base; PRs 902 and 906 change ad alerts in packages/core and apps/app, not this page.",
  "changeRequest": {
    "provider": "github",
    "id": "908",
    "url": "https://github.com/marzigo/marzigo/pull/908",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/thecmo-374-automations-page",
    "title": "THECMO-374: Show problems, previews and ideas on the Automations page",
    "updatedAt": "2026-12-29T12:45:43Z",
    "mergedAt": "2026-12-29T12:45:40Z",
    "closedAt": "2026-12-29T12:45:40Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-374-PAGE: Automations page: spacing, layout fixes, preview, empty state and problem list

## Summary
<!-- engineering-memory:summary:start -->
The Automations page now shows what went wrong first with a fix to copy, previews a scheduled post as it will look, and offers ideas when it is empty.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Reported by Himesh (2026-12-29): the page had uneven spacing and layout bugs, a bar that only counted problems, and almost nothing on it for a business with little set up.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1438: the page keeps its look and stays view only; problems come first, each with a line to copy.
- D1438: a wide page previews the picked Coming up row; with 880 px of page width or less a row opens in place (revises D848 for wide pages).
- D1438: an empty part offers lines to copy and marked examples (revises D825 and is a second exception to D811).
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. A sent post lists only the networks it reached.
2. The loading view hides its side panel on a narrow page and shows its tile icons.
3. The help article about failed posts names the new card.
4. Review: the preview falls back to the next item when a refetch takes the picked one off the list.
5. Review: a post sent to two accounts on one network says Meant for, because a miss is kept per network.
6. Review: the copied fix asks for the reason first, since Marzigo refuses a retry when the post must change.
7. Review: the banner leaves out paused items, the long text button stays in place, and a screen reader hears one short line per pick.
8. CI: the text now keeps a space between "in" and the AI app name, so copied text no longer reads "inClaude".
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/web/src/pages/automations.tsx, automations.module.css and automations.test.tsx
- apps/web/src/lib/automations.ts (one text)
- tests/automations and tests/settings (watch-emails, ad-lead-alerts, review-alerts)
- apps/www/src/data/articles/help/post-did-not-go-out.ts
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Pictures of five states at 1440 light and dark, 1024, 390 and 320 match the approved design; axe found no issues and there is no sideways scroll.
- The copied lines were not tried in an AI app yet.
- One independent Sonnet review: 1 P1, 1 P2 and 4 P3 findings, all fixed; unit tests cover the P1, the P2, the paused banner items and the copied lines.
- CI on 6c7b17c64: typecheck, lint, build, unit tests, Preview, MCP Inspector and e2e all green (166 e2e tests passed, 5 skipped; areas automations, landing, settings, smoke).
- Not run anywhere: the local-only e2e test of a real paused watch, and the copied lines in a real AI app.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-29T17:01:55.5010042+05:00 — Task claimed.
- 2026-12-29T17:01:56.6546504+05:00 — Unplanned: not tied to a project goal
- 2026-12-29T17:45:31.1428539+05:00 — PR 908 fully green; merging with a merge commit on the owner's request. Owed: one after screenshot, and one real ad rule seen on staging.
- 2026-12-29T12:45:40Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

The Automations page keeps its look and stays view only. What it shows, and in what order, is better.

- **Problems come first.** A card at the top names each problem: a post that missed a network, or a check Marzigo paused. Each one has "Copy the fix", a line to paste into the AI. Before, a bar only counted the problems.
- **Coming up has a preview.** On a wide page, the picked row shows beside the list as it will look when it goes out. With less room, a row still opens in place.
- **An empty part offers something.** Coming up and Always on now show lines to copy, with previews marked "Example". Before, a new business saw one empty card.
- **Layout fixes.** Tiles line up in one grid, "Show N more" sits beside its title, and the layout follows the page's own width, so the sidebar no longer squeezes it.
- **A sent post is honest about where it went.** Its details list only the networks it reached.

No route, data, tool or price changed. The help article about failed posts now describes the new card.

Decision: D1438. It revises D811, D825 and D848 for this page only.

## How to test

1. Open Automations for a business with scheduled posts at 1440 px. Pick another row: the panel shows that item.
2. Do the same at 375 px. The row opens in place.
3. Open it for a new business. Both parts show lines to copy, and "Connect your AI" is at the top.
4. Open it for a business with a paused check. The card at the top says why, and "Copy the fix" copies the line.
5. Automated: `apps/web/src/pages/automations.test.tsx`, `tests/automations/` and `tests/settings/`.

**Not proven yet:** the copied lines were written from what the tools can do. Nobody has pasted them into an AI app yet.

## Screenshots

The e2e run saves them: `automations-1440-*`, `automations-375-*`, `automations-empty-375-*`, `automations-empty-1440-*` and `automations-needs-look-375-*`, each in light and dark.

## Follow-ups

None.

## Spec questions

None.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/908?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
