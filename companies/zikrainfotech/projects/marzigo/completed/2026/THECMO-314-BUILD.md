<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-314-BUILD",
  "title": "Build answer pages on customers' websites for visiting AI agents",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-314-answer-pages",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/thecmo-314",
  "claimId": "7699d47d-8c22-473f-8b72-27872bbd731a",
  "startedAt": "2026-12-24T17:21:17.4988641+05:00",
  "updatedAt": "2026-12-24T13:15:28Z",
  "completedAt": "2026-12-24T13:15:28Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Same ticket as THECMO-314, whose record closed with PR 855 and stays bound to this worktree; this record is the build PR on a new branch",
  "changeRequest": {
    "provider": "github",
    "id": "871",
    "url": "https://github.com/marzigo/marzigo/pull/871",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/thecmo-314-answer-pages",
    "title": "THECMO-314: Answer pages on customers' websites for AI agents and buyers",
    "updatedAt": "2026-12-24T13:15:30Z",
    "mergedAt": "2026-12-24T13:15:28Z",
    "closedAt": "2026-12-24T13:15:28Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-314-BUILD: Build answer pages on customers' websites for visiting AI agents

## Summary
<!-- engineering-memory:summary:start -->
Customers can ask for answer pages: short pages on their own website that answer real buyer questions, so visiting AI apps and people find the right facts.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
ChatGPT opened a live question address 0 of 4 times but opened and quoted ready-made pages 2 of 2 times. Marzigo had no skill for a set of answer pages, and could not prove several new pages in one website draft.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1402: ready-made answer pages on the customer website, live question address later; approved by Himesh 2026-12-24
- D1403: each new page is proven by its own unique line; site-wide business data on a new page is compared with the live home page unless the draft writes structured data
- Shopify, WordPress and other builders get paste-ready text in this version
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
- PR 871 at 36a3dc92c: check job, Preview, MCP Inspector and e2e (8 tests) all passed on 2026-12-24
- Local: typecheck of packages/core, Biome, docs check and the offline skill evals (1156 of 1156 cases, routing 513 of 513)
- Not run: a real customer website
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-24T17:21:17.4988641+05:00 — Task claimed.
- 2026-12-24T17:21:18.6322261+05:00 — Unplanned: not tied to a project goal
- 2026-12-24T17:21:29.5410609+05:00 — Task rebound: Work happens in the session worktree on feat/thecmo-314-answer-pages; the planned path was never created
- 2026-12-24T18:08:25.9383346+05:00 — PR 871 is green and ready for review; Himesh merges. It will be in the release after v0.2.105. After a release, a person runs it on a real website linked through GitHub.
- 2026-12-24T13:15:28Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

A business owner can ask their AI for "answer pages". Marzigo finds what buyers ask, writes one short page per question from facts the owner confirmed, and puts the pages and one footer link on the owner's own website after a yes. Customers and visiting AI apps read the same pages.

**New skill, `marzigo-answer-pages`**
- Finds the questions, asks once for missing facts, and writes no page without a confirmed answer.
- Publishes through the website drafts we already have: first a list page, five answers and the footer link, then the rest.
- On Shopify, WordPress and other builders the owner gets the finished text to paste.
- Never promises that an AI app will name or recommend the business.

**Website drafts now handle several new pages at once** (`packages/core/src/site/`)
- Each new page is checked by a line no other page in the draft has. Before, pages with the same closing line could not be proven, and the owner got pictures of pages that do not exist yet.
- Next.js and SvelteKit `(group)` folders are left out of a page's address.
- Markdown marks, page metadata and curly quotes no longer break the check.
- Business details the site already has on its home page no longer count as new on a new page. A draft that writes structured data itself gets no such help.
- The approval shows a new page's heading, where it could show a line of code such as `---`.

The rule that a value two edits share proves nothing (D1068) is unchanged. Decisions: D1402, D1403.

## How to test

- `packages/core/test/site/site.test.ts`, block "answer pages": a list page, five answers and a footer link through preview, one yes and the live check, then a second draft. Also Markdown, Next.js, business details, and pages that must still go to the owner.
- `node skills/build/eval.ts --offline`: 1156 of 1156 cases pass, routing 513 of 513.
- Typecheck of `packages/core`, Biome and `docs:check` pass on my machine. I did not run Vitest locally; this pull request's checks do.

## Screenshots

None: no screen changed. The work happens in the owner's AI chat.

## Follow-ups

- Try it on a real website linked through GitHub after a release. It has not run on one yet.
- New pages on Shopify and WordPress from a tool with a full preview and an undo.
- Pages in a monorepo (`apps/web/src/pages`).
- A Next.js footer that only the root layout uses still needs the owner's look at pictures.

## Spec questions

None.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1800707990&installation_model_id=444514&pr_number=871&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F871&variant=show_it_working&signature=2d3f73ba8cfd1c8a5dc3d8f99430cdb5e7ab3c3dd68d64b346b35333eda69fb9"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/871?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
