<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "CONNECT-AI-SIDEBAR",
  "title": "Connect your AI stays in the sidebar after setup",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/connect-your-ai-page",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/thecmo-329",
  "claimId": "a6a447ce-efc7-4043-9bf4-e95224d01073",
  "startedAt": "2026-12-24T15:50:19.0810308+05:00",
  "updatedAt": "2026-12-24T16:38:36.1768717+05:00",
  "completedAt": null,
  "fixCount": 7,
  "relatedTaskIds": [],
  "overlapDecision": "New page and sidebar row for after setup; the earlier setup and connect tasks are merged and none adds this page",
  "changeRequest": {
    "provider": "github",
    "id": "864",
    "url": "https://github.com/marzigo/marzigo/pull/864",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "feat/connect-your-ai-page",
    "title": "Show Connect your AI in the sidebar after setup",
    "updatedAt": "2026-12-24T11:26:41Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# CONNECT-AI-SIDEBAR: Connect your AI stays in the sidebar after setup

## Summary
<!-- engineering-memory:summary:start -->
After setup is done, owners always see Connect your AI in the sidebar, with their Marzigo link to copy, their connected AI apps and the steps to add another.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Once setup was done, the sidebar dropped Getting started and with it the Marzigo link. The only way back was a card on Settings, Your profile, so people asked how to get the link again.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
D1210 hides Getting started from the sidebar, the command menu and the home address when both setup steps are done, and nothing took its place.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1391: Connect your AI is a page at /app/connect that takes the place of Getting started in the sidebar and command menu once setup is done
- One rule, listedPages in nav.ts, picks which of the two rows shows; the page on screen keeps its row
- Each page decides once per visit where to send a person, so a landed audit or a last disconnect never moves them
- A connected app keeps its card open for the step that lets it use Marzigo by itself; the mock-up closed it
- The decision number is D1395, not D1391: PR 863 took D1391 to D1394 first
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. New page: link with copy, connected AI apps with Disconnect, set up another AI
2. Old addresses with client= or setup=ai open the page once setup is done and the setup step before that
3. Removed the repeated Your AI apps card from Settings, Your profile
4. Texts that named Getting started as the place for the link now name Connect your AI, the installed skill file included
5. After review: the asked app survives the redirect, because the address is cleared only once the router has arrived (useDropSearch)
6. After review: the page code loads with its route, a failed checklist read settles the decision, and the phone row keeps Disconnect in place when an app is connected twice
7. The Automations unit test now expects the empty page to link to Connect your AI
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/web: connect-ai page, getting-started, settings, nav, router, sidebar, command menu
- packages/core/src/skills/launcher.ts
- tests: home, shell, account, contacts e2e; unit tests for the page, nav and getting-started
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Typecheck passed for apps/web, packages/core and tests
- Biome passed on the changed files with only warnings that were there before
- Unit and e2e tests not run locally by the owner rule; CI runs them
- One independent read-only review by a Claude Opus reviewer: five findings, all fixed; typecheck and lint pass after the fixes
- First CI run failed on one out-of-date Automations test only; fixed in cd587b09b
- First full e2e run: 160 passed, 15 skipped, 1 failed. The audit step axe scan met the copy toast while it faded; the toast code is not changed here, and the test now waits for the fade to end
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-24T15:50:19.0810308+05:00 — Task claimed.
- 2026-12-24T15:50:20.4402999+05:00 — Serves goal G3: Improve the first business setup flow
- 2026-12-24T15:50:36.5945287+05:00 — Task rebound: Desktop session works in its own worktree; the planned path was never created
- 2026-12-24T16:06:46.4079969+05:00 — Draft PR 864 opened; waiting for its check job, then the owner decides when to mark it ready
- 2026-12-24T16:18:49.7434307+05:00 — The owner asked to mark PR 864 ready and merge it once every check is green; the after screenshot for the weekly demo is still to come
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Once setup is done, the sidebar drops Getting started, and the Marzigo link goes with it. The only way back was a card on Settings, Your profile, so people had to ask how to get the link again. Now "Connect your AI" takes that place in the sidebar and stays there.

Approved mock-up: https://claude.ai/artifact/AqawBXS79EV3cbxknRBiiz (private to the author)

## What changed

- **New page at `/app/connect`:** the Marzigo link with "Copy link", the connected AI apps with Disconnect, and "Set up another AI" with the same steps Getting started shows.
- **Sidebar and command menu:** Getting started shows until setup is done, Connect your AI from then on. One rule (`listedPages` in `nav.ts`) decides for both.
- **Old links keep working:** `/app/?client=...` and `/app/?setup=ai` open the new page once setup is done. Before that, `/app/connect` opens the AI step of Getting started, as it does today.
- **Settings, Your profile:** the "Your AI apps" card is gone. The new page shows the same list and can also disconnect.
- **Texts:** the consent screen, one error and the installed skill file now name Connect your AI.

One difference from the mock-up: when an app connects, its card stays open for the step that lets it use Marzigo by itself. The mock-up closed the card, which would have hidden that step from everyone who adds a second AI.

## How to test

On the Preview, with a business whose AI is connected and whose audit is saved:

1. The sidebar shows Connect your AI. Open it and copy the link.
2. Pick ChatGPT under "Set up another AI" and check its steps, then "Change app".
3. Open `/app/?client=codex`. It lands on the page with Codex picked.
4. Check 375 px, light and dark.

With a new business, `/app/connect` still opens Getting started.

## Checks

Typecheck and lint pass on the changed files. Unit and e2e tests were not run locally: this pull request's checks run them. `tests/home` walks the finished setup into the new page, with axe in both themes at 375 px.

No price change, no migration.

## Decision

- **D1395:** Connect your AI takes Getting started's place in the sidebar once setup is done. This changes D1210 (the sidebar and the Settings card) and D809 (`/app/connect`).

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1800702388&installation_model_id=444514&pr_number=864&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F864&variant=prove_it_works&signature=f9e46d7131fe4a7a9767b3f14c9df452c85d51803f4ebfff88a8977ce53322fe"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/864?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
