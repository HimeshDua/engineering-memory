<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "AD-TAGS-OTHER-BROWSER",
  "title": "Keep an owner's ad tags when the sign-in link opens in another browser",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/ad-tags-other-browser",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/cool-fermat-4e6c80",
  "claimId": "39abaf0f-6533-42d4-b94d-073eefc97f12",
  "startedAt": "2026-12-29T19:59:15.7472126+05:00",
  "updatedAt": "2026-12-29T16:17:20Z",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Read the files of open PRs 537, 599, 870, 883, 884, 909, 911, 912, 914, 915: none touches the sign-in link, first visit or sign-up source files. 914 (THECMO-353) shows saved tags; this keeps tags it cannot see. Historical records are merged work.",
  "changeRequest": {
    "provider": "github",
    "id": "916",
    "url": "https://github.com/marzigo/marzigo/pull/916",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "feat/ad-tags-other-browser",
    "title": "Keep an owner's ad tags when the sign-in email opens in another browser",
    "updatedAt": "2026-12-29T16:17:20Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# AD-TAGS-OTHER-BROWSER: Keep an owner's ad tags when the sign-in link opens in another browser

## Summary
<!-- engineering-memory:summary:start -->
A new owner who asks for a sign-in email in one browser and opens it in another keeps the campaign and ad they came from, so the staff Team dashboard counts the sign-up under its ad.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
An owner who asks for a sign-in email in one browser and opens it in another is saved with no ad tags and counts as Direct and referral.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The first visit lives only in the asking browser's storage (sign-in-request.ts), so the browser that opens the link sends empty values and the write-once signup_source row keeps them.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1445: the server keeps the cleaned first visit in ad_checkout under the hash of the link token for 10 minutes and gives it back once, to a new account with its own business only.,Turned down: tags in the email link, a row keyed by email, KV, and a new table. No migration.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/core/src/auth/link-visit.ts (new), auth.ts magic link send and verify hook, POST /api/sign-in/link reply,apps/web sign-in.tsx, sign-in-link.tsx, sign-in-request.ts, and the ads note in console/team.tsx
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Independent read-only review (Opus, high): no bug in the shipped code; three test findings fixed. No tests, typecheck or lint ran on the laptop; CI on PR 916 is the first run.
- CI check job on draft PR 916: first run failed on one lint error in a new web test, fixed in c04f373ad; the next run passed. The Preview and the end-to-end tests have not run, they start when the PR is marked ready.
- PR 916 marked ready 2026-12-29: check, Preview, MCP Inspector and e2e all passed on c04f373ad. e2e 112 passed, 76 skipped; all 5 sign-in link tests ran, the new other-browser test included. The Team dashboard e2e skips on a Preview, so the dashboard result is proven by the worker test team.test.ts.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-29T19:59:15.7472126+05:00 — Task claimed.
- 2026-12-29T19:59:17.7144406+05:00 — Unplanned: not tied to a project goal
- 2026-12-29T19:59:44.2937294+05:00 — Task rebound: The session works in its own worktree; the planned path was never created
- 2026-12-29T20:00:25.5535989+05:00 — Plan written, nothing built: keep the cleaned tags in ad_checkout under the link token's hash for 10 minutes and return them once to a new account. Waits for Himesh's yes.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

A new owner who asks for a sign-in email in one browser and opens it in another now keeps the campaign and ad they came from (D1445). Before, the tags lived only in the first browser, so an ad tap in Facebook's own browser that finished in Safari was counted as "Direct and referral".

1. The browser sends its first visit with the request for a link.
2. The server cleans it and keeps it for the link's 10 minutes, under the hash of the link's token.
3. Using the link deletes it. Only a new account with its own business gets it back.
4. The new browser then sends it as before, so the save and the ad events are unchanged.

The Team dashboard's note no longer says another browser loses the tag.

## What stays safe

- Meta's click id is never kept or sent back.
- An account that exists, or a person who joins by invite, gets no source.
- No tags means the source stays empty.
- The tags are never in the email.
- A failure to keep or read them never stops a sign-in.

No migration. No release note: only staff see the change.

## How to test

1. Open `/for/med-spas?utm_source=facebook&utm_medium=paid_social&utm_campaign=spring&utm_content=ad-1`.
2. Tap "Sign up for free" and ask for a link with a new address.
3. Open the link in another browser and tap "Sign in to Marzigo".
4. On the staff Team dashboard, the owner shows Meta, `spring` and `ad-1`.

New tests cover the same path up to the dashboard, a sign-up with no tags, an existing account, an invited person, an expired link and a database failure.

## Follow-ups

- Privacy page: no sentence becomes false. Add one before the release that carries this: "When you ask for a sign-in link, we keep the ad and page tags that brought you here, with OpenAI's ad click reference if there is one, for up to 10 minutes, so we can count your sign-up if you open the email in another browser." This pull request does not edit the page, because PR 883 has that file open.

## Known limits

- A person who leaves the ad's browser without asking for a link still has no tags.
- So does a person whose link expired and who asks for a new one in the second browser.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1801149533&installation_model_id=444514&pr_number=916&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F916&variant=prove_it_works&signature=e9622b12e51346ba80fd4718e1c981e91345b251869e9f87fb34a00ef1fe1186"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/916?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
