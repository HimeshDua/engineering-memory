<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-383-SOUND",
  "title": "One unmute gives every template video its sound",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-383-hover-sound",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-383-pages",
  "claimId": "d807281b-deda-49bb-8d43-4ce276ea9b8a",
  "startedAt": "2027-01-01T16:11:46.1958644+05:00",
  "updatedAt": "2027-01-01T11:39:51Z",
  "completedAt": "2027-01-01T11:39:51Z",
  "fixCount": 3,
  "relatedTaskIds": [],
  "overlapDecision": "Direct follow-up of THECMO-383, whose record closed when PR 951 merged. PR 959 is this task, opened by this session. The other matches share general words only.",
  "changeRequest": {
    "provider": "github",
    "id": "959",
    "url": "https://github.com/marzigo/marzigo/pull/959",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/thecmo-383-hover-sound",
    "title": "THECMO-383: One unmute gives every template video its sound",
    "updatedAt": "2027-01-01T11:39:53Z",
    "mergedAt": "2027-01-01T11:39:51Z",
    "closedAt": "2027-01-01T11:39:51Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-383-SOUND: One unmute gives every template video its sound

## Summary
<!-- engineering-memory:summary:start -->
Asked by Himesh after a look at the Preview. Turning the sound on for one template video now gives every template video its sound: on hover, on resume and on a phone. Production still hides these pages.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
A person turned the sound on for one video, and the next video under the mouse stayed silent.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
A small video stayed silent on purpose while the big one, started with its play button, was still heard (D1507). On a phone only a tap gave sound.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1517: the saved sound choice holds for every template video. On a phone a video with sound plays past five seconds, because the person turned the sound on.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. One unmute gives every template video its sound: on hover, on resume, and on a phone for the one in the middle of the screen.
2. The newest video takes the sound, and one that was started by hand then stops.
3. A sound that the browser refused comes back with a click on the video or on its slider.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- 41 cases of the real player in a local page passed twice, in one browser that allows sound and one that refuses it before the first click. Not checked: a real phone, and the sound by ear.
- Two extra-high Codex reviews found eight points: seven fixed, one kept on purpose (D1517). After the fixes 55 cases of the real player passed twice.
- PR 959: every check green, e2e included. On its Preview a 14-step visit in Chromium had sound on every video after one unmute. Not checked: a real phone, and the sound by ear.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2027-01-01T16:11:46.1958644+05:00 — Task claimed.
- 2027-01-01T16:11:47.1028925+05:00 — Unplanned: not tied to a project goal
- 2027-01-01T16:11:55.1474489+05:00 — Task rebound: The branch and its worktree existed before the claim
- 2027-01-01T16:40:07.8098728+05:00 — PR 959 merged 2027-01-01 with a merge commit. Not released. Production hides the Templates pages until customers can make a template.
- 2027-01-01T11:39:51Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed
Turn the sound on for one template video, and every template video has it: on hover, on resume, and on a phone.

- Before, a small video stayed silent on hover while the big one, started with its play button, was still playing. Now the newest video takes the sound and the other one stops.
- On a phone, the video in the middle of the screen now starts with its sound too, once the person turned it on.
- Browsers refuse sound before the first click on a page that was opened fresh or loaded again. The video then plays silent, its button says so, and a click on the video brings the sound.

Decision: D1517. It replaces two parts of D1507.

## How to test
1. Open `/templates/clay-neck` on the Preview and hover the big video. It plays silent.
2. Press the speaker. Hover any video under "More templates": it has sound.
3. Press pause, then play on the big video. It has sound.
4. Leave it playing and hover another video. That one takes the sound, and the big one stops.

## Checks
- 55 cases of the real player in a local browser page, run twice: mouse, resume, phone size, less motion, and a browser that refuses sound.
- Two extra-high reviews found eight points. Seven are fixed. One stays on purpose: on a phone, a video with sound plays past five seconds, because the person turned the sound on.
- The e2e test of the big video now also hovers the next template.
- Not checked: a real phone, and the sound by ear.

The pages stay hidden in production until customers can make a template (D1502).

## Follow-ups
None.

<!-- engineering-memory:change-description:end -->
