<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "VIDEO-REAPI-FACE",
  "title": "reAPI Seedance 2.5 face model for real people with consent",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/reapi-seedance-face",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/reapi-seedance-face",
  "claimId": "ddc693f2-6e46-41be-a74e-a689bef913d5",
  "startedAt": "2026-12-15T16:09:32.4220155+05:00",
  "updatedAt": "2026-12-15T13:51:41Z",
  "completedAt": "2026-12-15T13:51:41Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "No open PR adds a video supplier; fix/seedance-face-guidance (D968) only changed skill guidance and is merged; open PRs 537, 599 are site edits and connect links",
  "changeRequest": {
    "provider": "github",
    "id": "758",
    "url": "https://github.com/marzigo/marzigo/pull/758",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/reapi-seedance-face",
    "title": "THECMO-258: Seedance 2.5 with real faces through reAPI, consent on every call (D1178)",
    "updatedAt": "2026-12-15T13:51:44Z",
    "mergedAt": "2026-12-15T13:51:41Z",
    "closedAt": "2026-12-15T13:51:41Z"
  }
}
engineering-memory:metadata:end -->

# VIDEO-REAPI-FACE: reAPI Seedance 2.5 face model for real people with consent

## Summary
<!-- engineering-memory:summary:start -->
THECMO-258 part 3: users can make Seedance 2.5 clips with real people's faces through reAPI after confirming consent.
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
- Stacked head 1ba8a4ce2: media-openrouter 217, video 25, connector catalog 44, core media models 34, catalog contracts 1688, skills build 49, media-video-reapi 4, jobs media-job-reapi 5, adapters reapi 14; tsc adapters, core, app src and test clean; contracts no drift; skills:check up to date; Biome clean.
- PR 758 head 26e5bc163 (main incl. PR 761 merged in) all green before merge: check job, Preview, MCP Inspector, e2e (shell area incl. report-problem and whats-new). Pre-push: contracts no drift, skills:check up to date, app tsc clean, connector catalog and media-video-reapi tests 48/48.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-15T16:09:32.4220155+05:00 — Task claimed.
- 2026-12-15T16:09:33.3533717+05:00 — Unplanned: not tied to a project goal
- 2026-12-15T16:39:31.8293417+05:00 — Built on feat/reapi-seedance-face: video supplier registry by model, reAPI adapter (poll only, content_filter always true, signed links, cdn host check), model reapi/seedance-2.5-face on three rows charged on credits, consent forced via the asks hook with a fixed line, refused before any hold without REAPI_API_KEY; decision D1178.,Builder checks passed: typecheck of adapters, core, workflows, catalog, testing, app, jobs; reapi adapter 9, jobs reapi 3, app reapi 3, race test in core media.test; existing media suites; pnpm contracts no drift. Open: REAPI_API_KEY line in .dev.vars.example needs Himesh (file guard).
- 2026-12-15T17:03:20.5106121+05:00 — Two Opus high reviews (consent and money; regressions): no blocker, no regression. Fixed in ff8fa5539: status read takes id or task_id; credits read on their own and rounded up; download refuses any redirect and needs https plus cdn.reapi.ai; wrapped submit id read, missing id logged; media_cost_missing logged for face rows; Seedance 2.5 guidance no longer names the dark face model; face options sit after the capped media_models page.
- 2026-12-15T18:02:13.5269780+05:00 — After PR 757 merged: stacked feat/media-happywan and origin/main into this branch (7c239d96c, 1ba8a4ce2); kept HappyWan and face rows in the video tables and CHARGED_ON_BILL_ROWS; marzigo-video 1.4.5; media_models note names both 1080p options. Fix e27b45f57: catalog_search leaves real-face prices out while REAPI_API_KEY is unset.
- 2026-12-15T18:51:28.1516490+05:00 — First e2e run failed 3 shell tests broken on main by PRs 755 and 756; fixed in PR 761 (merged), then main merged into this branch. Merged PR 758 with a merge commit. Still open: REAPI_API_KEY in .dev.vars.example (owner), reAPI legal entity and DPA, one staging call to confirm the reply shape.
- 2026-12-15T13:51:41Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed
- A second video supplier, reAPI (`packages/adapters/reapi/`), behind the secret `REAPI_API_KEY`. A supplier registry picks the supplier by model for `media.video` and for the media job. Stored jobs keep going to OpenRouter.
- `media.video` takes `model: "reapi/seedance-2.5-face"` ("Seedance 2.5 with real faces", reAPI's `doubao-seedance-2.5-face`): 4 to 30 seconds, 480p draft, 720p, 1080p at quality best.
- Consent: every call asks for its own yes, with the line "This clip uses real people's faces. Say yes only if each person agreed to appear in it." A timed job or a task budget never skips it.
- Off without the key: the model is not listed, and a call naming it is refused before any hold ("That video model is not available yet").
- Money (D1178): at cost (D851), $0.104, $0.234 and $0.539 a second, reAPI's text-only price. Charged on reAPI's `usage.credits` bill, never more than the hold, so a clip with a reference picture is charged its lower bill. A clip with no usable cost logs `media_cost_missing`. Race test in core.
- Hardened after review:
  - The status reply is read by `id` or `task_id`.
  - Credits are read on their own and rounded up to whole micro-USD.
  - The download refuses any redirect and needs https on `cdn.reapi.ai`.
  - A submit id wrapped in `data` is read. A submit reply with no id is logged.
- `content_filter` stays on. Pictures go to reAPI as public https links only.

## Before this can run
- `.dev.vars.example` still needs a `REAPI_API_KEY=` line.
- A person sets the key with `pnpm secret <env> REAPI_API_KEY`, staging first. Until then nothing changes for users.
- reAPI names no legal entity and offers no data processing agreement yet. Its terms put all likeness liability on us, so the consent yes is our record. Ask through reapi.ai/contact before setting the key.

## How to test
```bash
cd packages/adapters && npx vitest run test/reapi.test.ts
cd apps/jobs && npx vitest run test/media-job-reapi.test.ts test/media-job.test.ts
cd apps/app && npx vitest run test/tools/media-video-reapi.test.ts test/tools/media-openrouter.test.ts
cd packages/core && npx vitest run test/media.test.ts -t D1178
```

## Checks run locally
- Adapter reapi 14. Jobs media-job-reapi 5, media-job 55.
- App: media-video-reapi 3, media-openrouter 214, video 25, d877 48, d982 18, media-input-before-yes 14, connector catalog 44.
- Core: D1178 race tests 5, media models 34. Catalog contracts 1688.
- `tsc --noEmit` clean for adapters, core, workflows, catalog, testing, apps/app and apps/jobs.
- `pnpm contracts` no drift, `pnpm skills:check` up to date, Biome clean on changed files.
- Two Opus high reviews (consent and money; regressions): no blocker, no regression. Their fixes are in this branch.

## Plan updates
New rows in `packages/catalog/rate-card.csv`, to copy into `plan/product/rate-card.csv`:

| Row | Unit | Price |
|---|---|---|
| `media.video_seedance_face_480` | second | $0.104 |
| `media.video_seedance_face` | second | $0.234 |
| `media.video_seedance_face_1080` | second | $0.539 |

New secret: `REAPI_API_KEY` (app and jobs, in `scripts/secrets-map.json`).

## Follow-ups
- After the key is set on staging: one short call to confirm reAPI's real reply shape, its credits value and its download host.
- PiAPI as another supplier was not built.
- Merge order: after the HappyWan PR. This branch then needs a rebase and a `marzigo-video` bump to 1.4.5.

## Spec questions
- Should real-face clips be offered before reAPI names a legal entity and signs a data processing agreement? This ships off, so the answer can wait.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/758?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
