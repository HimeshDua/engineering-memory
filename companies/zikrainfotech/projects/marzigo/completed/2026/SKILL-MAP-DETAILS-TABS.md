<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "SKILL-MAP-DETAILS-TABS",
  "title": "Skill map details: overview and skill file tabs",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "web/skill-map-details-tabs",
  "worktree": "/home/hems/projects/marzigo/.worktrees/skill-map-details-tabs",
  "claimId": "73cc09f0-c58c-4565-b11b-591a8db2d894",
  "startedAt": "2026-12-07T18:06:27.7228664+05:00",
  "updatedAt": "2026-12-28T23:19:37.4420449+05:00",
  "completedAt": "2026-12-07T18:52:45.0003333+05:00",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Stacked on PR 630 (THECMO-200) at user request; only splits the details sheet into tabs, 630 stays untouched",
  "changeRequest": {
    "provider": "github",
    "id": "637",
    "url": "https://github.com/marzigo/marzigo/pull/637",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "web/skill-map-details-tabs",
    "title": "THECMO-200 follow-up: Overview and Skill file tabs in the skill details sheet",
    "updatedAt": "2026-12-07T13:55:13Z",
    "mergedAt": "2026-12-07T13:55:08Z",
    "closedAt": "2026-12-07T13:55:08Z"
  }
}
engineering-memory:metadata:end -->

# SKILL-MAP-DETAILS-TABS: Skill map details: overview and skill file tabs

## Summary
<!-- engineering-memory:summary:start -->
The skill map details sheet has Overview and Skill file tabs; the skill file loads only when opened and shows clean fields plus rendered markdown.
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
- biome and web tsc clean,vitest skill-map: 12 passed,Codex gpt-6.1-sol medium review: no findings,not checked in a browser; e2e not run locally
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-07T18:06:27.7228664+05:00 — Task claimed.
- 2026-12-07T18:11:57.3549865+05:00 — Committed de61d02b7 on web/skill-map-details-tabs, stacked on PR 630; not pushed, no PR
- 2026-12-07T18:27:18.0796425+05:00 — Merged PR 630 branch (main catch-up) into tabs branch, resolved docs/progress.md append conflict, pushed e143d0e5b; tsc and skill-map vitest 12 passed after merge
- 2026-12-07T18:28:31.0371769+05:00 — PR 630 merged; PR 637 retargeted to main, mergeable, only its own 5 files
- 2026-12-07T18:50:53.2950231+05:00 — PR 637 marked ready; watcher merges it with a merge commit when CI is green
- 2026-12-07T18:52:45.0003333+05:00 — Task closed as completed: Tabs done and reviewed; PR 637 open, merges when CI is green
- 2026-12-28T23:19:37.4420449+05:00 — Change request state refreshed: draft to merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Stacked on #630. Merge #630 first, then this one. GitHub retargets this PR to `main` when #630 merges.

## What changed for users
- The skill details sheet has two tabs under the header: **Overview** and **Skill file**. The header stays in place and each tab scrolls on its own.
- The skill file (SKILL.md) loads only when the Skill file tab opens. Before, every sheet open fetched it.
- The Skill file tab no longer shows the raw frontmatter. It shows Version, License, Type and a "Based on" source link, then the skill text as rendered markdown. Fields the Overview already shows (description, phrases, tools, cost) are not repeated.
- A failed load shows a "Try again" button in place of "close and open the details".
- Removed the "Click one to run it in the request panel." line under the test requests.

## How to test
1. `pnpm db:migrate:local`, `pnpm skills:publish -- local`, `pnpm dev`, then sign in as a team member.
2. Open `/app/skill-map`, open any skill. The Overview tab is selected.
3. Open the Skill file tab: the fields box and the rendered markdown show, with no `name:` block at the top.

## Checks run
- Biome and the web typecheck: clean.
- `vitest` for `apps/web/src/pages/skill-map`: 12 passed (new `splitSkillFile` tests for frontmatter, quotes, nested metadata, no frontmatter).
- One read-only review from another model: no findings.
- Not run locally: full `pnpm check`, e2e. `tests/skill-map/skill-map.e2e.ts` now opens the Skill file tab.

## Screenshots
To add.

## Notes
- No release note: the skill map is an internal team page.
- No decision logged: this follows the existing sheet and tab components.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1799241500&installation_model_id=444514&pr_number=637&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F637&variant=prove_it_works&signature=07197745da1233a83cc6c8e79a12cf414cd9b2f7d7c479b1f4ecdb2b1763fbfd"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/637?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
