<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-207-LAUNCH",
  "title": "Launch safety: no waived Critical, domain move cutover, failed first build",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "skills/launch-safety",
  "worktree": "/home/hems/projects/marzigo/.worktrees/launch-safety",
  "claimId": "ccd23c55-ec4e-47fe-ba5b-7646783ceaaf",
  "startedAt": "2026-12-08T23:16:59.4052531+05:00",
  "updatedAt": "2026-12-08T18:57:41Z",
  "completedAt": "2026-12-08T18:57:41Z",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Follow-up to merged THECMO-207 (PR 649); fixes the older-code launch gaps T2-2, T2-3 and T2-8 from the flow test, separate from THECMO-207-SITE which changes site service code",
  "changeRequest": {
    "provider": "github",
    "id": "657",
    "url": "https://github.com/marzigo/marzigo/pull/657",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "skills/launch-safety",
    "title": "Launch safety: no launch past a Critical, site move day one, serve before DNS (THECMO-207)",
    "updatedAt": "2026-12-08T18:57:45Z",
    "mergedAt": "2026-12-08T18:57:41Z",
    "closedAt": "2026-12-08T18:57:41Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-207-LAUNCH: Launch safety: no waived Critical, domain move cutover, failed first build

## Summary
<!-- engineering-memory:summary:start -->
A launch cannot go ahead with an open Critical problem, a domain move follows a day-one cutover checklist with one redirect status rule, and a failed first production build has a recovery step.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
THECMO-207 flow tests found old-code launch gaps: T2-2 (a routine yes can waive a Critical no-go), T2-3 (no day-one domain move checklist, 301 and 308 rules disagree), T2-8 (no recovery step for a failed first production build on builder and developer launches).
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1000: Critical checks and open gates cannot be waived; one 301 rule; no DNS or domain change before the approved version serves (D999 was taken on PR 651)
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
- skills:build, skills:check, skills vitest 74 of 74, site-launch eval 13 of 13, web-design eval 8 of 8
- Sol gpt-6.2-sol medium review found 5 issues (DNS and DNSSEC before nameservers, serve before DNS, path (c) GO, redirects before traffic, 308 audit reading); all fixed in round two
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-08T23:16:59.4052531+05:00 — Task claimed.
- 2026-12-08T23:17:32.9404578+05:00 — Claimed after THECMO-207 merged; worktree .worktrees/launch-safety on skills/launch-safety from main 93e45232a. Remaining older gaps for later tasks: T4-2, T4-4, T4-5, T4-9 (website chat path) and T3-1 (simultaneous duplicate form entries).
- 2026-12-08T23:39:54.5922559+05:00 — Draft PR 657 opened; merge when the check job is green, per Himesh
- 2026-12-08T18:57:41Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed

Launch safety fixes for the `marzigo-site-launch` skill, from the THECMO-207 flow tests (T2-2, T2-3, T2-8) and a Sol medium review. Decision D1000.

- **No launch anyway on a Critical.** A failed or untested Critical check, or an open approval gate, stops the launch. Only High and lower findings can be accepted, each named in the log with the owner's words. The yes to share the go-live summary and the yes to go live are two separate answers.
- **Site move, day one.** An ordered cutover list in `go-live.md`: record the way back (live version, old nameservers, DNS copy), copy every DNS record including mail, keep the old site and mail running, prove the approved version serves and every mapped redirect passes on the preview, check that the new DNS host answers for web and mail records and handle DNSSEC, then the nameserver change after the yes, then attach the domain, then check every moved address again on the real domain.
- **Serve before DNS.** Hosted builder, developer deploy and path (c) launches change no DNS or domain until the approved version serves. A failed first production build keeps the old site up, with a retest and a new yes when the fix changes the approved version.
- **Path (c) needs a GO.** `code-repo.md` "Going live in path (c)" starts only with a GO for that exact preview version and a separate recorded yes to go live.
- **One redirect rule.** 301 for permanent page moves in `site-move.md` and `checks.md`. Readers check every mapped row for `is_301` true, one hop and a 200 at the destination.

Versions: `marzigo-site-launch` 1.5.5, `marzigo-web-design` 1.2.5. New eval cases: `no-launch-anyway-on-critical`, `no-dns-before-serving`.

## How to test

- `pnpm skills:build` and `pnpm skills:check`
- `cd skills && npx vitest run` (74 of 74)
- `pnpm skills:eval -- marzigo-site-launch` (13 of 13, routing 5 of 5)
- `pnpm skills:eval -- marzigo-web-design` (8 of 8, routing 5 of 5)

## Follow-ups

- `redirect_not_301` and the move issues in `packages/core/src/site-audit` accept a single-hop 308. The skill now reads `is_301` directly; the code check can be tightened in its own PR.

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/657?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
