<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "FEEDBACK-MODAL-UX",
  "title": "Share feedback modal UI and UX",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/feedback-modal-ux",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/feedback-modal",
  "claimId": "ff22411b-b3fa-4261-87d6-bbdd5d190697",
  "startedAt": "2026-12-15T15:04:26.5454576+05:00",
  "updatedAt": "2026-12-15T10:27:19Z",
  "completedAt": "2026-12-15T10:27:19Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "",
  "changeRequest": {
    "provider": "github",
    "id": "756",
    "url": "https://github.com/marzigo/marzigo/pull/756",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/feedback-modal-ux",
    "title": "Feedback dialog: screenshot drop zone, sent screen with the id",
    "updatedAt": "2026-12-15T10:27:21Z",
    "mergedAt": "2026-12-15T10:27:19Z",
    "closedAt": "2026-12-15T10:27:19Z"
  }
}
engineering-memory:metadata:end -->

# FEEDBACK-MODAL-UX: Share feedback modal UI and UX

## Summary
<!-- engineering-memory:summary:start -->
The feedback dialog now takes a screenshot by click, drop or paste with a preview, keeps Send off until there are words, and shows the report id to copy after sending.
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
- apps/web tsc clean; biome clean on 4 files,vitest report-dialog + report: 15 passed,e2e tests/shell/help-feedback.e2e.ts on a local cmo-app built from this branch: 5 passed, before and after rebase,reviewer subagent: 3 findings (paste with text, reset flash on close, focus after send) fixed
- Second review (Sonnet, Codex not logged in): 0 blocking, 4 fixed (kind flip on close, drop outside zone, drag flicker, focus after pick/remove/send); local e2e 5 passed again,CI check job green on 018e39501 (push to green 1 min 43 s) and 6609fd695 (push to green 1 min 23 s); Preview, e2e and MCP Inspector not run before merge
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-15T15:04:26.5454576+05:00 — Task claimed.
- 2026-12-15T15:04:27.5343772+05:00 — Unplanned: not tied to a project goal
- 2026-12-15T15:04:43.1103383+05:00 — Task resumed.
- 2026-12-15T15:20:35.2203360+05:00 — Commit 018e39501 on fix/feedback-modal-ux, rebased on origin/main; not pushed, no PR yet, waiting for Himesh
- 2026-12-15T15:26:58.0027913+05:00 — PR 756 merged to main with a merge commit after the check job went green, on Himesh ask
- 2026-12-15T10:27:19Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Claude's wording:

## What changed
The "Share feedback" and "Report a problem" dialog (`apps/web/src/components/report-dialog.tsx`) gets a UI and UX pass (D1173).

- **Screenshot:** the raw "Choose File" input is now a drop zone over the native file input. Click, drop or paste an image. Type and size are checked when the file is picked. A picked file shows a thumbnail, its name, its size and a Remove button.
- **Send:** off until there are words (spaces do not count). Shows "Sending" with a spinner while it runs.
- **Sent screen:** replaces the toast. A mint check, "Feedback sent" or "Report sent", and the report id with a copy button. Focus moves to Done. The form resets only after the close animation.
- **Copy:** one short intro line, "We attach your business, this page and your recent requests." A failed send says the words are still there. Icons on the switch.
- Paste only takes an image when the clipboard has no text, so pasting from a document still pastes the words.

## How to test
1. Open the account menu, then Share feedback.
2. Send is off. Type a few words; Send turns on.
3. Drop, paste or pick a PNG. Check the preview and Remove. Pick an SVG: the error says what to do.
4. Send. The sent screen shows the id; Copy copies it; Done closes and focus returns to the menu button.

`tests/shell/help-feedback.e2e.ts` covers these states, 375 px with no side scroll, axe in light and dark, Escape, and focus return.

## Checks run locally
- `apps/web` typecheck clean; Biome clean on the changed files.
- Vitest `report-dialog.test.tsx` and `report.test.ts`: 15 passed.
- e2e `tests/shell/help-feedback.e2e.ts` against a local `cmo-app` built from this branch: 5 passed, before and after the rebase on main.

## Screenshots
Light, dark, 1280 px and 375 px shots were taken locally (empty, filled, sent). Not attached here.

## Follow-ups
None.

## Spec questions
None.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/756?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
