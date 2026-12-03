<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-187-WORDING",
  "title": "Zernio wording: tool and skill text matches what the tools do",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/zernio-wording",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/zernio-wording",
  "claimId": "b518bd12-85ca-405f-9c85-88b2b3687b9b",
  "startedAt": "2026-12-03T22:44:46.7865697+05:00",
  "updatedAt": "2026-12-03T20:22:11Z",
  "completedAt": "2026-12-03T20:18:30Z",
  "fixCount": 3,
  "relatedTaskIds": [],
  "overlapDecision": "Wording filter of the THECMO-187 audit; PR 596 changes only error handling in adapters/zernio, other open PRs do not touch catalog social/ads/reviews/local/zernio text or the social skills",
  "changeRequest": {
    "provider": "github",
    "id": "597",
    "url": "https://github.com/marzigo/marzigo/pull/597",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/zernio-wording",
    "title": "Zernio wording: tool and skill text matches what the tools do (D922, THECMO-187)",
    "updatedAt": "2026-12-03T20:18:34Z",
    "mergedAt": "2026-12-03T20:18:30Z",
    "closedAt": "2026-12-03T20:18:30Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-187-WORDING: Zernio wording: tool and skill text matches what the tools do

## Summary
<!-- engineering-memory:summary:start -->
Tool and skill text now says only what the social, inbox, ads, reviews, local and zernio.run tools really do, so the AI stops promising refused actions.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Tool descriptions and skills promised things the tools refuse (evergreen reposting, LinkedIn mention replies, call ads, more inbox networks) and hid limits, so the AI got the owner's yes and then the call failed.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Catalog and skill text was written from Zernio's feature list and never checked against Marzigo's handlers, network sets and input schemas.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D922: text states only what the handler and adapter do; network counts come from networks.ts and inbox.ts.
- Mention reads stay offered (kind_filter mentions works); mention replies stay off.
- DM search is named for Facebook, Instagram and Telegram only, since Zernio searches only stored messages.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. social.post, social.reply, social.inbox, ads.create and reviews.reply text matches the handlers (89e2fb0f).
2. Review fixes: mention reads restored, DM search scope, per-network text dropped, routines recycle removed, delete limit, D920 refusals named, X fee in cost lines (3631ba23).
3. Merged as 49ba8bed.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/catalog/families social, ads, local, reviews, zernio YAML and generated catalog and contracts
- packages/catalog/src/tools/social.ts and ads.ts field descriptions
- skills marzigo-social-post, social-inbox, routines, content-calendar, repurpose
- docs/decisions.md D922
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- pnpm contracts no drift; pnpm skills:check up to date
- Catalog tests 1832 pass; catalog tsc; Biome
- Offline skill evals for social, routines, repurpose: all pass, routing 100 percent
- Two gpt-6-astra xhigh review passes; findings fixed in 3631ba23
- CI check job passed on 76e083c8 before merge
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-03T22:44:46.7865697+05:00 — Task claimed.
- 2026-12-03T22:56:12.1439212+05:00 — Codex worker (gpt-6.2-sol medium) confirmed and fixed all 11 wording findings; lead checked network sets, moderation table, ads objective refusal and audiences flags against code.,Lead fixes: ads.create text names click-to-message too; dropped the docs/progress.md line (not a card); rewrote D922.,Checks: contracts no drift (265 tools), skills check 117, catalog 1832, app 556 + 60, core skills 50, Biome clean. skills:eval not run.
- 2026-12-03T22:59:20.5273094+05:00 — Codex review (gpt-6.1-sol medium) found 2 real issues, both fixed: social.inbox offered comment search; post skill cost line called all posting free. Draft PR 597 opened.
- 2026-12-04T00:19:44.7213766+05:00 — PR 597 review (two gpt-6-astra xhigh passes, verified by lead): 4 P2 (LinkedIn mention reads removed though kind_filter mentions works; DM search offered on 7 channels but Zernio searches only stored messages, not TikTok, Bluesky or Slack; social.post keeps per-network text though input has one content; routines skill still offers recycle) and 5 P3 follow-ups. Not posted, not fixed.
- 2026-12-04T00:27:57.3748313+05:00 — Task resumed.
- 2026-12-04T00:31:17.7654948+05:00 — Review fixes pushed as 3631ba23: mention reads restored, DM search limited to Facebook, Instagram and Telegram, per-network text dropped, routines recycle removed, delete limit, D920 refusals named, X fee in calendar and repurpose cost lines. Checks: contracts no drift, skills:check, catalog tests 1832 pass, catalog tsc, Biome, offline skill evals 100 percent routing.
- 2026-12-03T20:18:30Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Why

The Zernio audit (THECMO-187) found 11 places where a tool description or a skill promised something the tool cannot do, or hid a limit. The AI then agrees to a task, gets the owner's yes, and the call is refused. This PR fixes the whole "Wording" filter of the audit (D922). Text only, plus one catalog flag fix.

## What changed

**Promises the tools could not keep**
- `social.post`: no more "evergreen reposting" (the handler refuses `recycle`) and no more "per-network text" (the input has one `content`). It now says 11 social networks plus Google Business Profile, not "up to 14". Reddit posting is off.
- `social.reply`: no more "answer a LinkedIn mention". The input takes only a comment or a message.
- `social.inbox`: comments on 8 networks and direct messages on 7, not 9 and 11. Search covers direct messages on Facebook, Instagram and Telegram only: Zernio searches only the messages it stores. X is not available. LinkedIn Page mentions are read with `kind_filter` `mentions`.
- `ads.create`: the objective no longer suggests call ads. Call and click-to-message ads are not available yet, and the handler refuses both.
- `reviews.reply`: "a second reply replaces the first" now says Google only. Zernio documents it for Google only.

**Limits the AI could not see**
- `social.moderate` and the `marzigo-social-inbox` skill name the networks for each action (hide, pin, like, delete).
- `zernio.run` names the areas it refuses: X accounts, other messaging, contacts, automations, billing and access, and the D920 areas (orders, leads, tracking sites, sales forwarding, partnerships).

**Skills**
- `marzigo-social-post`: X posting works and carries the X fee shown in the preview. Only Reddit is off. Before, the skill said X was not available, so the AI refused X posts Marzigo can send. Its cost line no longer calls every post free.
- `marzigo-social-post`: a live Instagram or TikTok post is removed by the owner in that app. The AI no longer asks for a yes that leads to no action.

**Catalog flag**
- `ads.audiences` now sets `requires_user_interaction` and `destructiveHint` (hard rule 7). Uploading contacts already asked for a yes (`approval_required` was true), but the hints did not say so.

**Smaller fixes**
- `social.automation` names resume and the public reply networks.
- `local.photo` names its photo types, not "other photos".
- `social.post_open` points to `social_post` for Bluesky, Telegram and Discord, which `social.post` already supports.
- `zernio.run` search keywords no longer name the supplier (D243).

## How it was checked

- Each finding was confirmed in the code first (network sets in `adapters/zernio/networks.ts` and `inbox.ts`, the handlers' refusals, the input schemas). All 11 held.
- `pnpm contracts`: no drift, 265 tools, 40 generated files.
- `pnpm skills:check`: 117 skills, generated files up to date. Skill versions bumped (social post 1.7.6, social inbox 1.2.4, routines 1.0.12, content calendar 1.0.11, repurpose 1.1.4).
- Catalog tests: 1,832 pass. App tests for ads, zernio.run, social, social inbox and Business Profile: 556 pass. Connector catalog and app skills: 60 pass. Core skills: 50 pass.
- Biome clean on changed files.
- `pnpm skills:eval` for the social area and the routines and repurpose skills, offline (naming an area skips the model suite): all cases pass, routing 100 percent.
- Codex review (gpt-6.1-sol, read-only) found 2 more false sentences, both confirmed and fixed: `social.inbox` offered comment search, and the post skill's cost line called all posting free. It also confirmed that listing audiences and building website or lookalike audiences keep their approval exemption, so only uploads ask for a yes.

## Review fixes

Two review passes (gpt-6-astra, xhigh) found more wording gaps. All were checked against the code and Zernio's spec, then fixed:
- `social.inbox` again offers LinkedIn Page mention reads. The `kind_filter` `mentions` input reaches the reader, so the earlier "no mentions kind" was wrong.
- Direct message search is limited to Facebook, Instagram and Telegram in the description, the summary and the `query` field.
- `social.post` drops "per-network text".
- `marzigo-routines` no longer offers a recycled post.
- `social.moderate` and `marzigo-social-inbox` say a network may refuse to delete a comment the business did not write (the handler refuses when `canDelete` is false outside Facebook and Instagram).
- `zernio.run` names the D920 argument refusals (permanent product deletes, new variants, primary conversion goals) and says "discount changes".
- The `marzigo-content-calendar` and `marzigo-repurpose` cost lines name the X fee.
- Left as follow-ups: the landing page's pricing line says posting costs nothing more, and Reddit research rows still offer Reddit search, which Zernio marks as temporarily unavailable (503 `PLATFORM_DISABLED`).

## How to test

```bash
pnpm contracts && pnpm test --filter @cmo/catalog
```

## Follow-ups

- The Facebook review reply preview says the reply replaces the one already there, and the undo posts the earlier reply again. Both assume Facebook replaces a reply, which is documented for Google only. Test on staging.
- Search drops `meta.accountsSkipped` from Zernio (`adapters/zernio/inbox.ts`), so a search over a channel Zernio cannot search looks like no matches. Pass it through as a note.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/597?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->

<!-- engineering-memory:change-description:end -->
