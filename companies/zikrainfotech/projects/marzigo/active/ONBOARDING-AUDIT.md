<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "ONBOARDING-AUDIT",
  "title": "Onboarding audit run by the person's AI",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/onboarding-audit",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/onboarding-audit",
  "claimId": "ccde96e8-626e-4a6a-9904-99b988526c1a",
  "startedAt": "2026-12-07T16:57:14.7937930+05:00",
  "updatedAt": "2026-12-07T21:15:15.5867644+05:00",
  "completedAt": null,
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "Open PRs 537 (website edits) and 599 (connect links) and older first-report records share keywords only; this task adds audit.save, marzigo_start.audit, skill and Getting started changes not covered by them.",
  "changeRequest": {
    "provider": "github",
    "id": "636",
    "url": "https://github.com/marzigo/marzigo/pull/636",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "feat/onboarding-audit",
    "title": "Onboarding audit (umbrella, review only, do not merge)",
    "updatedAt": "2026-12-07T14:40:22Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# ONBOARDING-AUDIT: Onboarding audit run by the person's AI

## Summary
<!-- engineering-memory:summary:start -->
New businesses now run their first marketing audit in their own AI (Claude first) and Getting started leads them there in four steps: website, accounts, AI, audit.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
The automatic first report cost Marzigo money, used no AI, and the old Getting started steps did not lead the owner to connect their AI and get a real audit.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- test one
- Setup runs the audit first; an audit-only request stops at the audit in every state (R23, R29).
- A deleted Library item no longer counts as the current audit; a failed lookup sets audit_unavailable so the AI never reruns a paid audit (R25, R26).
- First report stays on until the audit is scored on four test businesses (Task 2.3, D4).
- audit.save is free and stores a Library report plus a business_audit row, idempotent per business and key (D976).
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Removed the basics step leftovers: two stale e2e tests and BasicsDialog with its helpers.
2. Final Codex review: 1 P1 and 4 P2 fixed (setup bypass, missing Library link, deleted audits, failed lookup, Preview-skipped e2e); one residual P2 fixed after re-review.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Vitest: db schema 60, catalog 1889, core audit start home 43, app audit checklist ask-above-copy 36, web getting-started first-report 25.
- Not run locally: e2e, full build, pnpm check; the PR check job and Preview run them.
- Targeted checks on the final tree, all exit 0: contracts, contracts:compat, skills:check, skills:eval offline, typecheck db core catalog web app tests, biome on changed files.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-07T16:57:14.7937930+05:00 — Task claimed.
- 2026-12-07T18:24:08.0971232+05:00 — Opened umbrella PR 636 and stacked drafts 633, 634, 635 on the new main; check jobs pending; not merged.
- 2026-12-07T19:42:09.7043031+05:00 — CI fixed (four tool lists, three app tests); all four check jobs green and PRs mergeable; waiting for Himesh to say merge.
- 2026-12-07T21:15:15.5867644+05:00 — Merged PR 633 (save tool), then PR 634 (skills) and PR 635 (Getting started) after retargeting each to main; PR 635 took a main merge that kept D973, D975 and D977 beside D976 in the docs. Umbrella PR 636 stays open.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
**Umbrella PR for review only. Do not merge.** It shows the whole onboarding audit diff in one place. The three stacked PRs below merge in order:

1. Part 1 (https://github.com/marzigo/marzigo/pull/633): `audit/1-save-tool` (audit.save, business_audit, marzigo_start, checklist)
2. Part 2 (https://github.com/marzigo/marzigo/pull/634): `audit/2-skills` (setup and site-audit skills)
3. Part 3 (https://github.com/marzigo/marzigo/pull/635): `audit/3-getting-started` (the page, e2e, D976)

The tree of part 3 equals this branch.

## What changed
The first marketing audit moves from the server-built first report to the business's own AI (Claude first), using Marzigo tools and skills. Getting started now leads there in four steps: website, accounts, AI, audit. See each part for detail, checks and follow-ups.

## Not in this change
- Ticket 0, the manual ChatGPT connector test.
- Task 2.3, scoring the audit on four test businesses.
- Tickets 4 and 5, shrinking the first report and the cleanup. Both wait for Task 2.3.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1799241432&installation_model_id=444514&pr_number=636&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F636&variant=proof_this_pr&signature=6a668d6f2b2e9558dc4373b578df696b957d31c0e2f8933570895766df09acd2"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-proof-this-pr-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-proof-this-pr-v2-light.svg"><img alt="Proof this PR" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-proof-this-pr-v2-dark-3x.png" width="121" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/636?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
