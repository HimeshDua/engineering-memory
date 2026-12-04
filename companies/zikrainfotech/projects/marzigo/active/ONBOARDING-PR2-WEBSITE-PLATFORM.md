<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "ONBOARDING-PR2-WEBSITE-PLATFORM",
  "title": "Website platform: route website edits by what the site runs on",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "site/website-platform",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/website-platform",
  "claimId": "c57320c5-ffa7-47c9-b666-695525f3924e",
  "startedAt": "2026-12-04T21:22:20.9422391+05:00",
  "updatedAt": "2026-12-04T23:06:22.7442968+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "PRs 537 and 620 and the sibling onboarding branches touch other files; PR 2 of the four-PR onboarding plan owns disjoint files",
  "changeRequest": {
    "provider": "github",
    "id": "626",
    "url": "https://github.com/marzigo/marzigo/pull/626",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "site/website-platform",
    "title": "Website platform: route website edits by what the site runs on",
    "updatedAt": "2026-12-04T17:53:23Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# ONBOARDING-PR2-WEBSITE-PLATFORM: Website platform: route website edits by what the site runs on

## Summary
<!-- engineering-memory:summary:start -->
A website owner whose site runs on a builder such as WordPress is no longer sent a GitHub connect link once they say what the site runs on.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
A builder site (WordPress, Wix) on its own domain reads as not_started, so marzigo_start and site.get offer a GitHub connect link it cannot use.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The connection resolver only sees a builder from its own address or a connected builder app; nothing stored what the owner said the site runs on, and an old GitHub sign-in outranked builder evidence.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- website_platform is a nullable context_profile column with a CHECK on 8 values, saved with context.update like industry (D965),Migration 0089 is one ALTER TABLE ADD with a column CHECK, not the drizzle table rebuild, so the 0042 clinic guard triggers survive,The resolver reads the saved platform after the GitHub link and removal trail, before the sign-in branch; custom falls through to the connect link,apps/app/src/tools/context.ts and context/index.ts were touched though the plan omitted them: the handler maps fields one by one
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
- None performed yet.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-04T21:22:20.9422391+05:00 — Task claimed.
- 2026-12-04T22:14:38.3002598+05:00 — Tasks 1 to 3 committed on site/website-platform, rebased on origin/main 938c9a94; migration regenerated after rebase,Targeted checks: context.test.ts 26 pass, site-connection.test.ts 18 pass, offline skill evals 1008 of 1008, skills tests 48 pass, contracts no drift, tsc and biome clean,Two host restarts stopped pnpm check (all typechecks passed before the stop), the reviewer and the first Codex run; reruns are sequential to save RAM
- 2026-12-04T22:20:20.3330716+05:00 — Reviews: Codex gpt-6-astra high found a real defect (saved custom still lost the connect link to a guessed builder); the reviewer subagent found no code bug and one real skill gap (no way to change a saved answer). Both fixed in 366128b6 with a new test; Codex recheck found no defects,Catalog search terms from the new enum left as a follow-up: context.update is pinned and industry already adds enum terms
- 2026-12-04T23:06:22.7442968+05:00 — Status 2026-12-04 23:05 PKT: PR 626 still a draft; review defect fixed; next step is to mark it ready.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Claude's wording:

## What changed

A website that runs on a site builder (WordPress, Wix and others) on its own domain read as `not_started`. So `marzigo_start` and `site.get` offered a GitHub "Connect your website" link the owner could not use. An old GitHub sign-in could also push such an owner to "Pick your website".

Now Marzigo saves what the website runs on, as the owner said it, and the connection state uses it.

- **Save the platform.** `context.update` takes an optional `website_platform`: `wordpress`, `wix`, `squarespace`, `webflow`, `shopify`, `godaddy`, `custom` or `other`. It is saved in the same batch as the section write, like `industry`, so a refused or stale write saves no platform. `context.get` returns `website_platform`.
- **New columns.** Migration `0089_context_website_platform` adds a nullable `website_platform` on `context_profile` with a CHECK on the eight values, and `website_platform_at`, the time the answer was saved. It uses `ALTER TABLE ... ADD`, not drizzle's table rebuild: a rebuild drops the two clinic guard triggers from 0042. This follows the `call_record` precedent in `usage/0002`. It runs on staging before the next deploy.
- **The resolver reads it.** In `siteConnectionOf`, a saved builder (anything except `custom`) gives `not_on_github` with the builder's name and no link. `other` reads "your site builder". An active GitHub link that reaches the site still wins. Otherwise the newer fact wins: a builder answer saved after the last GitHub link, pick or removal beats that GitHub trail, and a GitHub change after the answer means the site moved. A saved builder always wins over an old GitHub sign-in. `custom` keeps the connect link, and it also skips the builder Marzigo would guess from the web address or an old WordPress connection, because the owner's answer is newer.
- **Skills.** `marzigo-website` asks once, "What does your website run on?", when the state is `not_started` and no platform is saved. Then it saves the answer and calls `site.get` once more. "Not sure" saves nothing and offers the fix list. If the owner later says the site runs on something else, the skill saves the new answer the same way. `marzigo-onpage-fix`, `marzigo-schema`, `marzigo-blog-article` and `marzigo-campaign-launch` each get one sentence that routes a not-connected edit to that section. No `description` or `when_to_use` changed. Each changed skill has a patch bump, and the index is rebuilt.

Two files outside the plan's list changed. `apps/app/src/tools/context.ts` gets one line, because the handler maps fields one by one: without it, the MCP tool drops `website_platform`. `packages/core/src/context/index.ts` exports the new names. None of the other three onboarding PRs touches these files.

## How to test

- `pnpm test --filter @cmo/core -- context` (the website platform cases, and migration 0089 keeps both clinic triggers)
- `pnpm test --filter @cmo/core -- site-connection` (23 tests, 10 new)
- `node skills/build/eval.ts --offline` (`marzigo-website/ask-platform-once`)
- `pnpm contracts` (no drift)
- Once the PR is ready: MCP Inspector on the Preview. Call `context_update` on `channels` with `website_platform: "wordpress"` for a business on its own domain, then `marzigo_start`. `website_connection.state` should be `not_on_github`, with no link.

## Follow-ups

- `apps/app/src/tools/site.ts` can still fall back to a GitHub URL when the state read itself fails. That is out of this PR's files.
- The new enum values become catalog search terms for `context.update` (`enumTerms` in `packages/catalog/src/build.ts`). So a search for "wordpress" or "wix" can rank it above `store.blog_post`. `context.update` is pinned and the `industry` enum already works this way, so the impact is small. A per-field opt-out in `enumTerms` is a small follow-up outside this PR's files.
- `release.yml` publishes the skill index before the new Worker serves all traffic. A skill that uses a new tool field can reach the old Worker for a few minutes.
- PR 4's live `footer-edit-wordpress-clinic` case needs this PR merged first.

## Plan updates

- `plan/architecture/tool-contracts/`: `context.update` input and output, and `context.get` output, gain `website_platform`. Until the plan has it, `packages/catalog/test/contracts.test.ts` lists it as a known difference (D965).

## Review fixes

Two read-only Codex reviews (gpt-6.2-astra, xhigh, scoped to server code and to skills and tests) and one reviewer subagent. Fixed:

- The newer of the builder answer and the GitHub trail now decides (a new `website_platform_at` column). A business that moved to a builder after its GitHub app was removed gets no "Reconnect your website" link. A business that moved from a builder to GitHub, and then lost the app, still gets it. An active link that reaches no website gives way to a builder answer saved after it.
- A failed read of the saved platform now throws like the other reads in the resolver, so an unread answer never reads as "not said". `marzigo_start` leaves the state out on a failed read. The `site.get` handler's own fallback still builds a GitHub URL when the resolver throws; that code predates this PR and is listed under Follow-ups.
- A saved `custom` skips the builder Marzigo would guess from the address or an old builder connection.
- `context.get` reads the industry and the platform in one query.
- `marzigo-website` asks the platform question before any GitHub link in `not_started`, `installed_no_site` and `site_not_picked`. The save keeps the section's `sources` and version, and a correction replaces the old platform line. "Not sure" sends no connect link. The owner can change a saved answer.
- `marzigo-blog-article` and `marzigo-onpage-fix` hand off to `marzigo-website` only when `store.blog_post` or `store.products_update` cannot make the change.
- Tests: one write carries both profile fields, and the `/v1` and MCP round trip carries `website_platform`.

Not changed: a review noted that skills reach production from the shared D1 index before the new Worker serves all traffic, so for a few minutes an AI could send `website_platform` to the old Worker and get `invalid_input` with a hint. This release order holds for every skill and tool change, and lives in `release.yml`. It is listed under Follow-ups.

## Docs lines

Added in one docs commit after all four onboarding PRs merge.

- `docs/decisions.md`: `- **D965** (2026-12-04, website platform) context.update saves what the website runs on (website_platform: wordpress, wix, squarespace, webflow, shopify, godaddy, custom, other) with the section write, like industry, in new nullable context_profile columns (website_platform with a CHECK, and website_platform_at). Migration 0089 adds them with ALTER TABLE ADD, not a table rebuild, so the clinic guard triggers stay. In the website connection state an active GitHub link that reaches the site wins; otherwise the newer of the answer and the last GitHub link, pick or removal decides, and a saved builder beats a GitHub sign-in: a saved builder gives not_on_github with no link, so a builder site on its own domain is never sent to connect GitHub; custom keeps the connect link and skips the builder guessed from the address or a connected builder app. marzigo-website asks once what the site runs on before it sends a link.`
- `docs/progress.md`: `- 2026-12-04 Website platform (D965, branch site/website-platform): the owner's answer to "What does your website run on?" is saved with context.update, and a builder site gets a fix list in place of a GitHub connect link; four step skills route a not-connected edit to marzigo-website.`

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1798998803&installation_model_id=444514&pr_number=626&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F626&variant=start_proof&signature=22f8bcbf420c247372106b2ef88c4eeb740e041381718d1fc0f7e0b73885e61e"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-start-proof-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-start-proof-v2-light.svg"><img alt="Start Proof" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-start-proof-v2-dark-3x.png" width="108" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/626?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
