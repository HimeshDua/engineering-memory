<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-276",
  "title": "GPT Ads",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-276-gpt-ads",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/landing-medspa/.tmp/wt-openai-ads",
  "claimId": "aade89d8-c6f3-4203-93d5-a77f6d25668a",
  "startedAt": "2026-12-16T17:25:40.7530720+05:00",
  "updatedAt": "2026-12-16T13:18:57Z",
  "completedAt": "2026-12-16T13:18:57Z",
  "fixCount": 3,
  "relatedTaskIds": [],
  "overlapDecision": "New task id THECMO-276 (GPT Ads) replaces the cancelled OPENAI-ADS-TRACKING claim; older OpenAI ads branches are fully merged into main.",
  "changeRequest": {
    "provider": "github",
    "id": "775",
    "url": "https://github.com/marzigo/marzigo/pull/775",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/thecmo-276-gpt-ads",
    "title": "THECMO-276: GPT Ads",
    "updatedAt": "2026-12-16T13:19:00Z",
    "mergedAt": "2026-12-16T13:18:57Z",
    "closedAt": "2026-12-16T13:18:57Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-276: GPT Ads

## Summary
<!-- engineering-memory:summary:start -->
ChatGPT ad sign-ups can be credited to the ad that brought them: the OpenAI pixel runs in the signed-in app with hashed identity, browser and server send one deduplicated sign-up event, and server sends log every outcome and retry once.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Ads Manager rated event quality 2 and credited the first ad sign-up to no ad (Sami, 2026-12-16): the pixel ran only on the landing site with no email, and the server logged only failures and never retried.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1200: the server computes the hashes and serves them at GET /api/ads-pixel; the browser never hashes.
- The browser sends registration_completed with event id signup_<orgId> only after /signup-source replies recorded true.
- One retry on network, timeout, 5xx or 429 with the same event id and timestamp; every send logs its outcome.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. 1. Review round 1 (b3359df85): app sends one page_viewed after init so a browser event with the email survives first-wins dedup; staff accounts and staff view load no pixel (server staffRoleFor, web adsPixelAllowed); a failed pixel read is retried; exact 403 test.
2. 2. Decision id moved to D1201 because D1200 was taken by fix/release-notes-deploy-job (e17056326).
3. 3. Final review (1f5acab3c): a European time zone loads no app pixel at all, so hashes never reach the script.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/app: account/routes.ts (GET /api/ads-pixel), account/openai-conversions.ts (log and one retry), auth/view-policy.ts, headers.ts (appCsp pixel host).
- apps/web: lib/ads-pixel.ts (new), lib/session.tsx, lib/signup-source.ts, pages/auth/sign-in.tsx, pages/auth/business-form.tsx.
- apps/www privacy page text and date; docs D1201; release note changes/feat-thecmo-276-gpt-ads.md.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- apps/app vitest (ads-pixel, openai-conversions, headers, business-routes): 42 passed.
- apps/web vitest (ads-pixel, signup-source, session, sign-in): 51 passed, also after merging origin/main.
- tsc clean for apps/app and apps/web; biome clean on changed files.
- Independent Opus high review: no P1; one P2 and four P3 fixed in b3359df85.
- Final Opus high review: no P1 or P2; Europe P3 fixed; other-tab sign-in identity P3 accepted as rare.
- After the Europe fix: apps/web vitest 51 passed; tsc and biome clean. Draft check job green on 1f5acab3c.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-16T17:25:40.7530720+05:00 — Task claimed.
- 2026-12-16T17:25:41.5592545+05:00 — Unplanned: not tied to a project goal
- 2026-12-16T17:26:44.5023518+05:00 — Task rebound: Claude desktop sessions edit only inside the session folder, so the worktree lives under its git-ignored .tmp
- 2026-12-16T13:18:57Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

OpenAI should credit each ChatGPT ad sign-up to the ad that brought it. Ads Manager rated our event quality 2: almost every event was a landing page view with no email, and the first ad sign-up was credited to no ad. This does Sami's four asks (D1201).

1. **Pixel in the signed-in app.** New `GET /api/ads-pixel` gives the web app the pixel id and the person's email and account id hashes. The server makes the hashes with the same `hashEmail` and `hashExternalId` as the Conversions API event, so they always match. The app calls `oaiq("init", { pixelId, user })` after the same Europe consent rule as the landing pixel, then sends one `page_viewed`.
2. **Browser sign-up event.** When `/signup-source` replies `recorded: true`, the browser sends `registration_completed` with `event_id: "signup_<orgId>"`, the server event's id, so OpenAI counts it once.
3. **Log every send.** Each Conversions API attempt logs `openai_conversion_sent`, `openai_conversion_retry` or `openai_conversion_failed`, with type, id, status and attempt. No key, email or hash.
4. **Retry once.** A network error, timeout, 5xx or 429 retries once after 250 ms with the same body (same event id and `timestamp_ms`). Other 4xx do not.

Also:
- Staff accounts and staff view load no pixel, so our own use never feeds ad measurement.
- `appCsp()` allows `https://bzrcdn.openai.com`.
- The privacy page says the pixel runs in the app; its date is now 2026-12-16.

## How to test

- From `apps/app`: `npx vitest run test/account/ads-pixel.test.ts test/account/openai-conversions.test.ts test/security/headers.test.ts test/auth/business-routes.test.ts` (42 pass)
- From `apps/web`: `npx vitest run src/lib/ads-pixel.test.ts src/lib/signup-source.test.ts src/lib/session.test.ts src/pages/auth/sign-in.test.tsx` (51 pass)
- After release: OpenAI Ads Manager, Conversions > Diagnostics. Event quality should rise above 2, and the next ad sign-up should be credited to its ad.

## Screenshots

None: nothing on screen changes. The privacy text changes (release note `changes/feat-thecmo-276-gpt-ads.md`).

## Follow-ups

- OpenAI's docs do not say whether a dropped duplicate still passes on its user data. Check Diagnostics after release.
- No new e2e test: locally the pixel id is empty, so e2e could only prove nothing loads. The existing sign-up e2e covers that sign-up still finishes.

## Spec questions

None.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/775?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
