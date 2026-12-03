<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-187-POLICY-2",
  "title": "zernio.run policy: refusal hints, find near misses, metrics reads",
  "status": "completed",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "fix/zernio-run-policy-2",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/zernio-policy-2",
  "claimId": "e1205ef1-15f7-4851-8d84-6b7aa563158a",
  "startedAt": "2026-12-03T23:05:07.8087465+05:00",
  "updatedAt": "2026-12-03T20:22:11Z",
  "completedAt": "2026-12-03T20:01:20Z",
  "fixCount": 3,
  "relatedTaskIds": [],
  "overlapDecision": "Last zernio.run policy filter of the THECMO-187 audit: refusal hints, zernio.find near misses, metrics GETs. PR 594 merged; 596 and 597 touch other filters.",
  "changeRequest": {
    "provider": "github",
    "id": "598",
    "url": "https://github.com/marzigo/marzigo/pull/598",
    "state": "merged",
    "isDraft": false,
    "sourceBranch": "fix/zernio-run-policy-2",
    "title": "zernio.run policy: refuse work no tool can do, flag near matches, open metrics reads (D923, THECMO-187)",
    "updatedAt": "2026-12-03T20:01:26Z",
    "mergedAt": "2026-12-03T20:01:20Z",
    "closedAt": "2026-12-03T20:01:20Z"
  }
}
engineering-memory:metadata:end -->

# THECMO-187-POLICY-2: zernio.run policy: refusal hints, find near misses, metrics reads

## Summary
<!-- engineering-memory:summary:start -->
zernio.run no longer sends the AI to tools that cannot set ad schedules or rules, opens free Metrics reads with one scope, and its finder says when results are only near matches.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
zernio.run refusals pointed to ads_edit or ads_budget for ad schedules and rules they cannot set, zernio.find showed near misses as matches, and safe Metrics reads were closed.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Policy routes were written by path shape without checking the named tool's fields; the finder ranked a capped SQL candidate list by score only; the Metrics group was never opened.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- D923: schedules, busy-period budgets, ad rules and value rules are refused with no tool named.
- Metrics reads send exactly one scope: the account when named, else the profile; post and conversation ids are refused there (social_analytics reads one post).
- zernio.find ranks every candidate and checks every word; only catalog_search with no area may say Marzigo cannot do it.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Refusals with no tool, near-match note, Metrics reads open (a2031e09).
2. Review fixes: one Metrics scope, rank every candidate, every-word check, narrow finds point to catalog_search (3c6aa1bd).
3. Merged as 70019fdd.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- packages/core/src/zernio-run/policy.ts, service.ts, catalog.ts, tiles.ts
- apps/app/src/tools/zernio-run.ts, cmo.ts, registry/results.ts
- packages/testing/src/handlers/zernio-run.ts
- docs/decisions.md D923
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Core policy tests 188 pass; app zernio.run and connector catalog 146 pass
- Core and app tsc; Biome
- Wide-search test fails on the old 300-row cap
- Two gpt-6-astra xhigh review passes; Codex gpt-6.1-sol medium review of the fix found none
- CI check job passed on 3c6aa1bd before merge
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-03T23:05:07.8087465+05:00 — Task claimed.
- 2026-12-03T23:22:24.2440358+05:00 — Confirmed 3 findings; value rules had the same bad pointer, added. ads.schedule exists but is not ready, so no tool is named.,Tests commit 868717bc (11 fail on main), fix commit a2031e09, D923. Spec verdict diff shows only intended changes.,Checks: core policy 187 pass, app zernio-run/catalog/apps 178 pass, jobs sync 6 pass, tsc core+app clean, Biome clean.
- 2026-12-03T23:24:13.6675878+05:00 — Codex review (gpt-6.1-sol, medium) found no issues. Draft PR 598 opened.
- 2026-12-04T00:24:30.2805300+05:00 — PR 598 review (two gpt-6-astra xhigh passes, verified by lead): 3 P2 (Metrics reads get both accountId and profileId though Zernio takes exactly one, so account and post id reads fail with 400; zernio_find 300-row SQL cap before ranking drops full matches and the new note then calls them near matches; empty zernio_find reply tells the AI to say Marzigo cannot do it, even for work a named tool does) and 3 P3. Branch conflicts with main in docs/decisions.md. No tenancy bypass found. Not posted, not fixed.
- 2026-12-04T00:28:06.3749961+05:00 — Task resumed.
- 2026-12-04T00:44:03.6620890+05:00 — Review fixes pushed as 3c6aa1bd after merging main (9d82c2c9): one Metrics scope (account else profile, post and conversation ids refused), find ranks every candidate and checks every word, narrow finds point to catalog_search first. Checks: app zernio.run and connector catalog 146 pass, core policy 188 pass, tsc core and app, Biome. Codex gpt-6.1-sol medium review of the fix found none.
- 2026-12-03T20:01:20Z — Change request merged.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
## Why

The Zernio audit (THECMO-187) found 3 more zernio.run policy problems. Refusals sent the AI to tools that cannot do the job. zernio.find showed near misses as matches. Safe metric reads were closed. This PR fixes the last of the "zernio.run policy" filter (D923). The 4th finding in that filter, the zernio.run description, shipped in the Wording PR.

## What changed

**Refusals no longer point to a tool that cannot do it**
- Ad schedules, planned budget increases for busy periods, ad rules and value rules are refused with "not offered yet". No tool is named.
- Before, the refusal said to use `ads_edit` or `ads_budget`. Neither has a field for these. So the AI promised the owner a schedule or a rule it could not set.
- `ads.schedule` exists, but its row says "Not ready yet", so it is not named either. The ads launch skill already says ad hours and busy periods are not ready.
- Unchanged: the reads of these, the ad rule preview, and campaign targeting (still sent to `ads_edit`, which has a targeting change).

**zernio.find says when a row is a near miss**
- Rows that match more of the query's words come first. Small words such as "the" and "to" are skipped.
- When no row matched every word, the note says so: "No operation matched every word, so these are near matches."
- Every reply that lists rows asks the AI to check that a summary does what the person asked. Only a `catalog_search` with no area may tell the AI to say Marzigo cannot do it. `zernio_find` and an area search send it to `catalog_search` with no area first.

**Metrics reads are open**
- The Metrics group is open for reads. 4 are offered now: post metrics, account metrics, live insights and inbox metrics.
- The metrics reads with no account or profile id (ads, campaigns, ad sets, ad accounts, the metrics list) stay hidden, by the usual tenancy rule.
- The queries sent straight to a network's own reporting (`POST /v1/metrics/platform-queries/*`) stay closed.
- Zernio takes exactly one scope per Metrics read. zernio.run sends the account when one is named and the profile otherwise. A post or conversation id is refused there: one post's numbers come from `social_analytics`.

## How it was checked

- First commit: tests only. 11 core policy tests fail on `main`.
- A diff of every operation in Zernio's current spec, before and after: only the 9 Metrics GETs, the 4 metrics queries and the 9 schedule, busy period and rule writes changed. No other verdict moved.
- Core policy tests: 187 pass. App tests for zernio.run, connector catalog and apps: 178 pass. Jobs spec sync: 6 pass.
- `tsc` clean on core and app. Biome clean on changed files.
- Codex review (gpt-6.1-sol, medium, read-only) checked the regexes, Metrics scope, owner checks, X limits and the ranking. It found no issues.

## Review fixes

Two review passes (gpt-6-astra, xhigh) found 3 more problems. All were confirmed, fixed and tested:
- Metrics reads by account or by post always failed. The runner sent the account and profile ids together, and Zernio answers 400 to a second scope. Now one scope goes out (see above).
- `zernio.find` cut the list at 300 rows before ranking, so a full match could drop out, and the new note then called the rest near matches. It now ranks every candidate. A test with 321 candidates fails on the old code.
- The every-word check used only the first 6 words. It now uses all of them (the query is 200 characters at most).
- An empty `zernio_find` told the AI to say Marzigo cannot do it, even for posting, which `social_post` does. It now points to `catalog_search` first.
- Merged `main` (D921). The only conflict was `docs/decisions.md`.
- Checks: app zernio.run and connector catalog 146 pass, core policy 188 pass, core and app `tsc` clean, Biome clean. A Codex review (gpt-6.1-sol, medium) of the fix found no issues.

## How to test

```bash
pnpm test --filter @cmo/core -- zernio-run-policy
```

## Follow-ups

- Google campaign targeting still points to `ads_edit`. The review checked that `ads_edit` supports device, location and language targeting, so this stays.
- When `ads.schedule` is ready, point the schedule and busy period refusals to it.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

<!-- codesmith:footer -->
---
<sup><a href="https://app.blacksmith.sh/marzigo/codesmith/marzigo/pr/598?autoLogin=true&ref=codesmith_pr_footer">Open in [code]smith</a> · Need help on this PR? Tag <code>@codesmith</code> with what you need.</sup>

<!-- codesmith:autofix:disabled -->
<!-- /codesmith:footer -->

<!-- engineering-memory:change-description:end -->
