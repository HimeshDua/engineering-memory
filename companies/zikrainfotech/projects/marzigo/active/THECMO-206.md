<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-206",
  "title": "Check submiting images/ video through the connected AI",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/thecmo-206-ai-media-submit",
  "worktree": "/home/hems/projects/marzigo/.worktrees/thecmo-206",
  "claimId": "65c122d8-e625-4cf4-989a-898377947c50",
  "startedAt": "2026-12-08T16:14:34.0883070+05:00",
  "updatedAt": "2026-12-08T17:00:51.6244454+05:00",
  "completedAt": null,
  "fixCount": 4,
  "relatedTaskIds": [],
  "overlapDecision": "Investigation of AI-made image and video submission into post tools; PR 599 (connect links) and 537 (website edits) and THECMO-187/201 records cover other areas",
  "changeRequest": {
    "provider": "github",
    "id": "648",
    "url": "https://github.com/marzigo/marzigo/pull/648",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "fix/thecmo-206-ai-media-submit",
    "title": "THECMO-206: Save a file from the chat with library_save",
    "updatedAt": "2026-12-08T12:00:35Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# THECMO-206: Check submiting images/ video through the connected AI

## Summary
<!-- engineering-memory:summary:start -->
An image or video the user attaches or makes in ChatGPT can now be saved to the Library and posted, up to 100 MB; other AI apps keep the upload page.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Sami reported that an image or video made in the connected AI app (ChatGPT, Claude) could not be submitted to Marzigo for posting, plus a few other media limits; asked to check again.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Marzigo takes media only as a public HTTPS link, base64 up to 5 MB, or a browser upload link; an AI app's own generated or attached file has no public link and the model cannot send its bytes, so there is no path in. ChatGPT's documented openai/fileParams (download_url per file) is not used by any Marzigo tool.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D990: library_save takes ChatGPT's file object (openai/fileParams); up to 25 MB read in memory, larger with a stated size streamed into R2 through a one-file upload link up to 100 MB.
- Upload completion hashes with crypto.DigestStream so no 100 MB file sits whole in Worker memory; this also helps the upload page.
- Server instructions left unchanged (at their 2,000 character budget); guidance went into four skills and tool descriptions.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. library_save file field, catalog meta, core save paths, app handler.
2. 2. library_upload output names page_url and how; row gives the 100 MB page limit.
3. 3. Skills marzigo 1.3.0, social-post 1.8.0, library 1.2.0, image-studio 1.4.0 and social_post media id say to save a chat file first.
4. 4. Codex Sol review fixes: Scan Tools schema, streaming hash, gzip length, stream cancel, upload_id on storage refusal, real version test.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/adapters/cloudflare/url.ts, packages/core/src/library/service.ts and uploads.ts, packages/catalog library schema and yaml, apps/app/src/tools/library.ts, four skills, contracts, docs D990.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Typecheck: core, core tests, adapters, catalog, testing, app, app tests. Biome on changed files. pnpm contracts no drift.
- Tests: core library and chat-file 58 pass; adapters cloudflare 75; catalog 1889; skills build 37; app chat-file, uploads, multipart pass; jobs library 13; start 12.
- context-library upload test fails locally on main too: linked secrets set the R2 S3 token; CI has none.
- Independent review: Codex gpt-6.2-sol high, 2 P1 and 4 lower findings, all fixed. Full pnpm check and live ChatGPT test not run.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-08T16:14:34.0883070+05:00 — Task claimed.
- 2026-12-08T16:20:18.7943448+05:00 — Investigated on origin/main and vendor docs (2026-12-08); no code changed yet; proposed adding an openai/fileParams file field to library_save, waiting for go-ahead.
- 2026-12-08T16:30:18.1729330+05:00 — Four read-only Sol 6.2 workers mapped similar gaps. Plan updated: library_save file hand-off with a streamed import above 25 MB, AI guidance and library_upload contract fixes in scope; store, site, email, MMS, ads size limits as follow-ups.
- 2026-12-08T16:51:40.2346941+05:00 — Built on branch fix/thecmo-206-ai-media-submit, two local commits, review fixed. Not pushed; waiting for the go-ahead to push and open a draft PR.
- 2026-12-08T17:00:51.6244454+05:00 — Draft PR 648 opened; check job running. Next: green check, then mark ready for Preview and a live ChatGPT test.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

Sami found that an image or video made in the AI chat could not be posted through Marzigo. Marzigo took only a public link, base64 up to 5 MB, or the upload page.

- `library_save` takes `file`: the object ChatGPT sends for a file the user attached or made in the chat (`openai/fileParams`). The schema matches OpenAI's Scan Tools rule: all four properties declared, `download_url` and `file_id` required.
- Up to 25 MB, with no stated size, or sent compressed, the file is read like `source_url` and can be a new version (`item_id`).
- Over 25 MB with a stated size, up to 100 MB, it streams into R2 through a one-file upload link and is never held in memory. It becomes its own item.
- Upload completion now hashes a file as a stream (`crypto.DigestStream`). This also covers the upload page.
- `library_upload`'s output schema names `page_url` and `how`, which it always sent. Its row gives the page's 100 MB per file limit.
- Skills marzigo 1.3.0, marzigo-social-post 1.8.0, marzigo-library 1.2.0 and marzigo-image-studio 1.4.0 save a chat file first and never remake it. `social_post`'s media id says the same.
- Server instructions are unchanged: they are at their 2,000 character budget.
- Decision D990 in `docs/decisions.md`.

## How to test

- `pnpm test --filter @cmo/core` (see `packages/core/test/library-chat-file.test.ts`)
- `apps/app/test/library/chat-file.test.ts`: `tools/list` shows `_meta["openai/fileParams"]` on `library_save`, and a call with ChatGPT's object saves the file.
- After deploy: in ChatGPT developer mode, attach an image and ask it to post it; then make an image in the chat and ask the same.

## Checks run locally

- Typecheck: core, adapters, catalog, testing, app, with their test projects. Biome on changed files. `pnpm contracts`: no drift.
- Tests: core library 58, adapters cloudflare 75, catalog 1,889, skills build 37, jobs library 13, app chat-file, uploads, multipart and start tests.
- `context-library` "completes an upload from the /u/ page" fails locally on `main` too, because the linked local secrets set the R2 S3 token. CI has none.
- Full `pnpm check` left to CI.
- Independent review: Codex `gpt-6.2-sol` high. It found 2 P1 and 4 smaller issues; all are fixed in the second commit.

## Follow-ups

1. `store_product_create` and `store_blog_post` images take a URL only.
2. `site_add_image` has no handler.
3. `outreach_text` lists MMS media but refuses it with `mms_not_ready`.
4. Email has no attachment field.
5. Ad media from the Library is capped at 20 MB (no MOV); `media_watch` at 12 MB.
6. `tests/clients/*` have no chat-file case.
7. Claude's files extension (directory connectors only), Gemini, Copilot and Cursor send no file object; they keep the upload page.

## Spec questions

- OpenAI's docs do not say whether files ChatGPT generated itself reach `fileParams`, or only user uploads. This needs a live check after deploy.
- The plan contracts for `library.save`, `library.upload` and `social.post` differ as listed in `packages/catalog/test/contracts.test.ts` (THECMO-206 block).

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1799323234&installation_model_id=444514&pr_number=648&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F648&variant=proof_this_pr&signature=06f7706324bd2c12794753304be8973894389d6b595ea03e4761d8e42e2847a6"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-proof-this-pr-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-proof-this-pr-v2-light.svg"><img alt="Proof this PR" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-proof-this-pr-v2-dark-3x.png" width="121" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/648?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
