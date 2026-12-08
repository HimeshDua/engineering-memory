<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "SITE-TOOL-DESCRIPTIONS",
  "title": "Site tool descriptions match the code",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "catalog/site-tool-descriptions",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/priceless-franklin-c66090",
  "claimId": "c7aef89c-10e8-46e8-9f04-0781ad94682f",
  "startedAt": "2026-12-08T18:09:50.6902294+05:00",
  "updatedAt": "2026-12-08T17:53:46Z",
  "completedAt": "2026-12-08T17:53:46Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Only catalog wording and two catalog flags for site tools (site.yaml, tools/site.ts, contracts). PR 537 changes the site service behavior, WEBSITE-ASTRO-PATH changes skills; neither edits site.yaml or tools/site.ts.",
  "changeRequest": {
    "provider": "github",
    "id": "654",
    "url": "https://github.com/marzigo/marzigo/pull/654",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "catalog/site-tool-descriptions",
    "title": "Site tool descriptions say only what the code does (D997)",
    "updatedAt": "2026-12-08T17:53:50Z",
    "mergedAt": "2026-12-08T17:53:46Z",
    "closedAt": "2026-12-08T17:53:46Z"
  }
}
engineering-memory:metadata:end -->

# SITE-TOOL-DESCRIPTIONS: Site tool descriptions match the code

## Summary
<!-- engineering-memory:summary:start -->
The site tools now tell the AI only what they really do, so it stops promising checks, rollbacks and domain moves that do not work that way.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Several site tool descriptions promised behaviour the code does not have: a site_create tool, a wording check on whole-file drafts, an instant rollback, an SEO-sounding check, and a domain move with no approval.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D992: descriptions follow service.ts; site.domain_connect asks for a yes before it ships; site.rollback is a revert commit only.,Dropped the site.get framework finding: site.get never returns framework.,Rejected Codex point that coming-soon rows describe planned behaviour: D233 prefix makes that intended.
- Renumbered D992 to D996: D992 is PR 652, D993 PR 653, D994 and D995 are on the THECMO-195 redesign branches.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/catalog/families/site.yaml, packages/catalog/src/tools/site.ts, generated contracts and catalog.json, packages/catalog/test/contracts.test.ts, docs/decisions.md D992, docs/progress.md
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- pnpm contracts no drift; catalog vitest 1892 passed; core site 103 passed; app site-tools 19 passed; typecheck and lint passed.,Codex gpt-6.2-sol medium review: 5 real findings fixed, 1 rejected.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-08T18:09:50.6902294+05:00 — Task claimed.
- 2026-12-08T18:10:02.1762419+05:00 — Task rebound: Desktop session may edit only its own worktree; planned worktree was never created.
- 2026-12-08T17:53:46Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

Every `site.*` tool description now says only what the code does (D997). Checked against `packages/core/src/site/service.ts` and `apps/app/src/tools/site.ts`.

- **site_id inputs** name `site_get`. They said `site_list or site_create`, but no `site_create` tool exists.
- **site.status** says its wording check covers only find and replace edits with new wording (up to three). A whole-file draft has nothing on record to look for, so it reports true without a check. With no preview or live address the flag is false; outside ready or published it is null. The preview link and screenshot show only when the host gives them.
- **site.publish** says to poll until the state is published. After five minutes the state can be published while `live_shows_change` is still false.
- **site.write** names the build and deploy files it refuses, in place of "setup files are never changed" (`vite.config.ts` or `tsconfig.json` are not refused).
- **site.check** (coming soon) is titled "Check page speed and links", the two checks it runs.
- **site.rollback** (coming soon) promises a revert commit only. Marzigo's Cloudflare OAuth scopes have no Workers write, so an instant version switch is not possible. Vendor is now GitHub.
- **site.domain_connect** (coming soon) asks for the owner's yes: `approval_required`, `requires_user_interaction`, `destructiveHint`, an `approval` input and the ApprovalResult output fields (hard rule 6). A domain move takes live traffic, maybe from an older site.
- **site.preview** (coming soon) names only fields `site_status` returns.

Dropped finding: `site.get` returning `framework` as null. `site.get` never returns that field; `framework` is an internal column only.

No release note: nothing visible changed for owners. Tool text only.

## How to test

- `pnpm contracts`: no drift (272 tools).
- `packages/catalog` vitest: 1892 passed, including a new test that pins `site.domain_connect`'s approval.
- `packages/core` site tests: 103 passed. `apps/app` `test/github/site-tools.test.ts`: 19 passed.
- `pnpm typecheck` and `pnpm lint` passed. Full test step: see the last checks line below.

## Review

Codex gpt-6.2-sol (medium), read-only. Fixed: status, publish, write and preview wording; the missing domain_connect test. Rejected: "coming-soon rows describe planned behavior". By D233 they carry the "Not ready yet:" prefix and describe the plan on purpose.

## Plan updates

`plan/product/tools-catalog.csv` and `plan/architecture/tool-contracts/site.json` still have the old `site.check` title, the old `site.rollback` and `site.preview` text, `site_create` in `site_id`, and no approval on `site.domain_connect`. The contract test lists these as D997 deviations.

## Follow-ups

- Real wording check for whole-file drafts in `site.status` (today it reports true). Out of scope here; PR 537 also changes `packages/core/src/site`.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/654?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->

<!-- engineering-memory:change-description:end -->
