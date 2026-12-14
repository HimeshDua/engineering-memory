<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "LAUNCH-WEBSITES-HONEST",
  "title": "Honest website skills and share link previews",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "launch/websites-honest",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/launch-websites",
  "claimId": "4ba110ed-abb0-4d5c-9436-eed0072874f5",
  "startedAt": "2026-12-14T18:09:44.7636726+05:00",
  "updatedAt": "2026-12-14T13:49:43Z",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Launch audit fix for one area; files kept apart from open PRs 720 to 725 and the other launch branches",
  "changeRequest": {
    "provider": "github",
    "id": "737",
    "url": "https://github.com/marzigo/marzigo/pull/737",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "launch/websites-honest",
    "title": "Launch websites: honest build path in chat apps, link cards for shared pages",
    "updatedAt": "2026-12-14T13:49:43Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# LAUNCH-WEBSITES-HONEST: Honest website skills and share link previews

## Summary
<!-- engineering-memory:summary:start -->
A founder in a chat app is no longer steered to a website path that does not work there, a builder site gets a clear next step, and shared pages show a link card when pasted into chats while keeping the sign-in code warning.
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
- D1140: new site defaults to a builder in chat apps and to Astro in Claude Code or Codex until site.setup ships; site.add_image listed as ready,D1141: viewer og and twitter tags from public data only (business name); og:image only for raster shares,D1142: shorter two-line share bar keeping the D1085 sign-in code warning,D1143: builder site (not_on_github) gets the fix list plus a live-page check after changes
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
- Worker: app share 31, skills 74, website evals 38 of 38 and routing 21 of 21, tsc and biome clean,Lead review: build path matches the Astro note; crawlers get og:image (no Sec-Fetch-Dest document); fixed stale setup framework line, setup evals 28 of 28 and routing 5 of 5; files.e2e edit not run
- Opus high rereview: P2 robots.txt blocked preview bots from /s/, P3 AVIF card, description on files, 35-word limit, build-path rows; all fixed; robots 10, share 31, skills 80, website evals 38
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-14T18:09:44.7636726+05:00 — Task claimed.
- 2026-12-14T18:09:45.6661863+05:00 — Unplanned: not tied to a project goal
- 2026-12-14T18:32:57.5955860+05:00 — Commits df9d7d271, 2640194a8, 239e4c191 on launch/websites-honest; not pushed
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed for owners

- **The website path is honest in chat apps.** For a new site, the web design skill now defaults to a simple builder the owner picks when it runs in a chat app, and to a new Astro site in the owner's GitHub and Cloudflare when it runs in Claude Code or Codex. Astro becomes the chat default once `site.setup` ships. `site.add_image` is listed as ready. (D1140)
- **A builder site gets a next step.** For a site not on GitHub, the website skill offers the fix list, then reads the live page after the owner's changes and says which ones show. (D1143)
- **Shared pages show a link card.** The viewer adds `og:title` ("Shared by <business>"), `og:description`, `twitter:card`, and `og:image` for a shared picture. Only JPEG, PNG, GIF and WebP get an image. Production robots.txt lets Slack, X, LinkedIn, Facebook and Discord preview bots read `/s/`, and keeps `noindex`. Page names stay out of the card, since a free account could put sign-in words in it (D1085). (D1141)
- **A shorter share bar.** "Shared by <business>" over "Never enter a Marzigo sign-in code here." The D1085 redirect is unchanged. (D1142)

No price change. No migration.

## How to test

1. Share a Library page and paste its link into WhatsApp on the Preview: a card with "Shared by <business>". A shared PNG shows the picture. Slack and X read robots.txt, which blocks every bot on a Preview, so check them on production after release.
2. Open the shared link at 375 px: the bar has two short lines and the sign-in code warning.
3. Ask the web design skill for a new site in a chat app: it recommends a builder and offers Claude Code or Codex for Astro.

## Screens changed

- Share viewer bar and the preview wrapper line.

Screenshots: to add from the Preview.

## Checks run

- apps/app `share.test.ts` 31 (new link preview test: escaped title, absolute image link, warning kept, `noindex` in meta and header), `robots.test.ts` 10; skills 80 after merging main; website evals 38 of 38, routing 21 of 21; setup evals 28 of 28, routing 5 of 5; `tsc` and Biome clean.
- Not run: e2e (`tests/files/files.e2e.ts` bar text updated), `pnpm check`, a browser.

## Review

Opus 5.5 high reviewed the branch: no P1. Fixed: robots.txt blocked the preview bots from `/s/` (P2), AVIF in the large card, "made this page" on a picture, the 35-word limit for a builder with no name, and the chat-app note on three build path rows. Then merged main.

## Follow-ups and questions

- A large shared picture may be over WhatsApp's image limit. A public resized copy needs a new route.
- Pages have no image in the card, since no picture of an HTML page exists.

<!-- engineering-memory:change-description:end -->
