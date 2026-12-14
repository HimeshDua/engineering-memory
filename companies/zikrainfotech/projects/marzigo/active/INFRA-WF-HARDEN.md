<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "INFRA-WF-HARDEN",
  "title": "Deploy tokens in step env and actions pinned by SHA",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "infra/workflow-hardening",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/infra-wf-harden",
  "claimId": "04fd5913-ee44-42df-9579-4e9fd7ccd205",
  "startedAt": "2026-12-14T17:00:30.4166309+05:00",
  "updatedAt": "2026-12-14T12:52:48Z",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Infra audit 2026-12-14 fix on its own files; open launch PRs 715-719 and older records cover other code",
  "changeRequest": {
    "provider": "github",
    "id": "731",
    "url": "https://github.com/marzigo/marzigo/pull/731",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "infra/workflow-hardening",
    "title": "Infra savings: pinned actions and step-only Cloudflare tokens (D1130, D1131)",
    "updatedAt": "2026-12-14T12:52:48Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# INFRA-WF-HARDEN: Deploy tokens in step env and actions pinned by SHA

## Summary
<!-- engineering-memory:summary:start -->
CI workflows are harder to hijack: every action is pinned to a commit and Cloudflare tokens sit only in the steps that need them, so 23 steps see a token instead of 66.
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
- D1130: secrets only in step env; scripts/workflow-hardening.ts --check also fails any Cloudflare-calling Wrangler step without its own token.
- D1131: every uses: pinned to a commit with its version tag as a comment; the script pins new lines on a rerun.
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
- Opus high review: every Cloudflare step keeps its token, SHAs match their tags; after rebase the check caught that PR 718's cmo-jobs version step had lost its token, fixed; --check exits 0, a copy without the token exits 1.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-14T17:00:30.4166309+05:00 — Task claimed.
- 2026-12-14T17:00:31.0386975+05:00 — Unplanned: not tied to a project goal
- 2026-12-14T17:46:19.9309877+05:00 — Local branch infra/workflow-hardening merges last: rebase on main, run node scripts/workflow-hardening.ts then --check, fix any step it names.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Merge last
Rebase on main after the other infra branches merge, run `node scripts/workflow-hardening.ts`, then `--check`, and fix any step it names.

## Why
Cloudflare tokens sat in job `env:`, where every step of the job saw them, and third-party actions ran from moving tags (infra audit GH-03).

## What changed
- Secrets live only in the `env:` of the steps that need them: 23 steps see a Cloudflare token instead of 66. The unused token in the Inspector job is gone.
- Every `uses:` is pinned to a commit, with its version tag as a comment.
- `scripts/workflow-hardening.ts` pins new lines on a rerun. `--check` fails on an unpinned action, a secret in workflow or job env, or a step that calls Cloudflare through Wrangler without its own token.
- The release step PR 718 added to read cmo-jobs' serving version gets its own token here; without it the release would stop at that step.
- D1130, D1131.

## How to test
- `node scripts/workflow-hardening.ts --check` exits 0.
- A copy of the workflows with that step's token removed exits 1 and names the step.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1799844768&installation_model_id=444514&pr_number=731&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F731&variant=show_it_working&signature=5542e174bbcf3a2e87bcd4d5f3968ce3f0e19274fb5ded7c2147511be84967ad"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/731?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
