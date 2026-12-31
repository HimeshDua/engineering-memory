<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "SITE-PROOF-VALUES",
  "title": "Prove website previews by rendered values, not source lines",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/site-proof-values",
  "worktree": "/home/hems/projects/marzigo/.worktrees/fix-site-proof-values",
  "claimId": "ae671771-fd3e-44ad-b777-28fef45f9989",
  "startedAt": "2026-12-10T22:05:42.3514247+05:00",
  "updatedAt": "2026-12-31T23:31:25.9342915+05:00",
  "completedAt": "2026-12-10T22:00:30Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Historical records only; fixes the D1001 v0.2.88 marker regression found in the 2026-12-10 prod audit",
  "changeRequest": {
    "provider": "github",
    "id": "702",
    "url": "https://github.com/marzigo/marzigo/pull/702",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/site-proof-values",
    "title": "THECMO-228: Prove website previews by visible values, owner checks the rest",
    "updatedAt": "2026-12-10T22:07:38Z",
    "mergedAt": "2026-12-10T22:00:30Z",
    "closedAt": "2026-12-10T22:00:30Z"
  }
}
engineering-memory:metadata:end -->

# SITE-PROOF-VALUES: Prove website previews by rendered values, not source lines

## Summary
<!-- engineering-memory:summary:start -->
Website changes can be published again: Marzigo proves a preview by the values a visitor sees, and the owner checks pictures of what it cannot prove.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Since v0.2.88 (D1001, live 2026-12-09 21:05 UTC) every site.publish was refused no_preview (4 of 4): stored markers are source-code lines from Astro data files, checked against rendered page text.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
markerForEdit tests newness against the source file; proveContent looks for it in pageText, which drops code and attributes; fold lowercases so case-only edits get no marker.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Later problems tracked in .tmp/plans/2026-12-10-website-edit-fixes.md: base-commit baseline and preview-head binding, PR base check before publish, route binding for data files, repeated edits A to B to C, stored drafts, large drafts over 8 edits,Later problems: site search drops unreadable files silently, old values left in other places (JFH schema sameAs), drafts stuck in publishing, site_status crash and missing auto bug report (needs Worker logs), skills scope, cloudflare.run latent bypass, site.add_image for images,403 rate limit vs access mapping belongs to PR 686 (THECMO-219); finding sent to that session on 2026-12-10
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
- None performed yet.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-10T22:05:42.3514247+05:00 — Task claimed.
- 2026-12-10T22:00:30Z — Change request merged.
- 2026-12-31T23:31:25.9342915+05:00 — Summary edited after the task closed.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

Website changes can publish again. Changes that Marzigo can't prove go to the owner as pictures.

**Why:** since release v0.2.88 (D1001, live on 2026-12-09), every `site_publish` was refused (4 of 4 in production). The stored proof "marker" was a line of source code from an Astro data file. The check then looked for that line in the rendered page text, where code never appears. Team members could not change dates, links or icons on client sites. (THECMO-228)

- **Strong automatic proof only.** Checks come from the values a visitor sees in each edit's find and replace: text, quoted values, and `href`, `src`, `alt`, `content`, `title`, `aria-label`, `value` and `datetime`. A check counts only when all of these hold:
  - its value belongs to that edit alone, compared with every other edit, whole-page saves included;
  - the value is not in the title or an h1 or h2;
  - for a removal, it is anchored on another item of the same list;
  - it is checked on the edited page, or on a page that imports the edited data or section file. Commented-out imports are ignored.
- **Pages:** a page must answer 200 at the exact route, with no redirect to another route.
- **Dates:** ISO dates also match their common written forms, and the year must agree.
- **Owner check (decision of 2026-12-11):** anything not strongly proven returns `preview_needs_owner`.
  - The owner sees before and after pictures of each page, at most 6 pages, plus one plain line per change.
  - The owner approves through the existing signed confirm link (`confirm_reason` `site_preview_check`), with "Yes, make it live" or "No, keep it as it is".
  - With no picture there is no yes.
  - The yes is bound to the draft version and the pictures shown. A newer save cancels it.
  - Owner-confirmed changes report `confirmed_by_owner` and are never claimed as seen live.
- **Plain words for owners:** the owner never sees file names, code, GitHub words or web addresses. One shared banned-word list feeds the notes, the confirm page and the tests.
- **Older drafts:** proofs are recomputed, legacy marker recovery is kept, and the proof is never cleared after publish.
- Decision D1068 (renumbered from D1059, which main already used). It updates D1001's "unproven has no bypass" rule, by the owner's decision.

## How to test

- `packages/core`: `npx vitest run test/site/site.test.ts` (106 pass)
- `apps/app`: `npx vitest run test/github/site-tools.test.ts` (30 pass)
- `apps/web`: `npx vitest run src/lib/site-check.test.ts src/pages/approvals/site-check.test.tsx` (6 pass)
- `pnpm contracts`: no drift

## Review

- Codex (gpt-6-astra, high), two rounds: 9 findings, then 7, all fixed or routed to the owner check.
- The third Codex round was refused by OpenAI's content filter, so no Codex review happened on that round.
- Opus (high), two rounds: first "not safe" (1 P1 and 2 P2s, all fixed), then "safe to merge".

## Follow-ups (THECMO-228)

- `skills/marzigo-website/SKILL.md` still names `preview_unproven`. Update it after PR 698 merges, to avoid a conflict.
- "No, keep it as it is" does not cancel the confirm link yet. It expires after 15 minutes, and nothing publishes without a yes.
- The banned-word list could add "code", "build" and "config".
- The one-minute wait before using the branch preview for pictures is a heuristic. A stronger rule: use it only when a value from the newest save is proven on it.
- `site.add_image` (feat/thecmo-228-add-image) joins this check shape next.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/702?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
