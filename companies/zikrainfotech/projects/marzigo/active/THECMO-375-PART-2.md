<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-375-PART-2",
  "title": "Website redirects, safety check and undo (THECMO-375 part 2)",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-375-redirects",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-375",
  "claimId": "d1588e4d-3d74-4452-8ed4-d7fed8a33814",
  "startedAt": "2026-12-29T17:04:36.9396935+05:00",
  "updatedAt": "2026-12-29T18:05:20.7567437+05:00",
  "completedAt": null,
  "fixCount": 3,
  "relatedTaskIds": [],
  "overlapDecision": "Second part of THECMO-375: part 1 merged as PR 904, this part adds redirects, the main page check and the undo",
  "changeRequest": {
    "provider": "github",
    "id": "907",
    "url": "https://github.com/marzigo/marzigo/pull/907",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "feat/thecmo-375-redirects",
    "title": "THECMO-375: Redirects on a website, checked before the yes",
    "updatedAt": "2026-12-29T12:42:10Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-375-PART-2: Website redirects, safety check and undo (THECMO-375 part 2)

## Summary
<!-- engineering-memory:summary:start -->
Owners can ask their AI to send an old website address to the right page (a 301 redirect), and Marzigo checks the redirect and the main pages on a preview before the owner says yes. Reported by: Sadia Saleh.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Sadia Saleh asked for four 301 redirects on a client website linked through GitHub. Marzigo refused every one, because the redirects file was locked with all other setup files. Two of the four already worked live, and nobody was told.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
One lock covered every setup file, whatever its risk, and no tool took a redirect as two addresses. The proof of a change looked only at the pages it named, so a change that can break other pages could not be checked.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1439: site.write takes redirects as two addresses and Marzigo writes the rule itself; the file stays locked. Every redirect must work on the preview, and the first 5 pages the home page links to must still open, or nobody's yes publishes it.
- Himesh, 2026-12-29: owners may change their own website, so the long-term answer is explain the risk, test, ask, and keep an undo. Only secrets stay locked.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Redirects on site.write, with checks against the live website before anything is written.
2. The main page check on the preview for a change that can break pages it never names.
3. Three review rounds (Claude Opus, high): 2 P1 and 6 P2, then 5 more, then 3 more about address spellings and needless refusals. All fixed in 592fcc10e, 2155b1f4e and fab5243df.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/core/src/site/redirects.ts (new), service.ts, blocks.ts; apps/app/src/tools/site.ts; the marzigo-website skill; the site.write contract.
- Websites on Vercel, patterns and websites with several redirects files are handed over to a person and show on the staff Feedback page.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- GitHub CI on fab5243df (runs 52522931815 and 52525673318): the check job (typecheck, lint, tests, build), Preview, MCP Inspector and e2e all passed.
- Three independent review rounds (Claude Opus, high) ended with no open finding that blocks. No tests ran on the laptop.
- Not checked: a real redirect on a real website. A person tries it on staging, and Sadia Saleh tries hers again after the release.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-29T17:04:36.9396935+05:00 — Task claimed.
- 2026-12-29T17:04:38.2454957+05:00 — Unplanned: not tied to a project goal
- 2026-12-29T17:04:51.3635567+05:00 — Task rebound: The claim used a planned path; the work is in this worktree
- 2026-12-29T17:44:05.9769126+05:00 — Draft pull request 907 open, review findings closed, waiting for CI on fab5243df. The undo and the switched-off owner approval are in draft pull request 910 on branch feat/thecmo-375-undo.
- 2026-12-29T18:05:20.7567437+05:00 — Pull request 907 is green and is being merged into main. It is on staging after that and is not released.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Part 2 of THECMO-375. Part 1 was marzigo/marzigo#904.

## What changed

- **Redirects.** A business can ask its AI to send an old website address to the right page. `site.write` takes `redirects` (an old address and the page it must open), and Marzigo writes the rule. The redirects file itself stays locked.
- **Checks before a draft.** Marzigo opens both addresses on the live website first. A redirect that works already is reported as good news. One that would hide a page, lead nowhere, take two hops or leave the website is refused with the next step.
- **One safety check before the yes.** Every redirect must work on the preview, and the first 5 pages the home page links to must still open there. When one fails, the draft cannot be published, whoever says yes.
- **After the publish**, Marzigo follows each old address on the live website before the AI says it is live.
- What Marzigo cannot write yet (a pattern, a website on Vercel, several redirects files) is handed over, and shows on the staff Feedback page as "Website redirects".

Decision D1439.

## How to test

1. On a test website linked through GitHub, ask the AI: "Send /old-team to our team page."
2. Read the draft: one change, "/old-team opens /team".
3. Open the old address on the preview link. It must open the team page.
4. Say yes. Open the old address on the live website.

Tests: `packages/core/test/site/redirects.test.ts`, `packages/core/test/site/blocks.test.ts`, `apps/app/test/github/site-tools.test.ts`.

## Follow-ups

- The next pull request adds the undo of a published change, and the owner's approval for package and build files (switched off).
- Patterns, taking a redirect out, and redirects kept in `astro.config`.

No screen changed. No price changed.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?claim=Prove+that+a+redirect+hiding+a+live+page+is+refused&expires=1801137929&installation_model_id=444514&pr_number=907&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F907&variant=claim&signature=5fa5dff6b173823cf43913f0cbeae92bc103fc86e69761da6dc7515f096b0a20"><picture><source media="(prefers-color-scheme: dark)" srcset="https://backend.blacksmith.sh/api/proof-footer-claim/WyJQcm92ZSB0aGF0IGEgcmVkaXJlY3QgaGlkaW5nIGEgbGl2ZSBwYWdlIGlzIHJlZnVzZWQiLCJoaWRpbmcgYSBsaXZlIHBhZ2UiXQ.5b478e4cb8900a721721cc332558c4c0/dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://backend.blacksmith.sh/api/proof-footer-claim/WyJQcm92ZSB0aGF0IGEgcmVkaXJlY3QgaGlkaW5nIGEgbGl2ZSBwYWdlIGlzIHJlZnVzZWQiLCJoaWRpbmcgYSBsaXZlIHBhZ2UiXQ.5b478e4cb8900a721721cc332558c4c0/light.svg"><img alt="Prove that a redirect hiding a live page is refused" src="https://backend.blacksmith.sh/api/proof-footer-claim/WyJQcm92ZSB0aGF0IGEgcmVkaXJlY3QgaGlkaW5nIGEgbGl2ZSBwYWdlIGlzIHJlZnVzZWQiLCJoaWRpbmcgYSBsaXZlIHBhZ2UiXQ.5b478e4cb8900a721721cc332558c4c0/dark.svg" width="349" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/907?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
