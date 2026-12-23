<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-317-CLOUD",
  "title": "Marzigo Cloud joins video clips for chat apps (THECMO-317 part 2)",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-317-marzigo-cloud",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/thecmo-317",
  "claimId": "20dc10a0-cc3b-4122-a452-198aaa3c6289",
  "startedAt": "2026-12-23T20:37:25.3602068+05:00",
  "updatedAt": "2026-12-23T21:57:49.7444904+05:00",
  "completedAt": null,
  "fixCount": 3,
  "relatedTaskIds": [],
  "overlapDecision": "Part 2 of THECMO-317, asked for by the owner. Matches are general words only: 299 is store blogs, 329 is the approve page, 335 is ads. No branch builds a server join.",
  "changeRequest": {
    "provider": "github",
    "id": "859",
    "url": "https://github.com/marzigo/marzigo/pull/859",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "feat/thecmo-317-marzigo-cloud",
    "title": "THECMO-317: Join video clips on Marzigo Cloud, switched off (part 2)",
    "updatedAt": "2026-12-23T16:32:49Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-317-CLOUD: Marzigo Cloud joins video clips for chat apps (THECMO-317 part 2)

## Summary
<!-- engineering-memory:summary:start -->
Claude.ai and ChatGPT users will be able to join 2 to 10 Library clips into one video on Marzigo servers for cents; it stays switched off until staging proves it.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Not recorded yet.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Chat apps cannot run programs on the owner computer, so the free join skill cannot reach them, and Marzigo had no server that joins clips.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Containers use the new Durable Object API of 2026-09-30, so no new library.
- cmo-render deploys in its own step that only warns; cmo-jobs is linked to it only after it runs in that environment.
- Scaling runs before the HDR step on the server: less than half the CPU, colors within 2 of 255 of the skill.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. The finished video keeps the owner name, spaces and other alphabets included.
2. A cut that starts on a held picture keeps that picture, on the server and in the free skill.
3. A lasting charge fault no longer marks a saved video as failed.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Docker: 7 hard clips joined, 750 of 750 frames, picture and sound both 25.000 s, clean decode.
- Typecheck, Biome, contract drift (274 tools), skill build and docs check pass. Vitest was not run locally.
- Independent review of tool and charging: no P1, 2 P2 and 5 P3; the server alarm already covered one, the rest are fixed.
- CI on PR 859: 39 whole-job tests, 61 media charging tests and 39 render server tests passed; the app tool tests were corrected after the third run.
- Never tried before the merge: a real Cloudflare container, the deploy token permission, a real phone clip, Claude.ai or ChatGPT.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-23T20:37:25.3602068+05:00 — Task claimed.
- 2026-12-23T20:37:27.1183416+05:00 — Unplanned: not tied to a project goal
- 2026-12-23T20:37:30.4254763+05:00 — Task rebound: Same worktree as part 1; the planned path was never created
- 2026-12-23T21:27:27.4220764+05:00 — Draft PR 859 open after two independent reviews; next: green checks, then the token permission, then a second PR with the RENDER link.
- 2026-12-23T21:57:49.7444904+05:00 — Owner approved merging PR 859 once every check is green. After the merge: check the cmo-render deploy step on staging, then a small second PR adds the RENDER link to cmo-jobs, then the release flag and about ten real joins set the price.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed for users

Marzigo Cloud is switched off, and the skill never names it to an owner while it is off. One fix reaches owners now: in the free join, a cut that starts on a still picture (a slide or a quiet screen recording) keeps that picture.

Once it is on, an owner in Claude.ai or ChatGPT can say "join these three clips into one video" and get one MP4 in the Library:

- **Chat apps:** the AI says its plan and the most it can cost, then starts. It asks no question.
- **AI apps on a computer:** the free join on the owner's own computer stays first. If the video tool is missing, the one question gets a second choice, "In Marzigo Cloud".
- **Limits:** 2 to 10 clips, MP4 or MOV, 2 GB together, up to 300 finished seconds, and 3 videos at a time for one business.
- **A damaged clip stops the job.** The AI names that clip, and nothing is charged.

## Why

Claude.ai and ChatGPT cannot run programs on the owner's computer, so the free join (D1378, #853) cannot reach them. Decision: D1383, one small exception to D865 for joining only.

## What changed in the code

- **`apps/render`, a new Worker `cmo-render`:** one Cloudflare container per job. The container has no internet and no keys. It reads its own clips and writes its own result through a gateway limited to that job, and it is removed at the end. No new library.
- **`video.join`, a new tool, `coming_soon`:** catalog row, price row, contract, fake server and tests. It holds the price of 300 seconds and charges the finished seconds, rounded up.
- **The media job Workflow in `cmo-jobs`:** starts the join, asks how it goes, copies the file into the Library, then charges. A failed or stopped job releases the hold.
- **The skill `marzigo-video-join`:** section 1 checks whether Marzigo Cloud is on, and section 7 uses it.
- **Deploys:** `cmo-render` has its own step for staging and for a release. It only warns when it fails, so it cannot stop another Worker's deploy.
- **`cmo-jobs` has no link to `cmo-render` yet.** A link to a Worker that does not exist fails the deploy, so the link is the next pull request.

## Before it can be switched on

1. Someone who manages the Cloudflare tokens confirms that the staging and production deploy tokens have **Containers Edit** on the Z360 account. Cloudflare's docs do not state this requirement directly.
2. `cmo-render` runs on staging.
3. A second pull request links `cmo-jobs` to it.
4. The release flag `video.join` is set. All steps: `docs/runbooks/marzigo-cloud.md`.

## Plan updates

- **New price row `video.join`: $0.0002 a finished second**, so about $0.01 a finished minute and $0.06 at most. It is an estimate from runs on a laptop and Cloudflare's price list.
- **What a join costs us, by the same estimate:** $0.004 to $0.006 a minute for ordinary clips, $0.010 to $0.015 for 4K, about $0.017 for 4K HDR at 60 frames a second. Heavy 4K is at or below cost. Staging runs set the final price.

## How to test

CI runs the new tests. On staging, after the four steps above: from Claude.ai, ask for three Library clips as one video, then check the length, the Library item and the charge.

## Checks

- **Real joins in Docker on a laptop, with the container's own program:** seven hard made-up clips gave 750 of 750 frames, 25.0 seconds of picture and of sound, and no decode error. The set had 4K, sideways, HDR, wide with no sound, late sound and an old color standard. Two damaged clips were refused by number.
- **HDR colors** differ from the free join by 2 of 255 at most.
- **Two independent reviews**, one of the tool and its charging, one of the server and its container. Neither found a wrong charge, a lost video or a way to another business's files. Their confirmed findings are fixed, with tests.
- **Skill evals for this skill:** 14 of 14 cases and 6 of 6 requests.
- Typecheck, Biome, contract drift (274 tools), the skill build and the docs check pass on the merged branch.
- **Unit and e2e tests were not run locally.** They run here for the first time.

## Never tried

- A real Cloudflare container: the private gateway, the upload in parts and a restart of the host.
- The deploy tokens' permission.
- A real Library clip, a real phone clip, or a join from Claude.ai or ChatGPT.

- The container image in CI. No pull request check builds it, so a broken one would first show as a warning on `main`.

## Known limits

- If ffmpeg reports an error on a clip that is fine, the owner may be told the clip is damaged. ffmpeg ends with exit code 0 on clips that really are damaged, so the message is the only sign. Nothing is charged either way.

## Follow-ups

- The link in `cmo-jobs`, in its own pull request, after `cmo-render` runs on staging.
- The final price, after about ten staging runs.
- `library.import` also loses spaces and non-English letters in a file's name. It did so before this change.

## Spec questions

- The plan named signed storage links for the container. The gateway needs none, so the container never holds a link either. Is that change fine?

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1800635222&installation_model_id=444514&pr_number=859&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F859&variant=show_it_working&signature=791b44fb5da903a87d2e5707ed0b66bb097758b7fb9f85d251203509751f8372"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/859?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
