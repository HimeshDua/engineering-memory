<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "INFRA-OPS-GH",
  "title": "Ops script gh wrapper crash",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/cloudflare-ops-gh",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/infra-ops-gh",
  "claimId": "6e886823-de3c-42d2-971c-47c598dfe357",
  "startedAt": "2026-12-14T21:20:16.7398449+05:00",
  "updatedAt": "2026-12-14T21:21:57.5548189+05:00",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up fix to merged INFRA-CF-OPS (PR 726); PR 737 and the merged remote branch do not touch scripts/infra/cloudflare-ops.sh",
  "changeRequest": null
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
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Ops script: stop the gh wrapper calling itself. With GH unset, --apply github recursed until bash crashed (exit 139); both wrappers now go through the command builtin. Runbook: run from main, settings applied 2026-12-14.
<!-- engineering-memory:change-description:end -->
