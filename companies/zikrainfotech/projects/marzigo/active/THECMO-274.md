<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-274",
  "title": "Landing page: show a med spa example instead of the bakery",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/landing-medspa-examples",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/landing-medspa",
  "claimId": "201a9b56-8f61-45be-b252-3cd52e478271",
  "startedAt": "2026-12-16T16:10:46.2310115+05:00",
  "updatedAt": "2026-12-16T16:16:57.9089221+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Only swaps the bakery example on the home page for Larkspur; PRs 599 and 772 touch no apps/www files; other hits are past landing tasks",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-274: Landing page: show a med spa example instead of the bakery

## Summary
<!-- engineering-memory:summary:start -->
The home page's jobs grid and how-it-works steps now show the fictional med spa Larkspur Wellness Clinic instead of Juniper Street Bakery.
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
- astro check 0 errors; biome on edited files clean; browser check desktop and 375 px, no overflow; light mode not checked
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-16T16:10:46.2310115+05:00 — Task claimed.
- 2026-12-16T16:10:46.8406477+05:00 — Serves goal G1: Improve the landing page
- 2026-12-16T16:16:46.5771671+05:00 — Commit 0fe27f501 on feat/landing-medspa-examples (worktree .worktrees/landing-medspa): new Larkspur logo and glow-facial post picture, bakery logo and pumpkin pie picture removed; Jobs.astro social, reviews, holiday hours, med spa near me rank map and gift card email; Steps.astro credit and approve scenes.,Scan of every rendered public page (home, pricing, med spas, guides, legal, crawler, 404, sitemap), meta tags, JSON-LD, og image and film poster: only the film caption list (filmCast in apps/www/src/data/home.ts) still names the bakery.,Checks run: astro check 0 errors, biome on edited files clean, browser check at desktop and 375 px with no overflow. Light mode not checked.
- 2026-12-16T16:16:55.0686481+05:00 — Handoff: open question for Himesh, does the launch film show Juniper Street Bakery? If not, change the In the film caption; if yes, keep it.,Handoff: signed-in app screens (catalog art, connections art, automations, social connect placeholder) still use bakery examples; not public, possible follow-up.,Handoff: not pushed, no PR. Astro dev server for this worktree runs on 127.0.0.1:4374 (npx astro dev stop in apps/www).
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
