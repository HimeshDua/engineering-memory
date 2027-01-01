<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-379-HOST-PAGES",
  "title": "Vercel and Netlify pages show what they do",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-379-host-pages",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-379-host-pages",
  "claimId": "0541ef94-41bc-44ab-bfb7-0a91e111c065",
  "startedAt": "2027-01-01T16:05:08.8716423+05:00",
  "updatedAt": "2027-01-01T11:08:29Z",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Fixes only the two app pages in Connections: empty actions list and wrong example drawing. PRs 957 and 958 only set ids.",
  "changeRequest": {
    "provider": "github",
    "id": "960",
    "url": "https://github.com/marzigo/marzigo/pull/960",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "fix/thecmo-379-host-pages",
    "title": "THECMO-379: Vercel and Netlify pages say what they do",
    "updatedAt": "2027-01-01T11:08:29Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-379-HOST-PAGES: Vercel and Netlify pages show what they do

## Summary
<!-- engineering-memory:summary:start -->
The Vercel and Netlify pages in Connections now say what each account does, where they said the AI had no actions, and their example shows a private website draft.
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
- None performed yet.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2027-01-01T16:05:08.8716423+05:00 — Task claimed.
- 2027-01-01T16:05:10.1068050+05:00 — Unplanned: not tied to a project goal
- 2027-01-01T16:08:33.5994790+05:00 — Himesh reported the empty Vercel page while testing staging on 2027-01-01; Vercel connects there,Cause: the two accounts have no tools of their own and the unit test skipped them,Draft PR 960 opened; one independent review with no findings; no local tests, CI runs them,Owed: look at the full pages on the Preview, and an after screenshot
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

The Vercel and Netlify pages in Connections said "Your AI has no actions here yet" and showed a bakery post as their example. Both accounts work behind the scenes: they let the website tools check a private draft. Each page now lists that:

| Vercel | Netlify |
|---|---|
| Check a website draft when its Vercel preview is private | Check a website draft when its Netlify preview is private |
| See a picture of the private draft before it goes live | Check that your new wording is on the private draft |
| Publish the checked draft once you say yes | Publish the checked draft once you say yes |

Netlify has no picture line, because a private Netlify preview can't be pictured. The example is now a private website draft that waits for a yes.

The Catalog still shows the website tools on GitHub only. The unit test that let Vercel, Netlify and Cloudflare list nothing has no exceptions now.

## How to test

Open `/app/connections/app/vercel` and `/app/connections/app/netlify`. New browser tests open both at 1440 and 375 wide, in light and dark, and save screenshots.

No tests were run locally; CI runs them. The new drawing was looked at on its own in light, dark and phone width. The full pages were not opened yet. One independent review of the code found nothing to fix.

## Before a release

The Vercel page lists these lines also where Vercel can't be connected yet. Production gets its Vercel settings in pull request 958, so release the two together.

## Follow-ups

None.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1801393708&installation_model_id=444514&pr_number=960&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F960&variant=prove_it_works&signature=793f54b5dfb34bbbf517815d17d74ae10da25a1cdbd85803a451261fb4d9a2d1"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/960?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
