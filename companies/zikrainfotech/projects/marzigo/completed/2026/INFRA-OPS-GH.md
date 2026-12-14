<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "INFRA-OPS-GH",
  "title": "Ops script gh wrapper crash",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/cloudflare-ops-gh",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/infra-ops-gh",
  "claimId": "6e886823-de3c-42d2-971c-47c598dfe357",
  "startedAt": "2026-12-14T21:20:16.7398449+05:00",
  "updatedAt": "2026-12-14T17:20:57Z",
  "completedAt": "2026-12-14T17:20:57Z",
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up fix to merged INFRA-CF-OPS (PR 726); PR 737 and the merged remote branch do not touch scripts/infra/cloudflare-ops.sh",
  "changeRequest": {
    "provider": "github",
    "id": "744",
    "url": "https://github.com/marzigo/marzigo/pull/744",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/cloudflare-ops-gh",
    "title": "Infra: stop the ops script's gh wrapper calling itself",
    "updatedAt": "2026-12-14T17:20:57Z",
    "mergedAt": "2026-12-14T17:20:57Z",
    "closedAt": "2026-12-14T17:20:57Z"
  }
}
engineering-memory:metadata:end -->

# INFRA-OPS-GH: Ops script gh wrapper crash

## Summary
<!-- engineering-memory:summary:start -->
The account settings script no longer crashes when it changes GitHub settings without a GH override.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
cloudflare-ops.sh --apply github crashed with exit 139 when GH was unset.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The gh() wrapper ran gh_cmd=(gh), which resolved back to the gh function, so it recursed until bash ran out of stack. PR 726 checks used a GH stub, which hid it.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- None recorded.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. Both wrappers call their command through the command builtin, which skips shell functions.,2. Runbook says run from the main checkout and records that all settings were applied on 2026-12-14 with the 90-day webhook window.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- scripts/infra/cloudflare-ops.sh,docs/runbooks/cloudflare-ops.md
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- bash -n passed.,Stub gh on PATH with GH unset: fixed script exit 0 and the stub got the PATCH and PUT calls; the old script exit 139.,Real gh with GH unset: fixed script printed = for both GitHub settings and exit 0.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-14T21:20:16.7398449+05:00 — Task claimed.
- 2026-12-14T21:20:17.3104001+05:00 — Unplanned: not tied to a project goal
- 2026-12-14T21:21:57.5548189+05:00 — Committed b4efec386 on fix/cloudflare-ops-gh; not pushed, waiting for Himesh to approve a draft PR.
- 2026-12-14T21:25:03.2674421+05:00 — PR 744 opened as draft; check job passed on b4efec386. Waiting for Himesh to decide on merge.
- 2026-12-14T22:20:50.9476358+05:00 — Himesh asked to merge; PR 744 merged into main with a merge commit after its green check (main had not touched its files).
- 2026-12-14T17:20:57Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

- `scripts/infra/cloudflare-ops.sh`: with `GH` unset, `--apply github` crashed with exit 139. The `gh()` wrapper ran `gh`, which resolved back to the same function, so it called itself until bash ran out of stack. Both wrappers now run their command through the `command` builtin, which skips shell functions. `WRANGLER=wrangler` had the same flaw.
- `docs/runbooks/cloudflare-ops.md`: run the script from the main checkout. Records that every setting was applied on 2026-12-14 with the 90-day webhook window.

The checks in PR 726 pointed `GH` at a stub, so they never ran the default path.

## How to test

1. Put a stub `gh` first on `PATH`, leave `GH` unset, and run `bash scripts/infra/cloudflare-ops.sh --apply --repo x/y github`. It exits 0 and the stub gets the read, the PATCH and the PUT. The script on `main` exits 139 in the same setup.
2. With the real `gh` and `GH` unset, `bash scripts/infra/cloudflare-ops.sh --apply github` prints `=` for both GitHub settings, because they are already on, and exits 0.

## Follow-ups

- Each Preview queue lists 113 to 228 producer Workers, including `pr-337`. Old Preview Workers may still exist. Not checked here.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1799857420&installation_model_id=444514&pr_number=744&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F744&variant=prove_it_works&signature=7603e6181fcac32b7632834e34acf4a89b6145206ac9facdfafc5bdb9c3f1734"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-light.svg"><img alt="Prove it works" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-prove-it-works-v2-dark-3x.png" width="129" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/744?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
