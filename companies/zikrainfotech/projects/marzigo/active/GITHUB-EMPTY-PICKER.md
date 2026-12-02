<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "GITHUB-EMPTY-PICKER",
  "title": "GitHub picker: clear empty state and no Connect loop",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "github/empty-picker",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/github-empty-picker",
  "claimId": "e824a62a-9ad4-42e5-89ef-9dda60110239",
  "startedAt": "2026-12-02T21:34:19.2695145+05:00",
  "updatedAt": "2026-12-02T20:11:07Z",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "PR 535 is video skills, PR 556 is the Home report card",
  "changeRequest": {
    "provider": "github",
    "id": "558",
    "url": "https://github.com/marzigo/marzigo/pull/558",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "github/empty-picker",
    "title": "GitHub picker: say when an account has no repository (D858)",
    "updatedAt": "2026-12-02T20:11:07Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# GITHUB-EMPTY-PICKER: GitHub picker: clear empty state and no Connect loop

## Summary
<!-- engineering-memory:summary:start -->
An owner whose GitHub account has no repository now sees why and gets a button to add repositories on GitHub, in place of an empty 0 picked list and a Connect button that looked like a reload.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Not recorded yet.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Connect re-ran GitHub sign-in, which auto-returns for an authorized user, so an installation with no administered repository came back to the same empty picker.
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
- biome on changed files; tsc web, app, tests: pass,vitest apps/app github.test.ts: 49 pass,e2e github-shared on a local branch stack: 13 pass, axe light and dark at 1440 and 375
- Two Codex gpt-6-astra xhigh reviews of PR 558: no issues found
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-02T21:34:19.2695145+05:00 — Task claimed.
- 2026-12-02T21:43:20.9825436+05:00 — Draft PR 558 open with before and after screenshots on pr-assets/558. Follow-ups: stored waiting-for-approval state; fallback for non-admins (needs product decision).
- 2026-12-02T23:06:37.3831037+05:00 — Live status 2026-12-02: PR 558 marked ready for review, checks green.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

When the GitHub account has no repository you administer, the picker now says so and shows you what to do.

**Before:** the picker showed a small grey line and "0 picked". Clicking **Connect GitHub** signed in again, and GitHub sent you straight back to the same empty list. It looked like the page just reloaded.

**After:**
- The picker says **Your website isn't in this account**, names the account, and says the website is probably in your team's account. The words match what the AI says (THECMO-186).
- The main button is **Add your team's account**. It installs the app on another account, which is the step you need when the website is in a team's account.
- The second button, **Add it on GitHub**, opens the app's settings for this account on GitHub, in the same tab. When you save there, GitHub sends you back to this screen.
- The picker's help line says "manage" in place of "administer".
- **Save and check on GitHub** and the "0 picked" count are hidden, because there is nothing to save.
- The step's **Connect GitHub** button is hidden while the picker is open, because signing in again shows the same list. **Cancel** closes the picker and brings Connect back.
- Checkboxes are off while a save is on its way. Before, you could untick boxes while the save button was spinning (first "before" image).
- `GET /api/github/grant/:id` now returns each installation's `manageUrl`. It is built from fields the response already has, so nothing new leaks.

Decision: D858 in `docs/decisions.md`.

## Screenshots

### Before

| Save spinning, 0 picked | No repository: grey line only |
|---|---|
| <img src="https://github.com/marzigo/marzigo/blob/pr-assets/558/github-picker-before-zero-picked.png?raw=true" width="420"> | <img src="https://github.com/marzigo/marzigo/blob/pr-assets/558/github-picker-before-empty.png?raw=true" width="420"> |

### After

| 1440 light | 375 light |
|---|---|
| <img src="https://github.com/marzigo/marzigo/blob/pr-assets/558/github-picker-after2-1440-light.png?raw=true" width="520"> | <img src="https://github.com/marzigo/marzigo/blob/pr-assets/558/github-picker-after2-375-light.png?raw=true" width="220"> |

<details><summary>1440 dark</summary>

<img src="https://github.com/marzigo/marzigo/blob/pr-assets/558/github-picker-after2-1440-dark.png?raw=true" width="520">

</details>

The "after" images come from the e2e run on a local stack with no GitHub app key. That is why the badge says "Not available" and step 1 says GitHub can't be connected. With the key set, step 1 shows only "Install the app on another account" while the picker is open.

## How to test

1. Install Marzigo's GitHub app on an account with "Only select repositories" and no repository picked. Or use an account where you administer none of the picked repositories.
2. Open Connections > GitHub and click **Connect GitHub**.
3. The picker shows **No repositories to pick** and **Add repositories on GitHub**. Connect GitHub is hidden.
4. Click **Add repositories on GitHub**, add a repository, and save. GitHub returns you to the screen. Click **Connect GitHub** to pick it.

## Checks run

- `biome check` on the 6 changed source files: pass.
- `tsc --noEmit` for `apps/web`, `apps/app` (its `typecheck` script) and `tests`: pass.
- `vitest run test/github/github.test.ts` in `apps/app`: 49 passed.
- `e2e run tests/github-connect/github-shared.e2e.ts` against a local branch stack: 13 passed. That includes the 2 new cases (1440 and 375), with axe in light and dark and no side scroll.
- Full `pnpm check` was not run locally. CI runs it.

## Follow-ups

- The "request sent to the organization's owners" state is shown once from the return address and is not stored. After a reload, the page reads "Not connected". Showing "Waiting for approval" needs a stored pending request. That is a separate pull request.
- People who do not administer the repository get no fallback today. That needs a product decision first.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1798822822&installation_model_id=444514&pr_number=558&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F558&variant=get_evidence&signature=6c87f702042983b2272df8707c78e0b5e2e2f63b18d33924f945d6374a13408e"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-get-evidence-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-get-evidence-v2-light.svg"><img alt="Get evidence" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-get-evidence-v2-dark-3x.png" width="123" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/558?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->

<!-- engineering-memory:change-description:end -->
