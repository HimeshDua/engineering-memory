<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "CHATGPT-ADS-UTM",
  "title": "UTM tags on ads Marzigo creates",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/chatgpt-ads-utm",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/clever-lehmann-8ca476",
  "claimId": "50a7f747-b34f-462c-ac74-b9d4aa33fa38",
  "startedAt": "2026-12-17T22:28:30.0448580+05:00",
  "updatedAt": "2026-12-18T10:01:23Z",
  "completedAt": "2026-12-18T10:01:23Z",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "THECMO-231 is video billing and THECMO-288 is marketing feedback fixes; this task adds UTM tags to ads.create and a read-time ChatGPT channel",
  "changeRequest": {
    "provider": "github",
    "id": "793",
    "url": "https://github.com/marzigo/marzigo/pull/793",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/chatgpt-ads-utm",
    "title": "THECMO-290 (3 of 3): UTM tags on ads Marzigo creates",
    "updatedAt": "2026-12-18T10:01:26Z",
    "mergedAt": "2026-12-18T10:01:23Z",
    "closedAt": "2026-12-18T10:01:23Z"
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
1. Fix 1 (44a84e797, review P2): UTM append keeps the link raw query instead of re-serializing it.,Fix 2 (44a84e797, review P2): the tagged link joins the derived ads.create idempotency key, so a retry with new UTM rules is a new create.,Fix 3 (cd05f5f40): call ad test expects copperline.example?utm_source with no slash; this, not a media-job flake, failed CI twice.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- pnpm check steps run one at a time: typecheck 0, biome 0; tests all pass except jobs dataforseo cron 5 s timeout (passes alone, load flake) and catalog plan contract (fixed via PLAN_DEVIATIONS).,pnpm contracts: no drift. After merging origin/main: ads.test.ts + ads-create-utm.test.ts 251 passed; app, core, web tsc 0.,Opus high review: GROUP BY alias bug fixed with same-day test; e2e added; retry link_tags edge case noted as follow-up. e2e not run locally (no dev server per Himesh rule).
- Sonnet review: 0 P1, 2 P2, both fixed; ads and UTM tests 252 of 252, other ad create tests 99 of 99.,CI on cd05f5f40 after ready (2026-12-18): check job, Preview, MCP Inspector and e2e all passed.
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
- 2026-12-18T13:48:34.4799440+05:00 — PR 793 marked ready by the parent session on cd05f5f40 with Himesh yes; all checks green; Himesh approved the merge, but main moved (PR 796, Zernio v2 ad create) and 793 now conflicts in ads.ts, contracts.test.ts and the docs; plan C is merging main, push waits for Himesh yes in its chat, then CI again and the parent merges.
- 2026-12-18T10:01:23Z — Change request merged.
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

- Dark theme: Meta ads (tone 1) and ChatGPT ads (tone 4) are still fairly close blues. Separating them means changing the shared dark chart-4 token, which other charts use.

## Spec questions

- `utm_source=chatgpt` was chosen over `openai` (the plan's open question). The dashboard accepts both.

<!-- engineering-memory:change-description:end -->
