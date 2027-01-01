<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-383-SERVER",
  "title": "Draw the 94 days ago template on the Cloudflare render server (staging)",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-383-template-server",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-383-server",
  "claimId": "1af15fb7-2caf-4d14-baa0-c052ef1409a8",
  "startedAt": "2027-01-01T22:02:00.3496181+05:00",
  "updatedAt": "2027-01-01T22:31:05.0087105+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Part 2 of the THECMO-383 plan: the merged engine (PR 946) gets a server job beside video.join; no open work touches apps/render",
  "changeRequest": {
    "provider": "github",
    "id": "983",
    "url": "https://github.com/marzigo/marzigo/pull/983",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "feat/thecmo-383-template-server",
    "title": "THECMO-383: Draw the template \"94 days ago\" on our server, staging only",
    "updatedAt": "2027-01-01T17:24:38Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-383-SERVER: Draw the 94 days ago template on the Cloudflare render server (staging)

## Summary
<!-- engineering-memory:summary:start -->
The render server can draw a finished video from the template 94 days ago, on staging only, so people on Claude.ai and ChatGPT web can later get a real video.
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
- D1541: a second container image beside the join, same job object and gateway, no internet, one pinned Chrome headless shell; production has no template image,Himesh asked for the staging build on 2027-01-01; D865 still holds for customers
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
- 2027-01-01T22:02:00.3496181+05:00 — Task claimed.
- 2027-01-01T22:02:01.7479489+05:00 — Unplanned: not tied to a project goal
- 2027-01-01T22:27:01.9593634+05:00 — PR 983 opened as a draft. In the real container with no internet: 94 days ago gave 16.7 s, 501 frames, -14.1 LUFS, and two draws gave the same bytes; a changed line with no recording was refused; a join still works,Opus high review found one CI gap (render typecheck cache), fixed. Codex was out of quota. No tests, typecheck or lint ran locally,Owed: Workers Containers Write on the staging token before the merge, then one staging run with start time and cost
- 2027-01-01T22:29:34.3796780+05:00 — CI found one type error in container/talk.ts (browser and Node stream types), fixed in af34d3042,Himesh added Workers Containers Write to the staging token; the first staging deploy after the merge proves it
- 2027-01-01T22:31:05.0087105+05:00 — Correction: the staging token does not have Workers Containers Write; Himesh has no time for it now. The merge only warns; staging needs a deploy by hand from main, with his yes
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

`cmo-render` can now draw a finished video from a template, on staging only, starting with "94 days ago". People on Claude.ai and ChatGPT on the web cannot draw a video on their own computer, so today they get separate scenes.

- **A second image beside the join** (`apps/render/template`): ffmpeg and one fixed browser version, checked by its checksum. It runs the engine in `packages/video-templates` as it is.
- **The same safety rules as a join:** one container per job, no internet, no keys, and it reads only its own recordings, by number.
- **Off for customers:** no tool calls it, and production has no `template` image, so a request there is refused. D865 still stands (D1541).
- `container/main.ts` is split: the parts both programs share are in `container/talk.ts`. Joining works as before.
- The staging deploy of `cmo-render` also runs when the templates change, and has 15 minutes for the two images.

## Checked by hand, in the real container with no internet

| Check | Result |
|---|---|
| "94 days ago" with its own words | 16.7 s, 1080 by 1920, 501 of 501 frames, -14.1 LUFS |
| A changed business name with a recording in place | Full video, 16.7 s |
| A changed line with no recording | Refused, no video |
| A join of two clips after the split | 4.0 s, right size, with sound |

One draw took 115 s and 384 CPU seconds on a busy laptop limited to 4 cores. Staging will give the real time and cost.

Typecheck, lint and tests were not run locally. CI runs them.

## How to test

After the merge, read the "Deploy cmo-render" step: it must end with no "cmo-render did not deploy" warning. Then start one job with `RenderServer.startTemplate` and read the logs (`docs/runbooks/video-templates.md`).

## Before the merge

The staging CI token needs the account permission **Workers Containers Write**. Cloudflare refused it on 2026-12-23. Without it the merge is safe, but staging does not get the template maker.

## Follow-ups

- One run on staging, with its start time and cost written down.
- The tool, its price and buying the voices (part 3).
- The owner's answer on D865 before customers get it.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1801416278&installation_model_id=444514&pr_number=983&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F983&variant=show_it_working&signature=6d80687df22e0b2f3ed7117aeeca2910f25f4cb0d4dd62fea7ef6638351db382"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/983?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
