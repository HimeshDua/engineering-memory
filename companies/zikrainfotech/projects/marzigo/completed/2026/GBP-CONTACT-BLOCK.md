<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "GBP-CONTACT-BLOCK",
  "title": "Block Business Profile posts with contact details before the yes",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/gbp-contact-details-block",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/landing-medspa",
  "claimId": "f79f3113-ff91-41cd-8c3f-eb99655bd097",
  "startedAt": "2026-12-18T18:23:33.1790861+05:00",
  "updatedAt": "2026-12-18T15:02:52Z",
  "completedAt": "2026-12-18T15:02:52Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Open PRs 792, 806, 810, 811 do not touch apps/app/src/tools/social.ts; historical records are finished keyword matches",
  "changeRequest": {
    "provider": "github",
    "id": "812",
    "url": "https://github.com/marzigo/marzigo/pull/812",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/gbp-contact-details-block",
    "title": "Refuse Business Profile posts with contact details before the yes (D1297)",
    "updatedAt": "2026-12-18T15:02:55Z",
    "mergedAt": "2026-12-18T15:02:52Z",
    "closedAt": "2026-12-18T15:02:52Z"
  }
}
engineering-memory:metadata:end -->

# GBP-CONTACT-BLOCK: Block Business Profile posts with contact details before the yes

## Summary
<!-- engineering-memory:summary:start -->
Marketers can no longer approve a Business Profile post that Google will refuse for a phone number, email or handle in its text; Marzigo stops it first and says what to remove.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Google refused four Business Profile posts with a phone number on 2026-12-14; D248 only warned, a warning never stops a yes, and bulk posts had no warning until v0.2.96.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1297: refuse clear contact details for googlebusiness targets in planPost (covers single, bulk, check and execute paths); stricter PHONE regex; loose match keeps the old warning; timed jobs exempt.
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
- apps/app vitest social.test.ts 123 passed,tsc apps/app clean; biome on changed files clean,skills build --check up to date; packages/core skills tests 68 passed
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-18T18:23:33.1790861+05:00 — Task claimed.
- 2026-12-18T18:23:34.2919527+05:00 — Unplanned: not tied to a project goal
- 2026-12-18T18:23:42.3465183+05:00 — Task rebound: Desktop session edits only its own worktree; planned path never created
- 2026-12-18T18:36:07.2383360+05:00 — Built and committed locally on fix/gbp-contact-details-block (2 commits); Sonnet review found no P1, fixed order number after #; not pushed, no PR yet.
- 2026-12-18T20:11:42.9085388+05:00 — PR 812 merged (d5368e9a5) with all checks green; released as v0.2.101 (Release run 50322517448 success), also shipping PR 792.
- 2026-12-18T15:02:52Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

Marketers can no longer approve a Business Profile post that Google will likely refuse for contact details in its text. On 14 Dec, Google refused four Business Profile posts because each had a phone number. Marzigo only warned, and a warning never stops a yes.

- `social.post` and `social.bulk_post` refuse a post to Business Profile when its text has a clear phone number, email address or social media handle. The refusal quotes what it found and says to use the Call button for the phone. Bulk posts name each row.
- Only posts with a Business Profile target are checked. The same text to Facebook still asks as before.
- The phone check is stricter, so it blocks only clear numbers: North American numbers, numbers that start with +, and 7 digit numbers right after a word like "call". Text that only may be a number ("top 100 2024", "200-1000 gallon", "Order #1234567890") keeps the old warning and still asks.
- A timed job keeps the post it was given, so nothing queued earlier fails for this rule.
- The GBP posts skill now says these posts are refused before the yes (1.1.6).

Decision: D1297 (revises D248 and D1190, which only warned).

## How to test

- `cd apps/app && npx vitest run test/tools/social.test.ts` (123 pass)
- In a client: ask to post "Call us at 214-555-0142" to Business Profile. Marzigo refuses before the approval and names the number. Remove it and it asks as usual.

## Screenshots

None: the change is in the tool's answer, not a screen.

## Follow-ups

- Sales pitches in form leads score as spam (waiting on real examples from marketing).
- "Meet @noon" reads as a social handle. Rare in clinic posts; left as is.

## Spec questions

None.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/812?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
