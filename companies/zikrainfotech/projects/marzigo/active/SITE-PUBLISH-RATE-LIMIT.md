<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "SITE-PUBLISH-RATE-LIMIT",
  "title": "Site publish: rate limit is not a missing picture; prove large drafts by pages",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/site-publish-rate-limit-proof",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/landing-medspa/.tmp/wt-site-publish",
  "claimId": "579e41f1-2c40-4966-88b6-1ece5e45cd3b",
  "startedAt": "2026-12-17T22:58:02.5175805+05:00",
  "updatedAt": "2026-12-18T15:19:32.6544437+05:00",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Overlaps are keyword hits only: 786 Zernio, 791 audit wait, 537/599 old site and link PRs. None touches buildOf, owner pictures or the proof cap.",
  "changeRequest": {
    "provider": "github",
    "id": "801",
    "url": "https://github.com/marzigo/marzigo/pull/801",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "fix/site-publish-rate-limit-proof",
    "title": "SITE-PUBLISH-RATE-LIMIT: wait out GitHub rate limits; prove large drafts by pages",
    "updatedAt": "2026-12-18T10:19:11Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# SITE-PUBLISH-RATE-LIMIT: Site publish: rate limit is not a missing picture; prove large drafts by pages

## Summary
<!-- engineering-memory:summary:start -->
Website drafts no longer get stuck as 'will not publish' after a short GitHub slowdown, and bulk alt-text changes on a few pages are proven without the owner's picture check.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
2026-12-17 SustainMD alt-text drafts refused with no_picture: a GitHub secondary rate limit (one shared installation for all client sites) made buildOf read 'no checks', so after pictures were never taken and site_status told the AI to give up; drafts over 8 edits also skipped the preview proof entirely.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
buildOf treated any non-200 reply as 'no checks' and afterPictureAddress errors were swallowed, so a rate limit became a permanent no_picture; proveContent returned nothing for drafts over CHECK_CAP=8 edits.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- None recorded.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. buildOf and the Workers Builds comment read throw rate_limited; ownerPictures saves taken pictures then rethrows; missing-picture note says poll again 3 times,Proof and live check cap pages read (8) instead of edits (now 40); an edit stops after its first proving page; pages parsed once,Published build watch skips a rate-limited poll and still reads the live page; D1239, release note, site_publish description and contracts
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- biome on changed files; tsc core and app (src and test); vitest packages/core test/site 132 passed; apps/app site-tools 41 passed; catalog 1907 passed; pnpm contracts no drift,New tests fail on old code and pass on the fix; Opus high read-only review: no safety hole, 4 findings fixed with tests
- After the second main merge: pnpm contracts no drift (272 tools); core and app tsc exit 0; core test/site 277 passed; app site-tools 41 passed.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-17T22:58:02.5175805+05:00 — Task claimed.
- 2026-12-17T22:58:04.4078588+05:00 — Unplanned: not tied to a project goal
- 2026-12-17T23:21:31.9302263+05:00 — Committed 4124d6c15 on fix/site-publish-rate-limit-proof in .tmp/wt-site-publish; not pushed, no PR yet (waiting for Himesh). Recheck D1239 is free before push.
- 2026-12-18T14:44:30.8924524+05:00 — D1239 was taken on feat/date-range-filters; renumbered to D1270. Merged origin/main (docs conflicts, both sides kept); site tests 132 and 41 pass, contracts no drift. Pushed; PR 801 opened ready.
- 2026-12-18T15:19:28.4077535+05:00 — Merged main again (25 commits); only docs/decisions.md and docs/progress.md conflicted, kept both sides; decision renumbered D1270 to D1280 because two other branches now use D1270.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

**For users:** a website change no longer stops for good after a short GitHub slowdown. A bulk change on a few pages, such as alt text on every photo, is now checked by Marzigo itself, so it needs only the owner's one yes.

**Why:** on 2026-12-17 a client's alt-text drafts were refused with `no_picture`. All client sites share one GitHub App installation, so they share one rate-limit budget. A short secondary rate limit made `buildOf` read "no checks yet". The owner's after pictures were never taken, and `site_status` told the AI to tell the owner the change could never be published. Separately, any draft with more than 8 edits skipped the preview proof, even when all edits were on 2 to 6 pages.

1. `buildOf` and the Workers Builds comment read throw `rate_limited` on a GitHub rate limit, and never read it as "no checks yet".
2. `ownerPictures` saves the pictures it took, then rethrows the rate limit. The missing-picture note tells the AI to poll again (3 tries, a minute apart) before giving up.
3. The preview proof and the live check cap the pages they read at 8, instead of capping edits at 8. A draft can have up to 40 edits. An edit stops reading its other pages once one page proves it. Each page is parsed once.
4. After publish, a rate-limited build check is skipped for that poll, and the live page is still read.
5. The `site_publish` description and contracts are updated. Decision D1270, a progress line and a release note are included.

Safety: the budget only removes possible proofs. `provedAll` still needs a proof for every visible edit, so fewer proofs send more to the owner, never fewer.

## How to test

- `cd packages/core && npx vitest run test/site/`: 132 passed.
- `cd apps/app && npx vitest run test/github/site-tools.test.ts`: 41 passed.
- New tests (search `SITE-PUBLISH-RATE-LIMIT`): 12 alt-text edits on 2 pages are proven; section edits reach the page budget; a rate limit on check runs and on the preview comment is reported as `rate_limited`; `site_status` keeps the before picture and asks to wait; a published change is still checked live. Each new test fails on `main`.
- Also run: typecheck of core and app (source and tests), Biome on the changed files, catalog tests (1907 passed), `pnpm contracts` (no drift).
- Independent read-only review (Opus, high effort): no safety hole. Its 4 findings are fixed, each with a test.

## Screenshots

None: no screen changed. The AI's notes and tool results changed.

## Follow-ups

- Blog posts on the SustainMD preview answer 404 (`/blog/*`), and content-collection edits record no pages to check, so blog alt-text drafts still cannot be proven or pictured.
- Log GitHub's rate-limit headers (`x-ratelimit-resource`, `retry-after`) on site calls, to tell primary limits from secondary ones.
- One installation is shared by every client site. Fewer GitHub calls per draft would lower the chance of hitting the limit.

## Spec questions

None.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1800179044&installation_model_id=444514&pr_number=801&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F801&variant=show_it_working&signature=45bbf4af182b420855bd4c63fecacbbd7f882418f71a96d409f575ba91cac2e1"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/801?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
