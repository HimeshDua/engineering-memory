<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-383-SERVER",
  "title": "Draw the 94 days ago template on the Cloudflare render server (staging)",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-383-template-server",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-383-server",
  "claimId": "1af15fb7-2caf-4d14-baa0-c052ef1409a8",
  "startedAt": "2027-01-01T22:02:00.3496181+05:00",
  "updatedAt": "2027-01-01T23:40:23.4375600+05:00",
  "completedAt": "2027-01-01T17:50:30Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Part 2 of the THECMO-383 plan: the merged engine (PR 946) gets a server job beside video.join; no open work touches apps/render",
  "changeRequest": {
    "provider": "github",
    "id": "983",
    "url": "https://github.com/marzigo/marzigo/pull/983",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/thecmo-383-template-server",
    "title": "THECMO-383: Draw the template \"94 days ago\" on our server, staging only",
    "updatedAt": "2027-01-01T17:50:32Z",
    "mergedAt": "2027-01-01T17:50:30Z",
    "closedAt": "2027-01-01T17:50:30Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-383-SERVER: Draw the 94 days ago template on the Cloudflare render server (staging)

## Summary
<!-- engineering-memory:summary:start -->
The render server can draw a finished video from the template 94 days ago, on staging only, so people on Claude.ai and ChatGPT web can later get a real video. Proven on staging 2027-01-01 (deployed by hand): done within 31 s for at most 0.35 US cents, 94 s for the first one after a deploy; joining clips still works there.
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
- 2027-01-01T17:50:30Z — Change request merged.
- 2027-01-01T23:40:23.4375600+05:00 — Summary edited after the task closed.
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
| The same video drawn twice | The same file, byte for byte |
| A changed business name with a recording in place | Full video, 16.7 s |
| A changed line with no recording | Refused, no video |
| A join of two clips after the split | 4.0 s, right size, with sound |

One draw took 115 s and 384 CPU seconds on a busy laptop limited to 4 cores. Staging will give the real time and cost.

Typecheck, lint and tests were not run locally. CI runs them.

## How to test

After the merge, read the "Deploy cmo-render" step: it must end with no "cmo-render did not deploy" warning. Then start one job with `RenderServer.startTemplate` and read the logs (`docs/runbooks/video-templates.md`).

## Staging deploy

The staging CI token does not have the account permission **Workers Containers Write** yet. The merge is safe without it: the "Deploy cmo-render" step only warns, and staging keeps its old server. The template maker then reaches staging by the deploy by hand in `docs/runbooks/marzigo-cloud.md`, step 2.

## Follow-ups

- One run on staging, with its start time and cost written down.
- The tool, its price and buying the voices (part 3).
- The owner's answer on D865 before customers get it.

<!-- engineering-memory:change-description:end -->
