<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "SHARE-SANDBOX-LINKS",
  "title": "Shared pages: links to sites like Drive open blocked, embedded media fails",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/share-sandbox-links",
  "worktree": "/home/hems/projects/marzigo/.worktrees/share-sandbox-links",
  "claimId": "2e05a5e7-e9d4-456a-93e1-d1808b24c010",
  "startedAt": "2026-12-11T00:57:00.1143668+05:00",
  "updatedAt": "2026-12-10T20:17:31Z",
  "completedAt": null,
  "fixCount": 2,
  "relatedTaskIds": [],
  "overlapDecision": "No open branch or PR touches share/headers.ts, library/mime.ts or share/viewer.ts; matches are keyword-only",
  "changeRequest": {
    "provider": "github",
    "id": "694",
    "url": "https://github.com/marzigo/marzigo/pull/694",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "fix/share-sandbox-links",
    "title": "Fix new-tab links and Drive media on shared pages",
    "updatedAt": "2026-12-10T20:17:31Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# SHARE-SANDBOX-LINKS: Shared pages: links to sites like Drive open blocked, embedded media fails

## Summary
<!-- engineering-memory:summary:start -->
Buttons on shared Marzigo pages that open Google Drive in a new tab now work, and pages that would show a blank Drive video are refused with the fix.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Not recorded yet.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
New tabs from a shared page kept the CSP sandbox, and Drive (COOP same-origin-allow-popups) refuses a sandboxed tab; Drive media also sends CORP same-site, so a Drive video stays blank on other sites.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1059: page sandbox adds allow-popups-to-escape-sandbox; library.save refuses inline HTML with a Drive src or poster; source_url, base64 and chat-file HTML are not checked (reference copies).
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. SANDBOX and frameSandbox(text/html) add allow-popups-to-escape-sandbox (share/headers.ts, library/mime.ts).,2. library.save refuses HTML with a Drive src or poster and points to library: pictures or a published video /file link (library/page-images.ts).,3. D1059; tests updated in core, app, public and the share viewer e2e.
2. 4. Review fixes: Drive regex also catches //, leading-space and :443 addresses, and skips data-src; opener risk recorded as accepted in D1059.,5. Formatted apps/public/test/share.test.ts after CI lint failure.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- vitest core share and library tests 71 passed; apps/app test/share 26 passed; apps/public 95 passed,biome on changed files, turbo typecheck core/app/public, tsc -p tests: clean
- Codex gpt-6-astra high read-only review: real regex gaps fixed, opener risk accepted.,First CI run failed on Biome format of apps/public/test/share.test.ts; fixed; whole-repo biome check 0 errors.,Preview, e2e and MCP Inspector not run before merge (user asked to merge asap).
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-11T00:57:00.1143668+05:00 — Task claimed.
- 2026-12-11T01:09:57.4260050+05:00 — Codex astra high review found real regex gaps (fixed) and an opener risk (accepted, D1059); draft PR 694 open.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed for users

- **Buttons that open a new tab now work on shared pages and Library previews.** A link like "Open original in Drive" opened a tab that kept the page's sandbox. Chrome refuses Google Drive (and any site that sends `Cross-Origin-Opener-Policy`) in such a tab and showed "drive.google.com is blocked" (`ERR_BLOCKED_BY_RESPONSE`). The page sandbox now adds `allow-popups-to-escape-sandbox`, as the file view already does (D146). The page itself keeps its sandbox, opaque origin and CSP.
- **Saving a page that shows a Google Drive file as a video or picture is refused, with the fix.** Drive sends its files with `Cross-Origin-Resource-Policy: same-site`, so they stay blank on any other site. Claude's own preview worked only because it put a compressed copy inside the page. The error tells the AI to use `src="library:<item id>"` for pictures, or a published video's share link plus `/file`. Links to Drive (`href`) and Drive's thumbnail host still work.

Found on a live share page: the CTA opened a blocked tab and the reel stayed black, while the same page worked in Claude's preview.

## How to test

1. Save and publish an HTML page with `<a href="https://drive.google.com/drive/folders/<id>" target="_blank">`. Open the share link and click it: Drive opens in a normal tab.
2. `library_save` an HTML page with `<video src="https://drive.usercontent.google.com/download?id=abc">`: it returns `invalid_input` naming Google Drive and the fix.

Checks run locally:
- `vitest` packages/core `share.test.ts` and `library.test.ts`: 71 passed
- `vitest` apps/app `test/share`: 26 passed; apps/public (all): 95 passed
- Biome on changed files; `turbo typecheck` core, app, public; `tsc -p tests`: clean
- Not run: full `pnpm check`, e2e (the share viewer e2e's expected sandbox value is updated)

Review: Codex gpt-6-astra (high), read-only. Fixed: Drive addresses written as `//`, with a leading space or `:443` slipped through; `data-src` on a plain link was refused. Not changed, by choice: HTML saved from `source_url`, `content_base64` or a chat file skips the Drive check, since those are reference copies of other pages, not pages the AI writes. Recorded as accepted risk in D1059: a member's own 60 second preview that calls `window.open` without `noopener` lets the opened site move that one tab, which the page could already do itself; the share viewer's frame cannot be moved to another site (`frame-src 'self'`).

No release note: nothing new to announce, two broken behaviours fixed.

## Follow-ups

- A lasting way to put a Library video into a page (like `library:<id>` for pictures) without publishing the video.

## Spec questions

- `plan/research/06-native/library.md` lists the sandbox as `allow-scripts allow-forms allow-popups`, and an app test listed `allow-popups-to-escape-sandbox` as forbidden, with no reason written down. This PR adds it (D1059). Please confirm.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1799525382&installation_model_id=444514&pr_number=694&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F694&variant=show_it_working&signature=61dad90e6066bb8d4df0c06c2dcea9efd0a5dee973dcaefc5044740a37a323a5"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/694?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
