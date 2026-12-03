<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "GITHUB-INSTALL-REQUEST",
  "title": "GitHub: show waiting for approval after an install request",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "github/install-request",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/github-install-request",
  "claimId": "26924d76-a91f-4e2a-8460-6f817ea725a8",
  "startedAt": "2026-12-02T21:48:29.0444991+05:00",
  "updatedAt": "2026-12-03T11:39:18Z",
  "completedAt": "2026-12-03T11:39:18Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Separate follow-up of PR 558: stores the org-owner install request; 558 only changes the empty picker",
  "changeRequest": {
    "provider": "github",
    "id": "559",
    "url": "https://github.com/marzigo/marzigo/pull/559",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "github/install-request",
    "title": "GitHub: show a request to an organization's owners as waiting (D859)",
    "updatedAt": "2026-12-03T11:39:18Z",
    "mergedAt": "2026-12-03T11:39:18Z",
    "closedAt": "2026-12-03T11:39:18Z"
  }
}
engineering-memory:metadata:end -->

# GITHUB-INSTALL-REQUEST: GitHub: show waiting for approval after an install request

## Summary
<!-- engineering-memory:summary:start -->
After a GitHub organization member sends the app's install request to the owners, the GitHub page now shows Waiting for access with the request date, in place of Not connected.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Not recorded yet.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The request return was shown once from the URL and never stored, so a reload lost it.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- New core table github_install_request (0084), one row per business, cleared on connect, shown for 30 days (D859)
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
- biome; tsc web, app, core, db, tests: pass,vitest app github and business-routes 57 pass; web vendor-status 9 pass; db 132 pass,e2e github-shared on local branch stack 13 pass
- Two Codex gpt-6-astra xhigh reviews of PR 559: no issues found
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-02T21:48:29.0444991+05:00 — Task claimed.
- 2026-12-02T22:16:47.2660698+05:00 — Draft PR 559 open with before and after screenshots on pr-assets/559; diff is about 240 lines plus the 14,750-line generated drizzle snapshot.
- 2026-12-02T23:06:39.7821610+05:00 — Live status 2026-12-02: PR 559 marked ready for review; only skipped checks reported so far.
- 2026-12-02T23:30:24.2806282+05:00 — Split at the user's request: PR 561 (db/github-install-request) holds the table, core 0084, snapshot, move script and .gitattributes; PR 559 merged that branch in and is stacked on it (+213 -6). Merge 561 first, then retarget 559 to main by hand (repo keeps merged branches).
- 2026-12-03T15:56:47.9778094+05:00 — Task resumed.
- 2026-12-03T16:00:31.6416695+05:00 — Review fix pushed after Sonnet and Astra review: a connected business that asks another GitHub account now sees a note that the request went; e2e added
- 2026-12-03T11:39:18Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

Some people cannot install apps on their GitHub organization. When they connect, GitHub sends the install request to the organization's owners. Marzigo's GitHub page now shows that the business is waiting for an owner to approve.

**Before:** the return from GitHub showed a red error line once. After a reload, the page read "Not connected" with nothing about the request.

**After:**
- The request is saved for the business. The badge reads **Waiting for access**, the same word Connections already uses.
- An info note says a request went to the organization's owners on that date, that GitHub emails them, and to connect again after one approves.
- The note stays after a reload. It goes away when the business connects, or after 30 days.
- The one-time red error is gone, because the note says the same thing and stays.

> **Stacked on [PR 561](https://github.com/marzigo/marzigo/pull/561)**, which adds the table and migration core 0084 (with drizzle's 14,750-line schema copy). Merge PR 561 first. This PR then shows only the feature code.

**How:**
- The table `github_install_request` comes from PR 561: org id, the Marzigo user who asked, and when. One row per business, replaced by a newer request. The callback files it only after the existing state, nonce, session and role checks.
- The row is deleted when the business connects, in both the callback and the `seed-commit` seam.
- `GET /api/github` returns `requestedAt` while the business is not connected and the request is under 30 days old.
- New dev and Preview seam: `POST /api/test/github/seed-request`. It writes only the calling business's row, for owners and admins, and returns 404 on staging and production.

Decision: D859 in `docs/decisions.md`.

**Migration:** in PR 561 (core 0084, one new table, expand only). It runs on staging before the next deploy.

## Screenshots

### Before (`main`)

| Return from GitHub | After a reload |
|---|---|
| <img src="https://github.com/marzigo/marzigo/blob/pr-assets/559/github-request-before-return.png?raw=true" width="420"> | <img src="https://github.com/marzigo/marzigo/blob/pr-assets/559/github-request-before-reload.png?raw=true" width="420"> |

### After

| 1440 light | 375 light |
|---|---|
| <img src="https://github.com/marzigo/marzigo/blob/pr-assets/559/github-request-after-1440-light.png?raw=true" width="520"> | <img src="https://github.com/marzigo/marzigo/blob/pr-assets/559/github-request-after-375-light.png?raw=true" width="220"> |

<details><summary>Dark</summary>

<img src="https://github.com/marzigo/marzigo/blob/pr-assets/559/github-request-after-1440-dark.png?raw=true" width="520"> <img src="https://github.com/marzigo/marzigo/blob/pr-assets/559/github-request-after-375-dark.png?raw=true" width="220">

</details>

Both local stacks had no GitHub app key, so the badge in every image says "Not available". With the key set, the badge reads **Waiting for access**. A unit test in `vendor-status.test.ts` checks that, and the e2e test checks it when the app is ready.

## How to test

1. Sign in as a member of a GitHub organization who may not install apps there.
2. On Connections > GitHub, click **Install the app on another account**, pick that organization, and send the request.
3. Back on the screen, the badge reads **Waiting for access** and the note shows today's date. Reload: it stays.
4. After an owner approves on GitHub, click **Connect GitHub** and pick repositories. The note goes away.

## Checks run

- `biome check` on the changed files: pass.
- `tsc --noEmit` for `apps/web`, `apps/app` (its `typecheck` script), `packages/core`, `packages/db` and `tests`: pass.
- `vitest run test/github/github.test.ts test/auth/business-routes.test.ts` in `apps/app`: 57 passed. The new test covers the request, another business not seeing it, a forged state filing nothing, the 30-day cutoff, and a connect clearing it.
- `vitest run src/lib/vendor-status.test.ts` in `apps/web`: 9 passed.
- `vitest run` in `packages/db`: 132 passed (now part of PR 561).
- Two Codex gpt-6-astra xhigh reviews of the full change (before the split): no issues found.
- `e2e run tests/github-connect/github-shared.e2e.ts` against a local branch stack: 13 passed. That includes 2 new cases at 1440 and 375, with axe in light and dark and no side scroll.
- Full `pnpm check` was not run locally. CI runs it.

## Follow-ups

- The Connections card for GitHub reads from account rows, so it still says "Not connected" while a request waits.
- When PR 561 merges, GitHub moves this PR's base to `main` if the merge deletes the `db/github-install-request` branch. If it does not, change the base by hand.
- PR 558 also appends to `docs/decisions.md` and `docs/progress.md`. Whichever merges second needs a small rebase there.

## Spec questions

- How long should a request show as waiting? I chose 30 days, because GitHub does not tell the app when an owner turns a request down.

<!-- engineering-memory:change-description:end -->
