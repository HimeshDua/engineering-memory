<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-375",
  "title": "Let Marzigo add page redirects (301) to a website",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-375-site-redirects",
  "worktree": "/home/hems/Projects/marzigo/.worktrees/thecmo-375",
  "claimId": "873dd6cf-6197-4cc1-9a47-74531e2a1fe5",
  "startedAt": "2026-12-29T15:27:52.2553960+05:00",
  "updatedAt": "2026-12-29T16:05:18.5834100+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Different work: the only records that mention _redirects (MARZIGO-APP-SHELL-ROUTING, MARZIGO-PERF-EDGE-PAGE, THECMO-190) are about Marzigo own site routing. This task lets site.write add redirects to a customer website.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-375: Let Marzigo add page redirects (301) to a website

## Summary
<!-- engineering-memory:summary:start -->
Reported by Sadia Saleh: Marzigo could not add a 301 redirect to a customer website and sent the person to a developer. The ticket is now wider, with a new title: "Stop website work from hitting dead ends in Marzigo". Not built yet.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
People use Marzigo to develop websites, but the website tools were made for changing words and pictures. Production usage log, all businesses, 30 days to 2026-12-29: website work was blocked 89 times (repeats within 2 hours count once), 40 of them with nothing published in the next 24 hours, and at most 19 were reported to us. First example, reported by Sadia Saleh in Google Chat on 2026-12-29 for sustainmd.net: the redirect for /5-silent-signs-of- was refused twice (10:08 and 10:16 UTC).
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Missing feature, not a crash. PROTECTED in packages/core/src/site/text.ts puts redirects, packages, build settings and secrets behind one lock. 13 of the 55 SiteProblem refusals in packages/core/src/site/service.ts give no next step. github.run also refuses writes on a business website (D1067). The usage log keeps the refusal but not what the person wanted.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Proposed, not approved yet: take old and new address pairs and let Marzigo write the line; keep the file locked for every other edit.
- Proposed, not approved yet: prove a redirect by opening the old address on the preview, because a redirect shows nothing on a page.
- Proposed, not approved yet: first version covers _redirects files (Cloudflare, Netlify); Vercel and Astro settings later.
- 2026-12-29, Himesh: a redirect-only fix is too narrow; the ticket covers all website work that gets blocked, and redirects are the first example. This replaces the three proposals above as the main plan.
- Proposed in the ticket, build not started: every refusal gives a next step, Marzigo reports blocks itself, four risk levels (normal, careful, risky, never) replace the single lock, and one safety check plus undo covers any change.
- Two parts in separate pull requests: no dead ends and self-reporting first, then risk levels with the safety check.
- Open: may an owner approve package and build changes, and does the person who added the lock (D774 to D779) agree to replace it.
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
- Production usage log: two site.write refusals on 2026-12-29 belong to the business whose site is sustainmd.net.
- Live site, 2026-12-29: redirects 2 and 3 answer 301 to the right page; /5-silent-signs-of- answers 404 with and without the slash; its target page answers 200.
- The same rule is in v0.2.108 (production) and on main.
- Counted the refusals with the TypeScript parser on origin/main: 55 SiteProblem calls, 13 without a next step.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-29T15:27:52.2553960+05:00 — Task claimed.
- 2026-12-29T15:27:54.6141888+05:00 — Unplanned: not tied to a project goal
- 2026-12-29T15:28:17.5931371+05:00 — Reported by: Sadia Saleh (Google Chat, 2026-12-29), for the weekly demo. Business: SustainMD.
- 2026-12-29T15:28:19.0024198+05:00 — Ticket THECMO-375 created in Project OS, assigned to Himesh, medium priority. No code yet.
- 2026-12-29T16:05:18.5834100+05:00 — Ticket THECMO-375 rewritten in Project OS as the wider plan. No code yet.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
