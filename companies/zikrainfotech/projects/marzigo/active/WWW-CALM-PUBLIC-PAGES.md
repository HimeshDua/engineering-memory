<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "WWW-CALM-PUBLIC-PAGES",
  "title": "Calm landing port and public page polish",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "www/calm-public-pages",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/www-calm-public-pages",
  "claimId": "f8db6664-896b-4494-ad5a-0b57484dacae",
  "startedAt": "2026-12-14T19:04:17.1019589+05:00",
  "updatedAt": "2026-12-14T16:42:53Z",
  "completedAt": null,
  "fixCount": 3,
  "relatedTaskIds": [],
  "overlapDecision": "Visual redesign of the landing jobs grid, hub, steps and header plus public page polish. PR 735 only edits copy strings in setupSteps, hero, FAQ and page description; this task keeps those strings and does not edit Hero or Faq. PR 737 edits share viewer.ts; this task does not edit viewer.ts.",
  "changeRequest": {
    "provider": "github",
    "id": "742",
    "url": "https://github.com/marzigo/marzigo/pull/742",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "www/calm-public-pages",
    "title": "Calm public and fallback pages (D1160)",
    "updatedAt": "2026-12-14T16:42:53Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# WWW-CALM-PUBLIC-PAGES: Calm landing port and public page polish

## Summary
<!-- engineering-memory:summary:start -->
marzigo.com and the Worker fallback pages now share one calm look: the approved landing jobs grid, hub, steps and header, quiet page heads, plain cards with no blue glows or hover lifts.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The owner approved a calm landing artifact and asked that every marketing, public and fallback page match it; the live pages used heavy sky glows, glass cards, blue drop shadows and hover lifts.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1159: one calm look for the landing, inner pages and Worker fallback pages,Step list uses h3 > button with a stretched ::after, since a button cannot hold a heading,Shared fixes live in site.css (.mz-hero--page, .mz-hero--calm, .mz-card, .mz-job) so inner pages change together,Share viewer, hosted forms and /s/ pages left out (another PR edits the viewer)
- Decision renumbered D1159 to D1160: PR 741 merged first with D1159; older commit messages keep the old number
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. Landing: jobs grid, hub picture, pinned steps and scrollspy header ported from the approved artifact,2. Inner pages: quiet head, calm cards and panels, no hover lift or sliding arrows (D998),3. Worker pages: chrome drops aurora, glows, badge dots and the blue button glow; notice card flattened; brand-tint token copied into tokens.ts
2. 4. Web app not-found, error and reload screens: Zeke on the ground, one action, offline line with Try again,5. Review fixes: space tokens, no-JS header and steps, step race, pill remeasure, hub replay, dark-safe drop, hairline server card,6. Copy audit round 1 and 2 applied; pricing shared-line hoist tried and reverted (it hid paid rows)
3. 7. Home hero, Spring facial week demo, Say and film intro ported from the approved artifact after owner review; teal main buttons site wide; first hero runs under the clear header (no seam); share viewer e2e pin follows the new notice text
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/www home components, scripts and styles (site, front, pricing, connect, med-spas),packages/core/src/pages/chrome.ts, tokens.ts, share/headers.ts; apps/app/src/connector/consent.ts,tests/landing/landing.e2e.ts
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- astro check 0 errors; Biome clean on changed files,Vitest: core pages and share 46, ui tokens 9, app test:site 44, app library, connector and share 145, all pass,Landing e2e against a static build: 22 pass; /health fails only because the static server is not cmo-app
- tsc 0 errors: app, public, core, web, tests; Biome clean on 38 changed files,Landing e2e on a static build: 66 to 70 pass per run; only app-Worker checks fail (health, headers, /app deep link),Vitest: app test:site 44, connector 133, library upload 4, web router 7, core share and pages 46
- CI check job on PR 742 head 22cd977ae: pass (typecheck, lint, build, all tests, contracts, skills); first run failed on a blank line in pricing.astro
- Hero port: astro check 0, biome clean repo wide, test:site 44 pass, landing e2e 49 of 50 on a static build (only /health); Preview e2e before the port: 356 pass, 5 fail, 4 of them also red on other PRs
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-14T19:04:17.1019589+05:00 — Task claimed.
- 2026-12-14T19:04:17.6049107+05:00 — Unplanned: not tied to a project goal
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

One calm look for every marketing, public and fallback page (D1160), then two copy audits that cut repeats and filler.

**Landing (approved artifacts, ported)**
- Jobs grid: seven tiles, one small real object each; the descriptions stay for screen readers.
- One place for your AI: AI apps wired to Marzigo and the accounts, with "You approve before anything goes live" on the Marzigo card.
- How it works: a pinned stage beside the five steps. Each step is a heading with a button that picks its scene.
- Header: clear at the top, glass once the page scrolls. On the home page one sliding pill marks the section in view.

**Inner pages** (pricing, guides, legal, crawler, 404, med spas)
- A quiet head that fades from the faintest blue.
- Plain cards with a hairline and a soft neutral drop, in place of blue glows.
- No hover lift or sliding arrows (D998).

**Fallback pages**
- Worker pages (share notices, upload page, sign-in error): no aurora, glow, badge dots or blue button glow; icons sit on soft square tiles; one calm arrival.
- Web app not-found, error and reload screens: Zeke on the page's own ground, one action. A request that never reached Marzigo says so and offers "Try again".

**Copy audits** (round 1, fix, round 2, fix)
- Repeated approval lines, filler subheads, eyebrow pills, a badge dot, a sparkle icon and tracked caps are removed.
- A 503 short link now says links are down, not turned off.
- Upload counts use plurals ("1 more minute").
- The sign-in error shows no raw OAuth code and one next step.
- Guides for agents that need every tool show `/mcp/full` on top.
- The footer drops its duplicate links.
- Legal pages get their phone padding back, and crawler code blocks are readable in light mode.

## How to test
- `cd apps/www && astro check && astro build`, then open `/`, `/pricing`, `/guides/hermes`, `/for/med-spas`, `/privacy`, `/crawler` and `/404`. Check each in light and dark, at 375 px and on a desktop.
- On the home page, scroll through "How it works" on a desktop. Each step should light up in order, and the header pill should follow the sections.
- Turn JavaScript off. The header keeps its glass, and all five step texts show.
- e2e: `tests/landing`, `tests/shell/shell.e2e.ts` (the not-found screen and axe), `tests/connector/consent.e2e.ts`.

## Checks run locally
- `tsc --noEmit` on app, public, core, web and tests: 0 errors. Biome is clean on the changed files. `astro check`: 0 errors.
- Vitest: app `test:site` 44, connector 133, library upload 4, web router 7, core share and pages 46. All pass.
- Landing e2e against a static build: 66 to 70 pass per run. The only failures need the app Worker (`/health`, security headers, the `/app/` deep link), so CI covers them.
- Not run locally: the shell, connector and upload e2e (they need `pnpm dev`).

## Owner calls (left unchanged on purpose)
- Hero facts "Nothing goes live without your approval" and "$0 to start", and the "Already have an account? Sign in" line. Code comments and tests mark these as the owner's wording (D855).
- The scroll-pinned "Say" sentence, the hero's "Works in" logo row and the length of the pinned steps track. The audits suggest cutting or shortening them; they are part of the approved landing.

## Knock-on for other PRs
- #735 (`launch/first-run-chatgpt`): home steps 2 and 3 keep main's text here, so that PR's new lines merge cleanly. The med spas jobs intro is now "Everything on this list works today." Keep #735's `{CHATGPT_PLAN_LINE}` after it when merging.
- #737 (share viewer): the viewer takes the new shared chrome (page ground, hairline card, square icon tiles, the arrival) through `chromeCss`. Its own file is untouched.

## Decision number
- This change is D1160. Older commit messages on this branch say D1159; that number went to the site audit fixes (#741) that merged first.

## Follow-ups
- Screenshots for the weekly demo: before and after of the home page, pricing and a fallback page.

<!-- engineering-memory:change-description:end -->
