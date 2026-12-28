<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "OPENAI-EVENTS-EUROPE",
  "title": "OpenAI ad events send nothing for European sign-ups",
  "status": "change_open",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/openai-events-europe",
  "worktree": "/home/hems/Projects/marzigo/.claude/worktrees/stoic-jennings-758b2d",
  "claimId": "73a52c87-9844-4c83-b822-e27002aff40b",
  "startedAt": "2026-12-28T21:32:17.9129121+05:00",
  "updatedAt": "2026-12-28T22:39:36.7537010+05:00",
  "completedAt": null,
  "fixCount": 3,
  "relatedTaskIds": [],
  "overlapDecision": "PR 883 owns only the legal text; PRs 890 and 599 touch other files; the historical tasks built the OpenAI events that this fix limits for Europe",
  "changeRequest": {
    "provider": "github",
    "id": "891",
    "url": "https://github.com/marzigo/marzigo/pull/891",
    "state": "open",
    "isDraft": false,
    "sourceBranch": "fix/openai-events-europe",
    "title": "OpenAI gets no ad event for a sign-up from Europe or by staff (D1417)",
    "updatedAt": "2026-12-28T17:34:52Z",
    "mergedAt": null,
    "closedAt": null
  }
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
- CI on PR 891 at 6bb171b7f: Typecheck, lint, test and build passed, with pnpm test run (not reused); Preview, MCP Inspector and e2e skipped because the PR is a draft
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-28T21:32:17.9129121+05:00 — Task claimed.
- 2026-12-28T21:32:18.8165651+05:00 — Unplanned: not tied to a project goal
- 2026-12-28T21:32:25.6369461+05:00 — Task rebound: desktop session works in its own worktree
- 2026-12-28T21:36:28.3033930+05:00 — Built on fix/openai-events-europe, not pushed; independent Opus review running. Finding for later: the landing page still loads OpenAI's script in European time zones with consent off
- 2026-12-28T21:39:13.8878561+05:00 — Handoff: committed locally as 6bb171b7f on fix/openai-events-europe; not pushed, no PR; Himesh must approve the push and draft PR, then CI runs the tests
- 2026-12-28T21:49:14.8438822+05:00 — Himesh approved the push and draft PR; PR 891 open as a draft at 6bb171b7f, check job running; not approved for ready or merge
- 2026-12-28T22:26:18.9505795+05:00 — Himesh approved ready; PR 891 marked ready at 6bb171b7f, full CI run 52347257050 in progress; not approved for merge
- 2026-12-28T22:39:36.7537010+05:00 — Himesh approved the merge of PR 891 when every check is green; full CI run 52347257050 not finished when this was written
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## What changed
Marzigo's server no longer sends OpenAI anything about a person who signs up from the EEA, the UK or Switzerland (D1417). Meta already worked this way. OpenAI did not: it got a one-way hash of the email and account id, the IP address and the browser type.

- **All three events stop for a European sign-up:** the sign-up, the first AI app and the first payment.
- **Staff accounts send none either.** This includes staff who co-own a customer's business and connect an AI app there.
- **A later step from Europe is skipped too,** even when the sign-up came from elsewhere: connecting an AI app, or a checkout already marked as not counting for ads.
- **Sign-ups from elsewhere still send all three.** An unknown country counts as outside Europe, the same choice Meta makes.

**New column:** `signup_source.in_europe` (migration 0109, adds one column that can be empty). It keeps a yes or no, never the country. A first payment comes from Stripe with no browser request, so nothing else says where the person signed up.

**The cost:** sign-ups from the 30 days before the release send OpenAI no first AI app or first payment event, wherever they came from. Their place was never saved, so nothing shows they are outside Europe. ChatGPT ad results will look a little low for about a month.

No release note: nothing visible changed.

## How to test
CI covers it, in `apps/app/test/account/openai-conversions.test.ts`:
1. A sign-up from France, Norway, the UK or Switzerland sends none of the three events, even when the AI app is connected from the US and the payment has no request.
2. A sign-up from the US, an unknown country, Tor or a request with no country sends all three.
3. Staff send none, as the first owner or as a co-owner.
4. A sign-up saved before the new column sends no later event.

**Checked locally:** typecheck of the three packages and their tests, Biome on the changed files, and the migration and its guard query in an in-memory SQLite database. One independent read-only review found one gap (staff co-owners), now fixed with a test.

**Not run locally:** the new tests. CI runs them.

Screenshots: not needed, no screen changed.

## Release order with PR 883
marzigo/marzigo#883 holds the new Privacy policy text. That text should go live only after this fix is released. The migration runs before the Workers, as in every release.

## Follow-ups
- The landing page still loads OpenAI's script in European time zones, with consent off. Meta's script does not load there at all. This is a separate change.

## Spec questions
None.

<!-- codesmith:footer -->
---
<a href="https://dashboardbackend.blacksmith.sh/track/run-proof?expires=1801068536&installation_model_id=444514&pr_number=891&ref=codesmith_pr_footer&repository=marzigo%2Fmarzigo&return_to=https%3A%2F%2Fgithub.com%2Fmarzigo%2Fmarzigo%2Fpull%2F891&variant=show_it_working&signature=5b97a60a8d9ca21e3453295e3b454e1b3430b5c96b01bc923abc0e32f1c49e2c"><picture><source media="(prefers-color-scheme: dark)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-light.svg"><img alt="Show it working" src="https://pr-comments-assets.blacksmith.sh/codesmith/proof-show-it-working-v2-dark-3x.png" width="140" height="28"></picture></a>
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/891?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->
<!-- engineering-memory:change-description:end -->
