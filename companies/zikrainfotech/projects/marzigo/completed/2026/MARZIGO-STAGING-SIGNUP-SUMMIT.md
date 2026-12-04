<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "MARZIGO-STAGING-SIGNUP-SUMMIT",
  "title": "Allow summit-ehr.com sign-up on staging",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "config/staging-signup-summit-ehr",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/staging-signup-summit",
  "claimId": "68cd8efb-bb7d-41ef-822d-0b364a338878",
  "startedAt": "2026-12-04T13:34:41.1901106+05:00",
  "updatedAt": "2026-12-04T09:15:12Z",
  "completedAt": "2026-12-04T09:15:12Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Only SIGNUP_ALLOWED_DOMAINS lines change; 574/576/586/600/605 touch other wrangler vars and other decisions",
  "changeRequest": {
    "provider": "github",
    "id": "613",
    "url": "https://github.com/marzigo/marzigo/pull/613",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "config/staging-signup-summit-ehr",
    "title": "Staging: allow summit-ehr.com sign-up (D938)",
    "updatedAt": "2026-12-04T09:15:15Z",
    "mergedAt": "2026-12-04T09:15:12Z",
    "closedAt": "2026-12-04T09:15:12Z"
  }
}
engineering-memory:metadata:end -->

# MARZIGO-STAGING-SIGNUP-SUMMIT: Allow summit-ehr.com sign-up on staging

## Summary
<!-- engineering-memory:summary:start -->
Team members with a summit-ehr.com email can now sign up on staging and Previews.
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
- None performed yet.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-04T13:34:41.1901106+05:00 — Task claimed.
- 2026-12-04T13:35:17.1799529+05:00 — Added summit-ehr.com to SIGNUP_ALLOWED_DOMAINS in staging and Preview blocks of apps/app/wrangler.jsonc; logged D938.,Check: biome check apps/app/wrangler.jsonc passed. Committed locally on config/staging-signup-summit-ehr; not pushed, no PR yet.
- 2026-12-04T14:15:29.1065050+05:00 — Astra xhigh review round 1: real issue, D938 overstated Preview sign-up; fixed wording. Round 2: no new issues.,Merged origin/main to settle a decisions.md conflict. Check job passed on 716263b9; PR 613 squash-merged as fe03ae01. Preview, e2e and MCP Inspector did not run before merge.
- 2026-12-04T09:15:12Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed
- `apps/app/wrangler.jsonc`: `SIGNUP_ALLOWED_DOMAINS` is now `zikrainfotech.com,z360.biz,summit-ehr.com` in the staging block and the Previews block. Previews follow the same rule as staging (card 06).
- The staging comment now says "team email domains" in place of "Z360 team email domains".
- `docs/decisions.md`: D938. Previews get the same list so the two stay in step, but no one can sign up on a Preview yet: Previews have no Google sign-in, and CI gives them no SES keys, so the email code answers `EMAIL_NOT_SET_UP`.

Why: team members who sign in to staging with a `summit-ehr.com` Google account got `SIGNUP_LIMITED`. Production does not change: its list stays empty, so every domain can sign up.

## How to test
1. After staging deploys, open `https://staging.marzigo.com/app/sign-in`.
2. Choose "Continue with Google" and pick a `summit-ehr.com` account. Sign-in finishes and makes a first business.
3. An address on another domain (for example a personal Gmail) still gets "Sign-up here is limited to team email addresses."

Check run locally: `biome check apps/app/wrangler.jsonc` passed.

## Review fixes
- Two read-only reviews (gpt-6.2-astra, xhigh). Round 1: D938 said Previews let `summit-ehr.com` people sign up, which is not true; D938 now says why. Round 2: no new issues.
- Merged `origin/main` to settle a `docs/decisions.md` conflict (D930 and D937 landed at the same place).

## Follow-ups
None.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/613?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->

<!-- engineering-memory:change-description:end -->
