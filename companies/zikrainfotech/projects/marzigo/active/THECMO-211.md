<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-211",
  "title": "DeDupe the codebase of merged Redesigned UI/UX",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "codex/thecmo-195-dedupe",
  "worktree": "/home/hems/.codex/worktrees/thecmo-195-dedupe/marzigo",
  "claimId": "0ab6456d-f320-458c-a11b-0fbac6559ed8",
  "startedAt": "2026-12-09T15:40:12.8299197+05:00",
  "updatedAt": "2026-12-09T15:59:20.6581663+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "The owner assigned THECMO-211 to the local dedupe follow-up to merged PR 656. The provisional record will be superseded and this record will be bound to the existing feature worktree.",
  "changeRequest": {
    "provider": "github",
    "id": "659",
    "url": "https://github.com/marzigo/marzigo/pull/659",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "codex/thecmo-195-dedupe",
    "title": "THECMO-211: Deduplicate the merged app redesign",
    "updatedAt": "2026-12-09T10:58:51Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-211: DeDupe the codebase of merged Redesigned UI/UX

## Summary
<!-- engineering-memory:summary:start -->
Reduce duplication in the merged app redesign while keeping the same UI and behavior.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
PR 656 left identical CSS rules and record markup in several pages, so updates needed to be made in more than one place.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Identical hero, band, preview glyph and pulse rules were owned by individual page modules. Two record drawers also repeated the same definition-list markup.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Share only identical rules. Keep page-specific CSS values and cascade priority, including skeleton geometry.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Forms, Library, Connections, Catalog, Context, and the Contacts and Leads record drawers. No API, routing, or data changes.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Web typecheck, targeted Biome, 27 web tests, contracts and local build passed. Independent Codex source review found no issues. Claude review could not run.
- 138 of 140 paired Chromium comparisons matched in screenshots and sampled computed styles.
- Targeted end-to-end tests against the final served build: 5 failed | 6 passed | 19 skipped (30). The unchanged baseline had 12 passed, 4 failed, and 14 skipped.
- All 642 web tests and the contract check passed. Chromium matched all 140 measured states and 138 screenshot pairs exactly. The unchanged baseline reproduced both remaining 10-pixel shadow differences. Four extra hover and keyboard checks matched, including return focus after Escape in both record drawers.
- The full check was stopped after failures in untouched backend suites. The parser timing test also exceeded its 15-second limit on the unchanged baseline. No Preview check has run because the branch is local.
- Final local end-to-end rerun after stopping the full suite: 4 failed | 12 passed | 14 skipped (30).
- The four originally failing browser cases now pass locally. Targeted app, web and tests type checks, Biome and contracts passed. Later e2e found existing accessibility failures on Connections counts and Forms copy buttons.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-09T15:40:12.8299197+05:00 — Task claimed.
- 2026-12-09T15:40:34.7423296+05:00 — Task rebound: The owner assigned THECMO-211 to work already isolated on codex/thecmo-195-dedupe.
- 2026-12-09T15:42:14.0074787+05:00 — Implementation is local on codex/thecmo-195-dedupe, based on main at 399d9dd9e. The diff is for review before push or PR creation.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

- Share repeated hero, card band, preview glyph, and loading animation styles. Contacts and Leads now share the same record fact markup.
- Keep each hidden Library folder count inside its button so it cannot make the page scroll sideways. The browser test now checks both the page and the open photo drawer.
- Seed an expired Google Analytics sign-in for the Connections test. It verifies the attention state and the Reconnect link.
- Document the clean local Worker setup for Contacts retry and Forms signed approval tests. The original local Worker rejected malformed key settings. The existing safe behavior and test expectations stay in place.

## Verification

- The dedupe passed 140 paired Chromium state and style comparisons at phone and desktop widths, including breakpoint edges, both themes, and reduced motion. 138 screenshot pairs matched exactly. A same-bundle control reproduced both tiny shadow differences. Four additional hover and keyboard checks matched, including focus return when dismissing both drawers.
- The four failures originally reproduced on main now pass in the targeted browser runs: Google Analytics attention and reconnect, Contacts retry, Library at 375 px, and the Forms confirmation preview and signed approval.
- All 642 web unit tests and the contract check passed in the dedupe verification. Targeted type and lint checks cover the follow-up edits.

## Known failures

- Once the original failures were resolved, the serial suites reached two existing accessibility issues: light-mode contrast on two Connections category counts and a visible text mismatch on two Forms copy buttons.
- The full local check was stopped after failures in backend suites outside this diff. The large-page parser timing assertion also failed on unchanged main. The other backend failures were not reproduced on main.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1799405931&installation_model_id=444514&pr_number=659&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F659&variant=test_this_pr&signature=6788bbd9099d183098e9895667e3494ee1957ebf37c15010c9690a98ef9e0485"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-test-this-pr-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-test-this-pr-v2-light.svg"><img alt="Test this PR" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-test-this-pr-v2-dark-3x.png" width="114" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/659?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
