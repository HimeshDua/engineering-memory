<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-389-CHANGE",
  "title": "THECMO-389 part 2: change a Midjourney picture",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-389-midjourney-change",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/epic-kapitsa-310076",
  "claimId": "23727046-c4f5-4125-b970-f46c6d3cfc52",
  "startedAt": "2027-01-01T19:49:14.3051337+05:00",
  "updatedAt": "2027-01-01T16:42:16Z",
  "completedAt": "2027-01-01T16:42:16Z",
  "fixCount": 3,
  "relatedTaskIds": [],
  "overlapDecision": "THECMO-389 part 1 (PR 971, D1522) is merged and only makes new pictures. This is part 2 of the same ticket: it changes a picture already made, on media.edit and one new tool, starting from the task ids part 1 saves.",
  "changeRequest": {
    "provider": "github",
    "id": "979",
    "url": "https://github.com/marzigo/marzigo/pull/979",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/thecmo-389-midjourney-change",
    "title": "Change a picture Midjourney made (THECMO-389)",
    "updatedAt": "2027-01-01T16:42:18Z",
    "mergedAt": "2027-01-01T16:42:16Z",
    "closedAt": "2027-01-01T16:42:16Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-389-CHANGE: THECMO-389 part 2: change a Midjourney picture

## Summary
<!-- engineering-memory:summary:start -->
An owner can ask in the chat to change a picture Midjourney made: a larger copy, variations, a repaint, a blend or an edit with words. It is on in staging only, and the new tool stays hidden until a person turns it on.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Marzigo could make a Midjourney picture but not change it, so an owner had to start again with a new picture.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1529: each change starts from the task id saved with the picture, has one price however many pictures come back, and never submits twice after an answer.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. media.edit edits with words on Midjourney 8.2 at one price,New tool media.image_change with ten actions, each on its own rate card row at cost,Each paid request keeps its task id in parts_json so a step that runs again never pays twice,A change the picture cannot take is refused before any hold
2. Two identical changes at the same moment make one job and one charge,A change waits up to 15 minutes, built on PR 977 (D1530), which must merge first,Independent review by two Opus readers (Codex out of quota): 12 points, 11 fixed, blend version left for staging
3. Correction to the review count: 9 fixed in code, 2 corrected in the docs only (crash window, standard V9 reroll price), 1 left for staging (blend version)
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- media.edit (Midjourney 8.2), new tool media.image_change, packages/adapters/reapi, packages/core/src/media/image-change.ts, the media job Workflow, 14 rate card rows, the image studio skill.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- GitHub check job on 1f6a7a5a3 passed: typecheck, lint, all tests and the build. Nothing was run on the laptop except the catalog and skill generators.
- Ready run on 1f6a7a5a3: Preview, MCP Inspector and e2e (109 passed, 6 skipped as local only) all green.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2027-01-01T19:49:14.3051337+05:00 — Task claimed.
- 2027-01-01T19:49:15.6289167+05:00 — Unplanned: not tied to a project goal
- 2027-01-01T19:49:45.2985706+05:00 — Task rebound: Desktop sessions edit only their own worktree; the planned path was never created
- 2027-01-01T21:41:28.3322354+05:00 — PR 979 green, Himesh gave the yes to merge. Owed on staging by a person: add the release_flag row media.image_change, one 4K upscale, how old a picture can still be changed, one blend then a 2x copy. Production waits for Sami's yes. Midjourney video is part 3.
- 2027-01-01T16:42:16Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed for users

An owner can change a picture Midjourney made, in the chat.

- **With words:** "make the light warmer" works on any Library picture with Midjourney 8.2 (`media_edit`).
- **A larger copy:** 4K for a Midjourney 9 picture, 2x for an 8.2 picture.
- **More from one picture:** variations, a new set, a remix, zoom out, or more scene on one side.
- **One part painted again**, 2 to 4 pictures blended into one, or a picture described in words.
- A change the picture cannot take is refused before anything is charged, and the reply says what works.

Nothing is live for customers: Midjourney is on in staging only, and the new tool is marked coming soon.

## How it works

1. Each saved picture keeps the Midjourney task that made it. The new tool `media_image_change` starts from that.
2. One change is one price, however many pictures come back. The charge is the bill, never above the hold.
3. Each paid request keeps its task number at once, so a step that runs again does not buy it again.
4. Two calls for the same change at the same moment make one job and one charge.
5. Pictures and repaint areas go to the supplier only as signed links that stop after 2 hours.

| | Midjourney 9 | 8.2 | Anime (Niji 8) |
|---|---|---|---|
| Larger copy | 4K | 2x, not from HD | 2x, not from HD |
| Variations, new set | Yes | Yes | Yes |
| Zoom out, remix | No | Yes | Yes |
| More scene on one side | No | Not from HD | Not from HD |
| Repaint one part | No | Yes | Square pictures only |
| Blend, describe, edit with words | Any Library picture | Any | Any |

Pictures made before the record was kept (D1522) have no task, so they are refused in plain words. The decision is D1529.

An independent review found 12 points: 9 are fixed in code, 2 were wrong words in the docs and are corrected, and the blend question is on the staging list below. One small risk stays, the same as in D1530: if a server stops right after Midjourney answers, the request can be sent twice, and Marzigo pays for the second one.

## Plan updates

New tool `media.image_change`, and 14 rate card rows at cost, one for each change:

| Change | Price |
|---|---|
| Edit with words, 2x, variations, new set, zoom, pan, remix, blend, describe | $0.064 |
| Repaint | $0.065 |
| 4K | $0.156 |
| New set of a Midjourney 9 picture: HD, thinking, both | $0.115, $0.144, $0.202 |

## How to test

Automated tests cover each change: its request, price, refusals, charge and a second run.

**Before the staging test, a person adds the `release_flag` row `media.image_change` on staging.** The tool stays hidden without it.

Only a person on staging can prove these three:

1. One 4K upscale of a Midjourney 9 picture: it arrives, and the charge is $0.156 or less.
2. How old a picture can be and still be made larger. The supplier's docs do not say. Try one from today, then the same one after a few days. When it is too old, the owner gets a plain message and pays nothing.
3. One blend, then a 2x copy of it. The supplier's docs do not say which Midjourney version a blend comes out as. If the copy fails, the owner pays nothing.

## Screenshots

None: no screen changed. The activity list says "Changed a picture".

## Release note

No release note: nothing visible changed for customers. Midjourney is off in production.

## Follow-ups

- This branch holds all of PR 977 (wait longer for slow Midjourney pictures, D1530), so a change also waits up to 15 minutes. Merging this one merges that work too.
- Two calls at once for the same new picture (not a change) can still make two jobs, as before.
- Production waits for Sami's yes, because the supplier's route is unofficial.
- Midjourney video is part 3.

## Spec questions

None.

<!-- engineering-memory:change-description:end -->
