<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-333-READY-LINES",
  "title": "Correct false 'not ready yet' lines in skills and catalog",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-333-ready-lines",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/adoring-antonelli-cbf19b",
  "claimId": "f6989fac-fc77-4fb4-959b-361a4ad21d44",
  "startedAt": "2026-12-23T00:31:16.7606832+05:00",
  "updatedAt": "2026-12-23T09:59:03Z",
  "completedAt": null,
  "fixCount": 3,
  "relatedTaskIds": [],
  "overlapDecision": "THECMO-333 (PR 840) is merged and left these lines alone on purpose; PR 537 only touches core site code. This task corrects readiness wording in skills and catalog text.",
  "changeRequest": {
    "provider": "github",
    "id": "846",
    "url": "https://github.com/marzigo/marzigo/pull/846",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "fix/thecmo-333-ready-lines",
    "title": "THECMO-333: Correct three skill lines that called a working feature not ready",
    "updatedAt": "2026-12-23T09:59:03Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-333-READY-LINES: Correct false 'not ready yet' lines in skills and catalog

## Summary
<!-- engineering-memory:summary:start -->
Marzigo no longer tells a business that email drafts, the higher vector level or report ordering are not ready when they work.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Three skill lines called released, working features not ready; the most visible one made the AI hand over newsletter text to paste.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The skills build checks that an unreleased tool is called not ready, but nothing flags a released tool still described that way, so the lines stayed after the features shipped.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Corrected only lines proven false by code and a successful production run since 1 December
- Left texts, AI calls, Reddit ads and tracking tags unchanged as spec questions, because production has no successful run of them
- Full verdict table is in pull request 846
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Repurpose skill: saves the email with email.campaign_draft instead of giving the owner text to paste.
2. Social profiles skill: offers the pro level of media.vector when the owner asks for it, and says it costs more.
3. Store digest skill: says a report can set order_by.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- skills/marzigo-repurpose, skills/marzigo-social-profiles and skills/marzigo-store-digest, with the generated skill index
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Skills build and its drift check pass locally
- Independent read-only review found no problems
- No tests run locally by request; CI runs them
- CI typecheck, lint, test and build passed on the draft; pull request 846 marked ready, Preview and e2e results pending
- All CI checks green on e1cf1fd19: check job, Preview, MCP Inspector and e2e. Himesh asked for the merge on 2026-12-23.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-23T00:31:16.7606832+05:00 — Task claimed.
- 2026-12-23T00:31:17.5329867+05:00 — Unplanned: not tied to a project goal
- 2026-12-23T14:38:54.1073227+05:00 — Task rebound: Desktop sessions edit only their own worktree; the planned path was never created
- 2026-12-23T15:02:24.4042153+05:00 — Open after the merge: owner calls on texts and AI calls, Reddit ads, and tracking tags (questions 1 to 3 in pull request 846). Not released.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Three skill lines told the AI that a working feature is not ready. This corrects them.

**How much it matters:** the email line is the one that counts. It told the AI to hand the owner text to paste, while the draft tool already works for 6 businesses. The other two are small corrections. We have no record of an owner hitting any of the three, because skill loads are not in the usage log.

## What changed

| Skill | Said | Now says | Evidence |
|---|---|---|---|
| Repurpose | `email.campaign_draft` is not ready yet | Save the email as a draft, then test or send it with the campaign skill after a yes | Released. 17 successful drafts by 6 businesses since 1 December |
| Social profiles | The `pro` option of `media.vector` is not available yet | `pro` when the owner asks for the higher level; it costs more | In the schema, handler and price list. 3 successful runs, 1 business |
| Store digest | `order_by` is not used yet | Put revenue first, or set `order_by` | The handler sends it on every standard report. The old advice still gave the right rows |

Text only: no code, catalog or price change.

## Spec questions (lines left as they are)

1. **Texts and AI calls** (`marzigo-texts-calls`, `marzigo-follow-up`, `marzigo-referrals`, `marzigo-review-requests`, `marzigo-speed-to-lead`, `marzigo-win-back`). Both tools are released, and production offers them to the AI. But no text or call has ever succeeded there: 3 tries in November, all refused. Should someone send one real production text and one call before these lines change?
2. **Reddit ads** (`marzigo-ads-launch`, line 54). The skill says they are not ready. The catalog says `ads.create` makes them on a connected Reddit ads account. No Reddit ads call has succeeded in production. Which one is right?
3. **Tracking tags** (`marzigo-tracking-setup`, lines 40 and 43). The skill says Marzigo does not edit the website. It now does, for sites linked through GitHub, but no change so far has contained a Google tag. May the AI place tags there?

## Every line checked

<details>
<summary>Verdict per group</summary>

| Group | Verdict | Evidence |
|---|---|---|
| The three lines above | False, corrected | See the first table |
| Texts and AI calls, Reddit ads, tracking tags | Unsure | See the spec questions |
| 38 catalog rows marked `coming_soon`, and the skill lines about them | True | None was called in production since 1 December |
| ChatGPT ads limits, AI Max, ad hours outside Google, The Trade Desk numbers | True | `ad-limits.ts`, `ads/schedule.ts`, D1036 |
| Google Docs, Sheets and Slides, new Google Drive connections, timed Slack posts | True | D847, `workspace/tools.ts`; every Drive import in December failed |
| Import from Z360, HighLevel deal changes, turning CRM switches on | True | D944, `zernio/crm.ts`, `crm/settings.ts` |
| Event and offer posts, evergreen reposting, X inbox, posting to Reddit | True | `tools/social.ts`, `social/x.ts`, D832 |
| Live and scheduled local grids | True | `seo-dataforseo.ts`; a scheduled run only comes back for site audits |
| Shopify `shopifyql`, store product reviews | True | `store/shopify.ts`; no tool reads review apps |
| Token-priced video models, `fast` product photos, continuing a clip on some models, sound effects | True | `tools/openrouter.ts` |
| Rival posts, category counts, Reddit and X search, local events, YouTube subtitles, search date filter, Bing key screen, browser rendering | True | `research-dataforseo.ts`, `research-zernio.ts`, `public-data.ts`, `web.ts`, `site-check.ts` |
| Limits a skill sets on itself (two video styles, the WordPress pack, setup steps) | True | The skill does not have the part |
| "If a tool answers `not_built`, say it is not ready yet" (about 40 lines) | True | They repeat what the tool just said |

</details>

## How to test

- `node skills/build/cli.ts --check` reports the generated files up to date.
- Ask a connected AI: "Turn this article into posts and an email". It saves the email as a draft and offers a test.

No screenshots: no screen changed.

## Follow-ups

- **Stop this from coming back:** the skills build fails when a line offers an unreleased tool, but nothing flags a released tool still called "not ready yet". That check would also catch the texts and calls lines, so it needs question 1 answered first.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1800610968&installation_model_id=444514&pr_number=846&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F846&variant=prove_it_works&signature=9678a2bb9fb345d33c3d4462f385e318069b497bb174f111cdd050c5bbadb43d"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/846?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
