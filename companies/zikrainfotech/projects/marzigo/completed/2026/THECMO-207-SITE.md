<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-207-SITE",
  "title": "Site edits: live address, preview before approval, live recheck",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "site/live-checks",
  "worktree": "/home/hems/projects/marzigo/.worktrees/site-live-checks",
  "claimId": "587d13ca-4f0e-4fe2-8975-2a53198f7ae5",
  "startedAt": "2026-12-08T22:58:17.0593113+05:00",
  "updatedAt": "2026-12-08T20:58:10Z",
  "completedAt": "2026-12-08T20:58:10Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Only historical overlaps; SITE-TOOL-DESCRIPTIONS (PR 654) is merged and changed descriptions and write refusals, this fixes live address refresh, preview gating and live rechecks (flow test T2-5, T2-6, T4-6, T4-8)",
  "changeRequest": {
    "provider": "github",
    "id": "658",
    "url": "https://github.com/marzigo/marzigo/pull/658",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "site/live-checks",
    "title": "Site edits: prove the preview by its content, fail closed on approval and publish (THECMO-207)",
    "updatedAt": "2026-12-08T20:58:15Z",
    "mergedAt": "2026-12-08T20:58:10Z",
    "closedAt": "2026-12-08T20:58:11Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-207-SITE: Site edits: live address, preview before approval, live recheck

## Summary
<!-- engineering-memory:summary:start -->
Owners are never told a website change is live before Marzigo has checked it, never approve a change without a working preview, and Marzigo follows the site to its new address after a move.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
THECMO-207 flow tests found old-code gaps in the site edit flow: T2-5 and T4-6 (old live address kept after a move), T2-6 (approval with no preview, called live when not), T4-8 (a later status never rechecks the live site).
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1001: preview proven by page content (every edit marker on the exact preview origin, proof bound to head SHA); per-commit host links dropped after Sol showed Workers and Vercel links can move
- Removal-only, style-only and over-8-edit drafts are preview_unproven with no bypass; residual risk: old text elsewhere on the page can match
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
- tsc core, catalog, adapters, app; whole-repo pnpm lint; pnpm contracts no drift; core site tests 160 after merging main; adapters 77; app 120; marzigo-website eval 15 of 15
- Six Sol gpt-6.2-sol medium rounds; last round 4 bugs fixed and spot-checked by the lead
- CI check job passed on df76f7c7a after fixing two test type errors (core test tsconfig was not run locally)
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-08T22:58:17.0593113+05:00 — Task claimed.
- 2026-12-08T23:17:27.0479874+05:00 — First fix committed locally as b9073b467 (D998); Sol medium review found 3 high and 3 medium gaps (preview usability, strict address proof, live check against the returned address, fail closed on preview read, retry interval, late build failure); second round in progress. Not pushed.
- 2026-12-09T01:35:54.9620229+05:00 — Draft PR 658 opened; merge when the check job is green, per Himesh
- 2026-12-08T20:58:10Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

Site edit safety for the `site.*` tools, from the THECMO-207 flow tests (T2-5, T2-6, T4-6, T4-8) and six Sol medium review rounds. Decision D1001.

- **Preview proven by content.** A draft's preview counts only when its link answers 200 over https on the exact preview origin and every edit (8 at most) shows its marker on the page. A marker is new text, absent from the old text under the same normalization the live check uses. The proof is stored with its version, head SHA and link. Approval and publish re-run it fresh against the bound preview and refuse with `preview_changed`, `no_preview` or `preview_unproven`.
- **No approval without a working preview.** `schedule.create` fails closed when the inner `site.publish` preview fails. The approval shows only the bound link. A failed poll makes a ready draft unusable at once.
- **Fetch safety.** Opt-in `refuseDowngrade` and `exactOrigin` options on the page fetch: no https to http hop, and no redirect to another origin. Retries happen only on no answer (2 retries, 8 s per try). A real 4xx or 5xx refuses at once.
- **Races.** Clearing a preview and writing recovered markers are each one conditional UPDATE on the head SHA (and the stored edits), so a newer save is never overwritten.
- **Address after a move.** `resolveSite` refreshes the live address only with strict proof: same host or www twin after redirects, plus content from the repo's home source. It knows the Next.js app and pages routes and SvelteKit.
- **Live checks.** Per change type, versioned, stored per URL, with a recheck window. Older stored results are checked again. Plain-text `site.notes` is kept under `legacy`.

`marzigo-website` 1.2.9 explains `preview_unproven` to the AI.

## Known limits

- Removal-only edits, style-only edits and drafts with more than 8 edits cannot be approved through this flow yet (`preview_unproven`, no bypass). A rule for them is a separate decision.
- Text the old build already shows elsewhere on the same page can still match a marker. The owner sees the preview before approving.

## How to test

- `tsc --noEmit` in `packages/core`, `packages/catalog`, `packages/adapters` and `apps/app`
- `pnpm lint` and `pnpm contracts`
- `cd packages/core && npx vitest run test/site test/site-connection.test.ts test/tools`
- `cd packages/adapters && npx vitest run test/cloudflare.test.ts`
- `cd apps/app && npx vitest run test/github test/tools/schedule-preview.test.ts test/gateway`
- `pnpm skills:eval -- marzigo-website`

## Follow-ups

- Decide how removal-only, style-only and large drafts get approved.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/658?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
