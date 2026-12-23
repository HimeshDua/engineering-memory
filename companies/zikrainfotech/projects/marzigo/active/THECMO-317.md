<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-317",
  "title": "Join several video clips into one finished video",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-317-video-join",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/thecmo-317",
  "claimId": "d0715705-9963-4364-a573-aea7b5c2014b",
  "startedAt": "2026-12-23T18:01:42.9103748+05:00",
  "updatedAt": "2026-12-23T19:56:44.2176090+05:00",
  "completedAt": null,
  "fixCount": 3,
  "relatedTaskIds": [],
  "overlapDecision": "Only general words match (video, skill, library). THECMO-299 is WordPress meta tags and THECMO-329 is the new owner audit. No branch, PR or record covers joining clips.",
  "changeRequest": {
    "provider": "github",
    "id": "853",
    "url": "https://github.com/marzigo/marzigo/pull/853",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "feat/thecmo-317-video-join",
    "title": "THECMO-317: Add a skill that joins video clips on the owner's computer",
    "updatedAt": "2026-12-23T14:55:56Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-317: Join several video clips into one finished video

## Summary
<!-- engineering-memory:summary:start -->
Owners can ask their AI to join a few clips into one video, for free on their own computer, and find it in their Library. Part 1 of 2: the skill.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
No skill was made for joining clips: 'join these clips into one video' went to the skill that cuts one long video into reels. Chat apps that cannot run commands have no way to join at all (part 2).
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1378: joining starts as a skill on the owners computer; the paid server join (Marzigo Cloud) is a separate later change
- One question only when the video tool is missing; installs that need a password are pasted by the owner
- Clips are prepared one by one, then joined without a second encode, so one clip can be changed alone
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. New skill marzigo-video-join with commands for Mac, Linux and Windows
2. 2. join, merge, combine and stitch asks route to it; put my clips together moved from marzigo-video-edit
3. 3. Review and dry run findings fixed: frozen picture check, password installs, Windows path and smaller package, old color standard, HDR clips without tags, result names that could overwrite a clip
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Skill evals offline: 1137 of 1137 pass, routing 505 of 505
- Commands taken from the skill text joined 8 hard made-up clips: 780 of 780 frames, 26.0 s, 0 decode errors; a damaged clip was refused
- All ten ffmpeg and ffprobe lines ran in bash and PowerShell on Linux
- Not run: any install line, Mac, Windows, real phone clips, a real Library upload, Vitest (CI runs it)
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-23T18:01:42.9103748+05:00 — Task claimed.
- 2026-12-23T18:01:44.6861493+05:00 — Unplanned: not tied to a project goal
- 2026-12-23T18:22:08.5990567+05:00 — Part 1 committed as 40c825070 on feat/thecmo-317-video-join; push and draft PR wait for the owners yes
- 2026-12-23T19:56:44.2176090+05:00 — Draft PR 853 opened from commit 40c825070 by the coordinating session, which reports the owner's yes in its chat; first check pending; not merged
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed for users

An owner can ask their AI to join 2 to 10 clips and get one finished video in the Library. The clips are joined on the owner's own computer, for free.

- **No question when the computer is ready.** If the video tool is already there, the join starts.
- **One question when it is not.** "Shall I join your 3 clips privately on your computer?" The yes covers the install.
- **The AI picks the order and the fit.** It says in one line whether an odd clip fills the frame or shows whole with bars. The owner can change it.
- **A damaged clip stops the job.** The AI names that clip in plain words and saves nothing.

This needs an AI app that can run commands on a computer, such as Claude Code or Codex. Claude.ai and ChatGPT still cannot join clips.

## Why

No skill was made for joining. "Join these clips into one video" reached the skill that cuts one long video into reels. Decision: D1378.

## What changed in the code

- New skill `marzigo-video-join`: the flow in `SKILL.md`, the commands in `references/commands.md`, and its eval cases.
- `marzigo-video-edit` hands a plain join to it. "Put my clips together into one video" now goes to the new skill, so that eval case changed on purpose.
- The generated skill index, skill map and `skills/NOTICE.md` are rebuilt from `main`.

## How to test

1. Connect Claude Code to staging and put three clips in the Library.
2. Say "join these clips into one video". One MP4 appears in the Library folder "Videos", at the length of the three clips together.
3. Say "make the wide clip fill the screen". Only that clip is prepared again, and a second video is saved.
4. On a computer without ffmpeg, ask again. One question appears, and it names no package.

## Checks

- Skill evals, run offline: 1,137 of 1,137 cases pass. Routing: 505 of 505.
- Eight hard made-up clips joined with commands read from the skill's own text: 780 of 780 frames, 26.0 seconds, no decode errors. The set had 4K, sideways, HDR, wide with no sound, late sound, a late picture and an old color standard. A damaged clip was refused.
- The skill's ten ffmpeg and ffprobe lines ran in bash and PowerShell on Linux.
- One independent review and one dry run by an agent that had not seen the skill. The confirmed findings are fixed.
- Biome passes on the new and changed eval files. Unit and e2e tests run in CI. They were not run locally.

## Never tried

- A real Mac or Windows computer, and zsh.
- Any of the install lines.
- Real phone clips. Every test clip was made up.
- A real Library download, upload or save.

## Follow-ups

- One real run from Claude Code on staging with three Library clips.
- Part 2, in its own pull request: a paid join on our servers for apps that cannot run commands. A person must first confirm that CI may deploy Cloudflare containers.

## Spec questions

- The ticket asks for the join from Claude.ai. This part does not do that. Part 2 does.
- `library.save` refuses an upload together with an `item_id`, so a changed video becomes a second Library item. Should a big upload be able to become a new version?

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1800629755&installation_model_id=444514&pr_number=853&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F853&variant=show_it_working&signature=a0cd0fef3425486d5cc68dd0dd071186631a6b6d8af24990552d3c3826037aba"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/853?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
