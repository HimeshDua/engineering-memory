<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "POSTING-LIMITS",
  "title": "Posting limits: warn before, explain after",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/posting-limits",
  "worktree": "/home/hems/projects/marzigo/.worktrees/posting-limits",
  "claimId": "fd8d1c24-1574-459e-8ad9-5c1094526d78",
  "startedAt": "2026-12-11T20:14:29.4540076+05:00",
  "updatedAt": "2026-12-11T16:19:57Z",
  "completedAt": "2026-12-11T16:19:57Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Overlaps are keyword hits: THECMO-228 and PRs 599/537 are website and connect-link work; this adds per-account posting caps and the Zernio daily-cap 429 message",
  "changeRequest": {
    "provider": "github",
    "id": "708",
    "url": "https://github.com/marzigo/marzigo/pull/708",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "feat/posting-limits",
    "title": "THECMO-242: Upload Limit - Warn before a post goes over an account's daily posting limit",
    "updatedAt": "2026-12-11T16:19:59Z",
    "mergedAt": "2026-12-11T16:19:57Z",
    "closedAt": "2026-12-11T16:19:57Z"
  }
}
engineering-memory:metadata:end -->

# POSTING-LIMITS: Posting limits: warn before, explain after

## Summary
<!-- engineering-memory:summary:start -->
THECMO-242 (Upload Limit): Marzigo warns before a post goes over an account daily posting limit on any network, refuses it before the yes with the time the next post fits, and explains a Zernio daily-cap refusal instead of saying busy.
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
- Biome on 11 changed files; tsc core, adapters, app,vitest core social-limits 15, adapters posting-limit and d921 41, app social and posting-options 179; contracts no drift; skill evals social 48/48, calendar 9/9,Codex gpt-6.2-sol medium review: 8 findings, 5 fixed (queue time, retries, multi-account failure, bulk reopen time, 429 false positives), 3 noted
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-11T20:14:29.4540076+05:00 — Task claimed.
- 2026-12-11T20:14:30.0597354+05:00 — Unplanned: not tied to a project goal
- 2026-12-11T20:34:39.0865382+05:00 — Ticket THECMO-242: "Upload Limit - Warn before a post goes over an account's daily posting limit".
- 2026-12-11T21:19:39.3888625+05:00 — Merged main into the branch (log conflicts kept both sides); check job green on e49bdfdde; merging PR 708 with a merge commit. Follow-up PR 709 (THECMO-242-ACTIVITY) is stacked on it.
- 2026-12-11T16:19:57Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed for users

On 2026-12-11 a Zikra marketer posted 50 YouTube videos for one channel. Every post after that failed with "The social accounts service is busy right now. Wait a minute" for hours. The real cause was Zernio's daily cap of 50 posts per account.

- **Before the yes:** `social.post` and `social.bulk_post` count each account's posts in the last 24 hours. A post over its network's daily cap is refused before any approval, with the time the next one fits: "YouTube (Tidewell Candles) takes 50 posts a day. It has 50 since 11:11 UTC on Jun 10. The next post fits after 11:11 UTC on Jun 11." A calendar names the rows over the cap ("Rows 51 to 55") and schedules nothing.
- **Near the cap:** the preview says "48 of 50 YouTube posts used in the last 24 hours on <account>". Past 25 posts in an hour it warns only, because Zernio holds those posts and sends them later.
- **All posting networks:** Instagram 100, Facebook 250, Threads 250, X 50, Pinterest 25, TikTok 15 videos and 15 photos counted apart, and 50 for every other posting network (Zernio's rate limits page, read 2026-12-11). Queue posts are judged at their queue slot, and retries are judged too.
- **Zernio's refusal:** a 429 on a post create that is about posting, or asks for a wait of 1 hour or more, now says "This account reached its daily posting limit" with the time posting opens again when Zernio gives one. Zernio's own words are never passed on. Other 429s keep the busy wording.
- **Skills:** `marzigo-social-post` 1.8.1 and `marzigo-content-calendar` 1.0.12 tell the AI to spread big batches over days.

Decision: D1071.

## How to test

- `cd packages/core && npx vitest run test/social-limits.test.ts`
- `cd packages/adapters && npx vitest run test/zernio-posting-limit.test.ts test/zernio-errors-d921.test.ts`
- `cd apps/app && npx vitest run test/tools/social.test.ts test/tools/social-posting-options.test.ts`

Checks run locally: Biome on the 11 changed files, `tsc --noEmit` for core, adapters and app, the tests above (15, 41 and 179 pass), `pnpm contracts` (no drift), skill evals for social (48 of 48, routing 100 percent) and the calendar skill (9 of 9). Review: one read-only Codex review (gpt-6.2-sol, medium) found 8 issues; 5 are fixed here and 3 are follow-ups below.

No screens changed, so no screenshots.

## Follow-ups

- The Activity page shows the code's fixed line ("Your AI asked for too much at once") before the real reason, plus "Status 429". A stacked PR adds a `posting_limit` error code and clearer failure reasons there.
- Two separate approvals can race for an account's last slot. Zernio's 429 then gives the clear wording.
- The "next post fits after" time can land on a time a later scheduled post already fills.
- The count query reads at most 20,000 rows per business in the window.
- Facebook's separate cap of 30 Reels in 24 hours is not checked.

## Spec questions

- Zernio's docs do not say whether the daily cap is a rolling 24 hours or a calendar day, or whether a scheduled post counts when created or when sent. We count a rolling 24 hours by send time. Asked Zernio support.
- `plan/research/12-zernio.md` says Facebook 100 a day; Zernio now says 250. The research notes need a refresh.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/708?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
