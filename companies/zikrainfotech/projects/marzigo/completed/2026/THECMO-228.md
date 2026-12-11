<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-228",
  "title": "Issues team found with Marzigo",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "thecmo-228/umbrella",
  "worktree": "/home/hems/projects/marzigo/.worktrees/thecmo-228-umbrella",
  "claimId": "deca13a8-660d-4eef-b8e7-432abf714e41",
  "startedAt": "2026-12-10T22:09:31.8221798+05:00",
  "updatedAt": "2026-12-11T22:53:03.5324548+05:00",
  "completedAt": "2026-12-11T22:53:03.5324548+05:00",
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Umbrella record for the 2026-12-10 team issue audit; code work runs in SITE-GITHUB-GUARD and SITE-PROOF-VALUES",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-228: Issues team found with Marzigo

## Summary
<!-- engineering-memory:summary:start -->
Team members could not change client websites through Marzigo: publishes were refused, Claude said not connected, and changes reached live sites through raw GitHub calls with no preview; this ticket finds every cause and ships the fixes.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Team reported publish refused and not connected on 2026-12-10; the prod audit found 15 problems (listed under affected), led by the D1001 marker regression and github.run changing live sites with no preview.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Markers are source-code lines checked against rendered text; github.run has no rule for linked site repos; Claude is not steered to the site tools; 403s are mapped as access problems.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Ship first: SITE-GITHUB-GUARD (github.run read-only on linked site repos, allow list, core guard before approval and before call; instruction line; pin site tools if clean) and SITE-PROOF-VALUES (checks from rendered values in find and replace, live page baseline, fail closed).,Rejected: rolling back D1001 (lowers safety while the GitHub path is open), owner-only approval, screenshot proof, raw image writes to cmo branches (desyncs site_change), giving marketers direct GitHub and Cloudflare access.,Images: build site.add_image later; until then offer a fix list.,The 403 classification fix belongs to PR 686 (THECMO-219); finding sent to that session.,Full plan with evidence: .tmp/plans/2026-12-10-website-edit-fixes.md; Codex Astra high review in .tmp/second-opinion/20261210-214654-website-edit-plan/answer.md.
- Owner decision 2026-12-11: website changes that Marzigo cannot prove strongly on the preview go to the owner, who confirms through the signed confirm link with preview screenshots; this replaces the D1001 rule that unproven changes can never publish. Automatic proof stays only for strong cases (unique value per edit, exact route, sibling anchors for removals).
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- 1. Preview proof marker is a source-code line, so every publish since v0.2.88 (D1001, 2026-12-09 21:05 UTC) was refused no_preview (4 of 4, measured).,2. github.run changed linked live sites with no preview: Castle Hills ER merge after two refusals, 5 texas-cip images now live, hand-made PRs on cure-allergy and purposeful_healing (measured).,3. A live-branch deny list would miss routes: ref PATCH, trees and commits, contents PUT and DELETE, PR merge, branch rename, default branch, dispatches, deployments (Codex review).,4. Proof is not tied to the draft head (branch aliases, proofHead from saved draft); live can lag the base commit (Codex review, read in code).,5. Publish checks the PR head but not its base, so unseen live changes can merge in (read in code service.ts:1541).,6. Removals, case-only edits and drafts over 8 edits can never be proven (measured: 29 of 34 edits on texas-cip had no marker).,7. Stored drafts keep old markers and repeated edits A to B to C keep every edit (read in code).,8. Every GitHub 403 reads as not allowed, do not retry, including likely rate limits (two businesses within 2 min on 2026-12-09; owner PR 686).,9. Site search silently drops files it cannot read (blobText returns null).,10. Claude skips Marzigo for website edits (screenshot: used List repos; no site tool pinned; instructions lack PR or push wording); personal Claude accounts may lack the connector.,11. site_status crashed twice on Frisco ER at 15:48 UTC 2026-12-10 and no automatic bug report was filed; local repro failed; needs Worker logs.,12. Jersey Family Health YouTube change landed in the footer but schema sameAs still has the old channel.,13. Four drafts stuck in publishing since 2026-12-01 to 2026-12-08.,14. Skills scope: marzigo-website says words only; marzigo-schema lacks site.publish.,15. cloudflare.run could deploy a linked site directly (latent, no event yet).,Other areas seen: 7 untriaged support reports (Klaviyo connected but reads fail, WordPress connect button dead, no OpenAI ads key field), Search Console older-connection params (49 calls, 10 businesses), one business repeated a store error 42 times.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Read-only production audit 2026-12-10: USAGE_DB call_record 14 days, DB site_change all rows, support_report 10 days, wrangler deployments, live page checks (castlehillser.com, texascip.com, jerseyfamilyhealth.com).,Local repro of site_status crash ran twice and did not reproduce; Worker observability needs the Cloudflare plugin authorized.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-10T22:09:31.8221798+05:00 — Task claimed.
- 2026-12-10T22:10:58.8324850+05:00 — Audit done and plan written; SITE-GITHUB-GUARD and SITE-PROOF-VALUES claimed with worktrees in .worktrees/ and being built by Opus high workers.
- 2026-12-10T22:12:07.8677503+05:00 — Problem 8 (403 rate limit vs access, garbled wording) fixed by the THECMO-219 session in PR 686 commit 337de42da; covered when PR 686 merges.,Ticket THECMO-228 holds the audit; code runs in SITE-GITHUB-GUARD (fix/site-github-guard) and SITE-PROOF-VALUES (fix/site-proof-values).
- 2026-12-10T22:38:08.7939488+05:00 — Parallel fix branches started 2026-12-10 (Himesh asked to fix every issue at once): site-search D1060, auto-report D1061, skills D1062, add-image D1063, unsupported-options D1064, klaviyo D1065, wordpress-connect D1066; guard D1058 and proof-values D1059 already running.,Queued after proof-values lands: proof head and base binding, repeated edits, large drafts, stuck publishing drafts; after the guard lands: cloudflare.run guard for linked sites.
- 2026-12-11T05:39:34.3622018+05:00 — All 10 PRs merged (695 to 704); released v0.2.89 (fixes) and v0.2.90 (image tool); v0.2.91 (skill) releasing.
- 2026-12-11T22:53:00.1275710+05:00 — Confirmed on GitHub 2026-12-11: PRs 695 to 704 and PR 686 (problem 8) all merged into main; every THECMO-228 problem is covered.
- 2026-12-11T22:53:03.5324548+05:00 — Task closed as completed: PRs 695 to 704 and 686 merged into main
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
