<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-375",
  "title": "Let Marzigo add page redirects (301) to a website",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-375-site-redirects",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-375",
  "claimId": "873dd6cf-6197-4cc1-9a47-74531e2a1fe5",
  "startedAt": "2026-12-29T15:27:52.2553960+05:00",
  "updatedAt": "2026-12-29T16:57:01.6452542+05:00",
  "completedAt": null,
  "fixCount": 6,
  "relatedTaskIds": [],
  "overlapDecision": "Different work: the only records that mention _redirects (MARZIGO-APP-SHELL-ROUTING, MARZIGO-PERF-EDGE-PAGE, THECMO-190) are about Marzigo own site routing. This task lets site.write add redirects to a customer website.",
  "changeRequest": {
    "provider": "github",
    "id": "904",
    "url": "https://github.com/marzigo/marzigo/pull/904",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "feat/thecmo-375-site-redirects",
    "title": "THECMO-375: Website refusals give a next step, and the team sees blocked work",
    "updatedAt": "2026-12-29T11:54:12Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-375: Let Marzigo add page redirects (301) to a website

## Summary
<!-- engineering-memory:summary:start -->
Part 1: when Marzigo cannot make a website change, the AI now finishes the rest and hands over the exact change, and the team sees what was blocked on the staff Feedback page. Part 2 (redirects, a safety check, an undo) follows in its own pull requests and its own record.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
People use Marzigo to develop websites, but the website tools were made for changing words and pictures. Production usage log, all businesses, 30 days to 2026-12-29: website work was blocked 89 times (repeats within 2 hours count once), 40 of them with nothing published in the next 24 hours, and at most 19 were reported to us. First example, reported by Sadia Saleh in Google Chat on 2026-12-29 for sustainmd.net: the redirect for /5-silent-signs-of- was refused twice (10:08 and 10:16 UTC).
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Missing feature, not a crash. PROTECTED in packages/core/src/site/text.ts puts redirects, packages, build settings and secrets behind one lock. 13 of the 55 SiteProblem refusals in packages/core/src/site/service.ts give no next step. github.run also refuses writes on a business website (D1067). The usage log keeps the refusal but not what the person wanted.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Proposed, not approved yet: take old and new address pairs and let Marzigo write the line; keep the file locked for every other edit.
- Proposed, not approved yet: prove a redirect by opening the old address on the preview, because a redirect shows nothing on a page.
- Proposed, not approved yet: first version covers _redirects files (Cloudflare, Netlify); Vercel and Astro settings later.
- 2026-12-29, Himesh: a redirect-only fix is too narrow; the ticket covers all website work that gets blocked, and redirects are the first example. This replaces the three proposals above as the main plan.
- Proposed in the ticket, build not started: every refusal gives a next step, Marzigo reports blocks itself, four risk levels (normal, careful, risky, never) replace the single lock, and one safety check plus undo covers any change.
- Two parts in separate pull requests: no dead ends and self-reporting first, then risk levels with the safety check.
- Open: may an owner approve package and build changes, and does the person who added the lock (D774 to D779) agree to replace it.
- 2026-12-29, Himesh: a block saves fixed labels only (kind of work and reason), never customer words.
- 2026-12-29, Himesh: blocks show on the staff Feedback page now; the daily failure message (PR 870, Maryam) can add them after it merges.
- 2026-12-29, Himesh: part 2 builds the owner approval for package and build changes but keeps it switched off until the safety check and undo work.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Every website refusal needs a next step: the code does not compile without one (D1435).
2. Blocked work is kept as one row per business, kind, reason and day, with fixed labels only, under Blocked work on the staff Feedback page.
3. A failed or thrown away draft no longer tells the AI to keep waiting.
4. Blog page files with dots in the name, such as [...slug].astro, are no longer refused as locked.
5. Review fixes: a lone slash as a path is refused, a folder path asks for the file, an API key name is never stored, and a draft with no preview or picture is reported even when the AI never asks to publish.
6. The first CI run failed at typecheck in blocks.test.ts (previewNeedsOwner returns a boolean); fixed in 6efcb229e.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/core/src/site (service, blocks, text), packages/core/src/support (blocked, report), packages/core/src/tools/call.ts, apps/app/src/tools/site.ts, apps/web/src/pages/console/feedback.tsx
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Production usage log: two site.write refusals on 2026-12-29 belong to the business whose site is sustainmd.net.
- Live site, 2026-12-29: redirects 2 and 3 answer 301 to the right page; /5-silent-signs-of- answers 404 with and without the slash; its target page answers 200.
- The same rule is in v0.2.108 (production) and on main.
- Counted the refusals with the TypeScript parser on origin/main: 55 SiteProblem calls, 13 without a next step.
- One independent read-only review (Claude Opus): no P1, four P2 and four P3 fixed, one older P3 listed as a follow-up. No tests ran on the laptop; GitHub CI runs them.
- Pull request 904 on 6efcb229e: check job, Preview, MCP Inspector and e2e (101 passed, 56 skipped) all green.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-29T15:27:52.2553960+05:00 — Task claimed.
- 2026-12-29T15:27:54.6141888+05:00 — Unplanned: not tied to a project goal
- 2026-12-29T15:28:17.5931371+05:00 — Reported by: Sadia Saleh (Google Chat, 2026-12-29), for the weekly demo. Business: SustainMD.
- 2026-12-29T15:28:19.0024198+05:00 — Ticket THECMO-375 created in Project OS, assigned to Himesh, medium priority. No code yet.
- 2026-12-29T16:05:18.5834100+05:00 — Ticket THECMO-375 rewritten in Project OS as the wider plan. No code yet.
- 2026-12-29T16:12:32.7126950+05:00 — Part 1 started on feat/thecmo-375-site-redirects from origin/main e4069b803. Himesh said yes to one push and a draft pull request when it is ready; no merge.
- 2026-12-29T16:30:00.6694760+05:00 — Draft pull request 904 opened for part 1. Not ready, not merged. After screenshot of the Feedback page is owed.
- 2026-12-29T16:56:58.9829572+05:00 — Himesh said on 2026-12-29 to work through all parts, review the pull requests and merge each one when it is ready and fixed. Pull request 904 marked ready, all checks green, merging with a merge commit.
- 2026-12-29T16:57:00.4581765+05:00 — Part 2 is split in two pull requests: redirects with the safety check (branch feat/thecmo-375-redirects), then the undo with the switched-off owner approval for risky files.
- 2026-12-29T16:57:01.6452542+05:00 — Owed: one after screenshot of the staff Feedback page with Blocked work picked.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

A business owner asked for page redirects. Marzigo refused with "Change the words on the pages instead", and nobody on the team knew. This is part 1 of the fix, for every kind of website change.

- **No dead ends.** Every website refusal now carries a next step, and one without it does not compile. For a file Marzigo does not change, the AI drafts the rest of the job, writes the exact change for the user's web person and saves it in the Library. For a secret setting it names the setting only, never its value.
- **Better steps for drafts.** A failed or thrown away draft no longer tells the AI to keep waiting for it.
- **The team hears of it.** When a rule stops website work, the staff Feedback page keeps one row: the kind of work and the reason, from fixed lists. No path, address or customer words. One row per business, kind, reason and day. No Project OS ticket, and it does not count as a bug. A draft with no preview or no picture is listed too, even when the AI never asks to publish it.
- **Blog pages with dots in the name can be edited.** `src/pages/blog/[...slug].astro` was refused as a locked path. Only a `..` part or a slash at the start is refused now.

The list of locked files did not change. No migration. No price change.

## How to test

CI runs the new tests. The main ones:

- `packages/core/test/site/blocks.test.ts`: which refusals become a row, the labels, and the next step for each draft state.
- `packages/core/test/support.test.ts`: one row a day even when several calls come at once, labels only, and the same reply with or without the hook.
- `apps/app/test/github/site-tools.test.ts`: a redirect edit gets the hand over and leaves one row with no customer words.
- `apps/app/test/admin/feedback.test.ts` and `tests/admin/feedback.e2e.ts`: the "Blocked work" choice in "Sent by".

On the Preview: open the staff console, Feedback, Filters, and pick "Blocked work" under "Sent by".

## Screenshots

To add from the Preview: the Feedback page with "Blocked work" picked.

## Follow-ups

- A live branch that needs a review on GitHub can answer 405 to every publish. The AI is then told to make the change again, which fails the same way. Older than this pull request, and not seen live yet.
- Part 2 of THECMO-375: risk levels, one safety check, an undo, and redirects as the first case.
- Ads, posts and email can add their own labels to the same list.
- The daily failure message can list blocked work after it merges.

## Spec questions

None.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1801135762&installation_model_id=444514&pr_number=904&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F904&variant=prove_it_works&signature=e67ce2112a392d7088a4645a3d6a04aaef5af4d4d9d9db99f703cd55ad162879"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/904?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
