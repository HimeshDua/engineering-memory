<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "RELEASE-NOTES-IN-APP",
  "title": "Release notes and version in the app, not Google Chat",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "infra/release-notes-in-app",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/release-notes",
  "claimId": "e49848e7-84e4-48d9-b761-32aab6c69e6c",
  "startedAt": "2026-12-15T01:25:33.2338159+05:00",
  "updatedAt": "2026-12-15T10:07:15Z",
  "completedAt": "2026-12-15T10:07:15Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up to merged PR 746 (RELEASE-NOTES-CHAT); PRs 748, 750, 751 are unrelated fixes.",
  "changeRequest": {
    "provider": "github",
    "id": "755",
    "url": "https://github.com/marzigo/marzigo/pull/755",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "infra/release-notes-in-app",
    "title": "Release notes: What's new in the app, no Google Chat post (D1171, D1172)",
    "updatedAt": "2026-12-15T10:07:18Z",
    "mergedAt": "2026-12-15T10:07:15Z",
    "closedAt": "2026-12-15T10:07:15Z"
  }
}
engineering-memory:metadata:end -->

# RELEASE-NOTES-IN-APP: Release notes and version in the app, not Google Chat

## Summary
<!-- engineering-memory:summary:start -->
People now see each release's changes in the app: What's new opens once after a release and the sidebar marks it New until read; the Google Chat post is gone.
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
- D1169: no Google Chat post (owner, 2026-12-15); release notes go to the GitHub release and, next, inside the app.,In-app design: a Whats new item in the account menu (New pill until opened, then the version), opening a dialog (bottom sheet on a phone) grouped New, Improved, Fixed; staging shows notes not released yet.
- Owner approved the What's new design (artifact 38ZDRtSg...) on 2026-12-15 and asked to build it,Build bakes version and notes via Vite define from scripts/release-notes.ts --json; release verify job writes them in a token step first (MARZIGO_RELEASE_FILE),Seen state in localStorage per browser; staff view never auto-opens,Notes get optional area front matter for icon and Library band color,Renumbered D1169 to D1171 and used D1172: D1169 and D1170 were taken on main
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
- Typecheck web and testing pass; release-notes vitest 12/12, whats-new vitest 4/4; biome clean; workflow-hardening pass,One vite build of apps/web: notes with areas baked into the bundle,Independent Opus review: 3 findings fixed (turbo tag hash, staff view seen, e2e early return); gh hang in vite build fixed,PR 755 check job pass on d5a894a; e2e and Preview not run (draft)
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-15T01:25:33.2338159+05:00 — Task claimed.
- 2026-12-15T01:25:34.4701621+05:00 — Unplanned: not tied to a project goal
- 2026-12-15T01:25:48.1279701+05:00 — Task rebound: Reusing the merged PR 746 worktree for its follow-up.
- 2026-12-15T01:32:56.0616661+05:00 — Chat post removed on infra/release-notes-in-app (efed7c5e3, local only). Design published for review at artifact b4f02e03 (version 1797280359-fd3e); waiting on owner approval before building it.
- 2026-12-15T10:07:15Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

- **What's new in the web app (D1172).** A sidebar row above the wallet opens the release notes in a dialog (a bottom sheet on a phone).
  - On a new release the dialog opens by itself once. The row shows a **New** badge until the person closes the notes, then shows the version. In the collapsed rail it is a dot on the icon.
  - The browser keeps the last version seen, so a second device shows the notes once more.
  - A staff view never opens the notes by itself and never marks them as seen.
  - Staging and Previews show the notes since the last release as "Not released yet" and never open by themselves.
- **The build carries the notes.**
  - `apps/web/vite.config.ts` bakes the version and notes in from `scripts/release-notes.ts --json --git-only`.
  - For a tag, the Release workflow writes the notes in their own step, with the token, before `pnpm build` (`MARZIGO_RELEASE_FILE`). Production gets the same notes as its GitHub release.
  - The CI check job fetches the release tags at depth 1. The newest tag is part of the web build's Turbo hash.
- **Notes take an optional `area`** (`ai`, `media`, `money`, `ads`, `pages`, `privacy`, `audits`). It picks the icon and the Library band color. The 12 existing notes have one now.
- **No Google Chat post (D1171).** The owner does not want one. The Release workflow keeps saving the GitHub release only. The first commit's message says D1169. That number was taken on main, so this PR renumbers it to D1171.

## How to test

1. Open the app on the Preview. The sidebar shows "What's new" above the wallet.
2. Open it. The dialog lists the notes since the last release, marked "Not released yet".
3. Close it with Got it, X or Escape.
4. At 375 px, open the menu, then What's new. The drawer closes and the notes open as a sheet.

Unit tests cover the version, the New badge and the opening by itself: `apps/web/src/components/whats-new.test.tsx`, `packages/testing/test/release-notes.test.ts`. The e2e test is `tests/shell/whats-new.e2e.ts`.

## Checks run

- Typecheck: web and testing.
- Vitest: release notes 12/12, What's new 4/4.
- Biome on the changed files.
- `scripts/workflow-hardening.ts --check`.
- One `vite build` of the web app: the notes and their areas are in the built file.
- An independent review. Its 3 findings are fixed: a stale Turbo cache after a release, the staff view marking seen, and an e2e test that could pass empty.

## Follow-ups

- "Seen" is kept per browser. Saving it on the account needs one server field.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/755?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
