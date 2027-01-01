<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-389",
  "title": "Turn on Midjourney with everything it offers: part 1, better pictures",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-389-midjourney-v9",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-389-midjourney-v9",
  "claimId": "9c47bb3f-cb8d-4e28-8fac-304dd2352f9b",
  "startedAt": "2027-01-01T17:39:13.7600089+05:00",
  "updatedAt": "2027-01-01T21:35:00.7133347+05:00",
  "completedAt": "2027-01-01T14:10:23Z",
  "fixCount": 4,
  "relatedTaskIds": [],
  "overlapDecision": "Only finished tasks match. PR 876 (D1407) added V8.2 and is merged; this adds V9, references, settings and the staging switch. No open pull request or branch touches Midjourney.",
  "changeRequest": {
    "provider": "github",
    "id": "971",
    "url": "https://github.com/marzigo/marzigo/pull/971",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/thecmo-389-midjourney-v9",
    "title": "THECMO-389: Midjourney 9 and every picture setting, on for staging",
    "updatedAt": "2027-01-01T14:10:26Z",
    "mergedAt": "2027-01-01T14:10:23Z",
    "closedAt": "2027-01-01T14:10:23Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-389: Turn on Midjourney with everything it offers: part 1, better pictures

## Summary
<!-- engineering-memory:summary:start -->
Owners on staging can now make pictures with Midjourney 9 as well as 8.2, in HD, with a copied style, the same character in several pictures, or anime. Production stays off until the owner says yes. Asked by Ansar.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Ansar asked whether Midjourney can be added, and Himesh decided to turn it on with everything it offers. Only 8.2 with plain prompts was built, and it was switched off everywhere.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1522: two models, since each takes settings the other refuses. Each mode of Midjourney 9 has its own price row, at cost.
- D1522: a mix of settings a model cannot take is refused before any money is held.
- D1522: the switch sits in the Worker config, on for staging only.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. A paid grid is kept when a status read breaks off half way: it is read again.
2. Eight pictures with a fixed seed no longer buy the same four twice: the second request takes the next seed.
3. Each saved picture keeps its task and grid number, so it can be upscaled or changed later.
4. An AI app that fills every number field with 0 no longer gets an ordinary picture call refused.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- media.image, media.models, the image job Workflow, the image studio skill
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Independent review by Opus at high effort (Codex was out of quota): one real money bug and two small gaps found, all three fixed.
- No tests, typecheck or lint ran: they run in CI after the push.
- Second independent review by Opus at medium effort: one real gap (zeros), fixed.
- CI on PR 971: check job, Preview, MCP Inspector and 49 end-to-end tests all passed on 9ab4682ee.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2027-01-01T17:39:13.7600089+05:00 — Task claimed.
- 2027-01-01T17:39:16.3128383+05:00 — Unplanned: not tied to a project goal
- 2027-01-01T17:53:32.6057914+05:00 — Part 1 written: models, prices, settings, refusals, saved task and grid numbers, tests, skill and notes. Nothing pushed yet; parts 2 (change a picture) and 3 (video) follow
- 2027-01-01T19:10:19.5283956+05:00 — Part 1 merged to main. Owed: a person makes one standard, one HD and one thinking set on staging and checks time and bill; the owner yes before production. Next: part 2, change a picture; part 3, video.
- 2027-01-01T14:10:23Z — Change request merged.
- 2027-01-01T21:35:00.7133347+05:00 — Summary edited after the task closed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Owners can make pictures with Midjourney 9 as well as 8.2, with every picture setting Midjourney offers. Part 1 of 3 for THECMO-389.

**On for staging only.** Merging this switches Midjourney on there. Production stays off until Sami says yes, because Midjourney has no official API and our supplier's route is not Midjourney's own.

## What owners can ask for

| | Midjourney 9 | Midjourney 8.2 |
|---|---|---|
| HD (`size` 2K) | Yes | Yes |
| Plan words and busy scenes first (`thinking`) | Yes | No |
| Copy a style from pictures or a style number | Yes | Yes |
| Keep the same character | No | Yes |
| Keep a layout | No | Yes |
| Anime | No | Yes |
| What to leave out, how artistic, varied or unusual, raw, seamless tile, seed, personal style | Yes | Yes |

A setting the model cannot take is refused before any money is held, and the reply says what to change.

## What keeps the money right
- Each mode of Midjourney 9 has its own price. The charge is the bill, never above the hold.
- A paid set of pictures is kept when a status read breaks off half way: it is read again.
- 8 pictures with a fixed seed no longer buy the same 4 twice.
- Each picture keeps its task and its number in the set, so part 2 can upscale or change it.

This also closes the three review notes left on #876.

## Plan updates
- New prices for one picture, at cost: `media.image_midjourney_v9` $0.0145, `_hd` $0.0288, `_thinking` $0.036, `_hd_thinking` $0.0505. Midjourney makes 4 at a time.
- New optional `midjourney` input on `media.image`.

## How to test
Adapter, tool, job and contract tests cover the request bodies, prices, refusals, saved settings and the switch. After the merge, a person on staging makes one standard, one HD and one thinking set on Midjourney 9, and one HD set on 8.2. Check the time and the bill of each.

## Follow-ups
- Not proven yet: whether a slow HD or thinking set ends inside our 170 second limit. If it does not, the owner pays nothing, but we may.
- Part 2: upscale, vary, zoom, edit and blend a Midjourney picture. Part 3: Midjourney video.

No release note: nothing visible changed for customers. No screenshots: no screen changed. Decision: D1522.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/971?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
