<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-273-POLISH-1",
  "title": "First audit: honest wait, Open buttons copy, step alignment",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-273-audit-wait",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/setup-flow",
  "claimId": "9fbfbed1-be4a-40fd-8929-6bd3f8e80437",
  "startedAt": "2026-12-17T22:39:27.4842459+05:00",
  "updatedAt": "2026-12-17T18:12:24Z",
  "completedAt": "2026-12-17T18:12:24Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up fixes after THECMO-273 merged (PR 781); new branch from main, earlier records are completed",
  "changeRequest": {
    "provider": "github",
    "id": "791",
    "url": "https://github.com/marzigo/marzigo/pull/791",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/thecmo-273-audit-wait",
    "title": "THECMO-273: first audit never says running; Copy and open copies the brief",
    "updatedAt": "2026-12-17T18:12:27Z",
    "mergedAt": "2026-12-17T18:12:24Z",
    "closedAt": "2026-12-17T18:12:24Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-273-POLISH-1: First audit: honest wait, Open buttons copy, step alignment

## Summary
<!-- engineering-memory:summary:start -->
The first audit step no longer claims an audit is running before it is saved, and Copy and open copies the Marzigo brief as it opens ChatGPT or Gemini.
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
- web tsc ok; unit tests 81 passed; biome clean; local e2e skipped because another session holds ports 8787 to 8789
- PR 791 CI all green: check, Preview, MCP Inspector, e2e 4m05s; Preview at pr-791.staging.marzigo.com; not merged, waiting for Himesh
- PR 791 on c7b0b9a12 all green: check, Preview, e2e 4m32s; MCP Inspector OAuth sign-in check flaked once (Preview timeouts) and passed on rerun
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-17T22:39:27.4842459+05:00 — Task claimed.
- 2026-12-17T22:39:28.9630456+05:00 — Unplanned: not tied to a project goal
- 2026-12-17T22:39:39.7447935+05:00 — Task rebound: Reusing the THECMO-273 worktree, now on the new branch
- 2026-12-17T23:12:41.7356731+05:00 — PR 791 merged into main as merge commit 943e93eb4 after all checks green
- 2026-12-17T18:12:24Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Why

After the THECMO-273 merge, staging showed "Your audit is running" as soon as the audit line was copied. Marzigo learns of an audit only when it is saved (`audit.save`), so that block was a guess, and it was wrong whenever the owner had not pasted the line yet. In "Let ChatGPT use Marzigo by itself", Open ChatGPT did not copy the brief, the copy and paste rows felt like two separate tasks, and the step number sat below the title.

## What changed

- Run your first audit: after a copy the line stays with Copy and "Copy and open <app>", and the note under it says "Paste it in <app>. This page updates when your audit is saved." The running block, the smaller line and their styles are gone. The ready card still appears by itself when the audit is saved.
- ChatGPT and Gemini: "Let <app> use Marzigo by itself" is one row: "Paste the Marzigo brief in <app>", the menu path, Copy, and "Copy and open <app>", which copies the brief as it opens the page.
- Claude keeps two rows (download the skill, upload it). The number, the title and the button now share one line; the path sits under the title.
- `firstRowDone` is gone; Claude's row 1 is done when the skill is downloaded.
- D1238 in `docs/decisions.md`, a progress line, and a release note.

## How to test

1. On the Preview, sign in and connect ChatGPT, or open `/app/?setup=ai` with ChatGPT picked.
2. In "Let ChatGPT use Marzigo by itself", click "Copy and open ChatGPT": ChatGPT opens in a new tab and the brief is on the clipboard.
3. Go to "Your first result", click Copy: the line and both buttons stay, the note says to paste it, and nothing says "running".
4. Pick Claude: rows 1 and 2 have the number, title and button on one line.

## Checks run

- Web typecheck passes.
- Unit tests: getting started, its subpages and settings, 81 passed.
- Biome: no errors on the changed files.
- Local e2e and a browser look were not run: another session's dev stack holds ports 8787 to 8789 on this machine. e2e runs on the Preview once this is marked ready.

## Follow-ups

- A "last used" date per AI connection, so an owner can tell two rows of the same app apart.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/791?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
