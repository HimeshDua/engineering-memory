<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-274",
  "title": "Landing page: show a med spa example instead of the bakery",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/landing-medspa-examples",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/landing-medspa",
  "claimId": "201a9b56-8f61-45be-b252-3cd52e478271",
  "startedAt": "2026-12-16T16:10:46.2310115+05:00",
  "updatedAt": "2026-12-16T16:54:28.6245356+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Only swaps the bakery example on the home page for Larkspur; PRs 599 and 772 touch no apps/www files; other hits are past landing tasks",
  "changeRequest": {
    "provider": "github",
    "id": "773",
    "url": "https://github.com/marzigo/marzigo/pull/773",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "feat/landing-medspa-examples",
    "title": "THECMO-274: Landing page shows a med spa example instead of the bakery",
    "updatedAt": "2026-12-16T11:54:13Z",
    "mergedAt": null,
    "closedAt": null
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
Not recorded yet.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- None recorded.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- astro check 0 errors; biome on edited files clean; browser check desktop and 375 px, no overflow; light mode not checked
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

To add: the email tile, the film after play, and the header switch in both themes.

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

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1800014052&installation_model_id=444514&pr_number=773&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F773&variant=show_it_working&signature=88dc302f220ce8b51a93365b190313639792cf8247751c249c9be0cfa3d85772"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/773?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
