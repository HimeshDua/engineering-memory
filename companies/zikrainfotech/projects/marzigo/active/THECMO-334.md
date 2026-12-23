<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-334",
  "title": "Ad pauses show a false still running error after the campaign is already paused",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-334-ads-pause-live-status",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/thecmo-334",
  "claimId": "531f929d-dedc-4212-8a86-d7f12bce3cbf",
  "startedAt": "2026-12-23T16:14:03.8446261+05:00",
  "updatedAt": "2026-12-23T16:52:36.6085445+05:00",
  "completedAt": null,
  "fixCount": 3,
  "relatedTaskIds": [],
  "overlapDecision": "No open PR touches ads-manage.ts, tools/ads.ts, the Zernio fake or error-text.ts; this only changes how a pause is confirmed",
  "changeRequest": {
    "provider": "github",
    "id": "848",
    "url": "https://github.com/marzigo/marzigo/pull/848",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "fix/thecmo-334-ads-pause-live-status",
    "title": "THECMO-335: Check the network's live status before saying an ad pause failed",
    "updatedAt": "2026-12-23T11:23:59Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-334: Ad pauses show a false still running error after the campaign is already paused

## Summary
<!-- engineering-memory:summary:start -->
Pausing an ad now shows what the ad network really did, so people no longer see a false still running error after a pause that worked. PR ticket THECMO-335, part of THECMO-334.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
On 2026-12-23 all four campaign pauses in production (2 Meta, 2 ChatGPT ads) said still running; Meta history shows it had paused at 08:42:40 UTC, before the error.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
pauseHeld trusted the write reply, which Zernio v2 answers from its stored copy. The old copy is the most likely cause; the exact reply was not kept.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1373: a reply that says paused is believed; any other reply costs one live-status read, which decides paused, running or not confirmed (status_unknown).
- An unconfirmed pause stays vendor_error, never status_unknown: status_unknown would delay the alert of a timed pause by a day and refuse a harmless repeat. This replaces the status_unknown wording in the first decision entry.
- Tickets (owner, 2026-12-23): the ad pause work and its Part 2 (launch and budget replies) run under THECMO-335, Ad pauses show a false still running error after the campaign is already paused. THECMO-334, the team feedback ticket, is the parent link only. This record keeps the id THECMO-334 because PR 848 was claimed under it.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. Every pause goes through one check that reads the live status when the reply does not say paused
2. 2. Pause all sends every pause before it reads statuses and lists not_confirmed apart from failed
3. 3. The received statuses are logged
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/adapters/zernio/ads-manage.ts pauseAndConfirm
- apps/app/src/tools/ads.ts every pause path
- packages/testing/src/handlers/zernio.ts staleSwitchReply and live-status routes
- ads.pause error list gains status_unknown
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Typecheck passed: adapters, testing, app and app tests
- Biome passed on changed files
- Tests not run locally; CI runs them
- PR 848 draft check passed on b4cec8a35 (first real run of the new tests)
- PR 848 full run on b4cec8a35: check job and Preview passed; e2e and MCP Inspector still running when this was written
- PR 848 full run on b4cec8a35: check job, Preview, MCP Inspector and e2e (54 of 54) all passed
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-23T16:14:03.8446261+05:00 — Task claimed.
- 2026-12-23T16:14:04.9651223+05:00 — Unplanned: not tied to a project goal
- 2026-12-23T16:24:19.4597310+05:00 — Draft PR 848 (THECMO-335) opened; independent review found five gaps, all fixed; CI runs the tests. Next: Part 2 (launch and budget replies, repeated failure alert) and one real test pause after the release.
- 2026-12-23T16:52:36.6085445+05:00 — Owner asked to merge PR 848 once CI is green; every check passed, so it merges to main with a merge commit. Not released. Left: pause one real test campaign after the release; Part 2 (launch and budget replies) runs in its own session and PR under THECMO-335.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Ticket: THECMO-335 (part of THECMO-334)

## What changed for users
Pausing an ad now shows what really happened.

On 23 December, four "Pause an ad" steps said the campaign was still running. For the Meta campaign, Meta's change history shows the pause had worked before the error appeared.

| The network says | Before | Now |
|---|---|---|
| Paused, but the first reply was old | Error: "still running" | Paused |
| Still running | Error: "still running" | The same error, now checked with the network |
| Cannot be read | Error: "still running" | "The pause was sent, but not confirmed. It may still be running." |

## Why it happened
After a pause, the ads service answers with the campaign as it has it stored, and that copy can be old. We trusted it. We did not keep the exact reply, so the old copy is the most likely cause, not a proven one. The statuses are now logged, so the next case can be proven.

## How it works
- One check now serves every pause: campaign, ad set, single ad, "pause all", and the safety pauses after a raced launch or a dry run.
- A reply that says paused is believed, as before, with no extra read.
- Any other reply costs one live read, 8 seconds at most.
- "Pause all" sends every pause first and reads statuses after. Campaigns it could not confirm are listed in `not_confirmed`, apart from `failed`.
- A timed pause that is not confirmed still alerts the owner at once.
- No change to skills, tool names, tool descriptions, error codes or prices. Decision: D1373.

## How to test
- CI runs the new tests: old reply (Meta campaign, ad set and ad, ChatGPT ads campaign, pause all), still running, and network not readable.
- After the release: pause one real test campaign and check that it reports paused.

## Checks
- Typecheck passed: adapters, testing, app and its tests.
- Biome passed on the changed files. Contracts show no drift.
- Tests were not run locally. CI runs them.

## Follow-ups
- Check launch and budget replies for the same problem.
- An alert when one tool keeps failing.

## Good to know
- LinkedIn, Pinterest and The Trade Desk have no live campaign read. An old reply there ends as "not confirmed".

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1800617039&installation_model_id=444514&pr_number=848&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F848&variant=prove_it_works&signature=35b2dcb2404c232acb1b722029980b40ef66d046f156a09586609e579f91147a"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/848?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
