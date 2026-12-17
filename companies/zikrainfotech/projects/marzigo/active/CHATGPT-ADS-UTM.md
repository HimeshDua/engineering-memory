<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "CHATGPT-ADS-UTM",
  "title": "UTM tags on ads Marzigo creates",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/chatgpt-ads-utm",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/clever-lehmann-8ca476",
  "claimId": "50a7f747-b34f-462c-ac74-b9d4aa33fa38",
  "startedAt": "2026-12-17T22:28:30.0448580+05:00",
  "updatedAt": "2026-12-17T20:44:19Z",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "THECMO-231 is video billing and THECMO-288 is marketing feedback fixes; this task adds UTM tags to ads.create and a read-time ChatGPT channel",
  "changeRequest": {
    "provider": "github",
    "id": "793",
    "url": "https://github.com/marzigo/marzigo/pull/793",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "feat/chatgpt-ads-utm",
    "title": "THECMO-290 (3 of 3): UTM tags on ads Marzigo creates",
    "updatedAt": "2026-12-17T20:44:19Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# CHATGPT-ADS-UTM: UTM tags on ads Marzigo creates

## Summary
<!-- engineering-memory:summary:start -->
Ads Marzigo creates now link with UTM tags (network, campaign, headline), and the staff Team dashboard counts ChatGPT ad sign-ups as ChatGPT ads.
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
- D1250: tag creative.link_url once in ads.create via tagAdLink (never throws; pre-tagged links unchanged; refused or over 1024 chars sends untagged with link_tags note).,D1251: Team dashboard classifies direct rows with utm_source chatgpt/openai or an OpenAI click ref as chatgpt at read time; chatgpt.com stays Direct; no migration.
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
- pnpm check steps run one at a time: typecheck 0, biome 0; tests all pass except jobs dataforseo cron 5 s timeout (passes alone, load flake) and catalog plan contract (fixed via PLAN_DEVIATIONS).,pnpm contracts: no drift. After merging origin/main: ads.test.ts + ads-create-utm.test.ts 251 passed; app, core, web tsc 0.,Opus high review: GROUP BY alias bug fixed with same-day test; e2e added; retry link_tags edge case noted as follow-up. e2e not run locally (no dev server per Himesh rule).
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-17T22:28:30.0448580+05:00 — Task claimed.
- 2026-12-17T22:28:30.7665465+05:00 — Unplanned: not tied to a project goal
- 2026-12-17T22:28:45.0843004+05:00 — Task rebound: Desktop session worktree is the task worktree
- 2026-12-17T22:38:11.0303560+05:00 — Task resumed.
- 2026-12-17T22:38:23.5846248+05:00 — Ticket THECMO-290, part 3 of 3 (keywords include THECMO-290). PR title: THECMO-290 (3 of 3): UTM tags on ads Marzigo creates.
- 2026-12-17T23:28:59.0447295+05:00 — Handoff: local branch feat/chatgpt-ads-utm (5 commits + main merge), not pushed; waiting for Himesh yes to push and open draft PR.
- 2026-12-18T00:15:33.4688313+05:00 — Chart colors fixed (Direct to neutral tone 5, ChatGPT ads tone 4). Push and draft PR refused by the auto mode permission check; waiting for Himesh to approve the push in this session.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

- **Ads Marzigo creates now link with UTM tags.** `ads_create` tags `creative.link_url` once, by the business's saved UTM rules (D1250):
  - `utm_source`: the network (`chatgpt` for OpenAI, `facebook`, `google`, `bing`, and so on).
  - `utm_medium`: `paid`, or `cpc` for Google and Microsoft.
  - `utm_campaign`: the campaign name. `utm_content`: the headline. No `utm_term`, since the ad group has no name at create.
- **It never fails the create.**
  - A link with any `utm_` parameter is sent as given.
  - If the rules refuse a value (or the tagged link would pass 1024 characters), the ad is built untagged.
  - The reply's new `link_tags` field (`status`, `url`, `note`) says what happened. For OpenAI, the note adds that the link cannot change after create.
- **Team dashboard: "ChatGPT ads" source (staff only, D1251).** A stored `direct` sign-up counts as ChatGPT ads when its `utm_source` is `chatgpt` or `openai`, or it kept OpenAI's click reference. `chatgpt.com` (ChatGPT's own answers) stays Direct. This is read time only: no migration, and old rows are reclassified.
- The ads-launch skill tells the AI that Marzigo tags links itself.

## How to test

- `pnpm test --filter @cmo/core`: `test/links/ad-link-tags.test.ts`, `test/admin/team-chatgpt.test.ts`.
- `cd apps/app && npx vitest run test/tools/ads-create-utm.test.ts`. An OpenAI create sends `https://larkspur.example/book?utm_source=chatgpt&utm_medium=paid&utm_campaign=med-spas&utm_content=book-a-spring-facial`.
- e2e: `tests/admin/team-dashboard.e2e.ts` now picks the ChatGPT ads source and checks it at 375 px and desktop, in light and dark, with axe.
- Live, after release: create one paused ChatGPT ad from Claude, check its link in OpenAI Ads Manager, then delete it there.

## Screenshots

The Team dashboard gains a "ChatGPT ads" option in the source filter and its own chart color (blue, tone 4). "Direct and referral" moves to the neutral tone (slate gray, tone 5), so the two never read as similar blues in light or dark. The e2e saves `team-dashboard-chatgpt-*` screenshots on the Preview.

## Plan updates

- `ads.create` output gains `link_tags`. It is listed as a plan deviation in `packages/catalog/test/contracts.test.ts`; `plan/architecture/tool-contracts/` needs the field.

## Follow-ups

- A retry of `ads_create` after the owner changes the UTM rules can report a different `link_tags` than the ad that was made. The idempotency key hashes the args only, so the network replays the first ad. This is rare, and the live ad keeps its own link.
- Dark theme: Meta ads (tone 1) and ChatGPT ads (tone 4) are still fairly close blues. Separating them means changing the shared dark chart-4 token, which other charts use.

## Spec questions

- `utm_source=chatgpt` was chosen over `openai` (the plan's open question). The dashboard accepts both.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1800132259&installation_model_id=444514&pr_number=793&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F793&variant=show_it_working&signature=22d572db5b521475e231e1c4b51b15759649c1900dd4cff7e1b2367e59a21555"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/793?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
