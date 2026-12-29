<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-376",
  "title": "Memory page: easier to read, all sections in one filter row",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-376-memory-page",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-376",
  "claimId": "df595ea3-3b0e-4f2f-bf5a-740f068d7112",
  "startedAt": "2026-12-29T16:20:46.4247499+05:00",
  "updatedAt": "2026-12-29T12:18:40Z",
  "completedAt": "2026-12-29T12:18:40Z",
  "fixCount": 5,
  "relatedTaskIds": [],
  "overlapDecision": "Only this task changes the Memory page layout and wording. The matches are finished tasks or work on ads and other pages.",
  "changeRequest": {
    "provider": "github",
    "id": "905",
    "url": "https://github.com/marzigo/marzigo/pull/905",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/thecmo-376-memory-page",
    "title": "THECMO-376: The Memory page shows every note in one clear list",
    "updatedAt": "2026-12-29T12:18:42Z",
    "mergedAt": "2026-12-29T12:18:40Z",
    "closedAt": "2026-12-29T12:18:40Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-376: Memory page: easier to read, all sections in one filter row

## Summary
<!-- engineering-memory:summary:start -->
The Memory page now shows every note, the summary the AI reads first, the last nightly review and its suggestions in one card with one row of filters, in plain words instead of codes.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The Memory page was hard to read: the review parts sat in sections above the notes and outside the filters, they showed note ids in place of the notes, long source links broke the layout, and the banner window squeezed on narrow screens. Reported by: Himesh.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The review view sent only note ids, and the page grew by adding one section per feature, so nothing tied the parts together or showed the words behind an id.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1436: one card, one row of filters with counts, note cards for everything, readable dates and links on the page only, the banner window opens the last review, page stays read only.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Summary, Last review and Suggestions are filters in the same card as the notes, and show the notes they name in full.
2. Counts for each kind, a search or date result line with Show all notes, and search by month name.
3. Dates, Library codes, shared page addresses and call addresses read as short dates and named links.
4. A review the balance could not pay for shows above the card with Add credits.
5. Review fixes: links inside a sentence are underlined, See the note waits for a read in flight and stops when the person picks something else, Read all always shows more, an undone first summary says so.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/web/src/pages/memory.tsx and memory.module.css, apps/web/src/lib/memory.ts and memory-words.ts
- packages/core/src/context/service.ts, dream.ts, dream-charge.ts; apps/app/src/library/memory-routes.ts
- tests/memory/*.e2e.ts, docs/runbooks/production.md
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- One independent read-only review of the full diff: 1 failing browser test, link underlines for contrast, 2 See the note timing cases, a cut that hid nothing, 1 wrong sentence. All five fixed before the merge.
- GitHub CI on 5ed470e49: typecheck, lint, unit tests and build, Preview, MCP Inspector and e2e all passed. All 12 Memory browser tests passed on the Preview, at 1440 and 375 px, light and dark, with axe.
- Not checked: nobody has looked at the built page by eye on staging or production yet.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-29T16:20:46.4247499+05:00 — Task claimed.
- 2026-12-29T16:20:47.5830810+05:00 — Unplanned: not tied to a project goal
- 2026-12-29T16:41:08.3377002+05:00 — Design approved by Himesh on 2026-12-29 (private artifact, version 4). Built, committed, and draft PR 905 opened; one independent review and CI are running.
- 2026-12-29T16:41:21.7329858+05:00 — Before screenshot: /home/hems/Pictures/demo-shots/week-of-2026-12-28/THECMO-376-before.png
- 2026-12-29T17:18:27.2456508+05:00 — All checks green on PR 905. Himesh asked for the merge once green (2026-12-29). Merging with a merge commit. Not released. Owed: one after screenshot of the Memory page.
- 2026-12-29T12:18:40Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

The Memory page now shows everything it has in one card, with one row of filters.

- **Filters:** All, then Preferences, Decisions, Corrections, Facts and Lessons, each with its count. After them come Summary, Last review and Suggestions from the nightly review. These three were sections above the notes, outside the filters.
- **Full words in place of codes.** The summary, the last review and the suggestions show the notes they talk about. Before, they showed note ids.
- **One line under the title** says when the AI reads what is on show, or how many notes match a search or a date range.
- **Easier reading.** A date such as 2026-12-22 reads "Dec 22". A Library code, a shared page address or a call address is a link with a name. The stored note, and what the AI reads, do not change.
- **The banner** says how many notes there are. Its window shows the last review and opens it.
- **A review the balance could not pay for** shows above the card with "Add credits".
- **Layout fixes:** each row in the banner window stays on one line, long source links wrap inside their card, and the filters fit at 375 px.

The page stays read only (D151). No migration and no price change. The price line keeps the typical price of a review and drops the price per $0.0001 of model cost. Decision: D1436.

Server side, `GET /api/memory` sends the total and the count for each kind with the first page. `GET /api/memory/overnight` sends the notes the review names. The page's search also finds a date by its month, because the page shows month names.

## How to test

CI runs the new tests. The main ones:

- `apps/web/src/lib/memory-words.test.ts`: dates, named links, sources and marked words, and what must never become a link.
- `apps/web/src/pages/memory.test.tsx`: the banner, the counts, the low balance notice and a note in plain words.
- `packages/core/test/memory-list.test.ts` and `memory-dream.test.ts`: the counts, the month search and the notes the review names.
- `tests/memory/memory.e2e.ts` and `overnight.e2e.ts`: each filter, "See the note", and each view at 1440 and 375 px, light and dark, with axe.

By hand on the Preview: open Memory, choose each filter, search a word, choose "Last 7 days", then open the last review from the banner.

## Screenshots

The e2e run saves each view at 1440 and 375 px, in light and dark, with the fictional businesses.

## Follow-ups

None.

## Spec questions

None.

<!-- engineering-memory:change-description:end -->
