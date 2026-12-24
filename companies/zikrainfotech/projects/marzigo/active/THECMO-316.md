<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-316",
  "title": "Clone a person's voice with their consent",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-316-voice-consent",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/thecmo-316",
  "claimId": "5277d8fc-3354-40c9-ae35-a404067e052a",
  "startedAt": "2026-12-24T16:28:50.9959021+05:00",
  "updatedAt": "2026-12-24T17:18:03.5351644+05:00",
  "completedAt": null,
  "fixCount": 4,
  "relatedTaskIds": [],
  "overlapDecision": "Open PRs 863 and 864 change the DM welcome and the connect page. No branch on origin adds voice cloning, a saved voice table or a recording page.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-316: Clone a person's voice with their consent

## Summary
<!-- engineering-memory:summary:start -->
A business can ask a person to agree to an AI copy of their voice on a private link, and then have scripts read in that voice; without that recorded consent the tool refuses.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Marzigo refused every cloned voice (D67). Businesses want voiceovers and presenter videos in the owner's own voice, but only with recorded consent, one business per voice, and a delete that works at once.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1396: one recording on a private link is both the consent and the voice sample; the text ends in three random words.
- D1397: the sample lives in a private store and is removed at once with the voice; the consent record stays.
- D1398: media.voice_speak is its own hidden tool on Fish Audio S3 Pro through OpenRouter; the hold counts UTF-8 bytes and the charge is the real bill.
- D1399: a separate skill, marzigo-voice-clone; every script needs a yes.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Consent step, recording page, private sample store and four voice tools on feat/thecmo-316-voice-consent.
2. Speaking in a saved voice, with consent checked three times and no second paid call after a database error, on feat/thecmo-316-saved-voice-speech.
3. Voice cloning skill and routing on feat/thecmo-316-voice-skill.
4. Recording page redesigned with less text, one recorder and a wide card on a computer.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/app/src/voices, packages/core/src/voices, apps/jobs/src/voices.ts, migration core 0107_cloned_voice.sql
- apps/app/src/tools/openrouter.ts, packages/workflows/src/media-job.ts, packages/catalog media family and rate card
- skills/marzigo-voice-clone, marzigo-voiceover, marzigo-video
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Typecheck clean for core, workflows, catalog, testing, app, jobs, their tests and the e2e tests; Biome clean; contracts match, 281 tools.
- Offline skill checks: 119 skills, 1157 of 1157 cases, 514 of 514 routes.
- Recording page: axe-core found no violations at 375, 768 and 1440 px in light and dark, with a fake microphone and a fake server.
- Not run: Vitest, e2e, a real microphone, iPhone Safari, a real voice clone. CI runs the tests after a push.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-24T16:28:50.9959021+05:00 — Task claimed.
- 2026-12-24T16:28:51.8649898+05:00 — Unplanned: not tied to a project goal
- 2026-12-24T17:18:02.0568668+05:00 — Three stacked local branches are committed and merge cleanly with origin/main; nothing is pushed.
- 2026-12-24T17:18:03.5351644+05:00 — Before release: a consent review by someone other than the author, a legal read of the consent text, a real staging clone, the supplier pin check and the bill of a Japanese script.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
