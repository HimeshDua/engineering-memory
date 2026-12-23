<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-317",
  "title": "Join several video clips into one finished video",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-317-video-join",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/thecmo-317",
  "claimId": "d0715705-9963-4364-a573-aea7b5c2014b",
  "startedAt": "2026-12-23T18:01:42.9103748+05:00",
  "updatedAt": "2026-12-23T18:22:10.8444123+05:00",
  "completedAt": null,
  "fixCount": 3,
  "relatedTaskIds": [],
  "overlapDecision": "Only general words match (video, skill, library). THECMO-299 is WordPress meta tags and THECMO-329 is the new owner audit. No branch, PR or record covers joining clips.",
  "changeRequest": null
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
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Card THECMO-317: Join video clips into one video (part 1, the skill). Adds marzigo-video-join; joins 2 to 10 clips on the owners computer for free and saves one MP4 to the Library. The server join is a later PR.
<!-- engineering-memory:change-description:end -->
