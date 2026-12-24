<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-316",
  "title": "Clone a person's voice with their consent",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-316-voice-consent",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/thecmo-316",
  "claimId": "5277d8fc-3354-40c9-ae35-a404067e052a",
  "startedAt": "2026-12-24T16:28:50.9959021+05:00",
  "updatedAt": "2026-12-24T14:08:50Z",
  "completedAt": null,
  "fixCount": 6,
  "relatedTaskIds": [],
  "overlapDecision": "Open PRs 863 and 864 change the DM welcome and the connect page. No branch on origin adds voice cloning, a saved voice table or a recording page.",
  "changeRequest": {
    "provider": "github",
    "id": "866",
    "url": "https://github.com/marzigo/marzigo/pull/866",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "feat/thecmo-316-voice-consent",
    "title": "THECMO-316: Let a person agree to an AI copy of their voice (1 of 3)",
    "updatedAt": "2026-12-24T14:08:50Z",
    "mergedAt": null,
    "closedAt": null
  }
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
- Renumbered because other pull requests took the numbers: the consent decision D1396 is now D1401, and the stored recording decision D1397 is now D1404.,The spoken consent stays: the owner asked if one click could replace it, heard why not, and kept it.,The price is $0.0159 for 1,000 characters: the cost $0.015825 rounded up to four decimals, as D851 asks.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Consent step, recording page, private sample store and four voice tools on feat/thecmo-316-voice-consent.
2. Speaking in a saved voice, with consent checked three times and no second paid call after a database error, on feat/thecmo-316-saved-voice-speech.
3. Voice cloning skill and routing on feat/thecmo-316-voice-skill.
4. Recording page redesigned with less text, one recorder and a wide card on a computer.
5. The listen step of the recording page is a real player: the person can drag through the sound, and every part glides one way between recording and listening.,Sixteen problems from three critics fixed on the recording page: warnings show on phones while recording, a silent or lost microphone says so, and a failed second try keeps the good recording.,Migration renumbered to 0108_cloned_voice after pull request 843 took 0107.
6. The hidden-tools test now tries every voice tool on every route an AI app has: the tool list, search, a direct call, both catalog tools and /v1.,The saved voice test in apps/jobs no longer reads a column that library_item does not have.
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
- Recording page after the redesign: axe-core clean in 30 of 30 states and sizes in both themes, 17 behavior checks pass, and a frame by frame motion log at three sizes shows no jump.,Typecheck, Biome, contracts and skill checks are clean on all three branches after the merge with main.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-24T16:28:50.9959021+05:00 — Task claimed.
- 2026-12-24T16:28:51.8649898+05:00 — Unplanned: not tied to a project goal
- 2026-12-24T17:18:02.0568668+05:00 — Three stacked local branches are committed and merge cleanly with origin/main; nothing is pushed.
- 2026-12-24T17:18:03.5351644+05:00 — Before release: a consent review by someone other than the author, a legal read of the consent text, a real staging clone, the supplier pin check and the bill of a Japanese script.
- 2026-12-24T18:04:40.6364299+05:00 — Pushed three stacked draft pull requests: 866 to main, 867 on 866, 868 on 867. All merge cleanly with main. The owner merges them.,Next: each draft check must be green, then the pull requests are marked ready for the Preview, MCP Inspector and e2e runs.
- 2026-12-24T18:18:09.2321920+05:00 — Main with pull request 871 is merged into all three branches and pushed in one round. The draft check of 866 passed on its earlier commit; the new round is running.
- 2026-12-24T19:09:14.0257645+05:00 — Part 1 (PR 866): Himesh chose a sub-agent review of the consent step in place of a second person and said to merge it when every check is green.
- 2026-12-24T19:09:30.5013053+05:00 — The review found 24 problems in two rounds, none a blocker. All are fixed with tests in commits 4e7c343be and 5a61d3657.
- 2026-12-24T19:09:34.8281415+05:00 — The consent check now reads each part in its own place: a name in both places, no refusal or condition outside a name, the three words after the consent, and only a goodbye after them.
- 2026-12-24T19:09:39.0528787+05:00 — Also fixed: a second send of a saved recording, a link with no tries left, 100 checks a day for one business, no timed job for an ask, the page text on what is stored, and four clean-up races.
- 2026-12-24T19:09:40.3449964+05:00 — Checked: typecheck of core, app and jobs, Biome, contracts without drift, and throwaway scripts with about 200 readings and 22 race and limit cases on SQLite. Vitest and e2e run in CI only.
- 2026-12-24T19:09:41.5194013+05:00 — Still needed before customers use it: a legal read of the consent text, one real recording and voiceover on staging with a consenting person, and Himesh switching it on in its own release PR.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
A business can ask a person for an AI copy of their voice. The person agrees by reading a short text aloud on their own private link. Without that recording there is no voice.

Part 1 of 3. Part 2 lets a saved voice speak, part 3 adds the skill. Every tool here is `coming_soon`: no AI app can call one, so nobody can get a recording link. The signed-in Tools page lists the four names as "Coming soon", like every other unreleased tool. The public price list shows none of them.

## What changed

- Four free tools: `media.voice_invite`, `media.voices`, `media.voice_rename` and `media.voice_delete`.
- A recording page at `/u/voice/<link>`. The person reads the text, listens back on a player they can move through, and sends it. It works on a phone and a computer, and with a keyboard.
- One recording is both the consent and the voice sample. The text names the person and the business and ends in three random words, so an old clip does not pass.
- The check refuses a spoken "no", a condition such as "only if they pay me", a withdrawal at the end, extra speech, and a reading that leaves out a name, the AI copy, its use or the right to a delete.
- A link takes 10 recordings. A business gets 100 recordings checked a day, since each check costs Marzigo.
- A voice belongs to one business. The database refuses a ready voice with no consent.
- A delete stops the voice at once and removes the recording in the same call. An hourly job removes any file that a failed delete left.

## Migration

`0108_cloned_voice.sql` adds one new core table, `cloned_voice`. Nothing that exists changes. Most of the added lines are its generated snapshot. It comes after the 0107 of https://github.com/marzigo/marzigo/pull/843, which is on `main`. It runs on staging before the next deploy.

## How to test

- The unit and route tests cover the refusals above, the limits of a link, tenancy and deletes. One test proves that no AI app can list, find or call the tools while they are switched off: on the connector, through the catalog tools and over `/v1`. `tests/voices/voices.e2e.ts` covers the page.
- On the Preview, open a recording link in Chrome and on an iPhone, and record with a real microphone.

## Known limits

- The check proves that somebody read this text now. It does not prove who they are.
- The consent text is in English only.
- It has not been tried with a real microphone or on iPhone Safari.
- No second person has reviewed the consent step. Himesh chose a sub-agent review in its place on 2026-12-24. It found 24 problems, none a blocker, and all are fixed here with tests.

## What needs Himesh before customers can use it

- Have the consent text read for legal sense.
- Say yes to the switch-on. It is its own release pull request, listed in https://github.com/marzigo/marzigo/pull/868.

## Plan updates

`packages/catalog/rate-card.csv` has four new free rows, one for each tool.

## Decisions

- **D1401:** Consent is the person's own recording, on their own link. This changes D67.
- **D1404:** The recording is kept in a private store and removed with the voice. The consent record stays.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1800707425&installation_model_id=444514&pr_number=866&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F866&variant=prove_it_works&signature=9458d474fa1be9a6cc6322d6a0e6433491ac11ea8da0018104c620e141390df8"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/866?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->

<!-- engineering-memory:change-description:end -->
