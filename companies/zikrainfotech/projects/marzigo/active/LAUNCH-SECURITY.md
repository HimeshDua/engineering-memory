<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "LAUNCH-SECURITY",
  "title": "Shared pages framed by the viewer, encrypted Google token cache",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "launch/security-share-frame",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/launch-security",
  "claimId": "8c06b30e-e8ec-4e89-a9fa-639b83d2b121",
  "startedAt": "2026-12-14T16:08:44.1063429+05:00",
  "updatedAt": "2026-12-14T17:02:51.5709127+05:00",
  "completedAt": null,
  "fixCount": 1,
  "relatedTaskIds": [],
  "overlapDecision": "",
  "changeRequest": {
    "provider": "github",
    "id": "715",
    "url": "https://github.com/marzigo/marzigo/pull/715",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "launch/security-share-frame",
    "title": "Launch security: shared pages open only in the viewer, cached Google tokens encrypted",
    "updatedAt": "2026-12-14T12:01:51Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# LAUNCH-SECURITY: Shared pages framed by the viewer, encrypted Google token cache

## Summary
<!-- engineering-memory:summary:start -->
A shared AI page can no longer open full-screen on a bare marzigo.com address to pose as a Marzigo sign-in screen, and cached Google access tokens are encrypted in KV.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Launch audit 2026-12-14: with CONTENT_DOMAIN empty, /s/<id>/page and one-use /s/launch/<token> previews rendered top-level on marzigo.com, so a free account could host a fake sign-in-code page; Google service-account tokens sat in KV as plain text.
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
1. top-level document visits to /s/<id>/page and /file redirect to the viewer in every mode; viewer names the business and warns against entering sign-in codes (D1085),top-level /s/launch/<token> gets a script-free wrapper that frames the preview, so the token is used only by the frame,Google token cache sealed with ENCRYPTION_KEYS, bound to KV key and business; plain or unopenable values are a miss (D1086)
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- vitest apps/app: share 30, token-seal 3, tools/google 41, account-route 20 passed; adapters google 38 passed,tsc core, adapters, app, app tests, tests clean; biome clean,Opus high review found P1 (launch tokens minted server-side) and P3; both fixed in 921af6e7d and rechecked clean; e2e updated, not run locally
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-14T16:08:44.1063429+05:00 — Task claimed.
- 2026-12-14T16:08:44.5664864+05:00 — Unplanned: not tied to a project goal
- 2026-12-14T17:02:51.5709127+05:00 — Draft PR passed the check job and is marked ready for review; Preview e2e runs next.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed for users

- A link straight to a shared page's own address (`marzigo.com/s/<id>/page`, or `/file`) now opens the branded viewer at `/s/<id>`. The viewer shows the page in Marzigo's frame and names the business that shared it. So a shared page can no longer pose as a Marzigo screen on a bare marzigo.com address. (Launch audit finding 1, High. D1085.)
- A one-use preview link (`marzigo.com/s/launch/<token>`) opened in a tab now shows inside the same Marzigo bar, with the line "Preview of a page made by a business on Marzigo. Never enter a Marzigo sign-in code on it." "Open preview" in the Library works as before, now inside that frame.
- The viewer has one new line under the business name: "<business> made this page. Never enter a Marzigo sign-in code on it."
- Nothing changes for the viewer's own frame, the Library sheet's inline preview, thumbnails, downloads (`/file?download=1`), a preview's `/file`, page videos, or older clients that send no Fetch Metadata.
- Cached Google service-account tokens in KV are now encrypted with ENCRYPTION_KEYS and bound to their key and business. Someone who can read KV gets no token. A plain cached value from before this change is treated as a miss and replaced. (Card 53 follow-up. D1086.)

## How it works

- `apps/app/src/share/routes.ts`: before forwarding to cmo-public, a request with `Sec-Fetch-Dest: document`:
  - for `/s/<id>/page` or `/s/<id>/file` (not `?download=1`) gets a 302 to `/s/<id>`;
  - for a preview's view, `/s/launch/<token>`, gets a script-free wrapper page (`previewPage` in `packages/core/src/share/viewer.ts`, which shares the viewer's bar, CSS and CSP). Its iframe loads the same address. The top-level request is never forwarded, so it does not use the token; the iframe's request (`iframe`) does. The wrapper cannot know the business or file type without using the token, so its line is generic and its frame has no sandbox attribute. Every preview response carries its own CSP sandbox, except a checked PDF (D146).
- The guard runs whatever host the pages live on. Once pages move (CONTENT_DOMAIN or CONTENT_ORIGIN), cmo-public serves no page on the app origin and the viewer frames the page on its own host. So the redirect changes nothing there, and the guard holds while the runbook switches cmo-app and cmo-public one at a time.
- `packages/adapters/google/auth.ts`: the token cache is now `{ kv, seal }`. There is no cache without a seal. A value that does not open is a miss.
- `apps/app/src/google/token-seal.ts`: the seal, using the `@cmo/core/crypto` AES-GCM helpers with binding `kv_google_token | <KV key> | <org id>`. `googleDeps` uses it.

## How to test

1. Share a page from the Library. Open `<share link>/page` in a new tab. You land on `<share link>`, the viewer, with the page in its frame and the new line under the business name.
2. In the Library, press "Open preview" on an HTML page. The new tab shows the Marzigo bar with the preview line, and the page in the frame. Reload the tab: the frame says the preview was used, and the bar stays.
3. Open a file in the Library drawer. The inline preview shows as before.
4. Open the share link itself. The page shows in the frame as before.
5. On a file share (for example a PDF or a markdown file), press Download. The file still downloads.
6. Run a Google Analytics or Search Console read twice on the service-account route. The second call uses the cache. In KV, the `google:token:*` value reads `t1:<iv>:<ciphertext>`, with no token and no email.

## Checks run

- `npx vitest run test/share/share.test.ts` (apps/app): 30 passed. New route tests: a `document` visit gets a 302 to `/s/<id>` (GET and HEAD, `/page` and `/file`); `iframe` and no header serve the page; downloads, a preview's `/file` and thumbnails are not changed; a top-level preview gets the wrapper (no script, frame-ancestors 'none', iframe at the same address, query kept) and the real KV token is still unused afterwards; the iframe and `?embed=1` requests still go to cmo-public; with CONTENT_DOMAIN or CONTENT_ORIGIN set, a top-level visit still gets the 302 and the frame's request is still forwarded.
- `npx vitest run test/google/token-seal.test.ts` (apps/app, new): 3 passed. The real ENCRYPTION_KEYS seal: the KV value holds no token and no email, it decrypts with its binding, the round trip mints nothing, and a legacy plain value or a value moved to another business is a miss and is replaced.
- `npx vitest run test/tools/google.test.ts` (apps/app): 41 passed. The secrets test now checks the cached value is encrypted and opens to the right business.
- `npx vitest run test/google/account-route.test.ts` (apps/app): 20 passed.
- `npx vitest run test/google.test.ts` (packages/adapters): 38 passed, including 2 new seal tests.
- `npx tsc --noEmit -p .` for packages/core, packages/adapters, apps/app, apps/app/test and tests: no errors (apps/app needed `npx wrangler types` first in this worktree).
- `npx biome check` on all 11 changed files: clean.
- After the review fixes: `npx tsc --noEmit` for packages/core, apps/app and apps/app/test, and `npx biome check` on the 4 files changed again: clean.
- Not run: `pnpm check`, the full suite, and e2e (no dev server in this session). `tests/files/files.e2e.ts` was updated for the redirect and needs its run on the Preview.

## Follow-ups

- **Person step (the real fix):** buy a short neutral domain for shared pages that is not on marzigo.com (for example `marzigo-pages.com`), then follow `docs/runbooks/move-share-content-domain.md`. Until then, pages share the app origin, and the redirect in D1085 is the guard.
- One-use previews were an open path for the same attack, and this PR closes it. The token was no barrier: `POST /api/files/items/:id/preview` checks only the session and the `Origin` header. A script on an attacker's server can send both with the attacker's own free-account cookie. A victim clicks `evil.example/go`; the server mints a fresh 60 second token and redirects to `marzigo.com/s/launch/<token>`, so every click gets a new token. With this PR that visit shows the Marzigo bar and its warning above the page. A follow-up could also tighten the preview route itself (for example require `Sec-Fetch-Site: same-origin`), but the wrapper does not depend on it.
- A client that sends no Fetch Metadata still gets the page top-level (still sandboxed). Current Chrome, Edge, Firefox and Safari all send it.

## Spec questions

- The preview wrapper cannot name the business without using the token, so its line is generic. Reading the grant without using it would need a new KV peek in cmo-app; I left that out.
- The plan named only `/s/<id>/page`. `/s/<id>/file` serves the same HTML inline, so the same fake page could open there. I included `/file` too, except `?download=1` (always an attachment, and the only `/file` link Marzigo draws). This is easy to undo if you want `/file` left as it was.
- The viewer line says "sign-in code" only, since Marzigo sign-in uses codes and has no password. Please confirm the wording.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1799840170&installation_model_id=444514&pr_number=715&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F715&variant=show_it_working&signature=8adb530a1d8a31e6a5c75ac6ee2682177a8a021a2247d77ac22da3e3f1a8279e"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/715?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
