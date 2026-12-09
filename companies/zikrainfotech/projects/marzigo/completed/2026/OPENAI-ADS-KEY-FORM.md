<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "OPENAI-ADS-KEY-FORM",
  "title": "Open the key and region forms from the new connection page",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/openai-ads-key-form",
  "worktree": "/home/hems/projects/marzigo",
  "claimId": "c24f0dd3-8618-4e94-a51d-1fc492956351",
  "startedAt": "2026-12-09T22:45:44.9482321+05:00",
  "updatedAt": "2026-12-09T18:11:04Z",
  "completedAt": "2026-12-09T18:11:04Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "PR 673 restyles buttons; this fixes the ads connect route in connect-now.ts and zernio.tsx",
  "changeRequest": {
    "provider": "github",
    "id": "674",
    "url": "https://github.com/marzigo/marzigo/pull/674",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/openai-ads-key-form",
    "title": "Fix: ad apps that need a key, region or login choice open that step",
    "updatedAt": "2026-12-09T18:15:44Z",
    "mergedAt": "2026-12-09T18:11:04Z",
    "closedAt": "2026-12-09T18:11:05Z"
  }
}
engineering-memory:metadata:end -->

# OPENAI-ADS-KEY-FORM: Open the key and region forms from the new connection page

## Summary
<!-- engineering-memory:summary:start -->
Ad apps that need a key, region or login choice now open that step from their Connect button.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Not recorded yet.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
connectTile sent every ads network to /api/zernio/connect; networks needing a step first (D829, D833) got a 400 pointing at a form only the social accounts screen has.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- None recorded.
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
- tsc for web and tests passed,Biome passed on changed files,Vitest connections and connection-kit 9 passed,e2e left to the PR Preview
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-09T22:45:44.9482321+05:00 — Task claimed.
- 2026-12-09T22:45:54.8251836+05:00 — Task rebound: Session works in the main checkout on the new branch
- 2026-12-09T18:11:04Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed for users
On an app's page under Connections, **Connect OpenAI ads** showed "OpenAI ads connects with an API key. Paste it in the form on this page." with no form anywhere. The same broke The Trade Desk (partner ID and token), Amazon ads (region) and the conversion destinations (Klaviyo events, Taboola, Outbrain and the rest). Microsoft ads skipped its "Microsoft or Google login" choice, so an owner with a Google login could not connect.

Root cause: the redesigned app page sent every ads network straight to the sign-in route (`/api/zernio/connect`). These networks need a step first (D829, D833), and that step only exists on the social accounts screen.

Now their Connect opens the social accounts screen for that network, and the form or choice shows at once with no second click.

## How to test
1. Open Connections, OpenAI ads, click **Connect OpenAI ads**. The API key form shows.
2. Same for The Trade Desk (partner ID and token), Amazon ads (region) and Microsoft ads (login choice).

New e2e cases in `tests/ads-connect/newer-ad-networks.e2e.ts` cover the OpenAI ads, The Trade Desk and Microsoft ads pages.

## Checks run
- `tsc` for `apps/web` and `tests`: pass
- Biome on the changed files: pass (one older warning in `analytics-unload.test.ts`)
- Vitest `connections.test.tsx`, `connection-kit.test.tsx`: 9 passed
- e2e not run locally; the Preview runs the `ads-connect` area.
- Three read-only agents audited every other Connect path for the same class of bug. Nothing else found except the follow-up below.

## Follow-ups
- A Google Docs, Sheets or Slides account that still exists would show a Reconnect that always fails (retired in D847). Production holders were removed by hand, so it should not show. Hide Reconnect for retired products in a later PR.
- Meta ads with several Facebook Pages falls back to the social accounts screen, where Connect needs a second click before the page picker. It works.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
<!-- engineering-memory:change-description:end -->
