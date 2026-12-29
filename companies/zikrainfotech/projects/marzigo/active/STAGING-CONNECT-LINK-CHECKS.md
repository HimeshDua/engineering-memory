<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "STAGING-CONNECT-LINK-CHECKS",
  "title": "Nightly e2e on staging: connect link checks match the links Marzigo gives",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/staging-connect-link-checks",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/determined-montalcini-4823aa",
  "claimId": "a79a723b-07b8-476b-9702-7593b7776e33",
  "startedAt": "2026-12-29T21:30:40.2509183+05:00",
  "updatedAt": "2026-12-29T21:33:36.5248845+05:00",
  "completedAt": null,
  "fixCount": 3,
  "relatedTaskIds": [],
  "overlapDecision": "Test-only fix of two outdated connect link checks from the 2026-12-29 nightly run. PR 450 (branch fix/nightly-connect-links) merged 2026-11-18 and shares only a name. THECMO-379 is Vercel and Netlify accounts. PRs 537, 599, 870, 883 and 884 do not touch these two e2e files.",
  "changeRequest": {
    "provider": "github",
    "id": "917",
    "url": "https://github.com/marzigo/marzigo/pull/917",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "fix/staging-connect-link-checks",
    "title": "Nightly e2e: connect link checks expect the network the call names",
    "updatedAt": "2026-12-29T16:33:02Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# STAGING-CONNECT-LINK-CHECKS: Nightly e2e on staging: connect link checks match the links Marzigo gives

## Summary
<!-- engineering-memory:summary:start -->
The nightly test run on staging checks the connect links Marzigo really gives, so a red night means a real problem again. No product behaviour changed.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The nightly e2e run 52505956916 (2026-12-29, commit e4069b803) failed on two connect link checks, and 13 more tests in the same two groups were skipped because of them.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Both checks were outdated. D1412 opens the sign-in of the one network a call needs: a post that names only Instagram, and reviews.reply, whose binder (bindReply) reads Google from the review id before the connection gate runs. Previews have no Zernio key, so on a pull request both tests take their not-ready branch and never check the link.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- The product stays as it is: D1415 keeps a link general only where the code does not know the network, and a Google review id names it. Each tool keeps exactly one allowed link in the test.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. zernio-connect e2e: the social.post link must name Instagram and the business.
2. business-profile e2e: the reviews.reply link must name Google Business Profile; reviews.reply_delete keeps the general link.
3. Unit test: the connect links of reviews.list, reviews.reply and reviews.reply_delete, so a pull request checks them.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- tests/zernio-connect/zernio-connect.e2e.ts
- tests/business-profile/business-profile.e2e.ts
- apps/app/test/tools/business-profile.test.ts
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Independent read-only review of the diff: every expected link matches the code, no check became weaker.
- decision-ids check on the branch: clean.
- No local tests, typecheck or lint: they run in GitHub CI.
- PR 890 Preview e2e (2026-12-28): all 13 zernio-connect tests and both business-profile tests passed on the not-ready path.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-29T21:30:40.2509183+05:00 — Task claimed.
- 2026-12-29T21:30:41.2537580+05:00 — Unplanned: not tied to a project goal
- 2026-12-29T21:31:00.5911796+05:00 — Task rebound: The planned worktree was never created; the work runs in the desktop session's own worktree.
- 2026-12-29T21:33:36.5248845+05:00 — Handoff: draft PR 917 is open and waits for its check job. Next: mark it ready when that is green, then prove both checks with a Nightly e2e on staging run. Follow-up, not built: the reviews.reply_delete link could open the Google sign-in.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

The nightly e2e run on staging was red because of two outdated checks on connect links. Both now expect the link Marzigo gives. No product code changed.

| Check | Test or product wrong? | Why |
|---|---|---|
| `social.post` to Instagram only (`tests/zernio-connect`) | Test | D1412 opens the sign-in of the one network a post names. The test still expected the screen with every network. |
| `reviews.reply` with a Google review id (`tests/business-profile`) | Test | The tool reads the network from the review id (`platformOf`, used by `bindReply`) before the connection check runs. A Google id can only be answered on Google, and D1415 keeps a link general only where the code does not know the network. |

Each tool still has exactly one allowed link. `reviews.reply_delete` keeps the general link it gives today.

**Why pull requests missed this:** a Preview has no Zernio key, so both tests take their "not ready yet" path there and never reach the link. A new unit test checks the links of `reviews.list`, `reviews.reply` and `reviews.reply_delete`, so the check job covers them. `gates.test.ts` already covers `social.post`.

## How to test

- The check job runs the new unit test.
- The Preview e2e runs `zernio-connect` and `business-profile`, on the "not ready yet" path only.
- The proof for the two failures is the next "Nightly e2e on staging" run. It can also be started by hand on this branch, since the product did not change.

## Screenshots

Not needed: nothing visible changed. No release note for the same reason.

## Follow-ups

- `reviews.reply_delete` works on Google only, but its link opens the screen with every network. By D1415 it could open the Google Business Profile sign-in.

## Spec questions

None.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1801153981&installation_model_id=444514&pr_number=917&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F917&variant=show_it_working&signature=1d37cc9839d0ebb4aaf8b05ece247c015acd0bacbd132cf093e33d0b7a826369"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/917?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
