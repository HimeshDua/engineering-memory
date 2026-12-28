<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "WEBSITE-ASTRO-PATH",
  "title": "Website path: build the site from the approved design",
  "status": "superseded",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "web/astro-site-path",
  "worktree": "/home/hems/projects/marzigo/.worktrees/astro-site-path",
  "claimId": "7f2880ad-c8f0-4e55-8fef-7a97212f98a0",
  "startedAt": "2026-12-08T17:41:00.7207581+05:00",
  "updatedAt": "2026-12-28T23:19:24.8334850+05:00",
  "completedAt": "2026-12-08T18:45:08.0284133+05:00",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "PR 537 fixes the live site-edit flow (marzigo-website, site tools). This task adds a new build skill, the web-design routing rule and a plan update; it does not change marzigo-website or the live site tools.",
  "changeRequest": {
    "provider": "github",
    "id": "649",
    "url": "https://github.com/marzigo/marzigo/pull/649",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "web/astro-site-path",
    "title": "Website build path: recommend Astro by default, build it from a coding app (D991)",
    "updatedAt": "2026-12-08T18:17:01Z",
    "mergedAt": "2026-12-08T18:13:08Z",
    "closedAt": "2026-12-08T18:13:08Z"
  }
}
engineering-memory:metadata:end -->

# WEBSITE-ASTRO-PATH: Website path: build the site from the approved design

## Summary
<!-- engineering-memory:summary:start -->
Marzigo now recommends one website build path to each owner, with a new Astro site in their own GitHub and Cloudflare as the default, and can build it today from a coding app.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The owner setup flow matched the Launch OS agency process until the build: web design listed builder, developer and an unready hosted path with no recommendation, so no path built an Astro site.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D991: Astro in the owner own accounts is the default; first match wins (store, developer, no rebuild, builder, Astro); decided at the plan step, confirmed at website-2.,No new marzigo-astro-site skill: code-repo.md already ports Launch OS dev-plan and dev-build; extending it avoids duplicate routing.,Chat-app path (c) stays not ready until site.setup, site.add_image and site.check ship.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- skills/marzigo-web-design (SKILL.md, references/build-path.md new, code-repo.md, questions.md, evals),skills/marzigo-setup (SKILL.md, references/framework.md),docs/decisions.md D991, docs/progress.md, generated skill index
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- pnpm skills:check passed (117 skills).,pnpm skills:eval -- website: 35 of 35 cases, routing 21 of 21 (100 percent).,skills vitest 62 of 62; packages/core test/skills.test.ts 50 of 50; biome clean on changed files.
- Codex gpt-6.1-sol medium review found 3 real P2 issues (saved builder blocks site.get connect link; planned c overwrote the active path; no-rebuild route lacked the required preview); all fixed and rechecked.
- Codex gpt-6.2-sol medium review of PR 649 found 7 real issues (4 high: deploy before yes, connect success condition, path picked too late, missing inputs for a move); all fixed in be0129c7a; skills check, website eval 35 of 35, skills vitest 62 of 62.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-08T17:41:00.7207581+05:00 — Task claimed.
- 2026-12-08T17:50:50.3649035+05:00 — Committed c5232927e on web/astro-site-path (not pushed, no PR). Follow-up chips filed: site tool descriptions, setup map handoffs, form embed lead message. Next: chat-app path (site.setup base files, site.add_image, launch-grade site.check, site.write cap).
- 2026-12-08T18:45:08.0284133+05:00 — Task closed as superseded: Moved into ticket THECMO-207 (Astro Build), which adopts PR 649 and links the child PRs.
- 2026-12-28T23:19:24.8334850+05:00 — Change request state refreshed: draft to merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

Marzigo now recommends one website build path to each owner, and a new Astro site in the owner's own GitHub and Cloudflare is the default (D991).

- **Routing rule.** `marzigo-web-design/references/build-path.md` (new) recommends one path and offers one other. First match wins: a store platform for a business that sells online, the developer package when the owner has a developer, no rebuild when the current site works and the goal is search, the owner's builder when they want to edit pages by hand, and otherwise path (c), Astro. The plan step (intake-2) makes the recommendation; website-2 confirms it, because the path changes addresses and redirect files at seo-4 and seo-6.
- **Path (c) in coding apps.** `references/code-repo.md` (the Launch OS `dev-plan` and `dev-build` port) now covers the owner as well as a developer: commands and settings come from the live Astro and Cloudflare docs at the time of use, forms use the Marzigo embed (no keys on the site), and the finished site is connected to Marzigo (`website_platform` saved as `custom`, then `site.get` until `connected`) so later edits run through `marzigo-website`.
- **Path (c) in chat apps stays not ready yet** until `site.setup`, `site.add_image` and `site.check` ship. The owner's actual pick is saved; a wish for (c) later is a separate note.
- **Path (c) relabelled** "a new site Marzigo builds in the owner's own GitHub and Cloudflare" (was "Hosted by Marzigo"), matching D70.
- **No rebuild** closes website-2 and website-3 on the live site and marks launch-1 and launch-2 "not needed".
- **Website setup type** gains a short facts sheet, since page copy and QA check against it.

No new `marzigo-astro-site` skill: it would duplicate `code-repo.md` and split "build my website" between two skills.

## How to test

1. `pnpm skills:check`
2. `pnpm skills:eval -- website` (new route case `build-new-site`; `build-paths` content case checks the new wording)
3. In Claude Code with Marzigo connected: "build me a new website for Copperline Plumbing". Expect one recommendation (a new site on your own Cloudflare) with one alternative, then the code-repo build.

Checks run locally: `pnpm skills:check` (117 skills), `pnpm skills:eval -- website` (35 of 35 cases, routing 21 of 21, 100 percent), skills vitest 62 of 62, `packages/core` `test/skills.test.ts` 50 of 50, Biome on changed files. Full `pnpm check` not run locally (no TypeScript changed); the draft check job runs it. One independent review (Codex, read-only) found 3 issues, all fixed.

## Follow-ups

- Site tool descriptions that promise more than the code does (`site_create` references, `site.status` check for whole-file writes, `site.domain_connect` approval, `site.rollback` wording, `site.check` title).
- Setup map handoffs: one lead event name (`generate_lead`), launch-1 needs, `setup:local` produced twice, `marzigo-social-profiles` metadata, reminders `schedule.create` refuses, a build check that reads `framework.md`.
- Form embed: a submitted message so a site can fire its lead event.
- Chat-app path (c): `site.setup` with base files (also behind the card 64 Deploy button), `site.add_image`, a launch-grade `site.check`, and a higher `site.write` file limit.
- Keep one token file (`brand-tokens.json`).

## Spec questions

- `plan/decisions.md` has no entry for Astro as the default build path; D991 records it in `docs/decisions.md`. Add a plan decision in a plan PR?
- Card 64: keep the Deploy button, built from the same base files `site.setup` will install, and drop the "Z360" wording?

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1799327397&installation_model_id=444514&pr_number=649&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F649&variant=prove_it_works&signature=edaf661441a7d8fc1e201c3666c25815ad542575cb8b29d0b833f6759252e65c"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/649?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
