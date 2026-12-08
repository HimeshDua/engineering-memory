<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "WEBSITE-ASTRO-PATH",
  "title": "Website path: build the site from the approved design",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "web/astro-site-path",
  "worktree": "/home/hems/projects/marzigo/.worktrees/astro-site-path",
  "claimId": "7f2880ad-c8f0-4e55-8fef-7a97212f98a0",
  "startedAt": "2026-12-08T17:41:00.7207581+05:00",
  "updatedAt": "2026-12-08T17:50:50.3649035+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "PR 537 fixes the live site-edit flow (marzigo-website, site tools). This task adds a new build skill, the web-design routing rule and a plan update; it does not change marzigo-website or the live site tools.",
  "changeRequest": null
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
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-08T17:41:00.7207581+05:00 — Task claimed.
- 2026-12-08T17:50:50.3649035+05:00 — Committed c5232927e on web/astro-site-path (not pushed, no PR). Follow-up chips filed: site tool descriptions, setup map handoffs, form embed lead message. Next: chat-app path (site.setup base files, site.add_image, launch-grade site.check, site.write cap).
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
