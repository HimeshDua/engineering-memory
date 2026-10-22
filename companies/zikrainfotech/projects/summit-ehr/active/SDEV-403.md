<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-ehr",
  "taskId": "SDEV-403",
  "title": "Fax and Referral Claude Suggestion as Inbox",
  "status": "change_open",
  "repositoryKey": "github.com/summit-ehr/summit-ehr",
  "branch": "dev",
  "worktree": "/home/hems/projects/summit-ehr",
  "claimId": "a6d134e0-79c6-44a9-9872-1f58be980afd",
  "startedAt": "2026-10-21T01:05:46.3123962+05:00",
  "updatedAt": "2026-10-22T10:24:52Z",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "SDEV-403 builds fax and referral work into the staff Inbox on top of SDEV-385 (Maryam B1a-B5, Himesh FE1-FE3) and Shahzeb's Inbox stack #375-#392; it harvests FE4 #379 into the Inbox and replaces none of them. SDEV-411 and SDEV-399 are unrelated.",
  "changeRequest": {
    "provider": "github",
    "id": "403",
    "url": "https://github.com/Summit-EHR/summit-ehr/pull/403",
    "state": "draft",
    "isDraft": true,
    "sourceBranch": "feat/sdev-403-fax-inbox",
    "title": "SDEV-403: unified fax and referral Inbox (review umbrella)",
    "updatedAt": "2026-10-22T10:24:52Z",
    "mergedAt": null,
    "closedAt": null
  }
}
engineering-memory:metadata:end -->

# SDEV-403: Fax and Referral Claude Suggestion as Inbox

## Summary
<!-- engineering-memory:summary:start -->
Staff can file, send, retry and track referrals in one Inbox, with exact report PDFs and server-enforced permissions.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Fax and referral work (SDEV-385) was built as separate pages while a staff Inbox (#392) now exists; the prototype puts both into the Inbox.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Separate fax and referral workflows needed the staff Inbox model; Medplum first-match policy selection and conditional transaction limits required explicit guards and atomic versioned writes.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- 21 build decisions agreed in grilling 2026-10-21; full list in .tmp/learning/sdev-403/decisions.md (gitignored).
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
- 364 targeted tests passed across 44 files with 1725 assertions. Scoped web/API/core typechecks, Biome112files, diff check and live synthetic API/browser flows passed. Preview web image rebuilt; web3002/API4312 and main3000/API4310 returned200. No full application build, full suite or real vendor test.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-10-21T01:05:46.3123962+05:00 — Task claimed.
- 2026-10-21T01:09:38.1761367+05:00 — Plan written: .tmp/learning/sdev-403/plan.md (umbrella, then P1-P7); poteto check-plan shows 8 deliberate deviations (no grok lanes, base dev not main).
- 2026-10-21T01:16:14.9016710+05:00 — Task rebound: User authorized full implementation and waived routine approval pauses in this conversation; move the existing planning task to its approved umbrella worktree.
- 2026-10-21T01:18:17.4664206+05:00 — Before screenshot: C:\Users\User\Pictures\demo-shots\week-of-2026-10-19\SDEV-403-before.png (Shahzeb Inbox at 79d52dee8, empty, clinic admin)
- 2026-10-21T01:54:02.0261350+05:00 — Implemented Inbox jobs and referral record views, chart stage consistency, named handoff, and atomic claim guards. Targeted web and API checks pass. Real local verification exposed missing simulator service permissions; dedicated local identity is being added without changing production management policy.
- 2026-10-21T14:50:46.9048461+05:00 — Umbrella P1-P7 implemented. Independent Opus findings resolved with real Medplum permission and lifecycle verification. Final aggregate passed 350 targeted tests; browser report filing and sign-off reached Closed. Final sweep is fixing seeded retry payload and exact filed-report PDF selection before commit.
- 2026-10-21T15:07:47.6535822+05:00 — Change-request branch mismatch accepted: The planning record remains bound to the still-active root dev checkout. The authorized implementation is in .worktrees/sdev-403-fax-inbox on feat/sdev-403-fax-inbox, verified at c9fb301ba and PR403. Preserve the root checkout.
- 2026-10-21T15:07:57.0866854+05:00 — Umbrella delivered in draft PR403 at c9fb301ba. Root and feature worktrees are clean. Review fixes, exact report PDF sign-off and successful retry delivery verified. Final source artifacts, plans and synthetic screenshots archived privately; audit schedule disabled. Separate P1-P7 PRs remain pending prerequisite merges and per-split evidence. Actual implementation worktree is .worktrees/sdev-403-fax-inbox; planning binding to dev retained by engine guard.
- 2026-10-21T15:17:51.3205944+05:00 — Task resumed.
- 2026-10-21T15:32:58.0785181+05:00 — User review follow-up committed as 8479bca2d on feat/sdev-403-fax-inbox for PR403: improved field validation, first-error focus, retained inputs, and saved-versus-uncertain recovery. 114 targeted tests, scoped web typecheck, Biome and live form checks passed. User requested no further agent reviews; no reviews were launched.
- 2026-10-21T15:33:26.3485850+05:00 — Change-request branch mismatch accepted: The existing task record remains bound to the active root dev checkout. Authorized implementation and PR403 remain in the SDEV-403 worktree at 8479bca2d; preserve the root checkout.
- 2026-10-21T15:45:06.5088284+05:00 — Fetched origin/dev e15f357d5 and merged it into the SDEV-403 branch as a6c7bc556. Resolved 14 conflicts while preserving current auth and visit changes plus Inbox behavior. 204 targeted tests, scoped web/API typechecks and conflict-file lint passed. Merge remains local; rebuilding the full default-port Docker stack with existing named volumes and local fax-demo settings.
- 2026-10-21T15:49:40.1020671+05:00 — Default-port rebuild complete after merging origin/dev e15f357d5 as local commit a6c7bc556. All 11 containers healthy; readiness passed and web 3000, API 4310, Medplum 8103 and agent 2026 returned HTTP 200. Preserved existing named volumes. Stopped obsolete SDEV-403 preview containers and switched compose watch to this feature worktree. Merge not pushed.
- 2026-10-21T16:01:43.4587366+05:00 — Fixed manual fax entry feedback: invalid input shows an immediate associated error, directory warning appears only for valid numbers, and shared fax parsing rejects letters instead of silently removing them. Added an 11-digit input cap with room for formatting. 49 targeted fax tests passed before the cap; the final form regression verifies the cap. Updated the existing default-port development containers.
- 2026-10-21T16:16:00.8802019+05:00 — Committed 2dc086d9d: newest referral opens first; tighter fax number checks (31 targeted tests pass, lint clean).
- 2026-10-21T16:54:57.0014527+05:00 — Inbox header actions moved into their views: New task beside the job search, Send fax in Faxes, New referral in Referrals; Referrals and Faxes detail polish kept
- 2026-10-21T17:06:39.5661045+05:00 — Fixed fake fax API refusing platform admins the fax directory (403); now trusts the middleware-vetted clinic like the real routes
- 2026-10-21T17:17:54.6151964+05:00 — Inbox views pane: one row style with icons, More row, resizable 160-280px (drag, arrows, double-click reset, saved per browser), no collapse
- 2026-10-21T17:22:30.1932327+05:00 — Faxes log: pill search, All/Received/Sent tabs, day headers, two-line rows with formatted numbers and patient, newest fax open beside the list
- 2026-10-21T17:42:16.3028867+05:00 — Fax history shows every send try (status mark, destination, sender, reason), Try n of m in summary, Resent marker on failed list rows; replaces Previous attempt link
- 2026-10-21T17:57:02.1648512+05:00 — UX audit of Faxes + Referrals details: worded fax rows, office call link, exception-only stage chip, overdue callout, job rows with holder, readable history dates (also at write), referral link and send outcome on faxes
- 2026-10-21T18:10:20.9555789+05:00 — Merged origin/dev (0c291d299): 25 conflicts all in Shahzeb files (stale pre-rebase copies); resolved from his rebased feat/staff-inbox, 3-way for 2 files dev changed after; web rebuilt
- 2026-10-21T18:18:13.1730246+05:00 — Follow-ups done: Referrals pill search, Logs label, send actions only for assigned staff, dialog shows real refusal reason, resize handle moved to universal layouts; make rebuild ran (api/web/mcp)
- 2026-10-21T18:30:54.0872864+05:00 — Inbox layout: views pane replaced by a view picker in the list header; list is the single resizable sub-sidebar; fax tabs removed, referral filters are chips; record panes use ruled sections instead of bordered cards
- 2026-10-21T18:47:03.4389199+05:00 — UI review round (Astra + Claude colour audit): first task previews beside the list, referrals keep the list on mobile, Mira default control sizes, job owners named not referenced, borderless open-job rows; all text pairs pass AA, resize focus fixed
- 2026-10-21T19:36:47.7193935+05:00 — Fax page thumbnails now drawn whole and sharp at the exact box size (fit contain, redraw on resize); blur and zoom removed; unit test added
- 2026-10-21T20:56:59.0763659+05:00 — Send fax can upload a PDF/PNG/JPEG into the patient chart (clinicians only, fake API POST /v1/fax-uploads), then picks it; real API endpoint needs a management policy grant, left as follow-up
- 2026-10-21T22:35:28.0282318+05:00 — Astra UX review: fixed 9 of 10 findings in cb8cd4366 (referral retry key kept on close, stale letter warning, upload blocks save, filtered auto-select, send blockers explained, PDF retry); stale fax list already invalidated
- 2026-10-21T22:35:37.5674354+05:00 — Correction: all 10 Astra findings fixed in cb8cd4366; only the stale fax list claim was dismissed (invalidation and 15s polling already exist)
- 2026-10-21T22:58:13.6602169+05:00 — Update 2026-10-21 evening: after the 22:35 record update, commits cb8cd4366 (referral and fax UX gaps from review), bee13dd4e (fax cover sheet field checks before saving), 621f1506a (upload a document from New referral), 0a78e9... see git log for the Inbox pill, search and warning-card style polish up to 481f185dc (drop repeated status badge from sent fax headers). Umbrella PR 403 is a draft and currently conflicts with dev; the shared API for the review recording runs from this worktree, so commits during a recording invalidate it. No new checks run since 8479bca2d.
- 2026-10-21T22:58:22.0679388+05:00 — Correction to the previous entry: ignore the fragment '0a78e9...'. The correct commits after 22:35 are cb8cd4366, bee13dd4e, 621f1506a, 0b079daaa (referral specialty follows the chosen office) and 481f185dc; earlier style commits (Inbox tabs, search, warning cards, chips) are in git log.
- 2026-10-22T15:25:00.0394494+05:00 — Pushed 38 commits to PR 403: Astra UX fixes, sent-fax header badge removed, motion pass, stepper fill, per-tab colour and icon on inbox tabs, instant tab response, open row tinted in tab colour.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Blueprint milestone

SDEV-403: one Inbox for fax intake, referral work, and follow-up. Staff can split and file a received PDF, hand work to a named colleague, send and retry faxes, and follow a referral through report review and closure.

**Review umbrella — do not merge.** This branch combines the existing staff Inbox and fax prerequisites with P1–P7. Review the [SDEV-403 feature commit](https://github.com/Summit-EHR/summit-ehr/commit/c9fb301ba5dc8aae88321ae12e96e7c4d2cf6ee8) separately from the prerequisite commits. Split PRs will start from `dev` after the prerequisite stacks merge; each split still needs its own baseline and head-specific evidence. Preserve this umbrella and #379.

- Core defines job contracts and role rules. Referral tracking stays separate from actionable jobs.
- The local fake fax API persists real synthetic Medplum records, PDFs, version checks, receipts, and audit events. It uses a dedicated clinic-scoped service identity.
- New domain actions are capability-gated when the fake API is off. The existing provider fax composer keeps its real-backend path. Production vendor connection is separate work.

## Verification

- [x] Tests were added or updated first for feature and bug-fix work.
- [x] Targeted tests, scoped typechecks, lint, and live checks are recorded below.
- [ ] Fresh `make check` passes — not run; execution was limited to targeted checks.
- [x] Independent Opus review completed; actionable findings were fixed and checked with Astra and live Medplum evidence.
- [x] Documentation describes local demo setup and operational limits.
- [x] No credentials, PHI, production identifiers, or raw clinical logs are included.
- [x] FE4 source was preserved in a separate move/copy commit before adaptation. No external code was newly lifted.

- `bun test --isolate` across 44 changed/related test files: **364 passed, 0 failed, 1,725 assertions**. Scope includes fake fax/API people routes, Inbox/fax/referral DOM and mappers, and core job/access-policy regressions.
- Scoped `tsc --noEmit` checks for web, API, and core: passed.
- `biome lint` across 112 changed code files, plus `git diff --check`: passed.
- Rebuilt the branch web development image and recreated its isolated container from the final worktree source.

Live synthetic checks cover cross-clinic denial, direct-write denial, administrator claim recovery, stale versions, idempotent replay, missing-page recovery, atomic draft/send/file behavior, ten-part filing, failed and unknown sends, report sign-off, and follow-up deduplication. Browser checks cover split PDFs, named reception handoff, draft/send/triage/report workflows, successful retry delivery, mobile width, dark mode, and PDF focus restoration.

`make doctor` passed. Full builds, the full test suite, and a real fax vendor were not run. Split performance comparisons remain pending; the 500-referral follow-up calculation measured 1.001 ms median and 2.338 ms maximum across ten runs.

## Form validation follow-up

Fields now show validation beside the control, focus the first error, and preserve values after failures. Fax/referral dialogs offer reload recovery and block silently omitted documents. Saved jobs distinguish refresh failures from write failures; uncertain fax sends remain locked, and uncertain demo drafts retry the original request and key.

Commit `8479bca2d`: **114 targeted tests pass**, scoped web typecheck, Biome on 15 files, and whitespace checks pass. Live checks on port 3002 confirm blank forms, focus, and fax-number correction. Himesh is now reviewing directly; no new agent review was run.

## Architecture and security impact

Browser workflow-only claims and handoffs use authenticated Medplum. Privileged clinical operations stay in the API and commit their result, receipt, and audit together. Domain job creation/completion is denied through direct role-policy writes. Reception can do administrative call work but cannot triage, sign off, or send a clinical referral.

Prerequisite heads: staff Inbox #392 (`79d52dee884a`), fax FE3 #378 (`341c7af8eeeb`), and FE4 #379 (`3ee7644f6592`), including their existing stacks. The backend prerequisites #332, #336, and #345–#348 also remain open. Himesh owns merges.

<!-- codesmith:footer -->
---
<a href="https://app.blacksmith.sh/Summit-EHR/codesmith/summit-ehr/pr/403?autoLogin=true&ref=codesmith_pr_footer"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-light-v3.svg"><img alt="View with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/view-with-codesmith-dark-v3.svg"></picture></a> <a href="https://backend.blacksmith.sh/track/enable-autofix?expires=1795169026&installation_model_id=432349&pr_number=403&ref=codesmith_pr_footer&repository=Summit-EHR%2Fsummit-ehr&return_to=https%3A%2F%2Fgithub.com%2FSummit-EHR%2Fsummit-ehr%2Fpull%2F403&signature=046cc274fb94eca8be29ea9ea00cb2a616e2b31a29e1e13cf62f22d1e67f2204"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-light.svg"><img alt="Autofix with [code]smith" src="https://pr-comments-assets.blacksmith.sh/codesmith/autofix-with-codesmith-dark.svg"></picture></a>
<sup>Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
