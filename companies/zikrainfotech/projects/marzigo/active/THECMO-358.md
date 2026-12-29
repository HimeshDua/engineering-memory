<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-358",
  "title": "Say Launched for a LinkedIn ad only when it is really running",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-358-linkedin-launch",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/modest-wescoff-c35155",
  "claimId": "7f8a82b6-b10d-403a-8cee-aac5bc8d1c3b",
  "startedAt": "2026-12-29T18:44:37.1697360+05:00",
  "updatedAt": "2026-12-29T14:59:56Z",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "THECMO-335 and THECMO-373 (merged) confirm the campaign switch only; this turns on and confirms LinkedIn's ad set and ad too",
  "changeRequest": {
    "provider": "github",
    "id": "915",
    "url": "https://github.com/marzigo/marzigo/pull/915",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "fix/thecmo-358-linkedin-launch",
    "title": "Say Launched for a LinkedIn ad only when it is really running",
    "updatedAt": "2026-12-29T14:59:56Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-358: Say Launched for a LinkedIn ad only when it is really running

## Summary
<!-- engineering-memory:summary:start -->
A LinkedIn ad launched from Marzigo now really runs, and Marzigo says Launched only when the campaign, ad set and ad are all on.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Reported by: Sami. A LinkedIn launch said Launched while the ad set and the ad were still off, so the ad never ran.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
LinkedIn holds every part of a paused create or boost (campaign PAUSED, ad set and ad DRAFT). The launch turned on the campaign only and read back the campaign only.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1444: turn on the ad set, then the ad, and the campaign last; say Launched only when all three are on.,Only the ad set and ad Marzigo stored for the campaign are turned on, and the approval pins both ids.,A campaign made in LinkedIn itself still gets only its campaign turned on, and is not called launched when nothing in it is on.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. LinkedIn launch turns on the ad set, the ad, then the campaign; each part must be proved on before the next write,Launched is said only when all three are on; a part that is not on stops the launch, fails the call and leaves the campaign paused,A pause of any part during a launch stops the launch and pauses the campaign
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/app/src/tools/ads.ts, apps/app/src/ads/every-level-launch.ts, apps/app/src/ads/outside-launch.ts,packages/adapters/zernio/ads-manage.ts and the test fake in packages/testing/src/handlers/zernio.ts
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Independent Opus high-risk review before the first push: findings fixed; no local tests, typecheck or lint were run (CI only)
- CI green on PR 915 (typecheck, lint, tests, build, Preview, MCP Inspector, e2e 57 passed); not proven on a real LinkedIn account
- Production read (Himesh said yes, 2026-12-29): no LinkedIn campaign made by Marzigo was ever launched, so none is affected
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-29T18:44:37.1697360+05:00 — Task claimed.
- 2026-12-29T18:44:38.1539772+05:00 — Unplanned: not tied to a project goal
- 2026-12-29T18:44:49.4059759+05:00 — Task rebound: The session works in its own worktree
- 2026-12-29T19:46:48.4380565+05:00 — PR 915 ready and green, not merged. Owed: one real LinkedIn launch before the release, the owner answer on the error shape (Spec questions), and the read-only production list of launched LinkedIn campaigns (needs a yes from Himesh)
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Reported by: Sami.

A LinkedIn launch said "Launched" while the ad never ran. LinkedIn holds all three parts of a paused ad: the campaign, its ad set and its ad. Marzigo turned on the campaign only.

## What changed
- A LinkedIn launch (ads and boosts) turns on the ad set, then the ad, and the campaign last. Nothing can spend before the last step.
- Marzigo says "Launched" only when all three are on. Otherwise it answers `not_confirmed` and names the part that is not on.
- If the ad set or the ad is refused, gives no answer or is not proven on, the campaign is never turned on. The call fails with that part named (`status: not_confirmed` in its fields), so the confirm page says nothing ran and a timed launch sends its failure email. Nothing retries by itself. The owner can launch again with a new yes.
- When a pause lands and the launch's own reply is lost, the campaign is paused again (all networks: this path is shared).
- The approval now covers the exact ad set and ad. A changed id stops the launch.
- Pausing the ad set or the ad during a launch stops the launch and pauses the campaign too.
- A campaign made in LinkedIn itself still gets only its campaign turned on. If nothing inside it is on, the preview warns and the reply never says "Launched".
- Other networks launch as before.

## Not proven yet
The order (ad set, ad, campaign last) is our choice for safety. The ads service's LinkedIn page says to resume "top-down" and gives no reason. Its update pages say a part turned on under a paused campaign waits for the campaign, which fits our order. No real LinkedIn account has run it yet. If LinkedIn refuses it, no LinkedIn launch works from Marzigo: the owner reads "Not launched", which part was refused and why, and the campaign stays off. The words LinkedIn answers with are also unproven: if a good launch gets no clear "on" for the ad set or the ad, Marzigo stops and says "Not launched". That is safe for money, and the raw words are logged. Please make one real launch before the release.

## How to test
- CI: `apps/app/test/tools/ads.test.ts` ("a LinkedIn launch turns on every part, the campaign last") and `packages/adapters/test/zernio-ads.test.ts`.
- A person: one real LinkedIn launch with a small budget, then check all three switches in LinkedIn Campaign Manager.

## Good to know
- A LinkedIn launch that was approved for a later time before this change must be approved again.
- No existing campaign is affected: on 2026-12-29 production held no LinkedIn campaign made by Marzigo. Launches of campaigns made in LinkedIn itself are not stored in that table, so they were not checked.

## Follow-ups
- On other networks, a launch of a campaign made outside Marzigo does not check that something inside it is on.

## Spec questions
- The ticket says to use the existing `not_confirmed` answer. When the ad set or the ad is not on and the campaign was never sent, this pull request returns an error instead, with `status: not_confirmed` and `not_on` in its fields. Why: an "ok" answer makes the confirm page say "Done. It ran once." for a launch that did not happen. When the campaign was sent and something is not proven on, the answer stays "ok" with `not_confirmed`. Himesh or Sami: is that right?

Decision: D1444.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1801145289&installation_model_id=444514&pr_number=915&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F915&variant=show_it_working&signature=cea70fd1764768e71a0ef18d34b48d38e16c37f53994e7e6f8557f9ec68a2999"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/915?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->

<!-- engineering-memory:change-description:end -->
