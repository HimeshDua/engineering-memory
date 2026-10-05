<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "SUMMIT-PR34-TRACK",
  "title": "Track open pull request 34",
  "status": "superseded",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "feat/ai-review-reply-suggestions",
  "worktree": "C:\\Users\\User\\Programming\\zikrainfotech\\summit-poc\\.worktrees\\feat\\ai-review-reply-suggestions",
  "claimId": "26476865-cef7-46f2-8d26-3066a15b4e9f",
  "startedAt": "2026-08-28T19:45:26.4612585+05:00",
  "updatedAt": "2026-08-31T19:09:32.5196364+05:00",
  "completedAt": "2026-08-31T19:09:32.5196364+05:00",
  "fixCount": 5,
  "relatedTaskIds": [],
  "overlapDecision": "Separate delivery tracker for PR 34. PR 32 is its parent change request, not duplicate work.",
  "changeRequest": {
    "provider": "github",
    "id": "34",
    "url": "https://github.com/Summit-EHR/summit-poc/pull/34",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "feat/ai-review-reply-suggestions",
    "title": "feat(reputation): add AI review reply suggestions",
    "updatedAt": "2026-08-28T20:37:49Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# SUMMIT-PR34-TRACK: Track open pull request 34

## Summary
<!-- engineering-memory:summary:start -->
PR #34 tracking: feat/ai-review-reply-suggestions is clean and pushed at dabbc22541510ccdaf478de967843db08e359a0c. New eligible Summit responses let clinicians choose Email, SMS, or Portal only using verified contact-bound channels. Development demo data was updated through the targeted patient-portal seeder. PR remains open against feat/summit-in-app-review-replies; await review or follow-up and do not merge into dev without explicit authorization.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Rewrite regeneration could repeat the first AI draft, the threshold star selector was taller than its adjacent button, and the All Reviews Reputation link occupied a separate header row.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
The rewrite prompt preserved specific wording, selector sizing exceeded the shared small-button height, and the back-link was rendered outside the heading row.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Keep rewrite content limited to the sanitized textarea draft while retaining generic safety and visibility rules.
- Branch feat/ai-review-reply-suggestions and PR #34 are superseded. Do not continue, merge, or use this branch for delivery; use review-stack-12-ai-reply-backend and review-stack-13-ai-reply-ui in the new linear stack.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Rewrite requests now send only the current sanitized draft and require noticeably different wording and sentence structure.
2. The Reputation back-link now sits immediately left of the All reviews heading group.
3. Rewrite requests use only the sanitized current draft and require different wording.
4. Places-sourced Google reviews now open in the visible All view and replace reply/AI controls with a direct Business Profile connection CTA in both review surfaces.
5. Added the canonical clinicReplyValidator to feedback.internalReplies.publishReply and a regression against the exported public return contract.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- AI reply generation prompt and tests, reputation feedback star selector, and the All Reviews header layout.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- GitHub live state verified on 2026-08-28: PR 34 is open and targets feat/summit-in-app-review-replies from feat/ai-review-reply-suggestions.
- A real development Gemini call returned a changed standard reply and all four variants; 28 focused reply tests passed.
- Scoped Biome and git diff whitespace checks passed for the edited AI, selector, and All Reviews files.
- GitHub 2026-08-28: PR #34 open into feat/summit-in-app-review-replies, MERGEABLE and CLEAN. Only [code]smith check present (SKIPPED); no CI Checks rollup on this view. Implementation history is in completed SUMMIT-AI-REVIEW-REPLY-SUGGESTIONS.
- Focused Places reply eligibility, AI source authorization, and connected reply UI tests: 24 passed. Biome checked five touched files with no findings; git diff --check passed.
- Scoped Biome passed; focused reputation chart tests passed 3/3; git diff check passed; independent source review found no material issues. Browser validation was not run.
- Scoped Biome and git diff check passed; 10 focused tests passed; connected reply workspace harness passed on clean rerun; independent verification confirmed exact Lucide geometry and fractional fill clamping. Browser, typecheck, and build were not run.
- Focused portal navigation test passed 2/2; scoped Biome and git diff check passed; independent review found no material issues. Browser, typecheck, and build were not run.
- Internal reply contract tests passed 8/8; Summit reply UI and connected harness passed 7/7; scoped Biome and diff check passed; independent review found no privacy or contract issue. No deployment, browser, typecheck, or build was run.
- 27 focused tests passed across dev seed, Summit reply UI, eligibility, and delivery. Biome checked 4 touched files. git diff check passed. Local and origin heads matched dabbc22541510ccdaf478de967843db08e359a0c. Typecheck, build, and browser validation were not run.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-08-28T19:45:26.4612585+05:00 — Task claimed.
- 2026-08-28T19:46:18.3192996+05:00 — Change-request branch mismatch accepted: This delivery-only record was created after implementation; the canonical source branch is feat/ai-review-reply-suggestions.
- 2026-08-28T19:48:26.8796061+05:00 — Change-request branch mismatch accepted: This memory-only tracker intentionally records PR 34 from feat/ai-review-reply-suggestions.
- 2026-08-28T19:59:10.0169038+05:00 — Two-week memory refresh 2026-08-28: PR #34 remains open and mergeable onto PR #32. Stack depends on resolving PR #32 conflicts first.
- 2026-08-28T20:53:16.7408817+05:00 — Task rebound: User resumed implementation on the active PR branch worktree.
- 2026-08-28T21:23:56.5878603+05:00 — Added Places-only Google review visibility with reply controls suppressed and a Business Profile connection CTA. Fixed Summit reply optimistic state by returning the canonical saved clinicReply. Updated rewrite tests to enforce textarea-only AI input and made schedule timezone fixtures deterministic. Browser verified workspace, All Reviews, settings CTA, and Summit composer with zero fresh console errors. Full typecheck and lint passed; full suite passed 7,359 tests with 0 failures. Commits 3575f9fe and c19c548a pushed; remote branch matches local HEAD.
- 2026-08-28T21:26:41.7198677+05:00 — Fresh completion verification on c19c548a: full typecheck passed, full test suite passed 7,359 tests with 0 failures, lint passed 3,035 files, working tree clean, and remote branch matched local HEAD. No empty commit was created because verification produced no changes.
- 2026-08-28T23:12:30.7455161+05:00 — Complete live browser verification on c19c548a: reputation dashboard metrics and visual layout; 7/30-day range transitions; source and status filters; Places-only Google review list and connection CTA with reply controls absent; Summit empty, AI draft, edited, restored, regenerate-from-textarea, warmer, shorter, replied, and discard states; feedback summary refresh; All Reviews search, filters, expanded Google/Summit details, reply queue filtering, filled stars, and layout; settings hash navigation, selected Place, disconnected GBP state, and fake-review toggle absence. No patient reply published, no OAuth started, zero fresh console errors. One existing logo aspect-ratio warning remains. Tree and remote remained clean/synced.
- 2026-08-28T23:51:44.4945353+05:00 — Task resumed.
- 2026-08-28T23:57:49.7680430+05:00 — Smoothed Rating over time hover transitions by retaining active state across adjacent chart buckets, animating the shared indicator with reduced-motion support, and easing point and bar highlights.
- 2026-08-29T00:08:29.3743663+05:00 — Promoted the review-section filled Lucide star into a universal FilledStarIcon and replaced reputation dashboard, review workspace, aggregate, provider, and All Reviews rating glyphs with the shared source while preserving fractional five-star fills.
- 2026-08-29T00:13:16.7477965+05:00 — Added deterministic Back to feedback navigation to patient portal feedback response details through the shared PortalOverviewRoute header action seam.
- 2026-08-29T00:15:11.3922378+05:00 — Committed and pushed reputation interaction polish, universal filled review star, and patient feedback return navigation in dde04d02.
- 2026-08-29T00:56:58.9640108+05:00 — Root cause: demo portal accounts had email values but lacked verified email metadata, so reply eligibility exposed only log_only. Added an idempotent seed patch for emailVerifiedValue, emailVerifiedAt, and preferredNotificationChannel=email for existing and new demo accounts. Added guardian and adult regression assertions. Verified bun test convex/devSeed.test.ts: 9 pass, 0 fail; Biome checked 2 files; git diff --check passed. Seeder was not executed per user instruction.
- 2026-08-29T01:24:18.4586886+05:00 — Synced branch Convex functions to dev beloved-reindeer-818 with typecheck disabled, ran only devSeed:seedPatientPortalData for demo-clinic, and verified Himesh and Priya accounts now have verified email metadata and email preference. Exact Aarav patient read confirmed matching guardian contact. Focused verification: 16 pass, 0 fail; Biome 2 files clean; diff check clean.
- 2026-08-29T01:38:17.6359385+05:00 — Added clinician notification choice presentation for Summit replies: Email, SMS, or Portal only. Demo portal accounts now seed verified email and SMS contacts idempotently. Synced dev Convex, reran targeted portal seed, verified both account channels, committed dabbc225 as Himeshz360, and pushed. Focused verification: 27 pass, 0 fail; Biome and diff check clean; local equals remote.
- 2026-08-29T01:41:10.8336541+05:00 — Final notification-choice delivery recorded: clinicians publishing a new eligible Summit response can choose Email, SMS, or Portal only. Email and SMS remain limited to verified contact-bound channels; Portal only maps to log_only; edits retain the immutable initial delivery mode and do not unexpectedly resend. Demo portal accounts now seed verified email and SMS metadata idempotently. Development deployment beloved-reindeer-818 was synced and only devSeed:seedPatientPortalData was run for demo-clinic; no duplicate accounts or patients were created. Commit dabbc22541510ccdaf478de967843db08e359a0c authored and committed by Himeshz360 was pushed to feat/ai-review-reply-suggestions. PR #34 remains open against feat/summit-in-app-review-replies. Verification: 27 focused tests passed, Biome checked 4 files, git diff check passed, and local/remote heads matched. Typecheck, build, and browser validation were not run.
- 2026-08-31T19:09:29.4933516+05:00 — Superseded after reconstruction from the verified final implementation tip. Branch retained only for audit/history; no branch deletion and no GitHub PR closure were performed by this memory update.
- 2026-08-31T19:09:32.5196364+05:00 — Task closed as superseded: Branch feat/ai-review-reply-suggestions and PR #34 are superseded. Do not continue, merge, or use this branch for delivery; use review-stack-12-ai-reply-backend and review-stack-13-ai-reply-ui in the new linear stack.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
- add AI-assisted review reply drafting for Google and Summit reviews
- rewrite the current clinic response with standard, warmer, shorter, and callback-aware tones
- preserve manual editing, AI draft restoration, rate limits, privacy boundaries, and reply eligibility
- synchronize the streamlined in-app reply implementation while removing redundant wrappers, components, and tests
- fix the inlined reviews route export introduced by the upstream consolidation

<!-- engineering-memory:change-description:end -->
