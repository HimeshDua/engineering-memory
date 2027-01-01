<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-383",
  "title": "Sticker character skill (suggested by Sami)",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "main",
  "worktree": "/home/hems/Projects/marzigo",
  "claimId": "b8debe7f-e22a-4405-8bc2-c6ca364d7519",
  "startedAt": "2026-12-29T22:42:08.8350564+05:00",
  "updatedAt": "2027-01-01T16:09:21.0000838+05:00",
  "completedAt": "2027-01-01T11:04:31Z",
  "fixCount": 4,
  "relatedTaskIds": [],
  "overlapDecision": "Matches are general words only (image, skill, character). No record, branch, worktree or open PR is about sticker characters: PR 919 is the first report, 921 the med spa page, 922 AI app sign-ins.",
  "changeRequest": {
    "provider": "github",
    "id": "951",
    "url": "https://github.com/marzigo/marzigo/pull/951",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/thecmo-383-video-player",
    "title": "THECMO-383: One bar for the big template video: pause, slider, sound",
    "updatedAt": "2027-01-01T11:04:33Z",
    "mergedAt": "2027-01-01T11:04:31Z",
    "closedAt": "2027-01-01T11:04:31Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-383: Sticker character skill (suggested by Sami)

## Summary
<!-- engineering-memory:summary:start -->
Idea by Khaja Samiuddin (Sami): people pick a finished video style by name and their AI fills in their own business. Merged, not released: the video skill knows the templates and can start from an example video (PR 944), eight templates (PR 946), the public and in-app Templates pages (PR 947), and one slim bar for the big video with pause, slider and sound (PR 951). Production hides the pages until customers can make a template. The sound follow-up is THECMO-383-SOUND (PR 959).
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Sami asked in chat to generalize his sticker prompt and create a skill in Marzigo (Himesh shared the messages on 2026-12-29). No Marzigo skill makes one person as a sticker or keeps the same face across a set; the prompt covers only one outfit, one pose and one expression at a time.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Proposed, not confirmed: name it Sticker character (marzigo-sticker-character). It has no name in Marzigo and a web search found no set name for the style.
- Proposed, not confirmed: make one approved base sticker first, then every other expression and pose from that sticker, never from the photo again.
- Proposed, not confirmed: the character comes first; a sticker story video style like the Dana ad is a later ticket.
- D1477: a template, saved style or example video is a starting point; the owner may change every part at any time and the AI never argues (asked by Himesh, template idea by Sami),The templates page shows no recipe: sign in first, then one line with only the template name plus the form details (asked by Himesh)
- D1478: templates draw with our own canvas pages and one timeline for picture and sound, without HyperFrames.,D1479: a scene grows by set steps for a longer line, and words that cannot fit are refused before a voice is bought.
- D1478 and D1479: templates draw on our own canvas engine with one timeline for picture and sound; a longer line is read up to 15 percent faster, then its scene grows,D1500: a template may use pictures, its own fonts and shared looks (clay, pixel, moved pixels), all kept in the package,D1501: a customer template never shows Marzigo or Zeke; example words are a made-up business,D1502: one gallery list feeds the public Templates pages and the page in the app; signed-in people get the prompt at once; hidden in production until a customer can make a template
- D1507: a speaker button on each template clip turns its sound on, and the choice is kept for the next clip; Templates has its own link in the top menu wherever the pages are shown (both asked by Himesh)
- D1509: the big video of a template has one bar of our own with pause, a slider and the sound, and nothing else; what a person presses wins over the mouse.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. PR 944 (merged 2026-12-31): the video skill starts from a named template or an example video, and the owner may change every part.
2. PR 946 (open): packages/video-templates draws eight finished vertical videos from the words of a business; words that cannot fit are refused before a voice is bought.
3. PR 947 (open, stacked on 946): a public Templates page with a page for each template, a Templates page in the app, Copy prompt at once for signed-in people, captions on every video, and data for search engines.
4. PR 951 (open): the big video of a template plays under the mouse and has one bar in place of the browser controls: pause, a slider and the sound (asked by Himesh). The website and the app share it.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/video-templates, skills/marzigo-video, apps/www templates pages, apps/web templates page, apps/app templates route, docs/runbooks/video-templates.md
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Prompt test on staging (Juniper Street Bakery, one made-up person, one run each, 8 images, $0.38): the prompt from Sami at quality standard drew a cartoon face, and at quality best kept a real face with a half real body. A new prompt that says photo head and drawn body gave the Dana ad look at standard.
- Same test: happy, shocked and relaxed were edited from the approved base sticker, and face, glasses, mole and outfit looked the same in all four by eye. Not tested yet: a photo of a real person, a photo with no outfit picture.
- Second staging test (one new made-up person, no outfit picture, one run each, 5 images, $0.21): a general prompt that names no face features gave a photo head on a drawn body, and happy, shocked and relaxed edits kept the same face, earrings and outfit by eye. Flaw: one loose hair strand became a small spike in the border.
- PR 944: all GitHub checks green (required check, Preview, MCP Inspector, e2e) and one Codex review at extra-high effort before the merge.
- PR 946: two Codex reviews at extra-high effort found real problems (voices that overlap, late words that hide each other, a stamp before its ticket); all fixed except two written down as choices in D1479 and D1501. Videos looked at second by second with the default and the longest words. Sound not checked by ear.
- PR 947: first extra-high review gave 12 points, 7 fixed and 5 left with a reason; a second review of the fixes is running. Not checked on a Preview yet.
- PR 946: a third extra-high review found one mistake made by an earlier fix (the Sticker reel ticket lost its price while the next sheet slid in); fixed and seen in stills before and after. All GitHub checks were green on the merged version, end-to-end tests included.
- PR 947: the second extra-high review found no must-fix problem; its 7 points about the pages are fixed. On its Preview, by eye: the list on phone and laptop in light and dark and on a wide screen, one template page, all eight videos and pictures, the captions, odd address spellings redirect to the normal one. The seven template end-to-end tests passed there. The page in the app was not looked at by eye.
- PR 947, sound button and menu link: four extra-high Codex reviews, all points fixed. 58 cases of the real clip player pass in a headless browser (mouse, keyboard, touch, refused sound, films, screen edges). On the Preview, by eye at 1280, 1024 and 375 px in light: the menu link, the speaker, sound kept on the next clip. Not checked by ear.
- PR 951: two extra-high Codex reviews were planned; the first found four real points (video menu of the browser, a held slider, the phone menu over a playing video, two type errors in a test), all fixed.
- PR 951: 100 cases of the real player pass in headless Chromium (mouse, drag, keyboard, touch, less motion, refused sound). No unit, type or lint check ran on the laptop; CI runs them.
- PR 951: three extra-high Codex reviews ran (not two, as an earlier line planned). All points are fixed but one: a pause from the browser menu is forgotten when the mouse leaves within the same few milliseconds. 115 cases of the real player passed.
- PR 951 on its Preview, looked at by eye: 1280 px dark (rest, hover, sound, drag to second 10.9, pause kept), 375 px light, 2340 px light at rest. Five template pages in a phone-sized browser: starts silent, pauses, plays with sound after a tap, stops behind the menu. Not checked: the page in the app by eye, sound by ear, a real phone.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-29T22:42:08.8350564+05:00 — Task claimed.
- 2026-12-29T22:42:09.7607328+05:00 — Unplanned: not tied to a project goal
- 2026-12-29T22:42:35.2644309+05:00 — Ticket THECMO-383 created in Project OS for Himesh, in Todo, with Sami named as the person who suggested it. No code yet.
- 2026-12-29T22:42:36.1298519+05:00 — References from Sami: the video Dana med spa ad v2 (https://marzigo.com/s/yfk4sjs3qglt54pp7xuiou2olq, frames looked at) and the Instagram account hinaoverthinks (not looked at yet).
- 2026-12-29T22:42:37.0429571+05:00 — Open for Sami: how the Dana ad was animated, and whether Dana is a made-up person.
- 2026-12-29T23:00:06.2311734+05:00 — Test pictures are in the staging Library folder Sticker test/Made-up baker; the prompts and side by side pictures are in .tmp/diagrams/sticker-test of the main checkout. Next: the same run on a real photo from Himesh.
- 2026-12-29T23:16:21.1256972+05:00 — Himesh does not want his own photo used, so the real photo run is dropped for now. The ticket check with a real person still needs someone who agrees to it. General prompts are saved in .tmp/diagrams/sticker-test/prompts.md of the main checkout.
- 2026-12-30T16:09:36.1678155+05:00 — Example ad made from the four baker stickers: 15 seconds, vertical, made-up person and business. File: .tmp/demo/sticker-baker/out/sticker-baker-example-ad.mp4 in the main checkout. Cost nothing new: owned music, CC0 paper sounds, local render. It can be shown in the weekly demo as the idea Sami suggested.
- 2026-12-30T17:15:46.9056830+05:00 — Himesh found the baker ad well edited but without meaning: a sample has to sell something real. Second sample made: a 25 second vertical Marzigo ad with the made-up plumber (work done, marketing piles up, ask your AI, Marzigo drafts, you approve, done). File: .tmp/demo/marzigo-sticker-ad/out/marzigo-sticker-ad.mp4 in the main checkout. No new cost, no voice.
- 2026-12-30T17:15:50.6432115+05:00 — The public site refuses bakery examples (apps/www/src/data/topics/rules.ts), so a sticker ad meant for the site needs another business. Plumbers are on the home page.
- 2026-12-30T17:25:53.7632858+05:00 — Himesh liked the Marzigo ad and asked for a younger person. A third made-up person (about 30) was made on staging with the same general prompts: 5 images, $0.22, same face in all four expressions by eye. The story, words and music did not change, so one ad takes a new person by swapping four pictures and adjusting the layout.
- 2026-12-30T17:42:39.0421004+05:00 — Himesh: the weekly demo music stays with the weekly demo; an ad gets an existing track in a trending style, not a generated one. The Marzigo ad now uses a funk track from Mixkit whose license allows social posts and online ads (not TV or radio), with every cut moved to its beat. Chart songs on Instagram are licensed for personal use only, so a template must not put one inside a business video; it should offer licensed tracks and a version with no music.
- 2026-12-30T19:28:58.2440379+05:00 — Himesh asked for five video styles that could become templates for Marzigo users. Made as samples, each with its own look, person, colors and sound: clay (Larkspur Wellness Clinic), comic book (Copperline Plumbing), dark film (made-up barber), pixel game (Copperline hiring), and one that joins all four in 23 seconds (made-up gift shop). Files: .tmp/demo/video-templates/final in the main checkout. Cost: two short real clips on staging, $0.38.,Finding for the template plan: Marzigo has no sound effects tool today, so a template with effects needs a provider for them. Not decided yet which one.
- 2026-12-30T20:20:15.1172113+05:00 — Himesh rejected the first five samples because they advertised made-up shops: every video must sell Marzigo itself, cut fast, and use music and voices from Marzigo own tools.,Five new videos about Marzigo made (15 to 18 seconds, vertical, with voice): Zeke does six jobs, the clay neck joke, one day in a coffee shop, a pixel game against the to-do list, and the running boy in four worlds. Music, voices and coffee clips from Marzigo on staging (about 1.2 dollars), effects made in code, pictures from Codex. Checked: length, loudness, no frozen frames, words transcribed. Page saved as private in the Marzigo Library, public only after his yes.
- 2026-12-30T20:55:06.8993970+05:00 — Round three of the five Marzigo videos, after feedback that Zeke only smiled and the coffee film looked slow and fake: Zeke now has a live face (about a dozen expressions, blinks, eyes that move, a mouth that follows the voice) in videos 1, 3, 4 and 5.,Video 3 is new: a mug, a coffee machine and a jug talk in a coffee shop, no person in it. Pictures from the OpenAI image model inside Marzigo, voices and music from Marzigo on staging; no template feature is built yet.
- 2026-12-30T20:59:46.9610563+05:00 — Round three is finished and checked: length 15 to 17 seconds, even loudness, no frozen or black parts, spoken words confirmed by transcript. The private Marzigo page has the new version; the public link still shows round two until the owner says yes.
- 2026-12-30T21:07:46.0771461+05:00 — Version 2 page with the round three videos is public on Marzigo at the request of Himesh; the version 1 page keeps the earlier five videos.
- 2026-12-31T14:25:49.7658140+05:00 — Two more sample videos about Marzigo made at the request of Himesh, sent for review and not published: a tiny model street at night with a storyteller, and giant moving words that joke about marketing jargon. Pictures, voices and music came from Marzigo tools on staging.
- 2026-12-31T14:35:16.1382496+05:00 — The moving words video was remade after review because it was too long and its message was weak. The new one is 13 seconds and opens with the question When did you last post. Not published.
- 2026-12-31T14:39:19.0724295+05:00 — The 94 days video now has two different voices, one for the person who asks and one for the shop owner, after review found both sounded the same. It is 14 seconds. Not published.
- 2026-12-31T14:43:56.3839736+05:00 — The tiny street video and the 94 days video are public on their own version 3 page, after a yes from Himesh. The version 1 and 2 pages are unchanged.
- 2026-12-31T14:57:18.5438253+05:00 — All seven Marzigo videos are on one public page, each with a full-quality download. The older pages are unchanged.
- 2026-12-31T15:30:38.8972449+05:00 — Made a clickable design of the public video templates page and a build plan, both private artifacts for review: a template is our drawing code with blanks, about 0.09 to 0.32 dollars a video. Drawing on our servers needs an owner yes (D865). Nothing built in the product yet.
- 2026-12-31T16:06:42.1906471+05:00 — Codex reviewed the template plan twice and found real gaps. The plan now has a foundation for future templates (one engine, each template a folder), says what stays the same as the sample, and lets people change color, font, sounds or music later. Next is a yes for a staging trial with 94 days ago.
- 2026-12-31T16:41:58.9342874+05:00 — Himesh wants videos edited on our server. The plan now covers template changes first, then editing any video on the same server with the edit plan format we already have. The owner has to replace D865 first.
- 2026-12-31T16:54:20.0252552+05:00 — Himesh suggested reusing music, artwork and other parts across customers. The plan now has one shared shelf and shared voice lines, which brings 94 days ago to about 0.09 dollars a video.
- 2026-12-31T16:57:25.7624146+05:00 — Himesh asked to lock the models, voices and settings of each template so it works with other names. The settings of all seven videos are saved as recipes, and the plan has a 20 business test before a template goes live.
- 2026-12-31T16:59:31.7678491+05:00 — Task rebound: The ticket grew from the sticker skill to video templates; the old branch was never created
- 2026-12-31T17:05:57.7829753+05:00 — marzigo-video 1.5.0 has references/starting-points.md; Codex review found 8 issues and all were fixed; skill build check passes and 522 of 524 routing cases stay first, as before,Both public design pages updated with the login or one-line flow and with everything changeable
- 2026-12-31T17:07:52.2286767+05:00 — Skill work is commit 5c1a56b98 on branch feat/thecmo-383-video-starting-points in worktree .worktrees/thecmo-383, not pushed; this record stays bound to the main folder because that folder is still active
- 2026-12-31T18:06:37.4195130+05:00 — Opus and Fable reviewed the build plan again and both said build with changes. Part 1 is built and committed on feat/thecmo-383-video-templates in .worktrees/thecmo-383-build, not pushed: packages/video-templates makes a finished video from "94 days ago" and a business own words.,Checked by drawing on the laptop: 14.13 s video in about 26 to 35 s, -14.1 LUFS, sound within 0.3 dB of our finished ad, two drawings identical, longest and widest words stay on screen, failed runs leave no browser, folder or broken video. Two Codex reviews found real issues, all fixed or answered. Tests, typecheck and lint have not run: they wait for CI.
- 2026-12-31T19:13:09.1517461+05:00 — Made one sample reel with the Sticker reel style file that Khaja Samiuddin shared (made-up dog groomer, 23 seconds) and published it on its own public Marzigo page at Himesh's request.
- 2026-12-31T20:12:06.8007990+05:00 — Sami shared a Sticker reel style file; Himesh asked on 2026-12-31 to turn all eight finished videos into templates, with a public page, a page in the app, reviews at extra-high effort and merges when green,PR 944 (draft): the video skill knows the eight templates by name and can break down an example video
- 2026-12-31T20:51:09.5851565+05:00 — PR 944 merged at 20:37 PKT after all checks were green. It is not in a release yet.
- 2026-12-31T20:51:20.1684504+05:00 — PR 946 (eight templates) and PR 947 (pages) are open drafts, both waiting for CI. Himesh said yes on 2026-12-31 to merging them one at a time once every check is green and the reviews are done. Production keeps the pages hidden until customers can make a template, which needs an owner yes on D865.
- 2026-12-31T21:27:51.4939251+05:00 — PR 946 merged at 21:18. PR 947 now sits on main and waits for its last checks; Himesh asked to merge both when they are green.
- 2026-12-31T21:27:53.6854218+05:00 — Next, not started: customers make a template on the server (needs a yes from Sami on D865 and Chromium in the server image), then open the pages in production. Sami has not given a verdict on the Sticker reel yet. Sound was not checked by ear.
- 2026-12-31T21:28:28.2788736+05:00 — Change-request branch mismatch accepted: The record was claimed on main before the work had a branch; PRs 944 and 946 are merged and 947 is the last one.
- 2026-12-31T22:29:35.0097440+05:00 — Himesh asked to merge PR 947 as soon as it is green, then to improve the video player in a new PR on top of it.
- 2026-12-31T22:40:04.0773648+05:00 — PR 947 merged at 22:39 with every check green, end-to-end tests included. Not released; production hides the pages.
- 2026-12-31T22:41:27.9328434+05:00 — Change-request branch mismatch accepted: One task with several pull requests: 944, 946 and 947 are merged, 951 is the video player on its own branch
- 2027-01-01T11:04:31Z — Change request merged.
- 2027-01-01T16:09:21.0000838+05:00 — Summary edited after the task closed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

The big video on a template's page, and on top of the app's Templates page, no longer shows the browser's own controls.

- It plays while the mouse is on it.
- One slim bar comes up with three things: pause or resume, a slider to move through the video, and the sound.
- The sound choice is the same one the small videos use, so it is kept everywhere.
- Paused by hand, it stays paused when the mouse comes back. Started by hand, it plays on when the mouse leaves.
- On a phone the bar is always there. The video starts silent, and a tap gives sound.
- With "less motion" on, nothing starts by itself, and the buttons still work.

The website and the app share one player and one look (`clip.ts` and `controls.css` in `packages/video-templates`, D1509). Production still shows none of these pages (D1502).

Gone with the browser's controls: full screen and the captions menu. The videos draw the spoken words in the picture, and the captions file stays.

## How to test

1. Open `/templates/clay-neck` on the Preview and move the mouse over the big video. It plays, and the bar shows.
2. Press the speaker, then drag the slider. The picture follows your hand, and the video goes on when you let go.
3. Press pause, move the mouse away and back. It stays paused.
4. On a phone, tap pause, play and the speaker.
5. In the app, open `/app/templates?use=clay-neck` and do the same.

## Checks

- `tests/templates/templates.e2e.ts` has a new test for the bar on the website, and the app test uses it too.
- 115 cases of the real player pass in a headless browser: mouse, drag, keyboard, touch, less motion, refused sound, the browser's own video menu, open menus.

- Three extra-high reviews. Every point is fixed but one: a pause from the browser's own menu is forgotten when the mouse leaves within the same few milliseconds.

## Follow-ups

None.

No release note: production does not show these pages yet.

<!-- engineering-memory:change-description:end -->
