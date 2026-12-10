<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "OPENAI-ADS-RECONNECT",
  "title": "OpenAI ads reconnect keeps the same account",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/openai-ads-reconnect",
  "worktree": "/home/hems/projects/marzigo/.worktrees/openai-reconnect",
  "claimId": "e0b4156d-195e-472a-a0ff-08de66619c4d",
  "startedAt": "2026-12-10T04:36:13.5227936+05:00",
  "updatedAt": "2026-12-10T05:25:31.9101922+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up fixes from the PR 676 UX review, separate files from other work",
  "changeRequest": {
    "provider": "github",
    "id": "681",
    "url": "https://github.com/marzigo/marzigo/pull/681",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "fix/openai-ads-reconnect",
    "title": "OpenAI ads: a reconnect keeps the same ad account",
    "updatedAt": "2026-12-09T23:54:02Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# OPENAI-ADS-RECONNECT: OpenAI ads reconnect keeps the same account

## Summary
<!-- engineering-memory:summary:start -->
Reconnecting an OpenAI ads account now keeps the same ad account; a key for a different account is refused and nothing changes.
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
- tsc app, web and tests pass; biome clean; vitest app ads 242 and web zernio 29 passed,Codex Sol medium review: 5 findings, 3 fixed, 1 rejected (key stored is the held account own key), 1 follow-up race,PR 681 check job passed; Preview and e2e not run before merge
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-10T04:36:13.5227936+05:00 — Task claimed.
- 2026-12-10T04:53:26.5984052+05:00 — Task resumed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Stacked on #678. It retargets to main once #678 merges.

## What changed for users
Reconnecting an OpenAI ads account opened the same key form as a fresh connect, so a key from another ad account silently replaced the business's account. Now a Reconnect sends the account id with the key (from the Connections app page, the account page and the social accounts screen). The server checks that the account belongs to this business, using the org from auth, and that the key reaches that same account. A key for another account is refused with `409 wrong_account`, nothing is filed, and the extra account the key added at Zernio is removed when no business holds it (D1032).

Zernio's docs: "Reposting a rotated key for the same ad account updates the connection in place," so a key for the right account keeps its id.

## Checks run
- `tsc` for `apps/app`, `apps/web` and `tests`: pass
- Biome on the changed files: pass
- Vitest: app `tools/ads.test.ts` 242 passed (reconnect match, mismatch, other business), web `zernio.test.ts` 29 passed
- New e2e step: the Reconnect address sends `reconnect` in the POST body. Typechecked, not run locally.
- Codex Sol review: 5 findings. Fixed: a Reconnect link lost the account id, form state carried over, and a 404 with no next step. Not taken: storing at Zernio before the compare, because the key stored is still that held account's own valid key.

## Follow-ups
- Rare race: the cleanup of an unheld account at Zernio can race a fresh connect of that same account from another tab.
- One live check on staging: post the same real key twice and confirm the id stays.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1799452400&installation_model_id=444514&pr_number=681&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F681&variant=prove_it_works&signature=7c533d68466d770280827a7084d127f2932228fb963ad0af79e195ce8831449f"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/681?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
