<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "OPENAI-EVENTS-EUROPE",
  "title": "OpenAI ad events send nothing for European sign-ups",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/openai-events-europe",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/stoic-jennings-758b2d",
  "claimId": "73a52c87-9844-4c83-b822-e27002aff40b",
  "startedAt": "2026-12-28T21:32:17.9129121+05:00",
  "updatedAt": "2026-12-28T21:39:15.2454375+05:00",
  "completedAt": null,
  "fixCount": 3,
  "relatedTaskIds": [],
  "overlapDecision": "PR 883 owns only the legal text; PRs 890 and 599 touch other files; the historical tasks built the OpenAI events that this fix limits for Europe",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# OPENAI-EVENTS-EUROPE: OpenAI ad events send nothing for European sign-ups

## Summary
<!-- engineering-memory:summary:start -->
A person who signs up from the EEA, the UK or Switzerland no longer has a hashed email, account id, IP address or browser type sent to OpenAI by Marzigo's server, at sign-up or later.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Meta's server event skips European and staff sign-ups, but OpenAI's three events (sign-up, first AI app, first payment) had neither check, so the new Privacy policy could not describe Europe correctly.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
D1304 added the Europe and staff rule for Meta only and left OpenAI's events unchanged; the later events read signup_source, which kept nothing about where the sign-up came from.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D1417: OpenAI follows Meta's rule (requestInEurope, no staff); an unknown country still sends, as for Meta
- signup_source.in_europe (migration 0109, nullable, expand only) keeps yes or no, never the country, because a first payment has no browser request to place
- A row from before the column is null and sends no later event, the fail-closed choice D1321 made for Meta; the cost lasts at most 30 days
- A later step is also skipped when its own request is in Europe or its checkout is marked ads_excluded
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. The signup-source route sends OpenAI nothing for a European or staff sign-up and saves in_europe
2. signupAdRefs gives the later events nothing unless in_europe is 0 and the first owner is not staff
3. The AI app event is also skipped when the approval comes from Europe or from staff who co-own the business; the first payment when its checkout is ads_excluded
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- apps/app/src/account/routes.ts, connector/consent.ts, billing/credited-conversions.ts; packages/core/src/auth/signup-source.ts; packages/db signup-source schema and migration 0109; tests in openai-conversions.test.ts and admin/team.test.ts
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Typecheck of packages/db, packages/core and apps/app, source and tests: pass
- Biome on the edited files and docs-entries check: pass
- In-memory SQLite: all core migrations apply and the guard query sends only for the non-European, non-staff row
- Vitest not run locally (owner rule); CI must run it
- Independent Opus review (read only): one real gap, staff co-owner approving an AI app, fixed with a test; app typecheck and Biome rerun after the fix: pass
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-28T21:32:17.9129121+05:00 — Task claimed.
- 2026-12-28T21:32:18.8165651+05:00 — Unplanned: not tied to a project goal
- 2026-12-28T21:32:25.6369461+05:00 — Task rebound: desktop session works in its own worktree
- 2026-12-28T21:36:28.3033930+05:00 — Built on fix/openai-events-europe, not pushed; independent Opus review running. Finding for later: the landing page still loads OpenAI's script in European time zones with consent off
- 2026-12-28T21:39:13.8878561+05:00 — Handoff: committed locally as 6bb171b7f on fix/openai-events-europe; not pushed, no PR; Himesh must approve the push and draft PR, then CI runs the tests
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Planned PR: OpenAI gets no event for a sign-up from Europe or by staff (D1417). Covers sign-up, first AI app and first payment; adds signup_source.in_europe (migration 0109). No release note: nothing visible changed.
<!-- engineering-memory:change-description:end -->
