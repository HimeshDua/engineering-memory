<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-274",
  "title": "Landing page: show a med spa example instead of the bakery",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/landing-medspa-examples",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/landing-medspa",
  "claimId": "201a9b56-8f61-45be-b252-3cd52e478271",
  "startedAt": "2026-12-16T16:10:46.2310115+05:00",
  "updatedAt": "2026-12-28T23:19:10.2051443+05:00",
  "completedAt": "2026-12-16T17:40:19.5647997+05:00",
  "fixCount": 6,
  "relatedTaskIds": [],
  "overlapDecision": "Only swaps the bakery example on the home page for Larkspur; PRs 599 and 772 touch no apps/www files; other hits are past landing tasks",
  "changeRequest": {
    "provider": "github",
    "id": "773",
    "url": "https://github.com/marzigo/marzigo/pull/773",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/landing-medspa-examples",
    "title": "THECMO-274: Landing page shows a med spa example instead of the bakery",
    "updatedAt": "2026-12-16T12:35:53Z",
    "mergedAt": "2026-12-16T12:35:51Z",
    "closedAt": "2026-12-16T12:35:51Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-274: Landing page: show a med spa example instead of the bakery

## Summary
<!-- engineering-memory:summary:start -->
The home page now shows only one example business, the fictional Larkspur Med Spa, in place of the bakery and the other businesses, with a clearer email tile and a film player whose own controls work.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Campaigns target med spas, but the home page mixed a med spa hero with bakery, plumber and candle shop examples further down, which looked unplanned. Owner review in the session added: a weak email tile, film pills, a film button that blocked YouTube controls and double click full screen, and no theme switch.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Examples were added section by section using the four repo fixture businesses, with no rule that the public site follows one business. The film button stayed layered over the player after it started.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1198: the public site example is named Larkspur Med Spa (home, med spa page and their tests); app code, seeds and fixtures keep Larkspur Wellness Clinic (1,266 mentions, separate change).
- Checked the name: no real business is called exactly Larkspur Med Spa (one real med spa in Larkspur, California has the town in its name).
- Film: In the film pills removed; the round button only starts the film, then is removed so YouTube owns pause and full screen.
- D1199: header and phone menu theme switch restored with owner OK, superseding D1176 from the day before; icons cross-fade and the page uses a view transition.
- Kept Shopify store in the accounts picture and store or customers wording on pricing, privacy and terms: they describe product scope, not an example business.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. Jobs grid, Steps and hero alt text use Larkspur Med Spa: new logo and glow facial picture, med spa near me rank map, facial review, clinic hours, gift card email, Glow facial offer ad, Members audience.
2. 2. Email tile rebuilt as the email as it lands: gift card picture, placeholder lines, audience switch and count on one row; send time hides on phones.
3. 3. Film pills and cast data removed; film button plays then leaves; pause and resume code and styles removed.
4. 4. Theme switch back in the header and phone menu with an animated icon swap and page cross-fade.
5. 5. Release note added; the site note no longer says there is no switch.
6. 6. CI fixes: med spa page site test and three landing e2e checks updated to the new wording.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/www/src/components/home: Jobs.astro, Steps.astro, HeroDemo.astro, Film.astro; components/Header.astro; components/med-spas Hero and Start comments
- apps/www/src/data: home.ts (filmCast removed), med-spas.ts (EXAMPLE_BUSINESS)
- apps/www/src/styles: front.css (email tile, film button), site.css (theme switch); scripts: theme.ts (new), site.ts, motion.ts; layouts/Base.astro (saved theme before paint)
- apps/www/public/brand/demo: larkspur-med-spa.svg (renamed), larkspur-gift-card.svg (new), glow-facial.svg
- tests/landing: landing.e2e.ts, jobs.e2e.ts, med-spas.e2e.ts; apps/app/test/med-spas-page.test.ts; docs/decisions.md D1198 and D1199; changes/ notes
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- astro check 0 errors; biome on edited files clean; browser check desktop and 375 px, no overflow; light mode not checked
- astro check 0 errors and Biome clean on all changed files.
- Site tests (apps/app vitest.site.config): 44 of 44 pass locally after an apps/www build.
- Landing e2e against the local dev server: 5 of 5 changed tests pass (grid, rank map, audience, film, theme switch).
- Browser: desktop dark and 375 px light, no sideways scroll; scan of all 18 public pages (text, meta, alt, JSON-LD, images) found no off-theme example.
- CI: check job green on eb77f45ca; preview e2e then failed 1 of 148 (old no med spa rule), fixed in e78b2d31e, rerun in progress.
- Independent review (Sonnet reviewer subagent): 2 stale e2e locators found and fixed. Not verified: a real double click to full screen in the YouTube player.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-16T16:10:46.2310115+05:00 — Task claimed.
- 2026-12-16T16:10:46.8406477+05:00 — Serves goal G1: Improve the landing page
- 2026-12-16T16:16:46.5771671+05:00 — Commit 0fe27f501 on feat/landing-medspa-examples (worktree .worktrees/landing-medspa): new Larkspur logo and glow-facial post picture, bakery logo and pumpkin pie picture removed; Jobs.astro social, reviews, holiday hours, med spa near me rank map and gift card email; Steps.astro credit and approve scenes.,Scan of every rendered public page (home, pricing, med spas, guides, legal, crawler, 404, sitemap), meta tags, JSON-LD, og image and film poster: only the film caption list (filmCast in apps/www/src/data/home.ts) still names the bakery.,Checks run: astro check 0 errors, biome on edited files clean, browser check at desktop and 375 px with no overflow. Light mode not checked.
- 2026-12-16T16:16:55.0686481+05:00 — Handoff: open question for Himesh, does the launch film show Juniper Street Bakery? If not, change the In the film caption; if yes, keep it.,Handoff: signed-in app screens (catalog art, connections art, automations, social connect placeholder) still use bakery examples; not public, possible follow-up.,Handoff: not pushed, no PR. Astro dev server for this worktree runs on 127.0.0.1:4374 (npx astro dev stop in apps/www).
- 2026-12-16T16:24:01.1131973+05:00 — Task resumed.
- 2026-12-16T16:28:20.7037096+05:00 — Second scan of every home section: ad tile Fall offer renamed Glow facial offer, email audience Regulars renamed Members (e2e locator and CSS hook updated). Hero, Say, Steps, Hub, pricing and FAQ already fit a med spa.,Checks: astro check 0 errors, Biome clean on edited files, browser check desktop and 375 px with no overflow; Members radio switches the count to 386.
- 2026-12-16T16:35:32.2881077+05:00 — Commit on feat/landing-medspa-examples: public example renamed Larkspur Med Spa (D1198, app fixtures keep the old name), email tile rebuilt with a gift card picture, film pills removed, film button plays then leaves so YouTube double-click full screen works.,Checks: astro check 0 errors, Biome clean on 12 changed files, browser check desktop dark and 375 px light, no overflow; film button removed after play.,Open: Himesh asked for a theme toggle in the nav; D1176 (owner, 2026-12-15) removed it, so asked before building.
- 2026-12-16T16:39:14.3308056+05:00 — Theme switch back in the header and phone menu (D1199, owner OK, supersedes D1176): animated sun and moon swap, page cross-fade via view transitions, choice saved across pages; e2e test restored to the switch version.,Checks: astro check 0 errors, Biome clean; browser: toggle sets and saves light and dark, choice kept on /guides/claude.
- 2026-12-16T16:49:37.4159386+05:00 — Scanned all 18 public pages (text, meta, alt, JSON-LD, images): no off-theme examples left; store and customers wording is product scope. Toggle present and working on every page, phone menu row OK at 375 px. Added the release note and fixed the site note that said there was no switch.
- 2026-12-16T16:51:34.9373280+05:00 — Merged origin/main (decisions.md order conflict resolved). Independent review (reviewer subagent, Sonnet): two stale e2e locators in jobs.e2e.ts (rank grid bakery wording, Regulars radio), fixed; no other findings.,Held before push: 4 local commits carry a Claude Co-Authored-By trailer against the owner rule; asked Himesh before rewriting them.
- 2026-12-16T16:54:28.6245356+05:00 — Trailers removed from 4 local commits with Himesh OK (backup branch backup/landing-medspa-trailers, same tree). Pushed and opened draft PR 773 against main.
- 2026-12-16T16:59:03.4034240+05:00 — CI check job failed: apps/app/test/med-spas-page.test.ts still expected Larkspur Wellness Clinic (rename search had covered only apps/www and tests/landing). Fixed; site tests 44 of 44 pass locally after an apps/www build; pushed.
- 2026-12-16T17:10:27.9006413+05:00 — Check job green on eb77f45ca (10m29s); PR 773 marked ready, so Preview and e2e start. Auto-fix on.
- 2026-12-16T17:19:15.9270905+05:00 — Preview e2e: 1 of 148 failed, landing.e2e.ts asserted the home page never says med spa (pre-ticket rule). Now asserts the grid shows Larkspur Med Spa and no other business. 5 changed landing e2e tests pass locally against the dev server; pushed.
- 2026-12-16T17:28:37.2667139+05:00 — CI on e78b2d31e: check, Preview and MCP Inspector green; landing e2e 37 of 37 green; one unrelated forms e2e (forms.e2e.ts:124, Paused badge) failed and had passed on the previous run with the same forms code, so reran the failed job.
- 2026-12-16T17:35:35.4459407+05:00 — PR 773 fully green on e78b2d31e: check, Preview, MCP Inspector and e2e (forms flake passed on rerun attempt 2); merge state clean. Handoff: waiting for Himesh review and merge; open question on the film four owners line.
- 2026-12-16T17:39:51.8587230+05:00 — Handoff: Himesh asked to close the task as completed. PR 773 open, all checks green, merge state clean, not merged (Himesh merges). Open: film line Four owners ask in plain words waits on what the film shows. Local leftovers: backup/landing-medspa-trailers branch and the www dev server on 4374.
- 2026-12-16T17:40:08.6973644+05:00 — Correction: PR 773 was merged by Himesh at 2026-12-16 12:35 UTC (merge commit 631c64a3d), all checks green. The previous entry saying not merged is wrong.
- 2026-12-16T17:40:19.5647997+05:00 — Task closed as completed: PR 773 merged with all checks green; public site follows Larkspur Med Spa.
- 2026-12-28T23:19:10.2051443+05:00 — Change request state refreshed: open to merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

The public pages now show one example business, the fictional **Larkspur Med Spa**, from top to bottom. Our campaigns target med spas, and the old mix of a med spa demo with a bakery further down looked unplanned.

**Home page, "What it does" grid**
- Social tile: a new Larkspur logo and a winter glow facial post with its own picture (the bakery logo and pumpkin pie picture are gone).
- Ads tile: "Glow facial offer" in place of "Fall offer".
- Reviews and holiday hours: a facial review and clinic hours in place of the bakery ones.
- SEO tile: the rank map is for "med spa near me".
- Email tile: rebuilt. It shows the email as it lands: a Larkspur gift card beside placeholder body lines, then the Everyone / Members switch with the contact count on one row. On a phone the send time hides so the name keeps one line.

**Home page, other sections**
- How it works: the credit and approve steps show Larkspur.
- Film: the "In the film" business pills are gone. The round button now only starts the film and then leaves, so the YouTube player's own controls work, including a double click to full screen.

**Every page**
- The light and dark switch is back in the header and in the phone menu (D1199, superseding D1176, owner OK). The sun and moon turn into each other, the page cross-fades to the new theme where the browser supports it and motion is allowed, and the choice is kept across pages.

**Name (D1198):** "Larkspur Med Spa" on the home page, the med spa page and their tests. App code, seeds and fixtures keep "Larkspur Wellness Clinic"; renaming those 1,200+ mentions is a separate change.

## How to test

1. `pnpm dev`, then open `/`.
2. Scroll through the page: every example shows Larkspur Med Spa, and nothing names the bakery, plumber or candle shop.
3. In the email tile, pick Members: the count changes to 386 contacts.
4. Press play on the film, then double click the video: it goes full screen.
5. Use the sun or moon in the header, then open `/pricing`: the theme you picked stays. At 375 px the switch is a row in the menu.

## Screenshots

None attached. Run the steps under How to test to see each change.

## Checks run

- `astro check`: 0 errors.
- Biome on every changed file: clean.
- Browser: desktop dark and 375 px light, no sideways scroll; the email audience switch; the film button leaves after play; the theme switch on home, pricing, the med spa page and a guide, plus the phone menu row.
- Not run locally: `pnpm check` and the e2e suites (CI runs them). The e2e locators for the ad tile and the film were updated.

## Follow-ups

- The film section still says "Four owners ask in plain words." It is right only if the film shows four businesses.
- Signed-in app screens (catalog art, connections art, automations, social connect placeholder) still use bakery examples.
- `CLAUDE.md` and `.claude/rules/copy.md` still list "Larkspur Wellness Clinic"; that stays right for fixtures.

## Plan updates

None.

<!-- engineering-memory:change-description:end -->
