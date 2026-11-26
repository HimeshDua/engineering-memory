<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-619",
  "title": "Settings pages without a menu entry get no access guard",
  "status": "change_open",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "fix/sdev-619-settings-guard",
  "worktree": "/home/hems/projects/summit-ehr/.worktrees/sdev-619",
  "claimId": "811677bb-160f-4ed5-b54a-004246e2b319",
  "startedAt": "2026-11-26T14:56:09.8272145+05:00",
  "updatedAt": "2026-11-26T15:14:54.4189172+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "GitHub issue 721; no open PR touches the settings shell guard",
  "changeRequest": {
    "provider": "github",
    "id": "1054",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/1054",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "fix/sdev-619-settings-guard",
    "title": "SDEV-619: Settings pages off the menu stay closed, and only platform admins open the default templates",
    "updatedAt": "2026-11-26T10:05:05Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# SDEV-619: Settings pages without a menu entry get no access guard

## Summary
<!-- engineering-memory:summary:start -->
Settings pages that are not on the Settings menu now stay closed, and only Summit platform admins open the default note template and form editors.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
GitHub issue 721: SettingsShell matched unlisted settings paths to bare /settings, which has no permission, so they opened for every role; default template editors inherited the clinic manage permission.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The guard reused findNavigationItem, whose /settings entry is a permissionless fallback, so a missing rule meant open.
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
- Repro on dev: unlisted path and default note editor open for clinic admin; after fix both restricted.
- settings-nav and settings-shell tests pass; walk test fails on a dummy unlisted page; web tsc and biome on edited files pass.
- Codex Astra/high review: one real finding (scheduling exception matched descendants), fixed with exact match plus test.
- Four Codex Astra/xhigh reviews of PR 1054 (guard logic, role matrix, tests, security/redirect): no findings.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-11-26T14:56:09.8272145+05:00 — Task claimed.
- 2026-11-26T15:00:53.2915897+05:00 — Fix: nav.ts settingsPageRule + canOpenSettingsPage with an off-menu table (scheduling redirect open, both defaults platform); shell uses it; walk test fails on any settings page.tsx without a rule.
- 2026-11-26T15:03:51.5684930+05:00 — Committed 1683269bf on fix/sdev-619-settings-guard; not pushed, no PR yet.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Settings pages that are not on the Settings menu now stay closed in the browser. Before this, they opened for every signed-in role. Only Summit platform admins can now open the default note template and default form editors.

Closes #721.

## What changed

- `nav.ts` now gives every settings path a rule: the closest menu item, or an entry in a small off-menu table. A path with no rule is closed. Only `/settings` itself is always open.
- The off-menu table holds three entries:
  - `/settings/scheduling` stays open. It only forwards old links to their new page, so it matches that exact path and nothing under it.
  - The default note template editor needs a platform admin.
  - The default form editor needs a platform admin.
- `SettingsShell` uses this check to decide whether a page is restricted.
- A new test walks every `page.tsx` under the settings route. It fails when a page has no rule, so a forgotten page fails CI.

## Review notes

- `findNavigationItem` is unchanged. The header title and the sidebar highlight still use it, so they behave as before.
- A blocked page behaves like any restricted page today. It sends the person to the first settings page they can open, or shows "Access restricted" when they can open none.
- This guard only controls what the browser shows. The API still checks every request on its own.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1798279505&installation_model_id=432349&pr_number=1054&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F1054&variant=get_evidence&signature=1bbc644fd5ea3b922ce532619172eb4fa763ae35d7468c5fe2d1bf105acb76bd"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-get-evidence-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-get-evidence-v2-light.svg"><img alt="Get evidence" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-get-evidence-v2-dark-3x.png" width="123" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/1054?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
