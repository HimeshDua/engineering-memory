<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-207",
  "title": "Astro Build",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "web/astro-site-path",
  "worktree": "/home/hems/projects/marzigo/.worktrees/astro-site-path",
  "claimId": "c618e92f-adc5-4f64-93a5-5a9b96e959f7",
  "startedAt": "2026-12-08T18:52:01.8828689+05:00",
  "updatedAt": "2026-12-08T22:56:55.5409041+05:00",
  "completedAt": null,
  "fixCount": 11,
  "relatedTaskIds": [],
  "overlapDecision": "Umbrella ticket for the Astro website path. Adopts PR 649 from the superseded WEBSITE-ASTRO-PATH record. PRs 652 and 653 and the site tool descriptions task are follow-ups of this ticket and keep their own records. PR 537 fixes the live site-edit flow, not the build path.",
  "changeRequest": {
    "provider": "github",
    "id": "649",
    "url": "https://github.com/marzigo/marzigo/pull/649",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "web/astro-site-path",
    "title": "Website build path: recommend Astro by default, build it from a coding app (D991)",
    "updatedAt": "2026-12-08T16:50:46Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-207: Astro Build

## Summary
<!-- engineering-memory:summary:start -->
Marzigo now recommends one website build path to each owner, with a new Astro site in their own GitHub and Cloudflare as the default, and can build it today from a coding app; follow-up PRs fix the setup map handoffs, let the form embed report a lead, and make site tool descriptions match the code.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The owner setup flow matched the Launch OS agency process until the build: web design listed builder, developer and an unready hosted path with no recommendation, so no path built an Astro site. A grill with three subagents also found broken setup map handoffs, a form embed that cannot fire a lead event, and site tool descriptions that promise more than the code does.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The build step had no routing rule and no owner-facing Astro path; code-repo.md covered only a developer. The setup map was hand-kept with no build check, the embed frame posted no message to its parent page, and site tool descriptions were written ahead of the code.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D991 (PR 649): Astro in the owner own GitHub and Cloudflare is the default; first match wins: store, developer, no rebuild, builder, else Astro; picked at the plan step (intake-2) before seo-4, saved as "website build path" (a, b, c or none), never in website_platform.
- No new marzigo-astro-site skill: code-repo.md already ports Launch OS dev-plan and dev-build; a second skill would split routing.
- Path (c) works in a coding app now; in a chat app it stays not ready until site.setup, site.add_image, site.preview and site.check ship. A later wish for (c) is a separate note "website build later: c".
- Path (c) builds on a non-production branch with branch previews; nothing reaches production before the owner yes at launch.
- D992 (PR 652): setup map tags match skill metadata, enforced by a build check that parses framework.md.
- D993 (PR 653): the hosted form frame posts cmo:form:submitted (form key only) to the pinned parent origin after a stored, non-spam, non-test lead, so the site fires generate_lead.
- D996 (site tool descriptions, no PR yet): renumbered from D992 because D994 and D995 are on the THECMO-195 branches.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. PR 649 (web/astro-site-path, D991): build-path.md routing rule, code-repo.md path (c) for owners, web-design 1.2.2 and setup 2.6.1 updates, framework.md website rows, decisions and progress.
2. PR 649 review round 1 (Codex gpt-6.1-sol, wrong model): saved builder blocked the site.get connect link, so path (c) saves website_platform as custom first; a planned (c) overwrote the owner pick, so it became a separate note; the no-rebuild route lacked a preview.
3. PR 649 review round 2 (Codex gpt-6.2-sol medium, commit be0129c7a): deploy before the yes fixed with branch previews; connect success is no connection error then live_url check; path picked at intake-2; Website setup type gains seo-2 for moves and the inventory; none routing; form allowed_domains on the preview host; D991 names site.preview; a contrast-line sample removed.
4. PR 652 (skills/setup-map-tags, D992): seo-pack lead event is generate_lead; site-launch (launch-1) needs setup:web-qa and setup:seo-pack; seo-7 split so setup:local is saved once; social-profiles is launch-3 with metadata; reminders schedule.create refuses removed; skill build checks framework.md against step metadata.
5. PR 653 (forms/embed-submitted-event, D993): embed redirect names the submission; the thank-you page posts the message once to the parent origin; Codex gpt-6.2-sol review fixed a fake-lead path and a script-cache finding was rejected.
6. Site tool descriptions (catalog/site-tool-descriptions, D996): descriptions match the code; Codex gpt-6.2-sol medium review fixed 5 findings and rejected 1; PR not open yet.
7. Flow-test fixes in PR 649 (c90957ac6): saved path read first, path change with supersedes and read-back, no-rebuild finish rule, path (c) go-live switch, fixed preview host for allowed_domains, real browser form test and lead listener, working files under docs/, project.buildPlatform, seo-6b and short seo-1 first in the Website type, unready site tools out of tool lists.
8. Sol medium review fixes in PR 649 (a237abbd9): hide every workers.dev address before the first push, pin the commit behind the approved preview, way back is the pre-switch production commit, lead listener optional until marzigo-forms has it, no-rebuild ends a Website setup, quick pack always has url-inventory.csv, ask platform for path (b).
9. PR 652 (4b0d8df05): brand-3 needs the facts sheet and Everything runs seo-1 before brand-3 with brand before SEO copy; setup loads the row skill with skills_get; short brand-3 and brand-7 versions; validator checks every row via metadata.steps, each setup type order, unlisted steps, ranges and conditional steps; Website setup ends at launch-2.
10. PR 653 (53cabc852): thank-you page renders at once; the frame POSTs a same-origin lead route that claims the one-use message with an atomic D1 update (migration 0091 adds form_submission.parent_notified_at), retries wait for about 17 s and resumes after reload; origin and allowed parent checks; per-IP rate limit; listener snippet guards gtag and consent; forms.test proves intake only.
11. PR 654 (0f6eea7f5): main merged and decision renamed D996 to D997; site.write refuses astro.config.* and binary paths and any existing non-text file; descriptions match the code.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- PR 649: skills/marzigo-web-design (SKILL.md, references/build-path.md new, code-repo.md, questions.md, evals), skills/marzigo-setup (SKILL.md, references/framework.md), docs/decisions.md D991, docs/progress.md, generated skill index and skill map.
- PR 652: skills/marzigo-setup framework.md and setup-map build check, skill metadata tags, docs D992.
- PR 653: apps/public hosted form embed redirect and thank-you page, form skills listener snippet, docs D993.
- Site tool descriptions: packages/catalog site rows and tool descriptions, docs D996.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- PR 649: pnpm skills:check passed (117 skills); pnpm skills:eval -- website 35 of 35 cases, routing 21 of 21; skills vitest 62 of 62; packages/core test/skills.test.ts 50 of 50; Biome clean on changed files; CI check job passed on be0129c7a.
- PR 652: setup map parser reads 649 rows (29 rows, OK); CI check job passed.
- PR 653: Biome on touched files clean, skills:check up to date after the D993 rename; CI check job passed on 9eb6deaca.
- Every PR in this ticket got a Codex gpt-6.2-sol medium read-only review.
- Flow test: 4 sequential Codex gpt-6.2-sol high runs (routing, Astro build and launch, setup map and form leads, edits after launch) on local tree test/thecmo-207-flow merging PRs 649, 652, 653, 654; 62 scenarios, throwaway probes under .tmp/scratch; skills check, website eval, build, forms, site and contract tests all passed.
- Flow test result: 39 findings, 11 high. 26 sit in files these PRs wrote (6 high: changed path not superseded, Website move lacks redirect files, chat fallback assumes a builder, no-rebuild resume, path (c) has no go-live switch, form preview host and listener). 13 are older gaps (5 high: launch waives Critical no-go, no domain cutover checklist, stale site address after move, edit publishes without preview, approvals skill blocks publish). Report: https://claude.ai/artifact/27hdzi4ykHd6cv6qqrq6mG
- PR 649 after flow fixes: pnpm skills:build and skills:check pass, skills vitest 62 of 62, evals pass for web-design, setup, site-launch, seo-pack, seo-facts, site-structure and approvals with routing 100 percent; Codex gpt-6.2-sol medium review run, 10 findings fixed.
- PR 652: skills build and check, skills vitest 74 of 74, setup, site-launch, brand-guide and brand-identity evals pass; Sol medium review plus a recheck, all findings fixed except one low left as designed.
- PR 653: apps/public forms tests 28, core forms tests pass, db tests and migrate local pass, typecheck and biome clean; Sol medium review plus two rechecks, all findings fixed, residual held-id risk noted in D993.
- PR 654: pnpm contracts no drift, catalog contract tests 1686, core site tests 105, typecheck and biome clean; Sol medium review, 4 findings fixed.
- CI check job passed on the new heads: 649 a237abbd9, 652 4b0d8df05, 653 53cabc852, 654 0f6eea7f5. 11 older-code gaps from the flow tests stay open for follow-up tickets.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-08T18:52:01.8828689+05:00 — Task claimed.
- 2026-12-08T18:54:54.9059369+05:00 — Errors hit: eval case build-paths expected "Hosted by Marzigo"; updated to the new wording.
- 2026-12-08T18:54:57.2733876+05:00 — Errors hit: skills:build refused unchanged versions; bumped marzigo-web-design to 1.2.2 and marzigo-setup to 2.6.1.
- 2026-12-08T18:55:00.0439692+05:00 — Errors hit: PR 652 commits carried a Co-Authored-By Claude trailer; reworded, backup ref backup/setup-map-tags-trailers kept locally.
- 2026-12-08T18:55:02.7456747+05:00 — Errors hit: decision id collisions; PR 653 moved D992 to D993 and site tool descriptions moved D992 to D996.
- 2026-12-08T18:55:04.7912386+05:00 — Errors hit: first review used gpt-6.1-sol; rerun with gpt-6.2-sol medium as required.
- 2026-12-08T18:55:06.9398879+05:00 — Known merge conflicts 649 vs 652 are text only: keep both setup-type rows, decisions and progress lines; second to merge bumps marzigo-setup to 2.6.2 and reruns pnpm skills:build.
- 2026-12-08T18:55:09.7571951+05:00 — Moved from task record WEBSITE-ASTRO-PATH (closed as superseded). Child records SETUP-MAP-TAGS, FORMS-EMBED-SUBMITTED-EVENT and SITE-TOOL-DESCRIPTIONS stay with their sessions.
- 2026-12-08T18:55:11.7562460+05:00 — Handoff: PRs 649, 652, 653 are drafts with CI passing; site tool descriptions PR pending; never merge or mark ready without Himesh. Next: chat-app path (c) needs site.setup base files, site.add_image, a launch-grade site.check and a higher site.write cap.
- 2026-12-08T19:15:10.0936308+05:00 — Site tool descriptions opened as draft PR 654 (catalog/site-tool-descriptions, f8004ff1f, D996); removed a Generated with Claude Code line from its body; app test timeouts under load were rerun alone and passed (426 tests).
- 2026-12-08T21:51:01.9507743+05:00 — PR 649: merged main, fixed 19 flow-test findings and 10 Sol review findings, pushed a237abbd9. Briefs for 652, 653 and 654 sent; those sessions had not started on them yet.
- 2026-12-08T22:27:54.2871683+05:00 — Fixed all 26 flow-test findings across PRs 649, 652, 653 and 654 from the supervising session after the child sessions did not pick up their briefs; all four pushed, none merged or marked ready.
- 2026-12-08T22:56:53.8109091+05:00 — Himesh asked to merge the reviewed, green PRs: 654 merged as 5ab26a58d, 653 as ce15579ed (migration 0091 on main), 652 as 770ee5653, each with a merge commit after a main merge with docs-only conflicts.
- 2026-12-08T22:56:54.8492899+05:00 — PR 649: merged main with real skill conflicts (seo-7a and seo-7b, site-launch 1.5.2, listings); combined both sides, bumped seo-pack 1.1.8, setup 2.6.5, site-launch 1.5.3; skills build, check, 74 tests and four evals pass; merge after the check job passes.
- 2026-12-08T22:56:55.5409041+05:00 — Follow-ups not in these PRs, for new tasks: launch safety (T2-2, T2-3, T2-8) and site service (T2-5, T2-6, T4-6, T4-8) next, then website chat path (T4-2, T4-4, T4-5, T4-9) and form duplicates (T3-1).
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
